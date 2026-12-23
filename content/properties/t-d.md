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

## Motivation

The $T_D$ axiom lies between [T₀](../theorems/t-d-implies-t0.md) and [T₁](../theorems/t1-implies-t-d.md). It says that each point can be removed from the smallest closed set containing it so that the remainder is still closed. The [Sierpiński space](../spaces/sierpinski-space/index.md) satisfies it but is not T₁. The [right order topology on the reals](../spaces/right-order-reals/index.md) is T₀ but does not satisfy it. For [Alexandrov](../theorems/alexandrov-t0-implies-t-d.md) spaces it is equivalent to T₀. Every [scattered](../theorems/scattered-implies-t-d.md) space and every [door](../theorems/door-implies-t-d.md) space satisfies it.
