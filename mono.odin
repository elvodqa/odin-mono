package mono

import "core:c"

when ODIN_OS == .Windows {
	foreign import lib "lib/windows/mono-2.0-sgen.lib"
} else when ODIN_OS == .Linux && ODIN_ARCH == .arm64 {
	foreign import lib "lib/linux/aarch64/libmonosgen-2.0.so"
} else when ODIN_OS == .Linux {
	foreign import lib "lib/linux/x86_64/libmonosgen-2.0.so"
} else when ODIN_OS == .Darwin && ODIN_ARCH == .arm64 {
	foreign import lib "lib/macos/aarch64/libmonosgen-2.0.dylib"
} else when ODIN_OS == .Darwin {
	foreign import lib "lib/macos/x86_64/libmonosgen-2.0.dylib"
} else {
	#panic("no prebuilt Mono runtime for this platform")
}

// jit.h
@(default_calling_convention = "c")
foreign lib {
	mono_jit_init :: proc(file: cstring) -> ^MonoDomain ---
	mono_jit_init_version :: proc(root_domain_name: cstring, runtime_version: cstring) -> ^MonoDomain ---
	mono_jit_init_version_for_test_only :: proc(root_domain_name: cstring, runtime_version: cstring) -> ^MonoDomain ---
	mono_jit_exec :: proc(domain: ^MonoDomain, assembly: ^MonoAssembly, argc: c.int, argv: [^]cstring) -> c.int ---
	mono_jit_cleanup :: proc(domain: ^MonoDomain) ---
	mono_jit_set_trace_options :: proc(options: cstring) -> mono_bool ---
	mono_set_signal_chaining :: proc(chain_signals: mono_bool) ---
	mono_set_crash_chaining :: proc(chain_signals: mono_bool) ---
	mono_jit_set_aot_only :: proc(aot_only: mono_bool) ---
	mono_jit_set_aot_mode :: proc(mode: MonoAotMode) ---
	mono_jit_aot_compiling :: proc() -> mono_bool ---
	mono_set_break_policy :: proc(policy_callback: MonoBreakPolicyFunc) ---
	mono_jit_parse_options :: proc(argc: c.int, argv: [^]cstring) ---
	mono_get_runtime_build_info :: proc() -> cstring ---
	mono_set_use_llvm :: proc(use_llvm: mono_bool) ---
	mono_aot_register_module :: proc(aot_info: [^]rawptr) ---
	mono_jit_thread_attach :: proc(domain: ^MonoDomain) -> ^MonoDomain ---
}

// assembly.h
@(default_calling_convention = "c")
foreign lib {
	mono_assemblies_init :: proc() ---
	mono_assemblies_cleanup :: proc() ---
	mono_assembly_open :: proc(filename: cstring, status: ^MonoImageOpenStatus) -> ^MonoAssembly ---
	mono_assembly_open_full :: proc(filename: cstring, status: ^MonoImageOpenStatus, refonly: mono_bool) -> ^MonoAssembly ---
	mono_assembly_load :: proc(aname: ^MonoAssemblyName, basedir: cstring, status: ^MonoImageOpenStatus) -> ^MonoAssembly ---
	mono_assembly_load_full :: proc(aname: ^MonoAssemblyName, basedir: cstring, status: ^MonoImageOpenStatus, refonly: mono_bool) -> ^MonoAssembly ---
	mono_assembly_load_from :: proc(image: ^MonoImage, fname: cstring, status: ^MonoImageOpenStatus) -> ^MonoAssembly ---
	mono_assembly_load_from_full :: proc(image: ^MonoImage, fname: cstring, status: ^MonoImageOpenStatus, refonly: mono_bool) -> ^MonoAssembly ---
	mono_assembly_load_with_partial_name :: proc(name: cstring, status: ^MonoImageOpenStatus) -> ^MonoAssembly ---
	mono_assembly_loaded :: proc(aname: ^MonoAssemblyName) -> ^MonoAssembly ---
	mono_assembly_loaded_full :: proc(aname: ^MonoAssemblyName, refonly: mono_bool) -> ^MonoAssembly ---
	mono_assembly_get_assemblyref :: proc(image: ^MonoImage, index: c.int, aname: ^MonoAssemblyName) ---
	mono_assembly_load_reference :: proc(image: ^MonoImage, index: c.int) ---
	mono_assembly_load_references :: proc(image: ^MonoImage, status: ^MonoImageOpenStatus) ---
	mono_assembly_load_module :: proc(assembly: ^MonoAssembly, idx: u32) -> ^MonoImage ---
	mono_assembly_close :: proc(assembly: ^MonoAssembly) ---
	mono_assembly_setrootdir :: proc(root_dir: cstring) ---
	mono_assembly_getrootdir :: proc() -> cstring ---
	mono_native_getrootdir :: proc() -> cstring ---
	mono_assembly_foreach :: proc(func: GFunc, user_data: rawptr) ---
	mono_assembly_set_main :: proc(assembly: ^MonoAssembly) ---
	mono_assembly_get_main :: proc() -> ^MonoAssembly ---
	mono_assembly_get_image :: proc(assembly: ^MonoAssembly) -> ^MonoImage ---
	mono_assembly_get_name :: proc(assembly: ^MonoAssembly) -> ^MonoAssemblyName ---
	mono_assembly_fill_assembly_name :: proc(image: ^MonoImage, aname: ^MonoAssemblyName) -> mono_bool ---
	mono_assembly_names_equal :: proc(l: ^MonoAssemblyName, r: ^MonoAssemblyName) -> mono_bool ---
	mono_stringify_assembly_name :: proc(aname: ^MonoAssemblyName) -> cstring ---
	mono_install_assembly_load_hook :: proc(func: MonoAssemblyLoadFunc, user_data: rawptr) ---
	mono_install_assembly_search_hook :: proc(func: MonoAssemblySearchFunc, user_data: rawptr) ---
	mono_install_assembly_refonly_search_hook :: proc(func: MonoAssemblySearchFunc, user_data: rawptr) ---
	mono_assembly_invoke_search_hook :: proc(aname: ^MonoAssemblyName) -> ^MonoAssembly ---
	mono_install_assembly_postload_search_hook :: proc(func: MonoAssemblySearchFunc, user_data: rawptr) ---
	mono_install_assembly_postload_refonly_search_hook :: proc(func: MonoAssemblySearchFunc, user_data: rawptr) ---
	mono_install_assembly_preload_hook :: proc(func: MonoAssemblyPreLoadFunc, user_data: rawptr) ---
	mono_install_assembly_refonly_preload_hook :: proc(func: MonoAssemblyPreLoadFunc, user_data: rawptr) ---
	mono_assembly_invoke_load_hook :: proc(ass: ^MonoAssembly) ---
	mono_assembly_name_new :: proc(name: cstring) -> ^MonoAssemblyName ---
	mono_assembly_name_get_name :: proc(aname: ^MonoAssemblyName) -> cstring ---
	mono_assembly_name_get_culture :: proc(aname: ^MonoAssemblyName) -> cstring ---
	mono_assembly_name_get_version :: proc(aname: ^MonoAssemblyName, minor: ^u16, build: ^u16, revision: ^u16) -> u16 ---
	mono_assembly_name_get_pubkeytoken :: proc(aname: ^MonoAssemblyName) -> ^u8 ---
	mono_assembly_name_free :: proc(aname: ^MonoAssemblyName) ---
	mono_register_bundled_assemblies :: proc(assemblies: [^]^MonoBundledAssembly) ---
	mono_register_config_for_assembly :: proc(assembly_name: cstring, config_xml: cstring) ---
	mono_register_symfile_for_assembly :: proc(assembly_name: cstring, raw_contents: ^u8, size: c.int) ---
	mono_register_machine_config :: proc(config_xml: cstring) ---
	mono_set_rootdir :: proc() ---
	mono_set_dirs :: proc(assembly_dir: cstring, config_dir: cstring) ---
	mono_set_assemblies_path :: proc(path: cstring) ---
}

