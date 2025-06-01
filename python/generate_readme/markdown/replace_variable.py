#!/usr/bin/env python3

import re

def replace_variable(text, replacement):
    return re.sub(
        f"{{{{{replacement.variable}}}}}",
        replacement.text,
        text
    )

class Replacement:
    def __init__(self, variable, text):
        self.variable = variable
        self.text = text
