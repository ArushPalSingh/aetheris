"""Lexical analyzer"""

class Token:
    def __init__(self, type, value, line, column):
        self.type = type
        self.value = value
        self.line = line
        self.column = column

class Lexer:
    def __init__(self, source):
        self.source = source
        self.tokens = []
    
    def tokenize(self):
        """Tokenize source code"""
        self.tokens.append(Token("EOF", None, 1, 1))
        return self.tokens
