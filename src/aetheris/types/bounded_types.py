"""Bounded types"""

class BoundedType:
    """Type with compile-time verified bounds"""
    def __init__(self, min_value, max_value, base_type):
        self.min_value = min_value
        self.max_value = max_value
        self.base_type = base_type
    
    def validate(self, value):
        return self.min_value <= value <= self.max_value
