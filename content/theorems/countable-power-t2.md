---
name: A countable power of a Hausdorff space is Hausdorff
kind: transfer
operator: countable-power
rule: all-implies
property: t2
status: lean
lean: instance
---
## Statement

If $X$ is Hausdorff, then so is $X^{\mathbb{N}}$.

## Proof

If $x \ne y$ in $X^{\mathbb{N}}$, then $x_n \ne y_n$ for some $n$. Disjoint
open neighbourhoods $U \ni x_n$ and $V \ni y_n$ in $X$ give disjoint open
neighbourhoods $\pi_n^{-1}(U)$ and $\pi_n^{-1}(V)$ of $x$ and $y$.
$\blacksquare$
