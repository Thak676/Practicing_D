
import core.stdc.stdlib;

int* two_sum(int* nums, int sizenums, int target)
{
	
	int* ret = cast(int *) malloc(2);
	int i = 0;
	while (i < sizenums)
	{
		int complement = target - nums[i];
		int j = i + 1;
		while (j < sizenums)
		{
			if (nums[i] + nums[j] == target)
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

void main() {
	// import std.stdio;
	// int* arr = cast(int *) malloc(3);
	// arr[0] = 1;
	// arr[1] = 2;
	// arr[2] = 3;
	// int target = 5;
	// int* ret = cast(int *) malloc(2);
	// ret = two_sum(arr, 3, target);	
	// int i = 0;
	// while(i < 2)
	// {
	// 	printf("%d", ret[i]);
	// 	i++;
	// }
}

unittest
{
	// Test basic case: [1, 2, 3] with target 5 -> indices 1, 2
	int* arr1 = cast(int*) malloc(3 * int.sizeof);
	arr1[0] = 1; arr1[1] = 2; arr1[2] = 3;
	int* res1 = two_sum(arr1, 3, 5);
	assert(res1[0] == 1 && res1[1] == 2);
	
	// Test first two elements: [2, 7, 11] with target 9 -> indices 0, 1
	int* arr2 = cast(int*) malloc(3 * int.sizeof);
	arr2[0] = 2; arr2[1] = 7; arr2[2] = 11;
	int* res2 = two_sum(arr2, 3, 9);
	assert(res2[0] == 0 && res2[1] == 1);
	
	// Test last two elements: [1, 5, 3, 4] with target 7 -> indices 2, 3
	int* arr3 = cast(int*) malloc(4 * int.sizeof);
	arr3[0] = 1; arr3[1] = 5; arr3[2] = 3; arr3[3] = 4;
	int* res3 = two_sum(arr3, 4, 7);
	assert(res3[0] == 2 && res3[1] == 3);
}
