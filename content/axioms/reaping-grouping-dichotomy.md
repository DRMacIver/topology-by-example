---
name: 'Reaping, grouping and the $P$-ideal dichotomy'
lean: TopologyByExample.CoverGames.ReapingGroupingDichotomy.{u}
consistency: 'Consistent relative to the existence of a supercompact cardinal, by combining the proper iteration for the dichotomy with preservation of $P$-points and the Miller grouping argument.'
references:
- source: raghavan-todorcevic-2013-dichotomies
  locator: 'Proof of Theorem 43, pp. 20–21'
  note: 'consistency via a related countable support iteration. The joint assertion uses the preservation results below and a forcing axiom restricted to orders preserving one P-point.'
- source: goldstern-judah-shelah-1993-strong-measure-zero
  locator: 'Definition 1.4 and Lemma 1.5, p. 1328'
  note: 'Properness of Miller forcing and preservation of P-points at successor stages.'
- source: blass-shelah-1987-simple-p-points-rk-directed
  locator: 'Lemma 3.2 and Theorem 4.1'
  note: 'Preservation of P-points at limits of arbitrary countable support proper iterations.'
---
## Statement

The first two of the [Miller principles](miller-principles.md) hold
and the [$P$-ideal dichotomy](../theorems/compact-finite-p-ideal-dichotomy.md)
holds on every set.

* **Reaping.** There is a family of at most $\aleph_1$ infinite subsets
  of $\mathbb N$ such that each subset of $\mathbb N$ either contains
  or misses a member.
* **Grouping.** Suppose that for each of at most $\aleph_1$ families
  $\mathcal A$ of subsets of $\mathbb N$ and each $f\colon\mathbb N\to\mathbb N$
  some $A\in\mathcal A$ contains $[n,f(n)]$ for arbitrarily large $n$.
  There is one infinite set almost contained in a member of each family.
* **Dichotomy.** Let $\mathcal I$ be an ideal of countable subsets of
  $X$ containing the finite subsets, in which every sequence has an
  upper bound modulo finite sets. Either some uncountable subset of $X$
  has all its countable subsets in $\mathcal I$, or $X$ is a countable
  union of sets meeting each member of $\mathcal I$ in a finite set.

A [model of all three assertions](../theorems/reaping-grouping-dichotomy-model.md)
is obtained from a supercompact cardinal by preserving a single
$P$-point through a proper forcing iteration.
