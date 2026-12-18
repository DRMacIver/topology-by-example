---
name: The product of two injectively path connected spaces is injectively path connected
kind: transfer
operator: product
rule: all-implies
property: injectively-path-connected
status: lean
lean: instance
---
## Statement

The product of two [injectively path connected](../properties/injectively-path-connected.md) spaces is injectively
path connected.

## Proof

Let $(x, y)$ and $(x', y')$ be distinct points of $X \times Y$. Take a path in
$X$ from $x$ to $x'$—an injective path if $x \ne x'$, and the constant path at
$x$ if $x = x'$—and likewise a path in $Y$ from $y$ to $y'$—an injective path
if $y \ne y'$, and the constant path at $y$ if $y = y'$. The paired map into
$X \times Y$ is a continuous path from $(x, y)$ to $(x', y')$, and it is
injective because at least one coordinate differs and is therefore injective.
$\blacksquare$
