---
name: The δ property and a Lindelöf P-space factor
kind: transfer
operator: product
clauses:
  - [~arg1.delta-space, ~arg2.p-space, ~arg2.lindelof, result.delta-space]
exchange: true
lean_proof: >-
  fun h _ _ ↦ TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.prod_pSpace h TopologyByExample.PSpace.omegaGamma
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.prod_pSpace
---
## Statement

Let $X$ have [the Gerlits–Nagy δ property](../properties/delta-space.md) and let $Y$ be a
[Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md).
Then $X\times Y$ has the Gerlits–Nagy δ property. The same holds with the factors exchanged.

## Proof

Fix an open $\omega$-cover $\mathcal U$ of $X\times Y$ and a family
$\mathcal L$ containing it and closed under lower limits. The space $X$ is
[ω-Lindelöf](gerlits-nagy-delta-omega-lindelof.md), so the
[rectangle argument](product-p-space-gamma-space.md) gives open sets $W_n$
eventually covering each point of $Y$. For each $n$ the open sets $V$
with $V\times W_n$ contained in one member of $\mathcal U$ catch every
finite subset of $X$.

Consider all $D\subseteq X$ with $D\times W_n$ contained in one member
of $\mathcal L$. This family is closed under lower limits because the
second factor is fixed. It contains $X$, either because some $V$ is already
$X$ or by the δ property applied to the $\omega$-cover of these $V$.
Thus some $A_n\in\mathcal L$ contains $X\times W_n$.
The lower limit of the $A_n$ is the whole product, which belongs to $\mathcal L$. $\blacksquare$
