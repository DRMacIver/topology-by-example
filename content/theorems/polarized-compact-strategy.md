---
name: 'A $k$-Menger strategy gives polarized partitions'
kind: general
concerns:
  properties: [strategically-k-menger, omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.strategic_compact
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
space has the [polarized partition relation](polarized-omega-covers.md)
for $\omega$-covers.

## Proof

A winning strategy gives
[eventual finite selections for compact sets](eventual-compact-selections.md).
Given $\omega$-covers $\mathcal U_n$, use the
[finite selection argument near compact sets](k-menger-implies-omega-menger.md)
to cover the compact sets by open sets $W$ such that some finite part
of $\mathcal U_n$ catches each subset of $W$ of size at most $n$.
Here catching means containing that subset in a single member.

Use eventual finite selections on these auxiliary covers. As in the
[grouping argument](eventual-compact-groupable.md), if an auxiliary
cover contains $X$ simply select $X$ that round. Replace each selected
$W$ by the corresponding finite part of $\mathcal U_n$. Every finite
$F$ is compact, hence lies in a selected $W$ at all sufficiently
late rounds. Once $n\ge |F|$, one of the corresponding choices catches
$F$. These [eventual finite selections](polarized-omega-eventual.md)
give the relation. $\blacksquare$