// appdomain.h
@(default_calling_convention = "c")
foreign lib {
	mono_init :: proc(filename: cstring) -> ^MonoDomain ---
	mono_init_from_assembly :: proc(domain_name: cstring, filename: cstring) -> ^MonoDomain ---
	mono_init_version :: proc(domain_name: cstring, version: cstring) -> ^MonoDomain ---
	mono_get_root_domain :: proc() -> ^MonoDomain ---
	mono_runtime_init :: proc(domain: ^MonoDomain, start_cb: MonoThreadStartCB, attach_cb: MonoThreadAttachCB) ---
	mono_runtime_cleanup :: proc(domain: ^MonoDomain) ---
	mono_install_runtime_cleanup :: proc(func: proc "c" (_: ^MonoDomain, _: rawptr)) ---
	mono_runtime_quit :: proc() ---
	mono_runtime_set_shutting_down :: proc() ---
	mono_runtime_is_shutting_down :: proc() -> mono_bool ---
	mono_check_corlib_version :: proc() -> cstring ---
	mono_domain_create :: proc() -> ^MonoDomain ---
	mono_domain_create_appdomain :: proc(friendly_name: cstring, configuration_file: cstring) -> ^MonoDomain ---
	mono_domain_set_config :: proc(domain: ^MonoDomain, base_dir: cstring, config_file_name: cstring) ---
	mono_domain_get :: proc() -> ^MonoDomain ---
	mono_domain_get_by_id :: proc(domainid: i32) -> ^MonoDomain ---
	mono_domain_get_id :: proc(domain: ^MonoDomain) -> i32 ---
	mono_domain_get_friendly_name :: proc(domain: ^MonoDomain) -> cstring ---
	mono_domain_set :: proc(domain: ^MonoDomain, force: mono_bool) -> mono_bool ---
	mono_domain_set_internal :: proc(domain: ^MonoDomain) ---
	mono_domain_unload :: proc(domain: ^MonoDomain) ---
	mono_domain_try_unload :: proc(domain: ^MonoDomain, exc: [^]^MonoObject) ---
	mono_domain_is_unloading :: proc(domain: ^MonoDomain) -> mono_bool ---
	mono_domain_from_appdomain :: proc(appdomain: ^MonoAppDomain) -> ^MonoDomain ---
	mono_domain_foreach :: proc(func: MonoDomainFunc, user_data: rawptr) ---
	mono_domain_assembly_open :: proc(domain: ^MonoDomain, name: cstring) -> ^MonoAssembly ---
	mono_domain_finalize :: proc(domain: ^MonoDomain, timeout: u32) -> mono_bool ---
	mono_domain_free :: proc(domain: ^MonoDomain, force: mono_bool) ---
	mono_domain_has_type_resolve :: proc(domain: ^MonoDomain) -> mono_bool ---
	mono_domain_try_type_resolve :: proc(domain: ^MonoDomain, name: cstring, tb: ^MonoObject) -> ^MonoReflectionAssembly ---
	mono_domain_owns_vtable_slot :: proc(domain: ^MonoDomain, vtable_slot: rawptr) -> mono_bool ---
	mono_context_init :: proc(domain: ^MonoDomain) ---
	mono_context_set :: proc(new_context: ^MonoAppContext) ---
	mono_context_get :: proc() -> ^MonoAppContext ---
	mono_context_get_id :: proc(ctx: ^MonoAppContext) -> i32 ---
	mono_context_get_domain_id :: proc(ctx: ^MonoAppContext) -> i32 ---
	mono_jit_info_table_find :: proc(domain: ^MonoDomain, addr: rawptr) -> ^MonoJitInfo ---
	mono_jit_info_get_code_start :: proc(ji: ^MonoJitInfo) -> rawptr ---
	mono_jit_info_get_code_size :: proc(ji: ^MonoJitInfo) -> c.int ---
	mono_jit_info_get_method :: proc(ji: ^MonoJitInfo) -> ^MonoMethod ---
	mono_get_corlib :: proc() -> ^MonoImage ---
	mono_get_object_class :: proc() -> ^MonoClass ---
	mono_get_byte_class :: proc() -> ^MonoClass ---
	mono_get_void_class :: proc() -> ^MonoClass ---
	mono_get_boolean_class :: proc() -> ^MonoClass ---
	mono_get_sbyte_class :: proc() -> ^MonoClass ---
	mono_get_int16_class :: proc() -> ^MonoClass ---
	mono_get_uint16_class :: proc() -> ^MonoClass ---
	mono_get_int32_class :: proc() -> ^MonoClass ---
	mono_get_uint32_class :: proc() -> ^MonoClass ---
	mono_get_intptr_class :: proc() -> ^MonoClass ---
	mono_get_uintptr_class :: proc() -> ^MonoClass ---
	mono_get_int64_class :: proc() -> ^MonoClass ---
	mono_get_uint64_class :: proc() -> ^MonoClass ---
	mono_get_single_class :: proc() -> ^MonoClass ---
	mono_get_double_class :: proc() -> ^MonoClass ---
	mono_get_char_class :: proc() -> ^MonoClass ---
	mono_get_string_class :: proc() -> ^MonoClass ---
	mono_get_enum_class :: proc() -> ^MonoClass ---
	mono_get_array_class :: proc() -> ^MonoClass ---
	mono_get_thread_class :: proc() -> ^MonoClass ---
	mono_get_exception_class :: proc() -> ^MonoClass ---
	mono_security_enable_core_clr :: proc() ---
	mono_security_set_core_clr_platform_callback :: proc(callback: proc "c" (_: cstring) -> mono_bool) ---
}

