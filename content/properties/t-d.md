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

The $T_D$ axiom is a low separation axiom lying strictly between [$T_0$](t0.md) and [$T_1$](t1.md), satisfied for example by the [Sierpiński space](../spaces/sierpinski-space/index.md) and all finite $T_0$ spaces. It is the exact condition under which the open-set lattice determines the space up to homeomorphism among $T_D$ spaces, and equivalently under which every point can be recovered from the lattice of open sets by removing a single element. Together with [sobriety](sober.md), it plays a central role in pointless topology and domain theory.
