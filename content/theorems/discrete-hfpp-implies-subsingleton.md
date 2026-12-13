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

Suppose there are at least two points. A finite set of this size admits
a cyclic permutation with no fixed point. An infinite set $X$ is in
bijection with $X\times\{0,1\}$, so interchanging the two points in
each pair gives a fixed-point-free permutation of $X$. In either case
the permutation is a homeomorphism because the space is discrete.
$\blacksquare$