// class.h
@(default_calling_convention = "c")
foreign lib {
	mono_class_get :: proc(image: ^MonoImage, type_token: u32) -> ^MonoClass ---
	mono_class_get_full :: proc(image: ^MonoImage, type_token: u32, ctx: ^MonoGenericContext) -> ^MonoClass ---
	mono_class_init :: proc(klass: ^MonoClass) -> mono_bool ---
	mono_class_vtable :: proc(domain: ^MonoDomain, klass: ^MonoClass) -> ^MonoVTable ---
	mono_class_from_name :: proc(image: ^MonoImage, name_space: cstring, name: cstring) -> ^MonoClass ---
	mono_class_from_name_case :: proc(image: ^MonoImage, name_space: cstring, name: cstring) -> ^MonoClass ---
	mono_class_get_method_from_name_flags :: proc(klass: ^MonoClass, name: cstring, param_count: c.int, flags: c.int) -> ^MonoMethod ---
	mono_class_from_typeref :: proc(image: ^MonoImage, type_token: u32) -> ^MonoClass ---
	mono_class_from_typeref_checked :: proc(image: ^MonoImage, type_token: u32, error: ^MonoError) -> ^MonoClass ---
	mono_class_from_generic_parameter :: proc(param: ^MonoGenericParam, image: ^MonoImage, is_mvar: mono_bool) -> ^MonoClass ---
	mono_class_inflate_generic_type :: proc(type: ^MonoType, ctx: ^MonoGenericContext) -> ^MonoType ---
	mono_class_inflate_generic_method :: proc(method: ^MonoMethod, ctx: ^MonoGenericContext) -> ^MonoMethod ---
	mono_get_inflated_method :: proc(method: ^MonoMethod) -> ^MonoMethod ---
	mono_field_from_token :: proc(image: ^MonoImage, token: u32, retklass: [^]^MonoClass, ctx: ^MonoGenericContext) -> ^MonoClassField ---
	mono_bounded_array_class_get :: proc(element_class: ^MonoClass, rank: u32, bounded: mono_bool) -> ^MonoClass ---
	mono_array_class_get :: proc(element_class: ^MonoClass, rank: u32) -> ^MonoClass ---
	mono_ptr_class_get :: proc(type: ^MonoType) -> ^MonoClass ---
	mono_class_get_field :: proc(klass: ^MonoClass, field_token: u32) -> ^MonoClassField ---
	mono_class_get_field_from_name :: proc(klass: ^MonoClass, name: cstring) -> ^MonoClassField ---
	mono_class_get_field_token :: proc(field: ^MonoClassField) -> u32 ---
	mono_class_get_event_token :: proc(event: ^MonoEvent) -> u32 ---
	mono_class_get_property_from_name :: proc(klass: ^MonoClass, name: cstring) -> ^MonoProperty ---
	mono_class_get_property_token :: proc(prop: ^MonoProperty) -> u32 ---
	mono_array_element_size :: proc(ac: ^MonoClass) -> i32 ---
	mono_class_instance_size :: proc(klass: ^MonoClass) -> i32 ---
	mono_class_array_element_size :: proc(klass: ^MonoClass) -> i32 ---
	mono_class_data_size :: proc(klass: ^MonoClass) -> i32 ---
	mono_class_value_size :: proc(klass: ^MonoClass, align: ^u32) -> i32 ---
	mono_class_min_align :: proc(klass: ^MonoClass) -> i32 ---
	mono_class_from_mono_type :: proc(type: ^MonoType) -> ^MonoClass ---
	mono_class_is_subclass_of :: proc(klass: ^MonoClass, klassc: ^MonoClass, check_interfaces: mono_bool) -> mono_bool ---
	mono_class_is_assignable_from :: proc(klass: ^MonoClass, oklass: ^MonoClass) -> mono_bool ---
	mono_ldtoken :: proc(image: ^MonoImage, token: u32, retclass: [^]^MonoClass, ctx: ^MonoGenericContext) -> rawptr ---
	mono_type_get_name_full :: proc(type: ^MonoType, format: MonoTypeNameFormat) -> cstring ---
	mono_type_get_name :: proc(type: ^MonoType) -> cstring ---
	mono_type_get_underlying_type :: proc(type: ^MonoType) -> ^MonoType ---
	mono_class_get_image :: proc(klass: ^MonoClass) -> ^MonoImage ---
	mono_class_get_element_class :: proc(klass: ^MonoClass) -> ^MonoClass ---
	mono_class_is_valuetype :: proc(klass: ^MonoClass) -> mono_bool ---
	mono_class_is_enum :: proc(klass: ^MonoClass) -> mono_bool ---
	mono_class_enum_basetype :: proc(klass: ^MonoClass) -> ^MonoType ---
	mono_class_get_parent :: proc(klass: ^MonoClass) -> ^MonoClass ---
	mono_class_get_nesting_type :: proc(klass: ^MonoClass) -> ^MonoClass ---
	mono_class_get_rank :: proc(klass: ^MonoClass) -> c.int ---
	mono_class_get_flags :: proc(klass: ^MonoClass) -> u32 ---
	mono_class_get_name :: proc(klass: ^MonoClass) -> cstring ---
	mono_class_get_namespace :: proc(klass: ^MonoClass) -> cstring ---
	mono_class_get_type :: proc(klass: ^MonoClass) -> ^MonoType ---
	mono_class_get_type_token :: proc(klass: ^MonoClass) -> u32 ---
	mono_class_get_byref_type :: proc(klass: ^MonoClass) -> ^MonoType ---
	mono_class_num_fields :: proc(klass: ^MonoClass) -> c.int ---
	mono_class_num_methods :: proc(klass: ^MonoClass) -> c.int ---
	mono_class_num_properties :: proc(klass: ^MonoClass) -> c.int ---
	mono_class_num_events :: proc(klass: ^MonoClass) -> c.int ---
	mono_class_get_fields :: proc(klass: ^MonoClass, iter: [^]rawptr) -> ^MonoClassField ---
	mono_class_get_methods :: proc(klass: ^MonoClass, iter: [^]rawptr) -> ^MonoMethod ---
	mono_class_get_properties :: proc(klass: ^MonoClass, iter: [^]rawptr) -> ^MonoProperty ---
	mono_class_get_events :: proc(klass: ^MonoClass, iter: [^]rawptr) -> ^MonoEvent ---
	mono_class_get_interfaces :: proc(klass: ^MonoClass, iter: [^]rawptr) -> ^MonoClass ---
	mono_class_get_nested_types :: proc(klass: ^MonoClass, iter: [^]rawptr) -> ^MonoClass ---
	mono_class_is_delegate :: proc(klass: ^MonoClass) -> mono_bool ---
	mono_class_implements_interface :: proc(klass: ^MonoClass, iface: ^MonoClass) -> mono_bool ---
	mono_field_get_name :: proc(field: ^MonoClassField) -> cstring ---
	mono_field_get_type :: proc(field: ^MonoClassField) -> ^MonoType ---
	mono_field_get_parent :: proc(field: ^MonoClassField) -> ^MonoClass ---
	mono_field_get_flags :: proc(field: ^MonoClassField) -> u32 ---
	mono_field_get_offset :: proc(field: ^MonoClassField) -> u32 ---
	mono_field_get_data :: proc(field: ^MonoClassField) -> cstring ---
	mono_property_get_name :: proc(prop: ^MonoProperty) -> cstring ---
	mono_property_get_set_method :: proc(prop: ^MonoProperty) -> ^MonoMethod ---
	mono_property_get_get_method :: proc(prop: ^MonoProperty) -> ^MonoMethod ---
	mono_property_get_parent :: proc(prop: ^MonoProperty) -> ^MonoClass ---
	mono_property_get_flags :: proc(prop: ^MonoProperty) -> u32 ---
	mono_event_get_name :: proc(event: ^MonoEvent) -> cstring ---
	mono_event_get_add_method :: proc(event: ^MonoEvent) -> ^MonoMethod ---
	mono_event_get_remove_method :: proc(event: ^MonoEvent) -> ^MonoMethod ---
	mono_event_get_raise_method :: proc(event: ^MonoEvent) -> ^MonoMethod ---
	mono_event_get_parent :: proc(event: ^MonoEvent) -> ^MonoClass ---
	mono_event_get_flags :: proc(event: ^MonoEvent) -> u32 ---
	mono_class_get_method_from_name :: proc(klass: ^MonoClass, name: cstring, param_count: c.int) -> ^MonoMethod ---
	mono_class_name_from_token :: proc(image: ^MonoImage, type_token: u32) -> cstring ---
	mono_method_can_access_field :: proc(method: ^MonoMethod, field: ^MonoClassField) -> mono_bool ---
	mono_method_can_access_method :: proc(method: ^MonoMethod, called: ^MonoMethod) -> mono_bool ---
	mono_class_is_nullable :: proc(klass: ^MonoClass) -> mono_bool ---
	mono_class_get_nullable_param :: proc(klass: ^MonoClass) -> ^MonoClass ---
}

