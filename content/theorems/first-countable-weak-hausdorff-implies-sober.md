---
name: A space that is first countable and weak Hausdorff is sober
kind: implication
hypotheses:
- first-countable
- weak-hausdorff
conclusion: sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T097
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T097 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is first countable](../properties/first-countable.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is sober](../properties/sober.md).

## Proof

$X$ [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), and [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md). Thus $X$ [is sober](t2-implies-sober.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is first countable and is not sober.
* [The circle](../spaces/circle/index.md) is first countable and is weak Hausdorff.
* [Van Douwen's space](../spaces/van-douwen-space/index.md) is not sober and is weak Hausdorff.
