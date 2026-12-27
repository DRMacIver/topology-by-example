---
name: 'Prescribing a late visit before a repelling return'
status: lean
lean: TopologyByExample.exists_nearby_quadraticShortLanding
order: 7
---
## Statement

Let $c\in\partial M_z$ and let $V$ be an open set meeting $J_c$.
For every $N$ there are parameters $b\in\partial M_z$ arbitrarily
close to $c$ but distinct from it, for which $f_b^j(z)\in V$ at
some $j\ge N$ and the orbit eventually reaches a repelling fixed
point or two-cycle.

## Proof

In the [short landing argument](short-landings.md) choose both targets
in $V$. Shrink the parameter disc so they stay in $V$ and so the
first $N$ terms of the marked orbit miss them. These are finitely
many open conditions holding at $c$. The hit given by that argument
must occur at a time $j\ge N$. $\blacksquare$
