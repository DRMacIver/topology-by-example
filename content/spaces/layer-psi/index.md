---
name: A Ψ-space of coloured layers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LayerPsi.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
forms:
  subject: the Ψ-space of coloured layers
---
## Definition

Write the natural numbers as pairs $(d,k)$ using a fixed bijection
with $\mathbb N^2$. Give $(d,k)$ height $k/(d+1)$. In each layer $d$
the points from $(d,0)$ to $(d,d+1)$ form a finite row running from
height zero to height one.

Consider all red and blue colourings $f$ of the natural numbers making
each $(d,0)$ red and each $(d,d+1)$ blue. Code finite binary strings
by distinct natural numbers. For each $f$ look at the layers indexed by
the codes of its successive finite prefixes. In a subsequence of those
layers [choose adjacent red and blue points](results/adjacent-pairs.md)
in the finite rows so that their heights converge to a common value.
Write $A_f$ for the set of all the points so chosen for $f$.
These sets form an [almost disjoint family](results/almost-disjoint.md).

Add a point $p_A$ for each member $A$ of the family. Keep the natural
numbers isolated and give $p_A$ the basic neighbourhoods
$$
\{p_A\}\cup(A\setminus F),\qquad F\subseteq\mathbb N\text{ finite}.
$$
These form neighbourhood bases since two finite exclusions can be
combined, and all remaining points of a basic neighbourhood are isolated.

## Description

This [Hausdorff](t2.md) space has a [basis of compact open sets](compact-open-basis.md)
and is [zero-dimensional](zero-dimensional.md). Nevertheless the
[continuous height function](results/height.md) has two level sets
that cannot be separated by a clopen set, so the space is
[not strongly zero-dimensional](strongly-zero-dimensional.md).