// object.h
@(default_calling_convention = "c")
foreign lib {
	mono_string_chars :: proc(s: ^MonoString) -> ^u16 ---
	mono_string_length :: proc(s: ^MonoString) -> c.int ---
	mono_object_new :: proc(domain: ^MonoDomain, klass: ^MonoClass) -> ^MonoObject ---
	mono_object_new_specific :: proc(vtable: ^MonoVTable) -> ^MonoObject ---
	mono_object_new_fast :: proc(vtable: ^MonoVTable) -> ^MonoObject ---
	mono_object_new_alloc_specific :: proc(vtable: ^MonoVTable) -> ^MonoObject ---
	mono_object_new_from_token :: proc(domain: ^MonoDomain, image: ^MonoImage, token: u32) -> ^MonoObject ---
	mono_array_new :: proc(domain: ^MonoDomain, eclass: ^MonoClass, n: c.uintptr_t) -> ^MonoArray ---
	mono_array_new_full :: proc(domain: ^MonoDomain, array_class: ^MonoClass, lengths: ^c.uintptr_t, lower_bounds: ^c.intptr_t) -> ^MonoArray ---
	mono_array_new_specific :: proc(vtable: ^MonoVTable, n: c.uintptr_t) -> ^MonoArray ---
	mono_array_clone :: proc(array: ^MonoArray) -> ^MonoArray ---
	mono_array_addr_with_size :: proc(array: ^MonoArray, size: c.int, idx: c.uintptr_t) -> cstring ---
	mono_array_length :: proc(array: ^MonoArray) -> c.uintptr_t ---
	mono_string_empty :: proc(domain: ^MonoDomain) -> ^MonoString ---
	mono_string_empty_wrapper :: proc() -> ^MonoString ---
	mono_string_new_utf16 :: proc(domain: ^MonoDomain, text: ^u16, len: i32) -> ^MonoString ---
	mono_string_new_size :: proc(domain: ^MonoDomain, len: i32) -> ^MonoString ---
	mono_ldstr :: proc(domain: ^MonoDomain, image: ^MonoImage, str_index: u32) -> ^MonoString ---
	mono_string_is_interned :: proc(str: ^MonoString) -> ^MonoString ---
	mono_string_intern :: proc(str: ^MonoString) -> ^MonoString ---
	mono_string_new :: proc(domain: ^MonoDomain, text: cstring) -> ^MonoString ---
	mono_string_new_wrapper :: proc(text: cstring) -> ^MonoString ---
	mono_string_new_len :: proc(domain: ^MonoDomain, text: cstring, length: c.uint) -> ^MonoString ---
	mono_string_new_utf32 :: proc(domain: ^MonoDomain, text: ^u32, len: i32) -> ^MonoString ---
	mono_string_to_utf8 :: proc(string_obj: ^MonoString) -> cstring ---
	mono_string_to_utf8_checked :: proc(string_obj: ^MonoString, error: ^MonoError) -> cstring ---
	mono_string_to_utf16 :: proc(string_obj: ^MonoString) -> ^u16 ---
	mono_string_to_utf32 :: proc(string_obj: ^MonoString) -> ^u32 ---
	mono_string_from_utf16 :: proc(data: ^u16) -> ^MonoString ---
	mono_string_from_utf32 :: proc(data: ^u32) -> ^MonoString ---
	mono_string_equal :: proc(s1: ^MonoString, s2: ^MonoString) -> mono_bool ---
	mono_string_hash :: proc(s: ^MonoString) -> c.uint ---
	mono_object_hash :: proc(obj: ^MonoObject) -> c.int ---
	mono_object_to_string :: proc(obj: ^MonoObject, exc: [^]^MonoObject) -> ^MonoString ---
	mono_value_box :: proc(domain: ^MonoDomain, klass: ^MonoClass, val: rawptr) -> ^MonoObject ---
	mono_value_copy :: proc(dest: rawptr, src: rawptr, klass: ^MonoClass) ---
	mono_value_copy_array :: proc(dest: ^MonoArray, dest_idx: c.int, src: rawptr, count: c.int) ---
	mono_object_get_vtable :: proc(obj: ^MonoObject) -> ^MonoVTable ---
	mono_object_get_domain :: proc(obj: ^MonoObject) -> ^MonoDomain ---
	mono_object_get_class :: proc(obj: ^MonoObject) -> ^MonoClass ---
	mono_object_unbox :: proc(obj: ^MonoObject) -> rawptr ---
	mono_object_clone :: proc(obj: ^MonoObject) -> ^MonoObject ---
	mono_object_isinst :: proc(obj: ^MonoObject, klass: ^MonoClass) -> ^MonoObject ---
	mono_object_isinst_mbyref :: proc(obj: ^MonoObject, klass: ^MonoClass) -> ^MonoObject ---
	mono_object_castclass_mbyref :: proc(obj: ^MonoObject, klass: ^MonoClass) -> ^MonoObject ---
	mono_monitor_try_enter :: proc(obj: ^MonoObject, ms: u32) -> mono_bool ---
	mono_monitor_enter :: proc(obj: ^MonoObject) -> mono_bool ---
	mono_monitor_enter_v4 :: proc(obj: ^MonoObject, lock_taken: cstring) ---
	mono_object_get_size :: proc(o: ^MonoObject) -> c.uint ---
	mono_monitor_exit :: proc(obj: ^MonoObject) ---
	mono_raise_exception :: proc(ex: ^MonoException) ---
	mono_runtime_set_pending_exception :: proc(exc: ^MonoException, overwrite: mono_bool) -> mono_bool ---
	mono_reraise_exception :: proc(ex: ^MonoException) ---
	mono_runtime_object_init :: proc(this_obj: ^MonoObject) ---
	mono_runtime_class_init :: proc(vtable: ^MonoVTable) ---
	mono_vtable_domain :: proc(vtable: ^MonoVTable) -> ^MonoDomain ---
	mono_vtable_class :: proc(vtable: ^MonoVTable) -> ^MonoClass ---
	mono_object_get_virtual_method :: proc(obj: ^MonoObject, method: ^MonoMethod) -> ^MonoMethod ---
	mono_runtime_invoke :: proc(method: ^MonoMethod, obj: rawptr, params: [^]rawptr, exc: [^]^MonoObject) -> ^MonoObject ---
	mono_get_delegate_invoke :: proc(klass: ^MonoClass) -> ^MonoMethod ---
	mono_get_delegate_begin_invoke :: proc(klass: ^MonoClass) -> ^MonoMethod ---
	mono_get_delegate_end_invoke :: proc(klass: ^MonoClass) -> ^MonoMethod ---
	mono_runtime_delegate_invoke :: proc(delegate: ^MonoObject, params: [^]rawptr, exc: [^]^MonoObject) -> ^MonoObject ---
	mono_runtime_invoke_array :: proc(method: ^MonoMethod, obj: rawptr, params: ^MonoArray, exc: [^]^MonoObject) -> ^MonoObject ---
	mono_method_get_unmanaged_thunk :: proc(method: ^MonoMethod) -> rawptr ---
	mono_runtime_get_main_args :: proc() -> ^MonoArray ---
	mono_runtime_exec_managed_code :: proc(domain: ^MonoDomain, main_func: proc "c" (_: rawptr), main_args: rawptr) ---
	mono_runtime_run_main :: proc(method: ^MonoMethod, argc: c.int, argv: [^]cstring, exc: [^]^MonoObject) -> c.int ---
	mono_runtime_exec_main :: proc(method: ^MonoMethod, args: ^MonoArray, exc: [^]^MonoObject) -> c.int ---
	mono_runtime_set_main_args :: proc(argc: c.int, argv: [^]cstring) -> c.int ---
	mono_load_remote_field :: proc(this_obj: ^MonoObject, klass: ^MonoClass, field: ^MonoClassField, res: [^]rawptr) -> rawptr ---
	mono_load_remote_field_new :: proc(this_obj: ^MonoObject, klass: ^MonoClass, field: ^MonoClassField) -> ^MonoObject ---
	mono_store_remote_field :: proc(this_obj: ^MonoObject, klass: ^MonoClass, field: ^MonoClassField, val: rawptr) ---
	mono_store_remote_field_new :: proc(this_obj: ^MonoObject, klass: ^MonoClass, field: ^MonoClassField, arg: ^MonoObject) ---
	mono_unhandled_exception :: proc(exc: ^MonoObject) ---
	mono_print_unhandled_exception :: proc(exc: ^MonoObject) ---
	mono_compile_method :: proc(method: ^MonoMethod) -> rawptr ---
	mono_field_set_value :: proc(obj: ^MonoObject, field: ^MonoClassField, value: rawptr) ---
	mono_field_static_set_value :: proc(vt: ^MonoVTable, field: ^MonoClassField, value: rawptr) ---
	mono_field_get_value :: proc(obj: ^MonoObject, field: ^MonoClassField, value: rawptr) ---
	mono_field_static_get_value :: proc(vt: ^MonoVTable, field: ^MonoClassField, value: rawptr) ---
	mono_field_get_value_object :: proc(domain: ^MonoDomain, field: ^MonoClassField, obj: ^MonoObject) -> ^MonoObject ---
	mono_property_set_value :: proc(prop: ^MonoProperty, obj: rawptr, params: [^]rawptr, exc: [^]^MonoObject) ---
	mono_property_get_value :: proc(prop: ^MonoProperty, obj: rawptr, params: [^]rawptr, exc: [^]^MonoObject) -> ^MonoObject ---
	mono_gchandle_new :: proc(obj: ^MonoObject, pinned: mono_bool) -> u32 ---
	mono_gchandle_new_weakref :: proc(obj: ^MonoObject, track_resurrection: mono_bool) -> u32 ---
	mono_gchandle_get_target :: proc(gchandle: u32) -> ^MonoObject ---
	mono_gchandle_free :: proc(gchandle: u32) ---
	mono_gc_reference_queue_new :: proc(callback: proc "c" (_: rawptr)) -> ^MonoReferenceQueue ---
	mono_gc_reference_queue_free :: proc(queue: ^MonoReferenceQueue) ---
	mono_gc_reference_queue_add :: proc(queue: ^MonoReferenceQueue, obj: ^MonoObject, user_data: rawptr) -> mono_bool ---
	mono_gc_wbarrier_set_field :: proc(obj: ^MonoObject, field_ptr: rawptr, value: ^MonoObject) ---
	mono_gc_wbarrier_set_arrayref :: proc(arr: ^MonoArray, slot_ptr: rawptr, value: ^MonoObject) ---
	mono_gc_wbarrier_arrayref_copy :: proc(dest_ptr: rawptr, src_ptr: rawptr, count: c.int) ---
	mono_gc_wbarrier_generic_store :: proc(ptr: rawptr, value: ^MonoObject) ---
	mono_gc_wbarrier_generic_store_atomic :: proc(ptr: rawptr, value: ^MonoObject) ---
	mono_gc_wbarrier_generic_nostore :: proc(ptr: rawptr) ---
	mono_gc_wbarrier_value_copy :: proc(dest: rawptr, src: rawptr, count: c.int, klass: ^MonoClass) ---
	mono_gc_wbarrier_object_copy :: proc(obj: ^MonoObject, src: ^MonoObject) ---
}

