---
name: Rigid ultrafilter tree of cardinality continuum
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeRigidTree.Space (ℝ)
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle03
forms:
  subject: the rigid ultrafilter tree of cardinality continuum
---
## Definition

Let $A = \mathbb{R}$, the real line, and let the *letters* be the elements of $A \times A \times \mathbb{N}$. The points of the space are the finite lists of letters, the most recent letter first; the children of a list $x$ are the lists $d :: x$. To each list $x$ is assigned an ultrafilter $u_x$ on the letters which extends the product of an ultrafilter on the first coordinate, the cocountable filter on the second and the cofinite filter on the third. The ultrafilters on the first coordinate are chosen so that distinct lists receive ultrafilters $u_x$ with distinct sets $I(u_x)$ of images under maps from the letters to $A$. There are enough such sets. Each extension $u$ of the product filter built on an ultrafilter $v$ has $v$ among its images, by the first projection, and has at most $|A|^{|A|} = 2^{|A|}$ images. If fewer than $|A|$ distinct image sets arose this way, the $2^{2^{|A|}}$ ultrafilters on $A$ would all lie in at most $|A| \cdot 2^{|A|} = 2^{|A|}$ sets, which is impossible; and there are $|A|$ lists. A set $U$ is open when, for every $x \in U$, the set of letters $d$ with $d :: x \in U$ belongs to $u_x$.

## Description

The space is [rigid](rigid.md), [zero-dimensional](zero-dimensional.md), [extremally disconnected](extremally-disconnected.md), [perfectly normal](perfectly-normal.md) and [hereditarily paracompact](hereditarily-paracompact.md), and its [compact subsets are finite](anticompact.md). It is [not Lindelöf](lindelof.md), [not countably tight](countable-tightness.md), [not radial](radial.md) and [meagre in itself](second-category.md). It has [cardinality $\mathfrak c$](cardinality-c.md).
