---
name: Weakly infinite-dimensional
aliases: [Alexandroff weakly infinite-dimensional]
role: secondary
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace X
lean_invariant: TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff
forms:
  adjective: weakly infinite-dimensional
  predicate: is weakly infinite-dimensional
  negation: is not weakly infinite-dimensional
  plural: are weakly infinite-dimensional
  plural_negation: are not weakly infinite-dimensional
---
## Definition

Given two disjoint closed subsets $A$ and $B$ of a space $X$, a closed set
$L \subseteq X$ is a *partition* between $A$ and $B$ if $X \setminus L$ is the
union of two disjoint open sets $U$ and $V$ with $A \subseteq U$ and
$B \subseteq V$.

A space $X$ is **weakly infinite-dimensional** if for every sequence
$(A_n, B_n)_{n \in \mathbb{N}}$ of pairs of disjoint closed subsets of $X$,
there exist partitions $L_n$ between $A_n$ and $B_n$ such that
$\bigcap_{n \in \mathbb{N}} L_n = \varnothing$.

## Motivation

Weak infinite-dimensionality extends finite-dimensionality to
infinite-dimensional spaces using partitions between disjoint closed sets. Every
[finite-dimensional](finite-dimensional.md) and every
[countable-dimensional](countable-dimensional.md) [normal](normal.md) space is
weakly infinite-dimensional, whereas the Hilbert cube fails the condition,
making it a central dividing line in infinite-dimensional dimension theory.
