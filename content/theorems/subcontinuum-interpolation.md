---
name: 'Interpolating on fewer than $\mathfrak c$ points of a set of size $2^{\mathfrak c}$'
kind: general
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.interpolation
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Write $B=\mathcal P(\mathbb N)$. If $|U|\le 2^{\mathfrak c}$,
there are functions $d_t:U\to B$ indexed by $t\in B$ such that
for every $A\subseteq U$ with $|A|<\mathfrak c$ and every function
$f:U\to B$ some $d_t$ agrees with $f$ throughout $A$.

## Proof

*Distinguishing the points.* Since $|B|=\mathfrak c$, identify the
members of $U$ with distinct subsets of $B$. For every pair of
distinct members of $A$ take one point of $B$ belonging to exactly
one of them. The set $E$ of chosen points has size below
$\mathfrak c$ since $|A|^2<\mathfrak c$. The traces $u\cap E$ for
$u\in A$ are pairwise distinct.

*Recording the values.* A table consists of a set $E\subseteq B$
of size below $\mathfrak c$ and fewer than $\mathfrak c$ pairs
$(S,b)$ with $S\subseteq B$, $|S|<\mathfrak c$ and $b\in B$.
Such a table defines a function whose value at $u$ is the unique $b$
recorded for $S=u\cap E$, or $\emptyset$ if there is no unique value.

There are at most $\mathfrak c$ tables. Indeed any set of size at
most $\mathfrak c$ has at most $\mathfrak c$ subsets of size below
$\mathfrak c$ by the [count of small subsets](alpha-4-branch-families.md)
using $\mathfrak p=\mathfrak c$. This first bounds the possibilities
for $E$ and $S$, and then the number of sets of pairs $(S,b)$.

List the associated functions as $(d_t)_{t\in B}$ with repetitions.
For the set $E$ chosen in the first step and the pairs
$(u\cap E,f(u))$ for $u\in A$, the table gives a function agreeing
with $f$ on $A$. $\blacksquare$
