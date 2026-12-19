---
name: Common specialisations in subparacompact spaces
kind: general
concerns:
  properties: [subparacompact]
status: lean
lean: TopologyByExample.SubparacompactSpace.common_specialisation
---
## Statement

In a [subparacompact](../properties/subparacompact.md) space,
if $x$ and $y$ are both specialisations of $z$, then $x$ and $y$
have a common specialisation.

## Proof

If $\overline{\{x\}}$ and $\overline{\{y\}}$ were disjoint,
their complements would cover the space. Take a refining open cover
in which $z$ belongs to just one member. Every open set containing
$x$ or $y$ contains $z$, so this member must contain both $x$ and $y$.
Neither of the original opens does. $\blacksquare$
