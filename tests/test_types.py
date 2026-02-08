"""Type tests"""
import pytest
from aetheris.types.bounded_types import BoundedType

def test_bounded_type():
    percentage = BoundedType(0, 100, int)
    assert percentage.validate(50) == True
    assert percentage.validate(150) == False
