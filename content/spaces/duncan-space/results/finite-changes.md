---
name: Finite changes preserve density
status: lean
lean: TopologyByExample.DuncanSpace.density_of_agree_above
---
## Statement

If two sequences have the same set of values at or above some natural number $M$, and
one has asymptotic density $\delta$, then the other has density $\delta$.

## Proof

Their counting functions differ by at most $M$, since only membership of
the integers below $M$ can differ. The difference of their density ratios
is therefore at most $M/m$, which tends to zero. $\blacksquare$
