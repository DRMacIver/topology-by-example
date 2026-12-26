---
name: Counting regular open membership patterns in homeomorphism orbits
kind: general
concerns:
  properties: [countable-pi-weight, finitely-many-orbits, open-orbits, semi-hausdorff, contains-beta-nat]
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.bound
---
## Statement

Suppose $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
or its [orbits are open](../properties/open-orbits.md).
Let $\mathcal B$ be a countable family of nonempty open sets such that
every nonempty open $U$ has some $B\in\mathcal B$ with $B\subseteq\overline U$.
If regular open sets distinguish any two distinct points of $Y\subseteq X$,
then $|Y|\leq\mathfrak c$. A [countable π-base](../properties/countable-pi-weight.md)
is an example of such a family.

## Proof

Take a countable set $S$ meeting every orbit. When the orbits are open they are also
closed, since each complement is a union of other orbits. Each orbit then
contains a member of $\mathcal B$. Take one point from each such member. For every homeomorphism $f$ choose a function
$c_f:\mathcal B\to\mathcal B$ satisfying
$c_f(B)\subseteq\overline{f[B]}$.

If $c_f=c_g$, then $f[U]$ and $g[U]$ meet for every nonempty open $U$.
Choose $B\subseteq\overline U$ from the family. Both images meet every
nonempty relatively open subset of $c_f(B)$ and are open, so they meet
there.

Now let $V$ be regular open. The open set $g[f^{-1}[V]]$ lies in
$\overline V$, for otherwise some nonempty open subset of $f^{-1}[V]$
would have its image under $g$ disjoint from $V$. Consequently
$g[f^{-1}[V]]\subseteq\operatorname{int}\overline V=V$. Interchanging
$f$ and $g$ gives equality. This uses the
[regular open argument for commuting homeomorphisms](semi-hausdorff-abelian-orbits-pi-density-bound.md).
Here the countable family lets us apply it to arbitrary homeomorphisms.

Write each $y\in Y$ as $f(s)$ with $s\in S$. The pair $(s,c_f)$ determines
membership in every regular open set, hence determines $y$. There are at most
$\mathfrak c$ pairs. $\blacksquare$
