---
name: 'Strongly zero-dimensional'
aliases: []
role: main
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

In a strongly zero-dimensional space disjoint zero sets can be separated by a clopen set. For [normal](../theorems/normal-strongly-zero-dimensional-implies-ultranormal.md) spaces the same is then true of all disjoint closed sets. A Tychonoff space with the property is [zero-dimensional](zero-dimensional.md), but a [zero-dimensional space need not be strongly zero-dimensional](../spaces/kulesza-space/index.md), even if it is metrizable. Every [ultranormal](../theorems/ultranormal-implies-strongly-zero-dimensional.md) space has the property, and so does every space of [cardinality less than $\mathfrak c$](../theorems/cardinality-less-than-c-implies-strongly-zero-dimensional.md). The [Stone–Čech remainder of the natural numbers](../spaces/stone-cech-remainder/index.md) has a [subspace without the property](../theorems/remainder-clopen-separation.md).
