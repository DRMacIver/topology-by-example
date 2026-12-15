---
name: A space that is locally $n$-Euclidean and ultraparacompact is KC
kind: implication
hypotheses:
- locally-n-euclidean
- ultraparacompact
conclusion: kc-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T808
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T808 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is KC](../properties/kc-space.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is ultranormal](ultraparacompact-implies-ultranormal.md), and [is normal](ultranormal-implies-normal.md).

It follows that $X$ [is pseudonormal](normal-implies-pseudonormal.md), [is regular](t1-pseudonormal-implies-regular.md), and [is well-filtered](regular-implies-well-filtered.md). It follows that $X$ [is coherent](regular-implies-coherent.md) and [is first countable](locally-metrizable-implies-first-countable.md).

Thus $X$ [is KC](first-countable-t1-well-filtered-coherent-implies-kc.md). $\blacksquare$

## Examples

* [The line with two origins](../spaces/line-two-origins/index.md) is not KC and is locally $n$-Euclidean.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not KC and is ultraparacompact.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is ultraparacompact.
