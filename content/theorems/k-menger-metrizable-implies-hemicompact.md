---
name: A space that is k-Menger and metrizable is hemicompact
kind: implication
hypotheses:
- k-menger
- metrizable
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T018
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T018 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is k-Menger](../properties/k-menger.md) and [is metrizable](../properties/metrizable.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

$X$ [is pseudometrizable](metrizable-implies-pseudometrizable.md). Thus $X$ [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md). $\blacksquare$

## Examples

* [The fortissimo space of cardinality $\aleph_1$](../spaces/fortissimo-aleph-one/index.md) is not hemicompact and is k-Menger.
* [The space of rational numbers](../spaces/rationals/index.md) is not hemicompact and is metrizable.
* [The circle](../spaces/circle/index.md) is k-Menger and is metrizable.
