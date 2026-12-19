# Check If String Is a Prefix of Array

![Difficulty](https://img.shields.io/badge/Difficulty-Easy-green)

## Problem

Given a string `s` and an array of strings `words`, determine whether `s` is a **prefix string** of `words`.

A string `s` is a **prefix string** of `words` if `s` can be made by concatenating the first `k` strings in `words` for some **positive** `k` no larger than `words.length`.

Return `true` *if* `s` *is a **prefix string** of* `words` *, or* `false` *otherwise*.

 

Original
Python3
 **Example 1:** 

```
Input: s = "iloveleetcode", words = ["i","love","leetcode","apples"]
Output: true
Explanation:
s can be made by concatenating "i", "love", and "leetcode" together.

```

 **Example 2:** 

```
Input: s = "iloveleetcode", words = ["apples","i","love","leetcode"]
Output: false
Explanation:
It is impossible to make s using a prefix of arr.
```

 

 **Constraints:** 

- `1 <= words.length <= 100`
- `1 <= words[i].length <= 20`
- `1 <= s.length <= 1000`
- `words[i]` and `s` consist of only lowercase English letters.

## Solution

**Language:** Python  
**Runtime:** 0 ms  
**Memory:** 19.2 MB  
**Submitted:** 2026-12-19T08:44:05.133Z  

```py
class Solution:
    def isPrefixString(self, s: str, words: list[str]) -> bool:
        n = len(words)
        conc = "".join(words)
        
        if len(s) < n:
            return False
            
        is_prefix = False
        if s in conc and conc.startswith(s):
            for idx in range(len(words)):
                if s[idx] != conc[idx]:
                    is_prefix = False
                    break
                else:
                    is_prefix = True
        return is_prefix
        
```

---

[View on LeetCode](https://leetcode.com/problems/check-if-string-is-a-prefix-of-array/)