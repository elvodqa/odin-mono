package mono

import "core:c"
import "core:strings"

string_to_string :: proc(str: ^MonoString) -> string {
	c_str := mono_string_to_utf8(str)
	if c_str == nil {
		return ""
	}
	out := strings.clone(string(c_str))
	mono_free(rawptr(c_str))
	return out
}

string_from_string :: proc(domain: ^MonoDomain, s: string) -> ^MonoString {
	if s == "" {
		return mono_string_empty(domain)
	}
	return mono_string_new_len(domain, cstring(raw_data(s)), c.uint(len(s)))
}

string_view :: proc(str: ^MonoString) -> string {
	c_str := mono_string_to_utf8(str)
	if c_str == nil {
		return ""
	}
	defer mono_free(rawptr(c_str))
	return string(c_str)
}
