---
name: A space that has a KC square and is locally 1-Euclidean is semiregular
kind: implication
hypotheses:
- kc-square
- locally-one-euclidean
conclusion: semiregular
status: lean
lean: TopologyByExample.ForbiddenTriples.T313
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T313 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a KC square](../properties/kc-square.md) and [is locally 1-Euclidean](../properties/locally-one-euclidean.md), then $X$ [is semiregular](../properties/semiregular.md).

## Proof

$X$ [is locally $n$-Euclidean](locally-one-euclidean-implies-locally-n-euclidean.md), [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), and [is locally metrizable](locally-euclidean-implies-locally-metrizable.md). It follows that $X$ [is first countable](locally-metrizable-implies-first-countable.md), [is KC](kc-square-implies-kc.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md).

It follows that $X$ [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md), [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), and [is regular](t2-weakly-locally-compact-implies-regular.md). Thus $X$ [is semiregular](regular-implies-semiregular.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has a KC square and is locally 1-Euclidean.
* [Half-disc topology](../spaces/half-disc/index.md) has a KC square and is not semiregular.
* [The line with two origins](../spaces/line-two-origins/index.md) is locally 1-Euclidean and is not semiregular.
