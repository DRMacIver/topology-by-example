---
name: Closed extensions preserve and reflect pseudoradiality
kind: transfer
operator: closed-extension
rule: iff-all
property: pseudoradial
status: lean
lean: TopologyByExample.ClosedExtension.pseudo_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[pseudoradial](../properties/pseudoradial.md) if and only if $X$ is.

## Proof

*If $X$ is pseudoradial.* Let $A$ be radially closed in $X^+$. If $A$
contains the new point $p$, the constant sequence at $p$ converges to
every point, so $A=X^+$. Otherwise $A$ is radially closed in $X$,
since convergence in $X$ implies convergence in $X^+$. Thus $A$ is
closed in $X$ and hence in $X^+$.

*If $X^+$ is pseudoradial.* Let $B$ be radially closed in $X$.
Every limit in $X^+$ of a transfinite sequence in $B$ lies in $X$,
since $X$ is closed. The sequence converges to that point in the
subspace topology, so the point lies in $B$. Hence $B$ is radially
closed in $X^+$ and therefore closed there and in $X$. $\blacksquare$
