---
name: 'If $\mathfrak b>\aleph_1$ and $2^{\aleph_1}>\mathfrak c$, countably tight normal T₀ nodec spaces with the countable chain condition are countable'
kind: implication
hypotheses: [normal, countable-tightness, t0, nodec, countable-chain-condition]
conclusion: countable
axioms: [~bounding-number-aleph-one, ~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.ccc_countable
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md)
and [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [normal](../properties/normal.md) [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space of [countable tightness](../properties/countable-tightness.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [countable](../properties/countable.md).

## Proof

The [density bound](nodec-ccc-countable-tightness-imply-separable.md)
gives separability, and then
[Jones's lemma](not-two-pow-aleph-one-eq-c-separable-normal-implies-countable-extent.md)
gives countable extent. Normality separates distinct closed points.
Hence there are [only countably many indistinguishability classes](large-bounding-separable-nodec-closed-points.md).
By $T_0$ each contains a single point. $\blacksquare$
