---
name: 'Cofinite capture on every row of the grid with tags'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Model.all_rows
---
## Statement

Let $X$ be the [grid with $k$ tags](transversal-cutoff-grid.md).
At every point $x\in X$ there is
[cofinite capture on every row](transversal-all-rows.md).

That is, let $(S_r)_{r\in\mathbb N}$ be countably infinite sets
converging to $x$, possibly overlapping. Suppose that whenever
each $S_r$ is thinned to an infinite $S'_r\subseteq S_r$, some set
converging to $x$ meets every $S'_r$. Then a single set converging to
$x$ contains all but finitely many points of $S_r$ for every $r$.

## Proof

An infinite set cannot converge to an isolated point, so take $x=o$.
We adapt the [argument for the grid with height bounds](transversal-path-full.md)
to each tag separately. The part of a row with a given tag can be
finite or empty, so we apply the hypothesis to thinnings of the
original rows.

Fix a tag $j$. Write $u(p,m)=(j,p,m)$ and $R_r=u^{-1}[S_r]$.
Call $E\subseteq D$ *small* if $R_r\cap E$ is finite for every $r$.

*A common depth for all rows.* Fix a path $z$ and let
$$
 E_n=\{d\in C(z,n):u(d)\notin V_z\}.
$$
These sets decrease with $n$. For any $B$ converging to $o$,
the [convergence criterion](transversal-cutoff-grid.md) shows that
$u^{-1}[B]$ misses some $E_n$. We show that some $E_n$ is small.

For each $r$ take the least $n_r$ with $R_r\cap E_{n_r}$ finite.
It exists by applying the criterion to $S_r$. If $n_r=0$, keep
$S_r$ unchanged. If $n_r>0$, thin $S_r$ to
$u[R_r\cap E_{n_r-1}]$, infinite by minimality and injectivity.
Take $B$ converging to $o$ meeting every resulting row and choose
$n$ such that $u^{-1}[B]$ misses $E_n$. If $n_r>n$, the thinned
row lies in $u[E_n]$, contrary to the hit by $B$. Hence $n_r\le n$
for every $r$, making $E_n$ small.

*One small set for each cone.* Each cone is determined by
a finite binary word, so there are countably many cones. For each
cone $U$ and $\xi<\mathfrak b$ put
$$
 H_\xi(U)=\{(p,m)\in U:m>f_\xi(|p|)\}.
$$
Choose $M(U)$ by the following rule.

* If $U$ is small, put $M(U)=U$.
* Otherwise, if some $H_\xi(U)$ is small, take the least such
  $\xi$ and put $M(U)=H_\xi(U)$.
* In the remaining case put $M(U)=\varnothing$.

For any $\eta$ with $H_\eta(U)$ small, $M(U)$ contains all points
of $H_\eta(U)$ of sufficiently great word length. In the first case
this is immediate. In the second, $\xi\le\eta$ gives
$f_\xi(l)\le f_\eta(l)$ for all sufficiently large $l$ by the
[scale inequalities](bounding-scales.md).

*Capturing the rows at tag $j$.* Enumerate the cones without
repetition. From $R_r$ remove the sets $M(U)$ for the first $r$
cones. Let $A_j$ be the union of these remainders. Each $R_r$
loses only finitely many points. Also $A_j\cap M(U)$ is finite for
every $U$, since only finitely many rows can contribute to it,
each with finite intersection.

For a path $z$ choose $n$ from the common depth argument and put
$U=C(z,n)$. If $\chi(z)=\tau_j$, then $E_n=U$. If $\chi(z)=\tau_a$
with $a\ne j$, then $E_n=\varnothing$. If $\chi(z)=\sigma_\eta$,
then $E_n=H_\eta(U)$. In all cases $M(U)$ contains every point of
$E_n$ of sufficiently great word length. Take a deeper cone at $z$
past this length bound and past every word length in $A_j\cap M(U)$.
It misses $A_j\cap E_n$. This proves that $u[A_j]$ is good.

*Combining the tags.* Take the union of the resulting copies of
$A_j$ over all $j$. This finite union converges to $o$. In each row
it misses only finitely many points per tag and hence only finitely
many in total. $\blacksquare$
