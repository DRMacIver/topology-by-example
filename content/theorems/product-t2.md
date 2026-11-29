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

If $X$ and $Y$ are Hausdorff, then so is $X \times Y$.

## Proof

Let $(x, y) \ne (x', y')$ in $X \times Y$. Then $x \ne x'$ or $y \ne y'$. If
$x \ne x'$, choose disjoint open sets $U \ni x$ and $U' \ni x'$ in $X$; then
$U \times Y$ and $U' \times Y$ are disjoint open neighbourhoods of $(x, y)$ and
$(x', y')$. If $y \ne y'$, choose disjoint open sets $V \ni y$ and $V' \ni y'$
in $Y$; then $X \times V$ and $X \times V'$ are disjoint open neighbourhoods of
the two points. $\blacksquare$
