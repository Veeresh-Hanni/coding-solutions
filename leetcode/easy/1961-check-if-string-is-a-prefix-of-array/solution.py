class Solution:
    def isPrefixString(self, s: str, words: list[str]) -> bool:
        conc = "".join(words)
        
        is_prefix = False
        if s in conc and conc.startswith(s):
            for idx in range(len(words)):
                if s[idx] != conc[idx]:
                    is_prefix = False
                    break
                else:
                    is_prefix = True
        return is_prefix
        