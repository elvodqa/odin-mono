package main

import "core:fmt"
import "core:os"
import mono "../.."

main :: proc() {
	prefix := os.get_env("MONO_PREFIX", context.temp_allocator)
	if prefix == "" {
		prefix = "/opt/homebrew/opt/mono"
	}
	mono.mono_set_dirs(fmt.ctprintf("%s/lib", prefix), fmt.ctprintf("%s/etc", prefix))
	// Embedders must load the global config themselves; without this the
	// dllmap for System.Native -> libmono-native.dylib is never registered.
	mono.mono_config_parse(nil)

	domain := mono.mono_jit_init_version("odin-mono", "v4.0.30319")
	if domain == nil {
		fmt.eprintln("mono_jit_init_version failed")
		os.exit(1)
	}
	defer mono.mono_jit_cleanup(domain)
	mono.mono_thread_attach(domain)

	current := mono.mono_domain_get()
	fmt.printf("domain: %v\n", current)
	if name := mono.mono_domain_get_friendly_name(current); name != nil {
		fmt.printf("name: %q\n", string(name))
	}

	corlib := mono.mono_get_corlib()

	console := mono.mono_class_from_name(corlib, "System", "Console")
	if console == nil {
		fmt.eprintln("System.Console not found")
		os.exit(1)
	}
	fmt.printf("class: %s.%s, %v fields, %v methods\n",
		string(mono.mono_class_get_namespace(console)),
		string(mono.mono_class_get_name(console)),
		mono.mono_class_num_fields(console),
		mono.mono_class_num_methods(console))

	desc := mono.mono_method_desc_new("System.Console:WriteLine(string)", 1)
	defer mono.mono_method_desc_free(desc)
	write_line := mono.mono_method_desc_search_in_image(desc, corlib)
	if write_line == nil {
		fmt.eprintln("Console.WriteLine(string) not found")
		os.exit(1)
	}

	if sig := mono.mono_method_signature(write_line); sig != nil {
		c_desc := mono.mono_signature_get_desc(sig, mono.mono_bool(1))
		defer mono.mono_free(rawptr(c_desc))
		fmt.println("signature:", string(c_desc))
	}

	err: mono.MonoError
	mono.mono_error_init(&err)
	defer mono.mono_error_cleanup(&err)
	message := mono.string_from_string(domain, "hello from the CLR, called from Odin")
	if raw := mono.mono_string_to_utf8_checked(message, &err); mono.mono_error_ok(&err) != 0 {
		fmt.println("round-trip:", string(raw))
		mono.mono_free(rawptr(raw))
	} else {
		fmt.eprintln("mono error:", string(mono.mono_error_get_message(&err)))
		os.exit(1)
	}

	args := [1]rawptr{rawptr(message)}
	mono.mono_runtime_invoke(write_line, nil, &args[0], nil)

	handle := mono.mono_gchandle_new((^mono.MonoObject)(message), mono.mono_bool(0))
	defer mono.mono_gchandle_free(handle)
	fmt.printf("gchandle %v -> same string: %v\n", handle,
		(^mono.MonoString)(mono.mono_gchandle_get_target(handle)) == message)

	// macros.odin
	if iface := mono.mono_class_from_name(corlib, "System", "IDisposable"); iface != nil {
		fmt.printf("IDisposable: interface=%v import=%v\n",
			mono.class_is_interface(iface), mono.class_is_import(iface))
	}
	str_type := mono.mono_class_get_type(mono.mono_get_string_class())
	fmt.printf("string: reference=%v primitive=%v void=%v\n",
		mono.type_is_reference(str_type), mono.type_is_primitive(str_type), mono.type_is_void(str_type))

	array := mono.mono_array_new(domain, mono.mono_get_byte_class(), 4)
	mono.array_set(array, u8, 0, 0x41)
	mono.array_set(array, u8, 1, 0x42)
	fmt.printf("array: %v %v len=%v\n",
		mono.array_get(array, u8, 0), mono.array_get(array, u8, 1), mono.mono_array_length(array))

	fmt.println("done")
}
