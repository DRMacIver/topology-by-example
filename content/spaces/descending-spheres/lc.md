---
value: true
status: lean
lean: TopologyByExample.DescendingSpheres.lc
---
At any point other than $p$ the smallest open neighbourhood contracts
to its least point by
[pointwise specialisation](../../theorems/pointwise-specialisation-homotopy.md).

At $p$ it suffices to contract $N_{n+1}$ inside $N_n$ for every $n$.
Define self-maps $s,c$ of $N_n$ fixing every point except the $r_i$
with $i>n$. Put
$$
s(r_i)=r_{i-1},\qquad c(r_i)=t_{i-1}\qquad (i>n).
$$
Both maps preserve the order. In particular the marked points increase
with their indices, and $t_{i-1}$ lies below every $A_j$ with $j\ge i$.
Order preservation gives continuity at points with a smallest open
neighbourhood. At $p$ the map $s$ takes sufficiently late chain points
to arbitrarily late ones, and $c$ takes all of them above $p$.

In the [specialisation order](t0.md) we have
$\mathrm{id}\ge s\le c$. On $N_{n+1}$ we also have
$c\ge\operatorname{const}_p$. Each comparison gives a
[homotopy](../../theorems/pointwise-specialisation-homotopy.md).
Reversing the middle one and joining the three gives the contraction.
$\blacksquare$
