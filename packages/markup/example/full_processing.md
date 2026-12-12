# Full Processing

## Table of Contents
<!-- markup:toc /-->
<!-- markup:output -->
- [Mermaid](#mermaid)
  - [Code with Comment](#code-with-comment)
  - [DrawIO](#drawio)
  - [Fences](#fences)
  - [Ignore](#ignore)
  - [Template](#template)
- [Hello World](#hello-world)
<!-- /markup:output -->

## Mermaid

```mermaid
graph LR
    A[Square Rect] -- Link text --> B((Circle))
    A --> C(Round Rect)
    B --> D{Rhombus}
    C --> D
```

```mermaid type: svg
---
title: Animal example
---
classDiagram
    note "From Duck till Zebra"
    Animal <|-- Duck
    note for Duck "can fly<br>can swim<br>can dive<br>can help in debugging"
    Animal <|-- Fish
    Animal <|-- Zebra
    Animal : +int age
    Animal : +String gender
    Animal: +isMammal()
    Animal: +mate()
    class Duck{
        +String beakColor
        +swim()
        +quack()
    }
    class Fish{
        -int sizeInFeet
        -canEat()
    }
    class Zebra{
        +bool is_wild
        +run()
    }
```

```mermaid {"type": "png", "backgroundColor": "#000", "width": 800}
flowchart TD
    Start --> Stop
```

---

## Code with Comment

```bash
# Say Hello
echo "Hello"
```

---

## DrawIO
<!-- markup:drawio {"file": "drawio/infographic.drawio"} /-->
<!-- markup:output -->
![drawio/infographic-1.svg](drawio/infographic-1.svg)
<!-- /markup:output -->

---

## Fences

````
```markdown
<!-- markup:file {"file": "../LICENSE"} /-->
<!-- markup:output -->
MIT License

Copyright (c) islandlifetechnologies@gmail.com

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
<!-- /markup:output -->
```
````
<!-- markup:ignore -->

## Ignore

<!-- markup:file {"file": "../LICENSE"} /-->
<!-- /markup:ignore -->

## Template
<!-- markup:template
template: "# Hello World"
/-->
<!-- markup:output -->
# Hello World
<!-- /markup:output -->

```

```