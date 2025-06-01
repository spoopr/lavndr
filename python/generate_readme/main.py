#!/usr/bin/env python3

import json
import functools

import markdown

def main():
    template = open("./template.md", "r+").read()
    colors = json.loads(
        open("./colors.json", "r+").read()
    )

    result = functools.reduce(
        markdown.replace_variable,
        (
            markdown.Replacement("colors", markdown.generate_table(colors)),
        ),
        template
    )


    readme = open("./README.md", "w")
    readme.write(result)
    

if __name__ == "__main__":
    main()
