---
name: An Alexandroff duplicate is core-compact iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.coreCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[core-compact](../properties/core-compact.md) if and only if $X$ is core-compact.

## Proof

Suppose $X$ is core-compact. Outer points are isolated. At an inner
point $i(x)$ choose a basic neighbourhood $B(U,F)$ inside the given
open set. Choose an open neighbourhood $V$ of $x$ with $V\ll U$.
We claim $B(V,F)\ll B(U,F)$.

Given an open cover of $B(U,F)$, for each $y\in U$ choose a basic
neighbourhood $B(W_y,G_y)$ of $i(y)$ inside one cover member.
The $W_y$ cover $U$, so finitely many cover $V$. The corresponding
members of the original cover miss at most finitely many points of
$B(V,F)$, all outer points indexed by the selected $G_y$. Cover those
remaining points individually. This also works for any open cover of
the original open set.

Conversely, suppose $D(X)$ is core-compact. For $x\in U$ with $U$
open in $X$, choose an open neighbourhood $A$ of $i(x)$ with
$A\ll p^{-1}(U)$. An open cover of $U$ pulls back along $p$ to
a cover of $p^{-1}(U)$, so finitely many preimages cover $A$.
The corresponding original sets cover $i^{-1}(A)$. Hence
$i^{-1}(A)\ll U$. $\blacksquare$
