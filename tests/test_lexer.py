"""Lexer tests"""
import pytest
from aetheris.core.lexer import Lexer

def test_tokenize():
    lexer = Lexer("function main():")
    tokens = lexer.tokenize()
    assert len(tokens) > 0
