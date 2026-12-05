---
name: Linearly orderable
aliases: [LOTS, linearly ordered topological space, orderable]
role: secondary
cross_ids:
  pi-base: P000133
lean: "∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder"
lean_invariant: TopologyByExample.Homeomorph.linearlyOrderable_iff
forms:
  adjective: linearly orderable
  predicate: is linearly orderable
  negation: is not linearly orderable
  plural: are linearly orderable
  plural_negation: are not linearly orderable
---
## Definition

Given a linear order $<$ on a set $X$, the *order topology* is the topology with
subbase the open rays $\{x \in X : x < a\}$ and $\{x \in X : x > a\}$ for
$a \in X$. The finite intersections of open rays, namely $X$ itself (the empty
intersection), the open rays and the open intervals
$(a, b) = \{x \in X : a < x < b\}$, form a base.

A space $X$ is **linearly orderable** if its topology is the order topology of
some linear order $<$ on $X$.
