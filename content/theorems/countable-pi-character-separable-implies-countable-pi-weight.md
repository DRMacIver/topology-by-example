---
name: A space that has countable $\pi$-character and is separable has countable $\pi$-weight
kind: implication
hypotheses:
- countable-pi-character
- separable
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.ForbiddenTriples.c2_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_2 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has countable $\pi$-character](../properties/countable-pi-character.md) and [is separable](../properties/separable.md), then $X$ [has countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Let $D$ be a countable dense subset of $X$. For each $x\in D$ choose
a countable local $\pi$-base $\mathcal{B}_x$. The union of these
families is a countable family of nonempty open sets. Every nonempty
open set $U$ meets $D$, say at $x$, so $U$ contains a member of
$\mathcal{B}_x$. Thus the union is a $\pi$-base for $X$. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) has countable $\pi$-character and does not have countable $\pi$-weight.
* [The circle](../spaces/circle/index.md) has countable $\pi$-character and is separable.
* [The Cantor cube of weight $\aleph_1$](../spaces/cantor-cube-omega-one/index.md) does not have countable $\pi$-weight and is separable.
