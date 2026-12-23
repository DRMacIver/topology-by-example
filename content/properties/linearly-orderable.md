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

## Motivation

Linearly orderable topological spaces (LOTS) are the spaces whose topology comes directly from a linear order, generalising the real line, the ordinals, and the lexicographic square. They have strong separation properties: every linearly orderable space is [$T_2$](t2.md), [monotonically normal](monotonically-normal.md), and [hereditarily collectionwise normal](hereditarily-collectionwise-normal.md). At the same time, subspaces of linearly orderable spaces need not be linearly orderable (giving the broader class of generalised ordered spaces, such as the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md)), making orderability a rich source of examples and counterexamples.
