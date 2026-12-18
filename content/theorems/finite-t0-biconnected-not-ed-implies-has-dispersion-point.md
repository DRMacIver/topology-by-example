---
name: Non-extremally-disconnected finite T₀ biconnected spaces have a dispersion point
kind: implication
hypotheses: [finite, t0, biconnected, ~extremally-disconnected]
conclusion: has-dispersion-point
status: lean
lean: TopologyByExample.FiniteT0.hasDispersionPoint_of_finite_t0_biconnected_not_ed
---
## Statement

Every [finite](../properties/finite.md) [T₀](../properties/t0.md) [biconnected](../properties/biconnected.md) space that is not [extremally disconnected](../properties/extremally-disconnected.md) has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

Equip $X$ with its specialization partial order, in which open sets are upper sets. Because $X$ is finite and biconnected, its specialization order is either a chain or has a star centre $p$ lying in every strict comparability. If it were a chain, every element would lie below a unique maximal element, making $X$ extremally disconnected. Hence there is a star centre $p$, and since $X$ is connected, $p$ is a dispersion point. $\blacksquare$
