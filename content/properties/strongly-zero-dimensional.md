---
name: 'Strongly zero-dimensional'
aliases: []
role: secondary
cross_ids:
  pi-base: P000217
lean: TopologyByExample.StronglyZeroDimensionalSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyZeroDimensional_iff
forms:
  adjective: 'strongly zero-dimensional'
  predicate: 'is strongly zero-dimensional'
  negation: 'is not strongly zero-dimensional'
  plural: 'are strongly zero-dimensional'
  plural_negation: 'are not strongly zero-dimensional'
---
## Definition

A space $X$ is **strongly zero-dimensional** if any two disjoint
zero sets $A,B$ admit a clopen separator, a clopen set $U$ with
$A \subseteq U$ and $B \subseteq X \setminus U$. A *zero set* is the
inverse image of $\{0\}$ under a continuous real-valued function.

## Motivation

Strong zero-dimensionality is the covering-dimension formulation of zero-dimensionality ($\dim X = 0$ for Tychonoff spaces), strengthening [zero-dimensionality](zero-dimensional.md) by separating disjoint zero sets rather than merely points from closed sets. Every [Lindelöf](lindelof.md) zero-dimensional space is strongly zero-dimensional, and for [normal](normal.md) spaces strong zero-dimensionality coincides with the vanishing of the large inductive dimension $\operatorname{Ind} X$. It is the exact condition under which the Stone–Čech compactification $\beta X$ of a Tychonoff space is zero-dimensional.
