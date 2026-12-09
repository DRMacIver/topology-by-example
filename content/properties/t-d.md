---
name: '$T_D$'
aliases: []
role: secondary
lean: TopologyByExample.TDSpace X
lean_invariant: TopologyByExample.Homeomorph.tdSpace_iff
forms:
  adjective: '$T_D$'
  predicate: 'is $T_D$'
  negation: 'is not $T_D$'
  plural: 'are $T_D$'
  plural_negation: 'are not $T_D$'
---
## Definition

A subset of a topological space $X$ is *locally closed* if it is the intersection of an open set and a closed set. A space $X$ is **$T_D$** if every singleton $\{x\} \subseteq X$ is locally closed.

Equivalently, for every point $x \in X$, the set $\overline{\{x\}} \setminus \{x\}$ is closed: if $\{x\} = U \cap F$ with $U$ open and $F$ closed, then $\overline{\{x\}} \subseteq F$, so $\overline{\{x\}} \setminus \{x\} = \overline{\{x\}} \setminus U$ is closed; conversely, if $\overline{\{x\}} \setminus \{x\}$ is closed, then $\{x\} = \overline{\{x\}} \cap (X \setminus (\overline{\{x\}} \setminus \{x\}))$ is locally closed.