// threads.h
@(default_calling_convention = "c")
foreign lib {
	mono_thread_init :: proc(start_cb: MonoThreadStartCB, attach_cb: MonoThreadAttachCB) ---
	mono_thread_cleanup :: proc() ---
	mono_thread_manage :: proc() ---
	mono_thread_current :: proc() -> ^MonoThread ---
	mono_thread_set_main :: proc(thread: ^MonoThread) ---
	mono_thread_get_main :: proc() -> ^MonoThread ---
	mono_thread_stop :: proc(thread: ^MonoThread) ---
	mono_thread_new_init :: proc(tid: c.intptr_t, stack_start: rawptr, func: rawptr) ---
	mono_thread_create :: proc(domain: ^MonoDomain, func: rawptr, arg: rawptr) ---
	mono_thread_attach :: proc(domain: ^MonoDomain) -> ^MonoThread ---
	mono_thread_detach :: proc(thread: ^MonoThread) ---
	mono_thread_exit :: proc() ---
	mono_threads_attach_tools_thread :: proc() ---
	mono_thread_get_name_utf8 :: proc(thread: ^MonoThread) -> cstring ---
	mono_thread_get_managed_id :: proc(thread: ^MonoThread) -> i32 ---
	mono_thread_set_manage_callback :: proc(thread: ^MonoThread, func: MonoThreadManageCallback) ---
	mono_threads_set_default_stacksize :: proc(stacksize: u32) ---
	mono_threads_get_default_stacksize :: proc() -> u32 ---
	mono_threads_request_thread_dump :: proc() ---
	mono_thread_is_foreign :: proc(thread: ^MonoThread) -> mono_bool ---
	mono_thread_detach_if_exiting :: proc() -> mono_bool ---
}

