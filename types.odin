package mono

import "core:c"

mono_bool :: distinct i32
MonoBoolean :: distinct u8

MonoObject :: struct {}
MonoString :: struct {}
MonoArray :: struct {}
MonoDomain :: struct {}
MonoAppDomain :: struct {}
MonoAppContext :: struct {}
MonoAssembly :: struct {}
MonoAssemblyName :: struct {}
MonoImage :: struct {}
MonoClass :: struct {}
MonoVTable :: struct {}
MonoMethod :: struct {}
MonoMethodDesc :: struct {}
MonoMethodSignature :: struct {}
MonoMethodHeader :: struct {}
MonoClassField :: struct {}
MonoProperty :: struct {}
MonoEvent :: struct {}
MonoType :: struct {}
MonoGenericContext :: struct {}
MonoGenericParam :: struct {}
MonoThread :: struct {}
MonoException :: struct {}
MonoJitInfo :: struct {}
MonoMarshalSpec :: struct {}
MonoReferenceQueue :: struct {}
MonoDisHelper :: struct {}
MonoReflectionAssembly :: struct {}
MonoBundledAssembly :: struct {}

MonoError :: struct {
	init:     u32,
	_flags:   u32, // error_code:u16 + private_flags:u16
	hidden_1: [12]rawptr,
}

MonoImageOpenStatus :: enum i32 {
	OK                  = 0,
	ERROR_ERRNO         = 1,
	MISSING_ASSEMBLYREF = 2,
	IMAGE_INVALID       = 3,
}

MonoAotMode :: enum i32 {
	NONE             = 0,
	NORMAL           = 1,
	HYBRID           = 2,
	FULL             = 3,
	LLVMONLY         = 4,
	INTERP           = 5,
	INTERP_LLVMONLY  = 6,
	LLVMONLY_INTERP  = 7,
	LAST             = 1000,
}

MonoBreakPolicy :: enum i32 {
	ALWAYS = 0,
	NEVER  = 1,
	ON_DBG = 2,
}

MonoTypeNameFormat :: enum i32 {
	IL                 = 0,
	REFLECTION         = 1,
	FULL_NAME          = 2,
	ASSEMBLY_QUALIFIED = 3,
}

MonoThreadStartCB :: #type proc "c" (tid: c.intptr_t, stack_start: rawptr, func: rawptr)
MonoThreadAttachCB :: #type proc "c" (tid: c.intptr_t, stack_start: rawptr)

MonoThreadManageCallback :: #type proc "c" (thread: ^MonoThread) -> mono_bool

MonoStackWalk :: #type proc "c" (method: ^MonoMethod, native_offset: i32, il_offset: i32, managed: mono_bool, data: rawptr) -> mono_bool

MonoUnhandledExceptionFunc :: #type proc "c" (exc: ^MonoObject, user_data: rawptr)

MonoBreakPolicyFunc :: #type proc "c" (method: ^MonoMethod) -> MonoBreakPolicy

MonoAssemblyLoadFunc :: #type proc "c" (assembly: ^MonoAssembly, user_data: rawptr)
MonoAssemblySearchFunc :: #type proc "c" (aname: ^MonoAssemblyName, user_data: rawptr) -> ^MonoAssembly
MonoAssemblyPreLoadFunc :: #type proc "c" (aname: ^MonoAssemblyName, assemblies_path: [^]cstring, user_data: rawptr) -> ^MonoAssembly

GFunc :: #type proc "c" (data: rawptr, user_data: rawptr)
MonoDomainFunc :: #type proc "c" (domain: ^MonoDomain, user_data: rawptr)
