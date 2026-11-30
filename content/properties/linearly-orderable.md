---
name: Linearly orderable
aliases: [LOTS, linearly ordered topological space, orderable]
role: secondary
cross_ids:
  pi-base: P000133
lean: "∃ o : LinearOrder X, letI := o; OrderTopology X"
lean_invariant: TopologyByExample.Homeomorph.linearlyOrderable_iff
forms:
  adjective: linearly orderable
  predicate: is linearly orderable
  negation: is not linearly orderable
  plural: are linearly orderable
  plural_negation: are not linearly orderable
---
## Definition

A space $X$ is **linearly orderable** if there is a linear order $<$ on $X$
whose order topology is the topology of $X$. The order topology is the topology
with subbase the open rays $\{x : x < a\}$ and $\{x : x > a\}$, $a \in X$. The
finite intersections of open rays, namely $X$ itself (the empty intersection),
the open rays and the open intervals $(a, b) = \{x : a < x < b\}$, form a base.
