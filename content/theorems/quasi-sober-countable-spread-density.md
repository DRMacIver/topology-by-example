---
name: Quasi-sober spaces of countable spread have density at most the continuum
kind: implication
hypotheses: [countable-spread, quasi-sober]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space of
[countable spread](../properties/countable-spread.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

Take a nonempty subspace $S$ in which every sequence of nonempty open
sets has nonempty intersection. Its closure is irreducible. Indeed,
if two proper closed subsets covered $\overline S$, their complements
would have disjoint nonempty traces on $S$, which could be repeated
alternately in a sequence. By quasi-sobriety $\overline S$ is the
closure of a singleton, so the
[countable intersection criterion for density](countable-spread-intersection-density.md)
applies. $\blacksquare$
