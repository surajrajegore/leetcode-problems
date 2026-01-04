from ast import List


class Solution:
    def repeatedNTimes(self, nums):
        set1 = set()
        for num in nums:
            print('num is {}'.format(num))
            if num in set1:
                return num
            print("num is added in set {}".format(num))
            print("Then set is {}".format(set1))

            set1.add(num)


if __name__ == '__main__':
    sol = Solution()
    sol.repeatedNTimes([1,2,3,4,5])