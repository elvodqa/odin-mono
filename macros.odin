package mono

import "core:c"

// object.h

array_addr :: proc(array: ^MonoArray, $T: typeid, index: int) -> ^T {
	return (^T)(mono_array_addr_with_size(array, c.int(size_of(T)), c.uintptr_t(index)))
}

array_get :: proc(array: ^MonoArray, $T: typeid, index: int) -> T {
	return array_addr(array, T, index)^
}

array_set :: proc(array: ^MonoArray, $T: typeid, index: int, value: T) {
	array_addr(array, T, index)^ = value
}

array_setref :: proc(array: ^MonoArray, index: int, value: ^MonoObject) {
	slot := rawptr(mono_array_addr_with_size(array, c.int(size_of(rawptr)), c.uintptr_t(index)))
	mono_gc_wbarrier_set_arrayref(array, slot, value)
}

array_memcpy_refs :: proc(dest: ^MonoArray, dest_idx: int, src: ^MonoArray, src_idx: int, count: int) {
	d := rawptr(mono_array_addr_with_size(dest, c.int(size_of(rawptr)), c.uintptr_t(dest_idx)))
	s := rawptr(mono_array_addr_with_size(src, c.int(size_of(rawptr)), c.uintptr_t(src_idx)))
	mono_gc_wbarrier_arrayref_copy(d, s, c.int(count))
}

object_setref :: proc(field: rawptr, value: ^MonoObject) {
	mono_gc_wbarrier_generic_store(field, value)
}

struct_setref :: proc(field: rawptr, value: ^MonoObject) {
	mono_gc_wbarrier_generic_store(field, value)
}

// metadata.h

TYPE_ATTRIBUTE_INTERFACE :: 0x20
TYPE_ATTRIBUTE_IMPORT :: 0x1000
TYPE_PTR :: 0x0f

type_is_struct :: proc(type: ^MonoType) -> bool {
	return mono_type_is_struct(type) != 0
}

type_is_void :: proc(type: ^MonoType) -> bool {
	return mono_type_is_void(type) != 0
}

type_is_pointer :: proc(type: ^MonoType) -> bool {
	return mono_type_is_pointer(type) != 0
}

type_is_reference :: proc(type: ^MonoType) -> bool {
	return mono_type_is_reference(type) != 0
}

type_is_primitive :: proc(type: ^MonoType) -> bool {
	return mono_type_get_type(type) < TYPE_PTR
}

class_is_interface :: proc(klass: ^MonoClass) -> bool {
	return mono_class_get_flags(klass) & TYPE_ATTRIBUTE_INTERFACE != 0 ||
		mono_type_is_generic_parameter(mono_class_get_type(klass)) != 0
}

class_is_import :: proc(klass: ^MonoClass) -> bool {
	return mono_class_get_flags(klass) & TYPE_ATTRIBUTE_IMPORT != 0
}