// debug-helpers.h
@(default_calling_convention = "c")
foreign lib {
	mono_disasm_code_one :: proc(dh: ^MonoDisHelper, method: ^MonoMethod, ip: ^u8, endp: [^]^u8) -> cstring ---
	mono_disasm_code :: proc(dh: ^MonoDisHelper, method: ^MonoMethod, ip: ^u8, end: ^u8) -> cstring ---
	mono_type_full_name :: proc(type: ^MonoType) -> cstring ---
	mono_signature_get_desc :: proc(sig: ^MonoMethodSignature, include_namespace: mono_bool) -> cstring ---
	mono_context_get_desc :: proc(ctx: ^MonoGenericContext) -> cstring ---
	mono_method_desc_new :: proc(name: cstring, include_namespace: mono_bool) -> ^MonoMethodDesc ---
	mono_method_desc_from_method :: proc(method: ^MonoMethod) -> ^MonoMethodDesc ---
	mono_method_desc_free :: proc(desc: ^MonoMethodDesc) ---
	mono_method_desc_match :: proc(desc: ^MonoMethodDesc, method: ^MonoMethod) -> mono_bool ---
	mono_method_desc_is_full :: proc(desc: ^MonoMethodDesc) -> mono_bool ---
	mono_method_desc_full_match :: proc(desc: ^MonoMethodDesc, method: ^MonoMethod) -> mono_bool ---
	mono_method_desc_search_in_class :: proc(desc: ^MonoMethodDesc, klass: ^MonoClass) -> ^MonoMethod ---
	mono_method_desc_search_in_image :: proc(desc: ^MonoMethodDesc, image: ^MonoImage) -> ^MonoMethod ---
	mono_method_full_name :: proc(method: ^MonoMethod, signature: mono_bool) -> cstring ---
	mono_method_get_reflection_name :: proc(method: ^MonoMethod) -> cstring ---
	mono_field_full_name :: proc(field: ^MonoClassField) -> cstring ---
}

