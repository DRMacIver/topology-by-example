---
name: A space that is locally a Euclidean half-line and weak Hausdorff is R₁
kind: implication
hypotheses:
- locally-half-line
- weak-hausdorff
conclusion: r1
status: lean
lean: TopologyByExample.ForbiddenTriples.T151
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T151 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally a Euclidean half-line](../properties/locally-half-line.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is R₁](../properties/r1.md).

## Proof

$X$ [is locally an $n$-dimensional Euclidean half-space](locally-half-line-implies-locally-n-euclidean-half-space.md), [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), and [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md). It follows that $X$ [is first countable](locally-metrizable-implies-first-countable.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).

It follows that $X$ [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md). Thus $X$ [is R₁](t2-implies-r1.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is locally a Euclidean half-line and is not R₁.
* [The unit interval](../spaces/unit-interval/index.md) is locally a Euclidean half-line and is weak Hausdorff.
* [The cross fan](../spaces/cross-fan/index.md) is not R₁ and is weak Hausdorff.
