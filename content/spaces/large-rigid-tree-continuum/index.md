---
name: Rigid ultrafilter tree of cardinality continuum
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeRigidTree.Space (ℝ)
  module: TopologyByExample.Spaces.LargeRigidTree
forms:
  subject: the rigid ultrafilter tree of cardinality continuum
---
## Definition

Let $A = \mathbb{R}$, the real line, and let the *letters* be the elements of $A \times A \times \mathbb{N}$. The points of the space are the finite lists of letters, the most recent letter first; the children of a list $x$ are the lists $d :: x$. To each list $x$ is assigned an ultrafilter $u_x$ on the letters which extends the product of an ultrafilter on the first coordinate, the cocountable filter on the second and the cofinite filter on the third. The first coordinates are chosen so that distinct lists receive ultrafilters with distinct sets of images under maps from the letters to $A$; there are enough such sets by a cardinality count. A set $U$ is open when, for every $x \in U$, the set of letters $d$ with $d :: x \in U$ belongs to $u_x$.

## Description

The space is [rigid](rigid.md), [zero-dimensional](zero-dimensional.md), [extremally disconnected](extremally-disconnected.md), [perfectly normal](perfectly-normal.md) and [hereditarily paracompact](hereditarily-paracompact.md), and its [compact subsets are finite](anticompact.md). It is [not Lindelöf](lindelof.md), [not countably tight](countable-tightness.md), [not radial](radial.md) and [meagre in itself](second-category.md). It has [cardinality $\mathfrak c$](cardinality-c.md).
