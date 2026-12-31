---
name: 'A compact subspace with uncountable intersections of open sets'
kind: general
concerns:
  properties: [k2-space, compact, countably-compact, sequential]
status: lean
lean: TopologyByExample.CompactRadialLayers.compact_obstruction
---
## Statement

Let $A$ be a sequentially closed, nonclosed subset of a
[$k_2$-space](../properties/k2-space.md). Suppose $A$ has compact
intersection with every compact set and each continuous map from a
compact Hausdorff space pulls it back to a countably compact set.

Then $A$ contains a nonempty compact subspace $H$ in which every
countable family of nonempty relatively open sets has uncountable
intersection.

## Proof

Take $C,D,p$ from the [open set test](compact-obstruction-countable-opens.md).
Set $H=A\cap C\cap D$, compact by the first assumption and closedness
of $D$. It is nonempty by applying the test to $X$. Every countable
family of open sets meeting $H$ has a common point in $H$.

If there were only countably many such common points in $H$, for each
of them take an open neighbourhood of $p$ missing it. This is possible
since the constant sequence at that point cannot converge to $p\notin A$.
These new open sets all meet $D$ at $p$. Adjoin them to the original
family and apply the same test. There is no common point left in $H$,
a contradiction. $\blacksquare$
