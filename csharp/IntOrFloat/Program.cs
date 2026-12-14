IntOrFloat[] values = [42, 3.14f, -7, 0.5f];

foreach (var v in values)
{
    Console.WriteLine($"{Describe(v)} -> x2 = {Describe(v.Double())}");
}

static string Describe(IntOrFloat value) => value switch
{
    int i => $"int({i})",
    float f => $"float({f})",
    null => "empty",
};

public union IntOrFloat(int, float)
{
    public IntOrFloat Double() => this switch
    {
        int i => i * 2,
        float f => f * 2,
        null => this,
    };
}
