---
name: Specialisations of a point in a completely normal space
kind: general
concerns:
  properties: [completely-normal]
status: lean
lean: TopologyByExample.SatQ.specializes_total
---
## Statement

In a [completely normal space](../properties/completely-normal.md),
if $x,y \in \overline{\{a\}}$, then $x \in \overline{\{y\}}$ or
$y \in \overline{\{x\}}$.

## Proof

Otherwise the singletons $\{x\}$ and $\{y\}$ would be separated and
would therefore have disjoint open neighbourhoods. Both neighbourhoods
must contain $a$, a contradiction. $\blacksquare$
