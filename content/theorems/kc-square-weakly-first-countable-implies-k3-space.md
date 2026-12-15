---
name: A space that has a KC square and is weakly first countable is a $k_3$-space
kind: implication
hypotheses:
- kc-square
- weakly-first-countable
conclusion: k3-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T414
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T414 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has a KC square](../properties/kc-square.md) and [is weakly first countable](../properties/weakly-first-countable.md), then $X$ [is a $k_3$-space](../properties/k3-space.md).

## Proof

$X$ [is sequential](weakly-first-countable-implies-sequential.md), [is compactly generated](sequential-implies-k2-space.md), and [is a $k_1$-space](k2-space-implies-k1-space.md). It follows that $X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md).

Thus $X$ [is a $k_3$-space](k1-space-k1-hausdorff-implies-k3-space.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not a $k_3$-space and has a KC square.
* [The compact complement topology](../spaces/compact-complement/index.md) is not a $k_3$-space and is weakly first countable.
* [The circle](../spaces/circle/index.md) has a KC square and is weakly first countable.
