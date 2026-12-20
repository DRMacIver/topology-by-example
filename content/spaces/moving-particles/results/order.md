---
name: The specialization order
status: lean
lean: TopologyByExample.Particles.specializes
---
## Statement

A configuration $y$ belongs to every neighbourhood of $x$ exactly
when one can obtain $y$ by freezing some live particles of $x$ and
adding frozen particles, leaving every original position and label
unchanged. Write $x\le y$ for this relation.

## Proof

Such changes need only a matching of bound zero. Conversely, if
$y$ belongs to every neighbourhood of $x$, the matchings with
arbitrarily small bounds must all agree by uniqueness in a single
larger [basic neighbourhood](../index.md). The distance between
matched positions and the difference of their labels must therefore
both vanish. $\blacksquare$
