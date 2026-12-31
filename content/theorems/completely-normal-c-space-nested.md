---
name: 'A nested base criterion for complete normality of $C$-spaces'
kind: general
concerns:
  properties: [completely-normal, c-space, hereditarily-collectionwise-normal, well-based]
status: lean
lean: TopologyByExample.NormalNested.iff_nested
---
## Statement

A [$C$-space](../properties/c-space.md) is
[completely normal](../properties/completely-normal.md) if and only if
the interiors of the principal upper sets form a base in which any
two intersecting members are comparable by inclusion.

## Proof

Write $y\le z$ for $y\in\overline{\{z\}}$. The sets
$\operatorname{int}(\uparrow y)$ form a base by the $C$-space
property, since any open set containing $y$ contains $\uparrow y$.
If two such basic sets meet at $z$, their generators both lie
below $z$. Complete normality separates incomparable points by
disjoint open neighbourhoods, whereas any neighbourhoods of the
two generators meet at $z$. Thus the generators are comparable.
Their principal upper sets are nested and so are the interiors.

Conversely any such base gives
[hereditary collectionwise normality](nested-base-hereditarily-collectionwise-normal.md),
which implies [complete normality](hereditarily-collectionwise-normal-implies-completely-normal.md).
$\blacksquare$
