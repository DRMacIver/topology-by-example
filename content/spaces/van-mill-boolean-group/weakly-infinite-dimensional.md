---
value: false
status: lean
lean: TopologyByExample.VanMill.not_weaklyInfiniteDimensional
---
The factor $X=E^{\mathbb N}$ is
[strongly infinite-dimensional](../../theorems/countable-power-closed-arc-dimension.md),
since $E$ is Hausdorff and has a nonconstant path. The same holds for
any subspace $S$ of $X\times X$ meeting every uncountable closed set.

Indeed, suppose $S$ were weakly infinite-dimensional. For any sequence
of disjoint closed pairs $(A_n,B_n)$ in $X$, pull the pairs back to $S$
by the first projection. Choose partitions of $S$ between the respective
pairs with empty total intersection. Write the two open sides of each
partition as traces of open sets $U_n,V_n$ in $X\times X$, in the order
corresponding to $A_n,B_n$. Density of $S$ makes $U_n,V_n$ disjoint.

The closed sets
$$
(A_n\times X)\setminus U_n,\qquad
(B_n\times X)\setminus V_n,\qquad
(X\times X)\setminus\bigcup_k(U_k\cup V_k)
$$
all miss $S$, so each is countable. Choose $y\in X$ outside all their
second projections. On $X\times\{y\}$ the complements of $U_n\cup V_n$
now give partitions between $A_n$ and $B_n$ with empty total intersection.
This would make $X$ weakly infinite-dimensional. Taking $S=H$ gives
the contradiction. $\blacksquare$
