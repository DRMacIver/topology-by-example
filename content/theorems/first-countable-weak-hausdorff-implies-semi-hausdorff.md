---
name: A space that is first countable and weak Hausdorff is semi-Hausdorff
kind: implication
hypotheses:
- first-countable
- weak-hausdorff
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T258
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T258 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is first countable](../properties/first-countable.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

$X$ [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), and [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md). Thus $X$ [is semi-Hausdorff](t2-implies-semi-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is first countable and is not semi-Hausdorff.
* [The circle](../spaces/circle/index.md) is first countable and is weak Hausdorff.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not semi-Hausdorff and is weak Hausdorff.
