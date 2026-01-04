class Solution:
    def plusOne(self, digits):
        for i in range(len(digits) - 1, -1, -1):
            if digits[i] < 9:
                print('value before increament i is {} and value is {}'.format(i, digits[i]))
                digits[i] += 1
                print('value after increament i is {} and value is {}'.format(i, digits[i]))
            return [1] + digits






if __name__ =='__main__':
    s1 = Solution()
    digits = [1,2,3]
    print(len(digits))
    print(s1.plusOne(digits))