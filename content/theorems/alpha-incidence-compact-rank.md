---
name: 'Countable rank characterises compact incidence'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.compact_iff_ranked
---
## Statement

Let $S=(S_n)_{n\in\mathbb N}$ be a sequence of subsets of a set $X$.
It has *compact incidence* if for every
[ultrafilter](../glossary/filter-and-ultrafilter.md) $u$ on $X$
the set $\{n:S_n\in u\}$ is finite.

For an [ordinal](../glossary/ordinal-and-cofinality.md) $\beta$,
the array has *incidence rank at most $\beta$* if one can assign
an ordinal $r(z,n)<\beta$ to each occurrence $z\in S_n$ such that

* for each $n$, only finitely many distinct values occur in $S_n$,
* if $z\in S_i\cap S_j$ and $i<j$, then $r(z,j)<r(z,i)$.

The array has compact incidence if and only if it has incidence rank
at most some countable ordinal.

## Proof

*From ranks to compact incidence.* Fix $u$. For each $n$ with
$S_n\in u$, the finite partition by ranks has one part in $u$.
The selected parts for $i<j$ meet, so their values strictly decrease.
There is no infinite strictly decreasing sequence of ordinals.

*From compact incidence to ranks.* Call a finite set $F$ of indices
a *face* if $\bigcap_{n\in F}S_n$ is nonempty. Include $\varnothing$
as a face in any case. There is no infinite strictly increasing
chain of faces under inclusion. Otherwise all the rows indexed by
the union of the chain would have the finite intersection property.
Some ultrafilter would contain every one of these infinitely many
rows.

Give each face $F$ the ordinal
$$
\rho(F)=\sup\{\rho(G)+1:F\subsetneq G,\ G\text{ a face}\}.
$$
This recursion is well founded by the chain condition. Induction
shows that every value is countable, as only countably many faces
occur. For $z\in S_n$ put
$$
r(z,n)=\rho(\{i\le n:z\in S_i\}).
$$
This is strictly below $\rho(\varnothing)$. For fixed $n$ there
are only finitely many subsets of $\{0,\ldots,n\}$. For fixed $z$
the sets strictly increase at each new occurrence, so the ranks
strictly decrease. $\blacksquare$
