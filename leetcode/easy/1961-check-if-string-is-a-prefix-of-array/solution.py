class Solution:
    def isPrefixString(self, s: str, words: list[str]) -> bool:
        conc = ""

        for word in words:
            conc += word

            if conc == s:
                return True

            if len(conc) > len(s):
                return False

        return False