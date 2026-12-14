// IL code: ClosedHierarchy
.class private auto ansi '<Module>'
{
} // end of class <Module>

.class private auto ansi beforefieldinit Program
	extends [System.Runtime]System.Object
{
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)
	// Methods
	.method private hidebysig static 
		void '<Main>$' (
			string[] args
		) cil managed 
	{
		// Method begins at RVA 0x2050
		// Header size: 12
		// Code size: 123 (0x7b)
		.maxstack 3
		.entrypoint
		.locals init (
			[0] class Circle,
			[1] class Square,
			[2] valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler,
			[3] valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler
		)

		IL_0000: ldc.r8 2
		IL_0009: newobj instance void Circle::.ctor(float64)
		IL_000e: stloc.0
		IL_000f: ldc.r8 3
		IL_0018: newobj instance void Square::.ctor(float64)
		IL_001d: stloc.1
		IL_001e: ldloca.s 2
		IL_0020: ldc.i4.8
		IL_0021: ldc.i4.1
		IL_0022: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32, int32)
		IL_0027: ldloca.s 2
		IL_0029: ldstr "Circle: "
		IL_002e: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
		IL_0033: ldloca.s 2
		IL_0035: ldloc.0
		IL_0036: call float64 Program::'<<Main>$>g__Area|0_0'(class Shape)
		IL_003b: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<float64>(!!0)
		IL_0040: ldloca.s 2
		IL_0042: call instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
		IL_0047: call void [System.Console]System.Console::WriteLine(string)
		IL_004c: ldloca.s 3
		IL_004e: ldc.i4.8
		IL_004f: ldc.i4.1
		IL_0050: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32, int32)
		IL_0055: ldloca.s 3
		IL_0057: ldstr "Square: "
		IL_005c: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
		IL_0061: ldloca.s 3
		IL_0063: ldloc.1
		IL_0064: call float64 Program::'<<Main>$>g__Area|0_0'(class Shape)
		IL_0069: call instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<float64>(!!0)
		IL_006e: ldloca.s 3
		IL_0070: call instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
		IL_0075: call void [System.Console]System.Console::WriteLine(string)
		IL_007a: ret
	} // end of method Program::'<Main>$'

	.method public hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		// Method begins at RVA 0x20d7
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance void [System.Runtime]System.Object::.ctor()
		IL_0006: ret
	} // end of method Program::.ctor

	.method assembly hidebysig static 
		float64 '<<Main>$>g__Area|0_0' (
			class Shape shape
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 01 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x20e0
		// Header size: 12
		// Code size: 72 (0x48)
		.maxstack 2
		.locals init (
			[0] class Circle,
			[1] class Square,
			[2] float64
		)

		IL_0000: ldarg.0
		IL_0001: isinst Circle
		IL_0006: stloc.0
		IL_0007: ldloc.0
		IL_0008: brtrue.s IL_0016

		IL_000a: ldarg.0
		IL_000b: isinst Square
		IL_0010: stloc.1
		IL_0011: ldloc.1
		IL_0012: brtrue.s IL_0030

		IL_0014: br.s IL_0040

		IL_0016: ldc.r8 3.141592653589793
		IL_001f: ldloc.0
		IL_0020: callvirt instance float64 Circle::get_Radius()
		IL_0025: mul
		IL_0026: ldloc.0
		IL_0027: callvirt instance float64 Circle::get_Radius()
		IL_002c: mul
		IL_002d: stloc.2
		IL_002e: br.s IL_0046

		IL_0030: ldloc.1
		IL_0031: callvirt instance float64 Square::get_Side()
		IL_0036: ldloc.1
		IL_0037: callvirt instance float64 Square::get_Side()
		IL_003c: mul
		IL_003d: stloc.2
		IL_003e: br.s IL_0046

		IL_0040: ldarg.0
		IL_0041: call void '<PrivateImplementationDetails>'::ThrowSwitchExpressionException(object)

		IL_0046: ldloc.2
		IL_0047: ret
	} // end of method Program::'<<Main>$>g__Area|0_0'

} // end of class Program

