---
value: false
status: lean
lean: TopologyByExample.TaggedLevels.Space.not_full
---
Use the pairwise disjoint levels
$$
L_n=\{(1,s,k)\mid |s|=n,\ k\in\mathbb N\}.
$$
Each is countably infinite and [converges to $0$](results/convergence.md),
since each $C_f$ meets it in exactly one point.

*Every infinite thinning admits a convergent transversal.*
Let $T_n\subseteq L_n$ be infinite for each $n$. The set $M_n$ of last
coordinates in $T_n$ is infinite because there are only $2^n$ words of
length $n$. By the [choice of $S$](../../theorems/unbounded-family-different-selections.md)
take $m(n)\in M_n$ eventually different from each $f\in S$.
Choose $a_n\in T_n$ with last coordinate $m(n)$. For a fixed $f$,
membership $a_n\in C_f$ forces $m(n)=f(n)$. Thus
$\{a_n\mid n\in\mathbb N\}$ meets every trace finitely and converges to $0$.

*No convergent set contains almost all points of infinitely many levels.*
Otherwise let $A$ be such a set converging to $0$. For each $n$ choose
$j(n)>n$ with $L_{j(n)}\setminus A$ finite. Let $g(n)$ bound the last
coordinates of the missing points, taking $0$ if there are none.
For each $f\in S$, only finitely many levels have their point of
$C_f$ on the first tag in $A$. Since $j(n)>n$, eventually the point
$(1,w_f(j(n)),f(j(n)))$ is missing. Hence
$$
f(n)\le f(j(n))\le g(n)
$$
eventually for each $f\in S$, contrary to unboundedness.
Both alternatives of the [full dichotomy](../../properties/full-transversal-dichotomy.md)
therefore fail at $0$. $\blacksquare$
