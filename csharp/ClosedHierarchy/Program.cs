Circle circle = new(2);
Square square = new(3);

Console.WriteLine($"Circle: {Area(circle)}");
Console.WriteLine($"Square: {Area(square)}");

static double Area(Shape shape) => shape switch
{
    Circle c => Math.PI * c.Radius * c.Radius,
    Square s => s.Side * s.Side,
};

public closed record Shape;
public record Circle(double Radius) : Shape;
public record Square(double Side) : Shape;
