class Solution:
    def sumFourDivisors(self, nums):
        count = 0
        sum_of_divisors = 0
        for num in nums:
            for divisor in range(1,num + 1):
                if num % divisor == 0:
                    count = count + 1
                    sum_of_divisors = sum_of_divisors + divisor
                    if count == 4:
                        return sum_of_divisors
                    else:
                        pass
            count = 0
            sum_of_divisors = 0




if __name__ == '__main__':
    s1 = Solution()
    sum = s1.sumFourDivisors([11,13,21])
    print(sum)