.class public auto ansi abstract beforefieldinit Shape
	extends [System.Runtime]System.Object
	implements class [System.Runtime]System.IEquatable`1<class Shape>
{
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
		01 00 01 00 00
	)
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
		01 00 00 00 00
	)
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.IsClosedTypeAttribute::.ctor() = (
		01 00 01 00 54 1d 50 0c 44 65 72 69 76 65 64 54
		79 70 65 73 02 00 00 00 06 43 69 72 63 6c 65 06
		53 71 75 61 72 65
	)
	.interfaceimpl type class [System.Runtime]System.IEquatable`1<class Shape>
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
			01 00 00 00 00
		)

	// Methods
	.method family hidebysig specialname newslot virtual 
		instance class [System.Runtime]System.Type get_EqualityContract () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2134
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldtoken Shape
		IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000a: ret
	} // end of method Shape::get_EqualityContract

	.method public hidebysig virtual 
		instance string ToString () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2140
		// Header size: 12
		// Code size: 64 (0x40)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Text.StringBuilder
		)

		IL_0000: newobj instance void [System.Runtime]System.Text.StringBuilder::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldstr "Shape"
		IL_000c: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0011: pop
		IL_0012: ldloc.0
		IL_0013: ldstr " { "
		IL_0018: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_001d: pop
		IL_001e: ldarg.0
		IL_001f: ldloc.0
		IL_0020: callvirt instance bool Shape::PrintMembers(class [System.Runtime]System.Text.StringBuilder)
		IL_0025: brfalse.s IL_0030

		IL_0027: ldloc.0
		IL_0028: ldc.i4.s 32
		IL_002a: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
		IL_002f: pop

		IL_0030: ldloc.0
		IL_0031: ldc.i4.s 125
		IL_0033: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
		IL_0038: pop
		IL_0039: ldloc.0
		IL_003a: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_003f: ret
	} // end of method Shape::ToString

	.method family hidebysig newslot virtual 
		instance bool PrintMembers (
			class [System.Runtime]System.Text.StringBuilder builder
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x218c
		// Header size: 1
		// Code size: 2 (0x2)
		.maxstack 8

		IL_0000: ldc.i4.0
		IL_0001: ret
	} // end of method Shape::PrintMembers

	.method public hidebysig specialname static 
		bool op_Inequality (
			class Shape left,
			class Shape right
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x218f
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call bool Shape::op_Equality(class Shape, class Shape)
		IL_0007: ldc.i4.0
		IL_0008: ceq
		IL_000a: ret
	} // end of method Shape::op_Inequality

	.method public hidebysig specialname static 
		bool op_Equality (
			class Shape left,
			class Shape right
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x219b
		// Header size: 1
		// Code size: 19 (0x13)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: beq.s IL_0011

		IL_0004: ldarg.0
		IL_0005: brfalse.s IL_000f

		IL_0007: ldarg.0
		IL_0008: ldarg.1
		IL_0009: callvirt instance bool Shape::Equals(class Shape)
		IL_000e: ret

		IL_000f: ldc.i4.0
		IL_0010: ret

		IL_0011: ldc.i4.1
		IL_0012: ret
	} // end of method Shape::op_Equality

	.method public hidebysig virtual 
		instance int32 GetHashCode () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x21af
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<class [System.Runtime]System.Type>::get_Default()
		IL_0005: ldarg.0
		IL_0006: callvirt instance class [System.Runtime]System.Type Shape::get_EqualityContract()
		IL_000b: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<class [System.Runtime]System.Type>::GetHashCode(!0)
		IL_0010: ret
	} // end of method Shape::GetHashCode

	.method public hidebysig virtual 
		instance bool Equals (
			object obj
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x21c1
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: isinst Shape
		IL_0007: callvirt instance bool Shape::Equals(class Shape)
		IL_000c: ret
	} // end of method Shape::Equals

	.method public hidebysig newslot virtual 
		instance bool Equals (
			class Shape other
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x21cf
		// Header size: 1
		// Code size: 29 (0x1d)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: beq.s IL_001b

		IL_0004: ldarg.1
		IL_0005: brfalse.s IL_0019

		IL_0007: ldarg.0
		IL_0008: callvirt instance class [System.Runtime]System.Type Shape::get_EqualityContract()
		IL_000d: ldarg.1
		IL_000e: callvirt instance class [System.Runtime]System.Type Shape::get_EqualityContract()
		IL_0013: call bool [System.Runtime]System.Type::op_Equality(class [System.Runtime]System.Type, class [System.Runtime]System.Type)
		IL_0018: ret

		IL_0019: ldc.i4.0
		IL_001a: ret

		IL_001b: ldc.i4.1
		IL_001c: ret
	} // end of method Shape::Equals

	.method public hidebysig newslot abstract virtual 
		instance class Shape '<Clone>$' () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
	} // end of method Shape::'<Clone>$'

	.method family hidebysig specialname rtspecialname 
		instance void .ctor (
			class Shape original
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute::.ctor(string) = (
			01 00 0d 43 6c 6f 73 65 64 43 6c 61 73 73 65 73
			00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x21ed
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance void [System.Runtime]System.Object::.ctor()
		IL_0006: ret
	} // end of method Shape::.ctor

	.method family hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute::.ctor(string) = (
			01 00 0d 43 6c 6f 73 65 64 43 6c 61 73 73 65 73
			00 00
		)
		// Method begins at RVA 0x21f5
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance void [System.Runtime]System.Object::.ctor()
		IL_0006: ret
	} // end of method Shape::.ctor

	// Properties
	.property instance class [System.Runtime]System.Type EqualityContract()
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.get instance class [System.Runtime]System.Type Shape::get_EqualityContract()
	}

} // end of class Shape

