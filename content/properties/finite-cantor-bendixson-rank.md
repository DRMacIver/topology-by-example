---
name: Finite Cantor-Bendixson rank
aliases: [finite CB-rank, finite Cantor-Bendixson length]
role: secondary
lean: TopologyByExample.FiniteCantorBendixsonRankSpace X
lean_invariant: TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff
forms:
  noun: finite Cantor-Bendixson rank
  predicate: has finite Cantor-Bendixson rank
  negation: does not have finite Cantor-Bendixson rank
  plural: have finite Cantor-Bendixson rank
  plural_negation: do not have finite Cantor-Bendixson rank
---
## Definition

For a subset $S$ of a topological space $X$, let $S'$ denote its
*Cantor-Bendixson derivative*, consisting of the points of $S$ that are not
isolated in the subspace $S$ (equivalently, the points $x \in S$ that lie in
$\overline{S \setminus \{x\}}$). Define the finite iterates inductively by
$X^{(0)} = X$ and $X^{(n+1)} = (X^{(n)})'$.

A space $X$ has **finite Cantor-Bendixson rank** if $X^{(n)} = \varnothing$ for
some natural number $n$. Every such space is [scattered](scattered.md), whereas a
scattered space may require transfinite iterations to exhaust.

## Motivation

Removing the isolated points of a space, and repeating the process, exhausts every [scattered](../theorems/finite-cantor-bendixson-rank-implies-scattered.md) space, possibly after transfinitely many steps. Finite rank means that finitely many steps suffice. Every [discrete](../theorems/discrete-implies-finite-cantor-bendixson-rank.md) space has this property, as does the space consisting of a convergent sequence and its limit, which needs two steps. Spaces of finite rank are [D-spaces](../theorems/finite-cantor-bendixson-rank-implies-van-douwen-d-space.md), which scattered spaces in general are not: the [ordinal space $\omega_1$](../spaces/omega-one/index.md) is an example.
