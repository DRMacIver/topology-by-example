---
name: 'Finite selections from polarized partitions'
kind: general
concerns:
  properties: [t1, omega-menger, omega-lindelof]
status: lean
lean: TopologyByExample.PolarizedCovers.Polarized.omega_menger
---
## Statement

Every [$T_1$](../properties/t1.md)
[$\omega$-Lindelöf](../properties/omega-lindelof.md) space with the
[polarized partition relation](polarized-omega-covers.md) for
$\omega$-covers is [$\omega$-Menger](../properties/omega-menger.md).

## Proof

Fix a sequence of $\omega$-covers. Each has a countable
$\omega$-subcover, written $(U_{ij})_{j\in\mathbb N}$ for inning $i$.
The space is infinite because an $\omega$-cover must catch every
finite set in a proper member. Hence each $\omega$-cover is itself
[infinite](polarized-omega-blocks.md). Choose distinct points $x_i$.

*Marking the innings.* The sets $U_{ij}\setminus\{x_i\}$ form an
$\omega$-cover $\mathcal U$. They are open by $T_1$, and for any
finite $F$ we may first choose $i$ with $x_i\notin F$ and then
$j$ with $F\subseteq U_{ij}$. The sets $V_n=X\setminus\{x_n\}$ also
form an $\omega$-cover $\mathcal V$. Fix one representation $(i,j)$
for each member of $\mathcal U$.

*Bounding the choices.* For a represented row $(i,j)$ and column
$V_n$ use the three colors
$$
n<i,\qquad n>\max(i,j),\qquad i\le n\le\max(i,j).
$$
On a rectangle of $\omega$-subcovers both the row indices $i$ and
column indices $n$ must be unbounded. Bounded indices would leave
the corresponding finite set of markers uncovered by any single
member. Hence the first two colors occur. Choose such a rectangle
using at most two colors. For each $i$ choose a retained column
index $r(i)>i$. Every retained row of index $i$ has $j<r(i)$,
since the third color is absent. The finite choices $U_{ij}$ with
$j<r(i)$ therefore give an $\omega$-cover. $\blacksquare$