.class public auto ansi beforefieldinit Circle
	extends Shape
	implements class [System.Runtime]System.IEquatable`1<class Circle>
{
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
		01 00 01 00 00
	)
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
		01 00 00 00 00
	)
	.interfaceimpl type class [System.Runtime]System.IEquatable`1<class Circle>
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
			01 00 00 00 00
		)

	// Fields
	.field private initonly float64 '<Radius>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)

	// Methods
	.method public hidebysig specialname rtspecialname 
		instance void .ctor (
			float64 Radius
		) cil managed 
	{
		// Method begins at RVA 0x21fd
		// Header size: 1
		// Code size: 14 (0xe)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: stfld float64 Circle::'<Radius>k__BackingField'
		IL_0007: ldarg.0
		IL_0008: call instance void Shape::.ctor()
		IL_000d: ret
	} // end of method Circle::.ctor

	.method family hidebysig specialname virtual 
		instance class [System.Runtime]System.Type get_EqualityContract () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x220c
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldtoken Circle
		IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000a: ret
	} // end of method Circle::get_EqualityContract

	.method public hidebysig specialname 
		instance float64 get_Radius () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2218
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld float64 Circle::'<Radius>k__BackingField'
		IL_0006: ret
	} // end of method Circle::get_Radius

	.method public hidebysig specialname 
		instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) set_Radius (
			float64 'value'
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2220
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: stfld float64 Circle::'<Radius>k__BackingField'
		IL_0007: ret
	} // end of method Circle::set_Radius

	.method public hidebysig virtual 
		instance string ToString () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x222c
		// Header size: 12
		// Code size: 64 (0x40)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Text.StringBuilder
		)

		IL_0000: newobj instance void [System.Runtime]System.Text.StringBuilder::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldstr "Circle"
		IL_000c: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0011: pop
		IL_0012: ldloc.0
		IL_0013: ldstr " { "
		IL_0018: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_001d: pop
		IL_001e: ldarg.0
		IL_001f: ldloc.0
		IL_0020: callvirt instance bool Shape::PrintMembers(class [System.Runtime]System.Text.StringBuilder)
		IL_0025: brfalse.s IL_0030

		IL_0027: ldloc.0
		IL_0028: ldc.i4.s 32
		IL_002a: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
		IL_002f: pop

		IL_0030: ldloc.0
		IL_0031: ldc.i4.s 125
		IL_0033: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
		IL_0038: pop
		IL_0039: ldloc.0
		IL_003a: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_003f: ret
	} // end of method Circle::ToString

	.method family hidebysig virtual 
		instance bool PrintMembers (
			class [System.Runtime]System.Text.StringBuilder builder
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2278
		// Header size: 12
		// Code size: 62 (0x3e)
		.maxstack 2
		.locals init (
			[0] float64
		)

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call instance bool Shape::PrintMembers(class [System.Runtime]System.Text.StringBuilder)
		IL_0007: brfalse.s IL_0015

		IL_0009: ldarg.1
		IL_000a: ldstr ", "
		IL_000f: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0014: pop

		IL_0015: ldarg.1
		IL_0016: ldstr "Radius = "
		IL_001b: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0020: pop
		IL_0021: ldarg.1
		IL_0022: ldarg.0
		IL_0023: call instance float64 Circle::get_Radius()
		IL_0028: stloc.0
		IL_0029: ldloca.s 0
		IL_002b: constrained. [System.Runtime]System.Double
		IL_0031: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_0036: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_003b: pop
		IL_003c: ldc.i4.1
		IL_003d: ret
	} // end of method Circle::PrintMembers

	.method public hidebysig specialname static 
		bool op_Inequality (
			class Circle left,
			class Circle right
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x22c2
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call bool Circle::op_Equality(class Circle, class Circle)
		IL_0007: ldc.i4.0
		IL_0008: ceq
		IL_000a: ret
	} // end of method Circle::op_Inequality

	.method public hidebysig specialname static 
		bool op_Equality (
			class Circle left,
			class Circle right
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x22ce
		// Header size: 1
		// Code size: 19 (0x13)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: beq.s IL_0011

		IL_0004: ldarg.0
		IL_0005: brfalse.s IL_000f

		IL_0007: ldarg.0
		IL_0008: ldarg.1
		IL_0009: callvirt instance bool Circle::Equals(class Circle)
		IL_000e: ret

		IL_000f: ldc.i4.0
		IL_0010: ret

		IL_0011: ldc.i4.1
		IL_0012: ret
	} // end of method Circle::op_Equality

	.method public hidebysig virtual 
		instance int32 GetHashCode () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x22e2
		// Header size: 1
		// Code size: 30 (0x1e)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance int32 Shape::GetHashCode()
		IL_0006: ldc.i4 -1521134295 // 0xa5555529
		IL_000b: mul
		IL_000c: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::get_Default()
		IL_0011: ldarg.0
		IL_0012: ldfld float64 Circle::'<Radius>k__BackingField'
		IL_0017: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::GetHashCode(!0)
		IL_001c: add
		IL_001d: ret
	} // end of method Circle::GetHashCode

	.method public hidebysig virtual 
		instance bool Equals (
			object obj
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2301
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: isinst Circle
		IL_0007: callvirt instance bool Circle::Equals(class Circle)
		IL_000c: ret
	} // end of method Circle::Equals

	.method public final hidebysig virtual 
		instance bool Equals (
			class Shape other
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x230f
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: callvirt instance bool [System.Runtime]System.Object::Equals(object)
		IL_0007: ret
	} // end of method Circle::Equals

	.method public hidebysig newslot virtual 
		instance bool Equals (
			class Circle other
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2318
		// Header size: 1
		// Code size: 40 (0x28)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: beq.s IL_0026

		IL_0004: ldarg.0
		IL_0005: ldarg.1
		IL_0006: call instance bool Shape::Equals(class Shape)
		IL_000b: brfalse.s IL_0024

		IL_000d: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::get_Default()
		IL_0012: ldarg.0
		IL_0013: ldfld float64 Circle::'<Radius>k__BackingField'
		IL_0018: ldarg.1
		IL_0019: ldfld float64 Circle::'<Radius>k__BackingField'
		IL_001e: callvirt instance bool class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::Equals(!0, !0)
		IL_0023: ret

		IL_0024: ldc.i4.0
		IL_0025: ret

		IL_0026: ldc.i4.1
		IL_0027: ret
	} // end of method Circle::Equals

	.method public hidebysig newslot virtual 
		instance class Circle '<Clone>$' () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.PreserveBaseOverridesAttribute::.ctor() = (
			01 00 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.override method instance class Shape Shape::'<Clone>$'()
		// Method begins at RVA 0x2341
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: newobj instance void Circle::.ctor(class Circle)
		IL_0006: ret
	} // end of method Circle::'<Clone>$'

	.method family hidebysig specialname rtspecialname 
		instance void .ctor (
			class Circle original
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2349
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call instance void Shape::.ctor(class Shape)
		IL_0007: ldarg.0
		IL_0008: ldarg.1
		IL_0009: ldfld float64 Circle::'<Radius>k__BackingField'
		IL_000e: stfld float64 Circle::'<Radius>k__BackingField'
		IL_0013: ret
	} // end of method Circle::.ctor

	.method public hidebysig 
		instance void Deconstruct (
			[out] float64& Radius
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x235e
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: ldarg.0
		IL_0002: call instance float64 Circle::get_Radius()
		IL_0007: stind.r8
		IL_0008: ret
	} // end of method Circle::Deconstruct

	// Properties
	.property instance class [System.Runtime]System.Type EqualityContract()
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.get instance class [System.Runtime]System.Type Circle::get_EqualityContract()
	}
	.property instance float64 Radius()
	{
		.get instance float64 Circle::get_Radius()
		.set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) Circle::set_Radius(float64)
	}

} // end of class Circle

