---
name: A space that has all countable subsets closed and is sequentially compact has a finite homeomorphism group
kind: implication
hypotheses:
- countable-sets-closed
- sequentially-compact
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T562
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T562 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [has a finite homeomorphism group](../properties/finite-homeomorphism-group.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md) and [is finite](sequentially-discrete-sequentially-compact-implies-finite.md). Thus $X$ [has a finite homeomorphism group](finite-implies-finite-homeomorphism-group.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and does not have a finite homeomorphism group.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is sequentially compact.
* [The circle](../spaces/circle/index.md) does not have a finite homeomorphism group and is sequentially compact.
