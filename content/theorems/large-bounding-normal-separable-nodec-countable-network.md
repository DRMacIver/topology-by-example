---
name: 'If $\mathfrak b>\aleph_1$ and $2^{\aleph_1}>\mathfrak c$, separable normal nodec spaces have countable networks'
kind: implication
hypotheses: [normal, separable, nodec]
conclusion: countable-network
axioms: [~bounding-number-aleph-one, ~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.normal_network
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md)
and [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [separable](../properties/separable.md) [normal](../properties/normal.md)
[nodec](../properties/nodec.md) space has a [countable network](../properties/countable-network.md).

## Proof

The power set inequality gives
[countable extent](not-two-pow-aleph-one-eq-c-separable-normal-implies-countable-extent.md).
Normality gives [pseudonormality](normal-implies-pseudonormal.md).
Apply the [selection and network theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
