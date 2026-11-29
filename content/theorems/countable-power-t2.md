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

Let $x \ne y$ in $X^{\mathbb{N}}$. Then $x_n \ne y_n$ for some $n$. Choose
disjoint open sets $U \ni x_n$ and $V \ni y_n$ in $X$. Then $\pi_n^{-1}(U)$ and
$\pi_n^{-1}(V)$ are disjoint open neighbourhoods of $x$ and $y$. $\blacksquare$
