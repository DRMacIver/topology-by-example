---
name: Menger and Rothberger selection in all finite powers
kind: general
concerns:
  properties: [menger, rothberger, omega-menger, omega-rothberger]
status: lean
lean: TopologyByExample.CoverGames.omega_selection_iff_fin
---
## Statement

A space $X$ is [ω-Menger](../properties/omega-menger.md) exactly when
each finite power $X^n$ is [Menger](../properties/menger.md).
Likewise $X$ is [ω-Rothberger](../properties/omega-rothberger.md) exactly
when each finite power is [Rothberger](../properties/rothberger.md).

## Proof

Treat finite selections and single selections together. First suppose
the corresponding selection principle for $\omega$-covers holds on $X$.
For an open $\omega$-cover of $X^n$ take all open $V\subseteq X$ such
that $V^n$ lies in some member of the cover. This gives an $\omega$-cover
of $X$. Indeed, for finite $F\subseteq X$ one member contains the finite
set $F^n$, and [finitely many open boxes](omega-selection-finite-powers.md)
give such a $V$ containing $F$. No $V$ can equal $X$.

Do this for each cover in a sequence. Replace each selected $V$ by an
original member containing $V^n$. Given finitely many tuples, one selected
$V$ contains all their coordinates. Thus the selections give an
$\omega$-cover of the power. This implies the ordinary
[Menger](omega-menger-implies-menger.md) or
[Rothberger](omega-rothberger-implies-rothberger.md) property.

Conversely, given a sequence of open $\omega$-covers of $X$, partition
the indices into infinite sets $J_n$, one for each $n\ge 0$. On $J_n$
replace every cover member $U$ by $U^n$. These powers cover $X^n$,
since a tuple has only finitely many coordinates. Make the prescribed
selections there, and for each selected power retain one original
member giving it. Any finite subset of $X$ occurs as the range of
a tuple for some $n$, so one of the members retained on $J_n$ contains
it. $\blacksquare$
