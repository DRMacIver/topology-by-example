---
name: Every indiscrete space is strongly 2-homogeneous
kind: implication
hypotheses: [indiscrete]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.indiscrete_stronglyTwoHomogeneous
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

In an indiscrete space every bijection is an autohomeomorphism. Given ordered pairs $(x_1, x_2)$ and $(y_1, y_2)$ of distinct points, composing the transposition swapping $x_1$ with $y_1$ and the transposition swapping the image of $x_2$ with $y_2$ produces an autohomeomorphism carrying $x_1$ to $y_1$ and $x_2$ to $y_2$. $\blacksquare$
