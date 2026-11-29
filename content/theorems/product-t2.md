---
name: A product of two Hausdorff spaces is Hausdorff
kind: transfer
operator: product
rule: all-implies
property: t2
axioms: []
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are Hausdorff, so is $X \times Y$.

## Proof

Let $(x, y) \ne (x', y')$; say $x \ne x'$ (the other case is symmetric). Take
disjoint open $U \ni x$, $U' \ni x'$ in $X$. Then $U \times Y$ and $U' \times Y$
are disjoint open neighbourhoods of the two points. $\blacksquare$