.class public auto ansi beforefieldinit Square
	extends Shape
	implements class [System.Runtime]System.IEquatable`1<class Square>
{
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
		01 00 01 00 00
	)
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
		01 00 00 00 00
	)
	.interfaceimpl type class [System.Runtime]System.IEquatable`1<class Square>
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = (
			01 00 00 00 00
		)

	// Fields
	.field private initonly float64 '<Side>k__BackingField'
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)

	// Methods
	.method public hidebysig specialname rtspecialname 
		instance void .ctor (
			float64 Side
		) cil managed 
	{
		// Method begins at RVA 0x2368
		// Header size: 1
		// Code size: 14 (0xe)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: stfld float64 Square::'<Side>k__BackingField'
		IL_0007: ldarg.0
		IL_0008: call instance void Shape::.ctor()
		IL_000d: ret
	} // end of method Square::.ctor

	.method family hidebysig specialname virtual 
		instance class [System.Runtime]System.Type get_EqualityContract () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2377
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldtoken Square
		IL_0005: call class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
		IL_000a: ret
	} // end of method Square::get_EqualityContract

	.method public hidebysig specialname 
		instance float64 get_Side () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2383
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld float64 Square::'<Side>k__BackingField'
		IL_0006: ret
	} // end of method Square::get_Side

	.method public hidebysig specialname 
		instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) set_Side (
			float64 'value'
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x238b
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: stfld float64 Square::'<Side>k__BackingField'
		IL_0007: ret
	} // end of method Square::set_Side

	.method public hidebysig virtual 
		instance string ToString () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2394
		// Header size: 12
		// Code size: 64 (0x40)
		.maxstack 2
		.locals init (
			[0] class [System.Runtime]System.Text.StringBuilder
		)

		IL_0000: newobj instance void [System.Runtime]System.Text.StringBuilder::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldstr "Square"
		IL_000c: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0011: pop
		IL_0012: ldloc.0
		IL_0013: ldstr " { "
		IL_0018: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_001d: pop
		IL_001e: ldarg.0
		IL_001f: ldloc.0
		IL_0020: callvirt instance bool Shape::PrintMembers(class [System.Runtime]System.Text.StringBuilder)
		IL_0025: brfalse.s IL_0030

		IL_0027: ldloc.0
		IL_0028: ldc.i4.s 32
		IL_002a: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
		IL_002f: pop

		IL_0030: ldloc.0
		IL_0031: ldc.i4.s 125
		IL_0033: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
		IL_0038: pop
		IL_0039: ldloc.0
		IL_003a: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_003f: ret
	} // end of method Square::ToString

	.method family hidebysig virtual 
		instance bool PrintMembers (
			class [System.Runtime]System.Text.StringBuilder builder
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x23e0
		// Header size: 12
		// Code size: 62 (0x3e)
		.maxstack 2
		.locals init (
			[0] float64
		)

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call instance bool Shape::PrintMembers(class [System.Runtime]System.Text.StringBuilder)
		IL_0007: brfalse.s IL_0015

		IL_0009: ldarg.1
		IL_000a: ldstr ", "
		IL_000f: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0014: pop

		IL_0015: ldarg.1
		IL_0016: ldstr "Side = "
		IL_001b: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_0020: pop
		IL_0021: ldarg.1
		IL_0022: ldarg.0
		IL_0023: call instance float64 Square::get_Side()
		IL_0028: stloc.0
		IL_0029: ldloca.s 0
		IL_002b: constrained. [System.Runtime]System.Double
		IL_0031: callvirt instance string [System.Runtime]System.Object::ToString()
		IL_0036: callvirt instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
		IL_003b: pop
		IL_003c: ldc.i4.1
		IL_003d: ret
	} // end of method Square::PrintMembers

	.method public hidebysig specialname static 
		bool op_Inequality (
			class Square left,
			class Square right
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x242a
		// Header size: 1
		// Code size: 11 (0xb)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call bool Square::op_Equality(class Square, class Square)
		IL_0007: ldc.i4.0
		IL_0008: ceq
		IL_000a: ret
	} // end of method Square::op_Inequality

	.method public hidebysig specialname static 
		bool op_Equality (
			class Square left,
			class Square right
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2436
		// Header size: 1
		// Code size: 19 (0x13)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: beq.s IL_0011

		IL_0004: ldarg.0
		IL_0005: brfalse.s IL_000f

		IL_0007: ldarg.0
		IL_0008: ldarg.1
		IL_0009: callvirt instance bool Square::Equals(class Square)
		IL_000e: ret

		IL_000f: ldc.i4.0
		IL_0010: ret

		IL_0011: ldc.i4.1
		IL_0012: ret
	} // end of method Square::op_Equality

	.method public hidebysig virtual 
		instance int32 GetHashCode () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x244a
		// Header size: 1
		// Code size: 30 (0x1e)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance int32 Shape::GetHashCode()
		IL_0006: ldc.i4 -1521134295 // 0xa5555529
		IL_000b: mul
		IL_000c: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::get_Default()
		IL_0011: ldarg.0
		IL_0012: ldfld float64 Square::'<Side>k__BackingField'
		IL_0017: callvirt instance int32 class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::GetHashCode(!0)
		IL_001c: add
		IL_001d: ret
	} // end of method Square::GetHashCode

	.method public hidebysig virtual 
		instance bool Equals (
			object obj
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2469
		// Header size: 1
		// Code size: 13 (0xd)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: isinst Square
		IL_0007: callvirt instance bool Square::Equals(class Square)
		IL_000c: ret
	} // end of method Square::Equals

	.method public final hidebysig virtual 
		instance bool Equals (
			class Shape other
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2477
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: callvirt instance bool [System.Runtime]System.Object::Equals(object)
		IL_0007: ret
	} // end of method Square::Equals

	.method public hidebysig newslot virtual 
		instance bool Equals (
			class Square other
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
			01 00 02 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x2480
		// Header size: 1
		// Code size: 40 (0x28)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: beq.s IL_0026

		IL_0004: ldarg.0
		IL_0005: ldarg.1
		IL_0006: call instance bool Shape::Equals(class Shape)
		IL_000b: brfalse.s IL_0024

		IL_000d: call class [System.Collections]System.Collections.Generic.EqualityComparer`1<!0> class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::get_Default()
		IL_0012: ldarg.0
		IL_0013: ldfld float64 Square::'<Side>k__BackingField'
		IL_0018: ldarg.1
		IL_0019: ldfld float64 Square::'<Side>k__BackingField'
		IL_001e: callvirt instance bool class [System.Collections]System.Collections.Generic.EqualityComparer`1<float64>::Equals(!0, !0)
		IL_0023: ret

		IL_0024: ldc.i4.0
		IL_0025: ret

		IL_0026: ldc.i4.1
		IL_0027: ret
	} // end of method Square::Equals

	.method public hidebysig newslot virtual 
		instance class Square '<Clone>$' () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.PreserveBaseOverridesAttribute::.ctor() = (
			01 00 00 00
		)
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.override method instance class Shape Shape::'<Clone>$'()
		// Method begins at RVA 0x24a9
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: newobj instance void Square::.ctor(class Square)
		IL_0006: ret
	} // end of method Square::'<Clone>$'

	.method family hidebysig specialname rtspecialname 
		instance void .ctor (
			class Square original
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x24b1
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: call instance void Shape::.ctor(class Shape)
		IL_0007: ldarg.0
		IL_0008: ldarg.1
		IL_0009: ldfld float64 Square::'<Side>k__BackingField'
		IL_000e: stfld float64 Square::'<Side>k__BackingField'
		IL_0013: ret
	} // end of method Square::.ctor

	.method public hidebysig 
		instance void Deconstruct (
			[out] float64& Side
		) cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x24c6
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: ldarg.0
		IL_0002: call instance float64 Square::get_Side()
		IL_0007: stind.r8
		IL_0008: ret
	} // end of method Square::Deconstruct

	// Properties
	.property instance class [System.Runtime]System.Type EqualityContract()
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		.get instance class [System.Runtime]System.Type Square::get_EqualityContract()
	}
	.property instance float64 Side()
	{
		.get instance float64 Square::get_Side()
		.set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) Square::set_Side(float64)
	}

} // end of class Square

.class private auto ansi sealed '<PrivateImplementationDetails>'
	extends [System.Runtime]System.Object
{
	.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
		01 00 00 00
	)
	// Methods
	.method assembly hidebysig static 
		void ThrowSwitchExpressionException (
			object unmatchedValue
		) cil managed 
	{
		// Method begins at RVA 0x24d0
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: newobj instance void [System.Runtime]System.Runtime.CompilerServices.SwitchExpressionException::.ctor(object)
		IL_0006: throw
	} // end of method '<PrivateImplementationDetails>'::ThrowSwitchExpressionException

} // end of class <PrivateImplementationDetails>

