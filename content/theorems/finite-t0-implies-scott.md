---
name: Finite T₀ spaces have the Scott topology
kind: implication
hypotheses: [finite, t0]
conclusion: scott
status: lean
lean: TopologyByExample.scottTopologySpace_of_finite_of_t0Space
---
## Statement

Every [finite](../properties/finite.md) [T₀](../properties/t0.md) space [has the Scott topology](../properties/scott.md).

## Proof

Every finite T₀ space is [Alexandrov](finite-implies-alexandrov.md) (hence a [$B$-space](alexandrov-implies-b-space.md) and a [$C$-space](b-space-implies-c-space.md)) and [sober](finite-t0-implies-sober.md) (hence [well-filtered](sober-implies-well-filtered.md) and a [$d$-space](well-filtered-t0-implies-d-space.md)), so it has the Scott topology because [$C$-spaces that are $d$-spaces have the Scott topology](c-space-d-space-implies-scott.md). $\blacksquare$
