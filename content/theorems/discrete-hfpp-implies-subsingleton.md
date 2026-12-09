---
name: Discrete spaces with the homeomorphism fixed-point property have at most one
  point
kind: implication
hypotheses:
- discrete
- homeomorphism-fixed-point-property
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.discrete_hfpp_subsingleton
---
## Statement

Every [discrete](../properties/discrete.md) space with the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) [has at most one point](../properties/subsingleton.md).

## Proof

Any set with at least two elements admits a fixed-point-free bijection (a single cycle on a finite set, or adjacent pair swaps on a copy of $\mathbb{N}$), which is an autohomeomorphism in the discrete topology. $\blacksquare$
