---
name: 'Countability of normal countably tight T₀ nodec spaces with the countable chain condition'
kind: implication
hypotheses: [normal, countable-tightness, t0, nodec, countable-chain-condition]
conclusion: countable
axioms: [~bounding-number-aleph-one, ~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.ccc_countable
---
## Statement

Assume $\mathfrak b>\aleph_1$ and $2^{\aleph_1}>\mathfrak c$.
Every countably tight normal $T_0$ nodec space with the countable
chain condition is countable.

## Proof

The [density bound](nodec-ccc-countable-tightness-imply-separable.md)
gives separability, and then
[Jones's lemma](not-two-pow-aleph-one-eq-c-separable-normal-implies-countable-extent.md)
gives countable extent. Normality separates distinct closed points.
Hence there are [only countably many indistinguishability classes](large-bounding-separable-nodec-closed-points.md).
By $T_0$ each contains a single point. $\blacksquare$
