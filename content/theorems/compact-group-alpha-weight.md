---
name: 'Compact groups with $\alpha_4$ have weight below $\mathfrak b$'
kind: general
concerns:
  properties: [compact, admits-topological-group-structure, alpha-4]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.small_weight
---
## Statement

Every [compact](../properties/compact.md)
[topological group](../properties/admits-topological-group-structure.md)
satisfying [$\alpha_4$](../properties/alpha-4.md) has weight less than
the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$.

## Proof

Its [Kolmogorov quotient](compact-group-dyadic-reflection.md) is a
dyadic compactum of the same weight and embeds in the group. It
[inherits $\alpha_4$](alpha-properties-hereditary.md), so the
[dyadic weight criterion](dyadic-alpha-weight-criterion.md) gives the
bound. $\blacksquare$
