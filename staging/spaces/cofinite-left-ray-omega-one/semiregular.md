---
value: false
status: lean
lean: TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
---
Let $\beta < \omega_1$ be an upper bound of the finite ordinals. The set $[0, \beta]$ is an open
neighbourhood of $\beta$. We show that every regular open set $R$ containing $\beta$ (one equal to the
interior of its closure) contains $\beta + 1$, so that none lies inside $[0, \beta]$; then the regular
open sets do not form a base.

The set $R$ contains $[0, \beta] \setminus F$ for a finite set $F$. As in the proof that the space is
[not locally relatively compact](locally-relatively-compact.md), the closure of $R$ contains every
point $y \ge \beta$, since every neighbourhood of $y$ contains all but finitely many finite ordinals.
So the closure of $R$ contains $[0, \beta + 1] \setminus (F \cap [0, \beta])$: its points up to
$\beta$ lie in $R$, and $\beta + 1$ lies in the closure. This set is a neighbourhood of $\beta + 1$,
so $\beta + 1$ lies in the interior of the closure of $R$, which is $R$. $\blacksquare$
