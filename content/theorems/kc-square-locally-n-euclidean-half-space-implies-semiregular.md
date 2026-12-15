---
name: A space that has a KC square and is locally an $n$-dimensional Euclidean half-space is semiregular
kind: implication
hypotheses:
- kc-square
- locally-n-euclidean-half-space
conclusion: semiregular
status: lean
lean: TopologyByExample.ForbiddenTriples.T182
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T182 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a KC square](../properties/kc-square.md) and [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md), then $X$ [is semiregular](../properties/semiregular.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is KC](kc-square-implies-kc.md), [has unique sequential limits](kc-implies-unique-sequential-limits.md), and [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md).

It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md) and [is regular](t2-weakly-locally-compact-implies-regular.md). Thus $X$ [is semiregular](regular-implies-semiregular.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) has a KC square and is locally an $n$-dimensional Euclidean half-space.
* [Half-disc topology](../spaces/half-disc/index.md) has a KC square and is not semiregular.
* [The telophase space](../spaces/telophase/index.md) is locally an $n$-dimensional Euclidean half-space and is not semiregular.
