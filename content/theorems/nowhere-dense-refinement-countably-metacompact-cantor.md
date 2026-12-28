---
name: A Cantor obstruction to countable metacompactness of the α-topology
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.almost-p-space, ~arg1.baire, ~result.countably-metacompact, ~arg1.contains-cantor-set]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.not_containsCantorSet
lean_proof: >-
  fun a b c ↦ @TopologyByExample.NowhereDenseRefinement.not_containsCantorSet _ _ b c a
---
## Statement

If a [Baire](../properties/baire.md) [almost P-space](../properties/almost-p-space.md)
$X$ [contains a Cantor set](../properties/contains-cantor-set.md), its
[nowhere dense refinement](../operators/nowhere-dense-refinement.md)
is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

Write the Cantor copy as $C\times C$ with $C=\{0,1\}^{\mathbb N}$,
by separating even and odd coordinates. Fix $p\in C$. The subspace
$C\times\{p\}$ is closed with empty interior in this copy, since
$p$ is not isolated.

It is also nowhere dense in $X$. Otherwise a nonempty open subset
of $X$ inside its closure would meet it and thus give a nonempty
relatively open subset of $C\times C$ inside $C\times\{p\}$.

Countable metacompactness of the refinement would therefore make
$C\times\{p\}$ a
[$\Delta$-space](nowhere-dense-refinement-countably-metacompact-delta.md).
This is [impossible](delta-set-space-implies-no-cantor.md). $\blacksquare$
