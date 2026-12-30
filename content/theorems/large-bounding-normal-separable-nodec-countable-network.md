---
name: 'Countable networks in separable normal nodec spaces under two cardinal inequalities'
kind: implication
hypotheses: [separable, normal, nodec]
conclusion: countable-network
axioms: [~bounding-number-aleph-one, ~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.normal_network
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md)
and [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every separable normal nodec space has a countable network.

## Proof

The power set inequality gives
[countable extent](not-two-pow-aleph-one-eq-c-separable-normal-implies-countable-extent.md).
Normality gives [pseudonormality](normal-implies-pseudonormal.md).
Apply the [selection and network theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
