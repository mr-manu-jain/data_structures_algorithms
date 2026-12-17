class Solution:
    def longestPalindrome(self, s: str) -> str:
        res = ""
        resLen = 0
        N = len(s)

        for i in range(N):
            #odd length palindromes
            l,r = i,i
            while l >= 0 and r<N and s[l]==s[r]:
                if (r-l+1) > resLen:
                    res = s[l:r+1]
                    resLen = r-l+1
                l-=1
                r+=1
            
            #even length
            l,r = i, i+1
            while l >=0 and r<N and s[l]==s[r]:
                if (r-l+1) > resLen:
                    res = s[l:r+1]
                    resLen = r-l+1
                l-=1
                r+=1
        return res