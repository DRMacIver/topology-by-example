---
name: 'Compact-incidence selection is the conjunction of the countable rank tests'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Overlap.halfFor_compact_iff
---
## Statement

At $x$, require that every array of countably infinite sets converging
to $x$ and having [compact incidence](alpha-incidence-compact-rank.md)
admit a set converging to $x$ containing all but finitely many points
of each of infinitely many rows. This holds if and only if
[$H_\beta(x)$](alpha-incidence-addition.md) holds for every countable
ordinal $\beta$.

## Proof

*The countable tests suffice.* Each compact-incidence array has some
[countable incidence rank](alpha-incidence-compact-rank.md). Apply
the corresponding test to that array.

*Compact-incidence selection suffices.* Every ranked array has
compact incidence by the same theorem. $\blacksquare$
