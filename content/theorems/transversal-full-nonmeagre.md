---
name: 'The full transversal dichotomy and category of the cofinite ideal'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.fullAt_iff_nonmeagre
---
## Statement

For a [converging array](alpha-triple-tails.md) $S=(S_i)$ at $x$,
let $B(S)$ consist of those $I\subseteq\mathbb N$ for which one set
converging to $x$ contains all but finitely many points of $S_i$
for every $i\in I$. Regard $B(S)$ as a subset of Cantor space
$\{0,1\}^{\mathbb N}$ by taking characteristic functions.

The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$ if and only if $B(S)$ is
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) for every
disjoint array $S$ at $x$ for which every thinning has a full
transversal converging to $x$.

## Proof

*Nonmeagreness gives the dichotomy.* Take a disjoint array for
which every thinning admits a converging full transversal. Since
$B(S)$ is hereditary, the [finite block criterion](nonmeagre-hereditary-blocks.md)
applied to the singleton blocks $\{n\}$ gives an infinite member
of $B(S)$. Its witness contains almost all of infinitely many rows.

*The dichotomy gives nonmeagreness.* Fix such an array and take
any pairwise disjoint nonempty finite blocks $F_n$ of indices.
The unions $U_n=\bigcup_{i\in F_n}S_i$ are disjoint converging
rows. After [grouping into blocks](transversal-full-blocks.md)
each thinning still admits a converging full transversal. Indeed,
a converging set meeting each thinned row supplies one by keeping
one point from each intersection.

The full dichotomy at $x$ therefore gives a set $A$ converging
to $x$ with $U_n\setminus A$ finite for infinitely many $n$.
The set
$$
 I=\{i:S_i\setminus A\text{ is finite}\}
$$
belongs to $B(S)$ and contains each of those blocks $F_n$.
The finite block criterion gives nonmeagreness. $\blacksquare$

## Groupwise density

The same argument gives
[groupwise density of the infinite members of the row ideal](transversal-groupwise-ideals.md).
This form is useful for finding sets of indices that work for
several coordinate topologies at once.
