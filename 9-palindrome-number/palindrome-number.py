class Solution(object):
    def isPalindrome(self, x):
        """
        :type x: int
        :rtype: bool
        """
        i=0
        num = x
        rem=0
        if x > 0:
            while x>0:
                k = x % 10
                rem = rem*10 + k
                x = x // 10

        return num == rem
        