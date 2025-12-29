
import core.stdc.stdlib;

int* two_sum(int* nums, int nums_size, int target)
{
	int i, j = 0;
	int* ret = cast(int*)malloc(2);
	while (i < nums_size)
	{
		int complement = target - nums[i];
		j = i + 1;
		while (j < nums_size)
		{
			if (nums[j] == complement)
			{
				ret[0] = i;
				ret[1] = j;
				return ret;
			}
			j++;
		}
		i++;
	}
	return ret;
}

void main(){}

unittest
{
	int* input = cast(int*)malloc(3);
	input[0] = 1;
	input[1] = 2;
	input[2] = 3;
	int* ret = cast(int*)malloc(2);
	ret = two_sum(input, 3, 5);
	assert(ret[0] == 1);
	assert(ret[1] == 2);
}


