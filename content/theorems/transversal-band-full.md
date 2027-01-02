---
name: 'Tails of every row in the topology of a fast dominating scale'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.all_rows
---
## Statement

Give $D=\mathbb N^3$ the [topology](transversal-band-topology.md)
of a [fast dominating scale](transversal-fast-scale.md)
$(f_i)_{i<\mathfrak b}$, with distinguished point $y=(0,0,0)$.
Let $(S_r)_{r\in\mathbb N}$ be countably infinite sets converging
to $y$. These rows may overlap.

Suppose that for every choice of infinite $T_r\subseteq S_r$,
one for each $r$, some set converging to $y$ meets every $T_r$.
Then there is one set $B$ converging to $y$ such that
$S_r\setminus B$ is finite for every $r$.

## Proof

A set $A\subseteq D$ converges to $y$ precisely when it is
[good](transversal-band-topology.md). This means that for each $i$
only finitely many $n$ admit a point $(n,k,m)\in A$ satisfying
$k\le f_i(n)$ and $m>f_i(n+1)$. Write
$A(n,k)=\{m\mid(n,k,m)\in A\}$ and put
$$
 L(A)=\{n\mid A(n,k)\text{ is infinite for some }k\}.
$$
We show that finitely many first coordinates account for all
infinite sections in all rows.

*One row.* For a good $A$, choose $k(n)$ with $A(n,k(n))$ infinite
for $n\in L(A)$, taking $k(n)=0$ elsewhere. Some $f_i$ eventually
dominates $k$. For every sufficiently large $n\in L(A)$ we have
$k(n)\le f_i(n)$ and can choose $m\in A(n,k(n))$ with
$m>f_i(n+1)$. Goodness at $i$ therefore makes $L(A)$ finite.

*All rows.* Suppose $L=\bigcup_r L(S_r)$ were infinite. Choose
distinct indices $r_\ell$ and distinct $n_\ell\in L(S_{r_\ell})$.
At each step choose $n_\ell$ outside the finitely many finite sets
$L(S_r)$ for the rows already used, and then choose a row witnessing
$n_\ell\in L$. Take $k_\ell$ with $S_{r_\ell}(n_\ell,k_\ell)$
infinite. Some $f_i$ eventually dominates the function taking
$n_\ell$ to $k_\ell$ and all other arguments to zero.

In row $r_\ell$ retain just the points $(n_\ell,k_\ell,m)$ with
$m>f_i(n_\ell+1)$. These form an infinite set. Leave every other
row unchanged. A set meeting every retained row now fails the
test at $i$ at infinitely many $n_\ell$, contrary to the
hypothesis. Thus $L$ is finite.

*Putting the rows together.* Remove the points with $n\in L$
from every $S_r$. The remaining sets are good and all their
sections are finite. By the
[finite section lemma](transversal-band-finite.md) one good set
contains all but finitely many points of each remaining set.
Adjoin all points with $n\in L$. This adds only finitely many
possible exceptional first coordinates to each test, so the
resulting $B$ is still good. $\blacksquare$

The space therefore satisfies the
[unrestricted full dichotomy](transversal-overlap.md). At $y$ its
thinning hypothesis gives the required conclusion on every row.
No infinite set converges to an isolated point.
