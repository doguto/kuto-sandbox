using System;
using System.Diagnostics;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.Versioning;

[assembly: CompilationRelaxations(8)]
[assembly: RuntimeCompatibility(WrapNonExceptionThrows = true)]
[assembly: Debuggable(DebuggableAttribute.DebuggingModes.IgnoreSymbolStoreSequencePoints)]
[assembly: TargetFramework(".NETCoreApp,Version=v11.0", FrameworkDisplayName = ".NET 11.0")]
[assembly: AssemblyCompany("ClosedHierarchy")]
[assembly: AssemblyConfiguration("Release")]
[assembly: AssemblyFileVersion("1.0.0.0")]
[assembly: AssemblyInformationalVersion("1.0.0")]
[assembly: AssemblyProduct("ClosedHierarchy")]
[assembly: AssemblyTitle("ClosedHierarchy")]
[assembly: AssemblyVersion("1.0.0.0")]
[module: RefSafetyRules(11)]
[CompilerGenerated]
internal class Program
{
	private static void Main(string[] args)
	{
		Circle shape = new Circle(2.0);
		Square shape2 = new Square(3.0);
		Console.WriteLine($"Circle: {Area(shape)}");
		Console.WriteLine($"Square: {Area(shape2)}");
		static double Area(Shape shape3)
		{
			if (shape3 is Circle circle)
			{
				return Math.PI * circle.Radius * circle.Radius;
			}
			if (shape3 is Square square)
			{
				return square.Side * square.Side;
			}
			<PrivateImplementationDetails>.ThrowSwitchExpressionException(shape3);
			double result = default;
			return result;
		}
	}
}
[IsClosedType(DerivedTypes = new Type[]
{
	typeof(Circle),
	typeof(Square)
})]
public abstract record Shape
{
	[CompilerFeatureRequired("ClosedClasses")]
	[CompilerGenerated]
	protected Shape(Shape original)
	{
	}
}
public record Circle(double Radius) : Shape;
public record Square(double Side) : Shape;
