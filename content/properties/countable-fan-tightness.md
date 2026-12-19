---
name: Countable fan tightness
role: secondary
lean: TopologyByExample.FanTightness .fin X
lean_invariant: TopologyByExample.FanTightness.invariant
forms:
  noun: countable fan tightness
  predicate: has countable fan tightness
  negation: does not have countable fan tightness
  plural: have countable fan tightness
  plural_negation: do not have countable fan tightness
---
## Definition

A space $X$ has **countable fan tightness** if, whenever $x\in X$
and $(A_n)_{n\in\mathbb N}$ is a sequence of subsets of $X$ with
$x\in\overline{A_n}$ for every $n$, one can choose finite subsets
$B_n\subseteq A_n$ so that $x\in\overline{\bigcup_n B_n}$.
