---
name: A space that is locally 1-Euclidean and weak Hausdorff is semiregular
kind: implication
hypotheses:
- locally-one-euclidean
- weak-hausdorff
conclusion: semiregular
status: lean
lean: TopologyByExample.ForbiddenTriples.T775
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T775 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally 1-Euclidean](../properties/locally-one-euclidean.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is semiregular](../properties/semiregular.md).

## Proof

$X$ [is locally $n$-Euclidean](locally-one-euclidean-implies-locally-n-euclidean.md), [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), and [is locally metrizable](locally-euclidean-implies-locally-metrizable.md). It follows that $X$ [is first countable](locally-metrizable-implies-first-countable.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).

It follows that $X$ [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md), [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), and [is regular](t2-weakly-locally-compact-implies-regular.md). Thus $X$ [is semiregular](regular-implies-semiregular.md). $\blacksquare$

## Examples

* [The line with two origins](../spaces/line-two-origins/index.md) is locally 1-Euclidean and is not semiregular.
* [The circle](../spaces/circle/index.md) is locally 1-Euclidean and is weak Hausdorff.
* [Half-disc topology](../spaces/half-disc/index.md) is not semiregular and is weak Hausdorff.
