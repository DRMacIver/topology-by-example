---
name: A space that is first countable and weak Hausdorff is a $k_3$-space
kind: implication
hypotheses:
- first-countable
- weak-hausdorff
conclusion: k3-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T578
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T578 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is first countable](../properties/first-countable.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is a $k_3$-space](../properties/k3-space.md).

## Proof

$X$ [is Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md), [is sequential](frechet-urysohn-implies-sequential.md), and [is compactly generated](sequential-implies-k2-space.md). It follows that $X$ [is a $k_1$-space](k2-space-implies-k1-space.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).

It follows that $X$ [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md) and [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md). Thus $X$ [is a $k_3$-space](k1-space-k1-hausdorff-implies-k3-space.md). $\blacksquare$

## Examples

* [The compact complement topology](../spaces/compact-complement/index.md) is first countable and is not a $k_3$-space.
* [The circle](../spaces/circle/index.md) is first countable and is weak Hausdorff.
* [The club fan](../spaces/club-fan/index.md) is not a $k_3$-space and is weak Hausdorff.
