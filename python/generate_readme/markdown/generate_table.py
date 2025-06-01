#!/usr/bin/env python3

def generate_table(colors):
    def hex_to_rgb(hex):
        r = int(hex[1:3], 16)
        g = int(hex[3:5], 16)
        b = int(hex[5:], 16)

        return f"rgb({r},{g},{b})"

    class Row:
        def __init__(self, color):
            self.name = color
            self.hex = colors[color]
            self.rgb = hex_to_rgb(self.hex)


    table_plan = [
        Row(color)
        for color in colors.keys()
    ]

    widths = { 
        title: 
        max(
            max(
                map(
                    lambda row: len(getattr(row, title)),
                    table_plan,
                ),
            ) + 2,
            5,
            len(title)
        )

        for title in vars(table_plan[0]).keys()
    }


    titles = [
        title + (" " * (width - len(title)))
        for title, width in widths.items()
    ]
    header = f"| {" | ".join(titles)} |"

    spacing = [
        "-" * (width - 2) 
        for width in widths.values()
    ] 
    spacer = f"| :{": | :".join(spacing)}: |"
    

    lines = []
    for row in table_plan:
        items = [
            f"`{value}`"
            + (" " * (
                widths[title]
                - (len(value) + 2)
            ))
            
            for title, value in vars(row).items()
        ]

        lines.append(f"| {" | ".join(items)} |")

    return "\n".join([header, spacer] + lines)
        
