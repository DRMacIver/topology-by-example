---
name: Countable tightness
aliases: [Countably tight]
role: secondary
cross_ids:
  pi-base: P000081
lean: TopologyByExample.CountablyTightSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyTightSpace_iff
forms:
  noun: countable tightness
  predicate: has countable tightness
  negation: does not have countable tightness
  plural: have countable tightness
  plural_negation: do not have countable tightness
---
## Definition

A space $X$ has **countable tightness** if for every subset $A \subseteq X$ and
every point $x \in \overline{A}$, there is a countable subset $C \subseteq A$
such that $x \in \overline{C}$.
