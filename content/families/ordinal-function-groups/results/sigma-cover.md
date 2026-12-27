---
name: 'Hereditary $\sigma$-metacompactness for real functions'
order: 13
status: lean
lean: TopologyByExample.OrdinalFunction.sigma_cover
---
## Statement

For every subspace $S$ of $H_\alpha(\mathbb R)$, every open cover
of $S$ has an open refinement which is a countable union of
point-finite families.

## Proof

*Approximation by steps.* Fix $f\in S$ and $\delta>0$.
If $s<t$ and $f(s)\ne f(t)$, the least $u\in(s,t]$ with
$f(u)\ne f(s)$ is a successor, since continuity rules out a limit
of points with value $f(s)$. Thus some $i\in[s,t)$ satisfies
$f(i)\ne f(i+1)$. In the [finite-cut argument](jumps.md) for
pairs with values at least $\delta/2$ apart, use only cuts at
these genuine jumps. It gives a finite set $F$ of such cuts.
On each resulting interval the oscillation is at most $\delta/2$.
Choose one rational value within $\delta/2$ of some value there.
The resulting step function approximates $f$ everywhere within
$\delta$.

*Refinement.* For each $f$ choose a covering set $U_f$ and
$\rho_f>0$ such that every $g\in S$ uniformly within $\rho_f$ of
$f$ lies in $U_f$. This is possible by finite coordinate tests.
Choose $n$ with $2/(n+1)<\rho_f$ and the approximation above with
$\delta=1/(n+1)$. Choose $k$ so that at every cut of $F$ the
jump of $f$ exceeds $1/(k+1)$ in absolute value.

For each tuple of $n,k,F$ and the ordered rational list so obtained,
choose a representative $h$. Intersect $U_h$ with the open conditions
requiring jumps larger than $1/(k+1)$ at all cuts of $F$. This set
contains every $f$ with that tuple, since $f$ and $h$ are uniformly
within $2/(n+1)$ of one another.

Group these sets by $n,k$ and the rational list. There are countably
many groups. In a fixed group a function $g$ belongs only to sets
whose $F$ is contained in its [finite set of large jumps](jumps.md),
so belongs to only finitely many. $\blacksquare$
