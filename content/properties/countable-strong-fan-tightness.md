---
name: Countable strong fan tightness
role: secondary
lean: TopologyByExample.FanTightness .one X
lean_invariant: TopologyByExample.FanTightness.invariant
forms:
  noun: countable strong fan tightness
  predicate: has countable strong fan tightness
  negation: does not have countable strong fan tightness
  plural: have countable strong fan tightness
  plural_negation: do not have countable strong fan tightness
---
## Definition

A space $X$ has **countable strong fan tightness** if, whenever $x\in X$
and $(A_n)_{n\in\mathbb N}$ is a sequence of subsets of $X$ with
$x\in\overline{A_n}$ for every $n$, one can choose points $a_n\in A_n$
so that $x\in\overline{\{a_n:n\in\mathbb N\}}$.