// mono-config.h
@(default_calling_convention = "c")
foreign lib {
	mono_config_get_os :: proc() -> cstring ---
	mono_config_get_cpu :: proc() -> cstring ---
	mono_config_get_wordsize :: proc() -> cstring ---
	mono_get_config_dir :: proc() -> cstring ---
	mono_set_config_dir :: proc(dir: cstring) ---
	mono_get_machine_config :: proc() -> cstring ---
	mono_config_cleanup :: proc() ---
	mono_config_parse :: proc(filename: cstring) ---
	mono_config_for_assembly :: proc(assembly: ^MonoImage) ---
	mono_config_parse_memory :: proc(buffer: cstring) ---
	mono_config_string_for_assembly_file :: proc(filename: cstring) -> cstring ---
	mono_config_set_server_mode :: proc(server_mode: mono_bool) ---
	mono_config_is_server_mode :: proc() -> mono_bool ---
}

// exception.h
@(default_calling_convention = "c")
foreign lib {
	mono_exception_from_name :: proc(image: ^MonoImage, name_space: cstring, name: cstring) -> ^MonoException ---
	mono_exception_from_token :: proc(image: ^MonoImage, token: u32) -> ^MonoException ---
	mono_exception_from_name_two_strings :: proc(image: ^MonoImage, name_space: cstring, name: cstring, a1: ^MonoString, a2: ^MonoString) -> ^MonoException ---
	mono_exception_from_name_msg :: proc(image: ^MonoImage, name_space: cstring, name: cstring, msg: cstring) -> ^MonoException ---
	mono_exception_from_token_two_strings :: proc(image: ^MonoImage, token: u32, a1: ^MonoString, a2: ^MonoString) -> ^MonoException ---
	mono_exception_from_name_domain :: proc(domain: ^MonoDomain, image: ^MonoImage, name_space: cstring, name: cstring) -> ^MonoException ---
	mono_get_exception_divide_by_zero :: proc() -> ^MonoException ---
	mono_get_exception_security :: proc() -> ^MonoException ---
	mono_get_exception_arithmetic :: proc() -> ^MonoException ---
	mono_get_exception_overflow :: proc() -> ^MonoException ---
	mono_get_exception_null_reference :: proc() -> ^MonoException ---
	mono_get_exception_execution_engine :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_thread_abort :: proc() -> ^MonoException ---
	mono_get_exception_thread_state :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_thread_interrupted :: proc() -> ^MonoException ---
	mono_get_exception_serialization :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_invalid_cast :: proc() -> ^MonoException ---
	mono_get_exception_invalid_operation :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_index_out_of_range :: proc() -> ^MonoException ---
	mono_get_exception_array_type_mismatch :: proc() -> ^MonoException ---
	mono_get_exception_type_load :: proc(class_name: ^MonoString, assembly_name: cstring) -> ^MonoException ---
	mono_get_exception_missing_method :: proc(class_name: cstring, member_name: cstring) -> ^MonoException ---
	mono_get_exception_missing_field :: proc(class_name: cstring, member_name: cstring) -> ^MonoException ---
	mono_get_exception_not_implemented :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_not_supported :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_argument_null :: proc(arg: cstring) -> ^MonoException ---
	mono_get_exception_argument :: proc(arg: cstring, msg: cstring) -> ^MonoException ---
	mono_get_exception_argument_out_of_range :: proc(arg: cstring) -> ^MonoException ---
	mono_get_exception_io :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_file_not_found :: proc(fname: ^MonoString) -> ^MonoException ---
	mono_get_exception_file_not_found2 :: proc(msg: cstring, fname: ^MonoString) -> ^MonoException ---
	mono_get_exception_type_initialization :: proc(type_name: cstring, inner: ^MonoException) -> ^MonoException ---
	mono_get_exception_synchronization_lock :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_cannot_unload_appdomain :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_appdomain_unloaded :: proc() -> ^MonoException ---
	mono_get_exception_bad_image_format :: proc(msg: cstring) -> ^MonoException ---
	mono_get_exception_bad_image_format2 :: proc(msg: cstring, fname: ^MonoString) -> ^MonoException ---
	mono_get_exception_stack_overflow :: proc() -> ^MonoException ---
	mono_get_exception_out_of_memory :: proc() -> ^MonoException ---
	mono_get_exception_field_access :: proc() -> ^MonoException ---
	mono_get_exception_method_access :: proc() -> ^MonoException ---
	mono_get_exception_reflection_type_load :: proc(types: ^MonoArray, exceptions: ^MonoArray) -> ^MonoException ---
	mono_get_exception_runtime_wrapped :: proc(wrapped_exception: ^MonoObject) -> ^MonoException ---
	mono_install_unhandled_exception_hook :: proc(func: MonoUnhandledExceptionFunc, user_data: rawptr) ---
	mono_invoke_unhandled_exception_hook :: proc(exc: ^MonoObject) ---
}

