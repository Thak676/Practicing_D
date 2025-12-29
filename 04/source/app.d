import std.typecons : Nullable, nullable;

Nullable!(size_t[2]) twoSum(const int[] nums, int target)
{
    foreach (i, num; nums)
    {
        immutable complement = target - num;
        foreach (j, other; nums[i + 1 .. $])
        {
            if (other == complement)
                return nullable(cast(size_t[2])[i, i + 1 + j]);
        }
    }
    return Nullable!(size_t[2]).init;
}

size_t[2] myTwoSum(const int[] nums, int target)
{
	foreach (i, num; nums)
	{
		foreach (j, second_num; nums[i + 1 .. $])
		{
			if (num + second_num == target)
				return [i, i + 1 + j];
		}
	}
	return [size_t.max, size_t.max];  // not found
}

void main() {}

unittest
{
    immutable input = [1, 2, 3];
    immutable result = twoSum(input, 5);
    assert(!result.isNull);
    assert(result.get == [1, 2]);
}

unittest
{
    // Test no solution case
    immutable input = [1, 2, 3];
    immutable result = twoSum(input, 100);
    assert(result.isNull);
}

unittest
{
    // Test myTwoSum - found case
    immutable input = [1, 2, 3];
    immutable result = myTwoSum(input, 5);
    assert(result == [1, 2]);
}

unittest
{
    // Test myTwoSum - not found case
    immutable input = [1, 2, 3];
    immutable result = myTwoSum(input, 100);
    assert(result == [size_t.max, size_t.max]);
}


