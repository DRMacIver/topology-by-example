---
name: σ-discrete ordinal spaces are countable
kind: implication
hypotheses: [ordinal-space, sigma-discrete]
conclusion: countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countable_of_sigmaDiscrete
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[ordinal space](../properties/ordinal-space.md) is
[countable](../properties/countable.md).

## Proof

Every uncountable ordinal has $\omega_1$ as an initial segment with
its usual order topology. Restricting the discrete cover to that
segment would contradict [the failure of σ-discreteness on $\omega_1$](../spaces/omega-one/sigma-discrete.md).
$\blacksquare$
