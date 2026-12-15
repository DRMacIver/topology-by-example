---
name: A space that is anticompact and locally pseudometrizable is ultranormal
kind: implication
hypotheses:
- anticompact
- locally-pseudometrizable
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T459
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T459 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is locally pseudometrizable](../properties/locally-pseudometrizable.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is first countable](locally-pseudometrizable-implies-first-countable.md), [has no nontrivial convergent sequence](anticompact-implies-no-injective-convergent-sequence.md), and [is Alexandrov](first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov.md). It follows that $X$ [is R₀](locally-pseudometrizable-implies-r0.md), [is a partition space](alexandrov-r0-implies-partition-topology.md), and [is pseudometrizable](partition-topology-implies-pseudometrizable.md).

It follows that $X$ [is paracompact](pseudometrizable-implies-paracompact.md), [is regular](pseudometrizable-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is basically disconnected](p-space-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and is locally pseudometrizable.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is anticompact and is not ultranormal.
* [The circle](../spaces/circle/index.md) is locally pseudometrizable and is not ultranormal.
