---
name: K-analytic
role: secondary
lean: TopologyByExample.CompactlyAnalytic X
lean_invariant: TopologyByExample.CompactlyAnalytic.invariant
forms:
  adjective: K-analytic
  predicate: is K-analytic
  negation: is not K-analytic
  plural: are K-analytic
  plural_negation: are not K-analytic
---
## Definition

A space $X$ is **K-analytic** if there are compact sets $K_f\subseteq X$, one for each point $f$ of Baire space
$\mathbb N^{\mathbb N}$, such that

- $X=\bigcup_f K_f$, and
- whenever $K_f$ is contained in an open set $U$, there is a neighbourhood $V$ of $f$ with $K_g\subseteq U$ for all $g\in V$.

The sets $K_f$ may be empty. No separation axiom is assumed.