// loader.h
@(default_calling_convention = "c")
foreign lib {
	mono_get_method :: proc(image: ^MonoImage, token: u32, klass: ^MonoClass) -> ^MonoMethod ---
	mono_get_method_full :: proc(image: ^MonoImage, token: u32, klass: ^MonoClass, ctx: ^MonoGenericContext) -> ^MonoMethod ---
	mono_get_method_constrained :: proc(image: ^MonoImage, token: u32, constrained_class: ^MonoClass, ctx: ^MonoGenericContext, cil_method: [^]^MonoMethod) -> ^MonoMethod ---
	mono_free_method :: proc(method: ^MonoMethod) ---
	mono_method_get_signature_full :: proc(method: ^MonoMethod, image: ^MonoImage, token: u32, ctx: ^MonoGenericContext) -> ^MonoMethodSignature ---
	mono_method_get_signature :: proc(method: ^MonoMethod, image: ^MonoImage, token: u32) -> ^MonoMethodSignature ---
	mono_method_signature :: proc(method: ^MonoMethod) -> ^MonoMethodSignature ---
	mono_method_get_header :: proc(method: ^MonoMethod) -> ^MonoMethodHeader ---
	mono_method_get_name :: proc(method: ^MonoMethod) -> cstring ---
	mono_method_get_class :: proc(method: ^MonoMethod) -> ^MonoClass ---
	mono_method_get_token :: proc(method: ^MonoMethod) -> u32 ---
	mono_method_get_flags :: proc(method: ^MonoMethod, iflags: ^u32) -> u32 ---
	mono_method_get_index :: proc(method: ^MonoMethod) -> u32 ---
	mono_add_internal_call :: proc(name: cstring, method: rawptr) ---
	mono_dangerous_add_raw_internal_call :: proc(name: cstring, method: rawptr) ---
	mono_lookup_internal_call :: proc(method: ^MonoMethod) -> rawptr ---
	mono_lookup_icall_symbol :: proc(m: ^MonoMethod) -> cstring ---
	mono_dllmap_insert :: proc(assembly: ^MonoImage, dll: cstring, func: cstring, tdll: cstring, tfunc: cstring) ---
	mono_lookup_pinvoke_call :: proc(method: ^MonoMethod, exc_class: [^]cstring, exc_arg: [^]cstring) -> rawptr ---
	mono_method_get_param_names :: proc(method: ^MonoMethod, names: [^]cstring) ---
	mono_method_get_param_token :: proc(method: ^MonoMethod, idx: c.int) -> u32 ---
	mono_method_get_marshal_info :: proc(method: ^MonoMethod, mspecs: [^]^MonoMarshalSpec) ---
	mono_method_has_marshal_info :: proc(method: ^MonoMethod) -> mono_bool ---
	mono_method_get_last_managed :: proc() -> ^MonoMethod ---
	mono_stack_walk :: proc(func: MonoStackWalk, user_data: rawptr) ---
	mono_stack_walk_no_il :: proc(func: MonoStackWalk, user_data: rawptr) ---
	mono_stack_walk_async_safe :: proc(func: proc "c" (_: ^MonoMethod, _: ^MonoDomain, _: rawptr, _: c.int, _: rawptr) -> mono_bool, initial_sig_context: rawptr, user_data: rawptr) ---
	mono_method_get_header_checked :: proc(method: ^MonoMethod, error: ^MonoError) -> ^MonoMethodHeader ---
}

// metadata.h
@(default_calling_convention = "c")
foreign lib {
	mono_type_get_type :: proc(type: ^MonoType) -> c.int ---
	mono_type_is_struct :: proc(type: ^MonoType) -> mono_bool ---
	mono_type_is_void :: proc(type: ^MonoType) -> mono_bool ---
	mono_type_is_pointer :: proc(type: ^MonoType) -> mono_bool ---
	mono_type_is_reference :: proc(type: ^MonoType) -> mono_bool ---
	mono_type_is_generic_parameter :: proc(type: ^MonoType) -> mono_bool ---
}

// mono-publib.h
@(default_calling_convention = "c")
foreign lib {
	mono_free :: proc(ptr: rawptr) ---
}

// mono-error.h
@(default_calling_convention = "c")
foreign lib {
	mono_error_init :: proc(error: ^MonoError) ---
	mono_error_init_flags :: proc(error: ^MonoError, flags: c.ushort) ---
	mono_error_cleanup :: proc(error: ^MonoError) ---
	mono_error_ok :: proc(error: ^MonoError) -> mono_bool ---
	mono_error_get_error_code :: proc(error: ^MonoError) -> c.ushort ---
	mono_error_get_message :: proc(error: ^MonoError) -> cstring ---
}
