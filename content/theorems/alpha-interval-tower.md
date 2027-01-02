---
name: 'The row bounds principle gives an $\aleph_1$-generalised tower of size $\aleph_2$'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.Principle.tower
---
## Statement

The [row bounds principle](alpha-scheduled-bounds.md) implies
that there exists an [$\aleph_1$-generalised tower](alpha-interval-lower.md)
of cardinality $\aleph_2$.

## Proof

*Choosing the infinite sets.* Fix $b,e,g$ witnessing the
principle. It gives [$\mathfrak b=\aleph_1$](alpha-scheduled-cardinals.md).
By the [simultaneous comparison on many lists](alpha-interval-lists.md)
there are $S\subseteq\omega_2$ of size $\aleph_2$, positions
$j_s(k)$ with $e_s(j_s(k))=b(k)$ and a strictly increasing $r$
such that each set
$$
 A_s=\{r(k)\mid g_s(j_s(k))<r(k)\},\qquad s\in S,
$$
is infinite. Let $x_s$ be its strictly increasing enumeration.

*Selecting intervals.* Fix strictly increasing $a:\mathbb N\to\mathbb N$.
For a natural number $n$ and a finite $F\subseteq\omega_2$ put
$$
 L(n,F)=1+\max\bigl(\{n\}\cup\{r(k)\mid b(k)\in F\}\bigr).
$$
The maximum is finite by injectivity of $b$. Use the bound condition
with $h(n,F)=a(L(n,F)+1)$. Obtain the delay function $d$ and,
for each $m$, witnesses $n_m>m,F_m$. Put $\ell_m=L(n_m,F_m)$.
The set $U=\{\ell_m\mid m\in\mathbb N\}$ is infinite since $\ell_m>m$.

*Omission outside countably many labels.* Fix
$s\in S\setminus\bigcup_m F_m$. We show that whenever $m\ge d(s)$
the interval $[a(\ell_m),a(\ell_m+1))$ misses $A_s$.
Suppose $r(k)$ belongs to this intersection. Then
$r(k)\ge a(\ell_m)\ge\ell_m$, so $b(k)\notin F_m$ by the
definition of $\ell_m$.

If $d(b(k))\le n_m$, the bound condition for this label outside
$F_m$ would force $b(k)$ to be outside the base, an impossibility.
Consequently
$$
 n_m<d(b(k))=d(e_s(j_s(k))).
$$
Since $s\notin F_m$ and $d(s)\le m<n_m$, the comparison for
$s$ at position $j_s(k)$ gives
$$
 g_s(j_s(k))\ge h(n_m,F_m)=a(\ell_m+1)>r(k).
$$
This contradicts membership in $A_s$, as $r$ is injective.

The intervals with $m<d(s)$ contribute only finitely many
points. Thus $(x_s)_{s\in S}$ omits intervals, with a countable
exceptional set of indices. The
[countable fibre argument](alpha-interval-fibres.md) gives
$\aleph_2$ distinct functions, and these form the required tower.
$\blacksquare$

With the upper bound on the continuum, this construction gives
[a single family of size continuum meeting two interval requirements](alpha-interval-large.md).
