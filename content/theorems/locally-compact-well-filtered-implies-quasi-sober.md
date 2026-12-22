---
name: Locally compact well-filtered spaces are quasi-sober
kind: implication
hypotheses: [locally-compact, well-filtered]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.quasiSober_of_wellFiltered_of_locallyCompact
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. Consider the compact
saturated sets whose interiors meet $F$. Every open set meeting $F$
contains such a set. Indeed, take a compact neighbourhood of a point
of $F$ inside the open set, then take its saturation. Saturation
preserves compactness since any open union covering the neighbourhood
also covers its saturation.

The family is nonempty and filtered under inclusion. Given two members,
their interiors meet at a point of $F$ by irreducibility, and we can
repeat the construction inside the intersection of the interiors.
Well-filteredness applied to $X\setminus F$ now gives a point $x$ of
$F$ common to the whole family. Every open set meeting $F$ contains
$x$, so $F=\overline{\{x\}}$. $\blacksquare$
