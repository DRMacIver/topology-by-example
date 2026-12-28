---
name: 'Arbitrarily long preperiods'
status: lean
lean: TopologyByExample.infinite_fixedLanding_of_mem_frontier
order: 5
---
## Statement

Given $b\in B$, a neighbourhood $V$ of $b$ and $m\ge0$, infinitely many
nonzero parameters $c\in V$ have a critical orbit eventually reaching a fixed
point with $f_c^m(0)$ still not fixed.

## Proof

By [density](fixed-landing.md) and [absence of isolated points](perfect.md), $V$
contains infinitely many nonzero parameters whose critical orbits end at fixed points.
Those already fixed at time $m$ solve $f_c^{m+1}(0)=f_c^m(0)$.
The two polynomials have different degrees, so this excludes only finitely many. $\blacksquare$
