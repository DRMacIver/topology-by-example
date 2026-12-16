---
name: Nonseparable rigid CW complex
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.NonseparableRigidCW.Space
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle07
forms:
  subject: the nonseparable rigid CW complex
---
## Definition

Fix a set $A$ and an injective assignment of an infinite cardinal $\kappa(n, a) > 2^{\mathfrak c}$
to each pair $(n, a) \in \mathbb N \times A$, every one of them smaller than $|A|$. Such a set
exists: let $\gamma$ be the initial ordinal of $2^{2^{\mathfrak c}}$, take an ordinal $\beta$ with
$\beta = \omega_{\gamma + \beta}$, let $A$ have cardinality $\aleph_{\gamma+\beta}$, and label the
pairs injectively by the alephs $\aleph_{\gamma + \alpha}$ with $\alpha < \beta$.

Build a CW complex level by level. Its $0$-cells, and for each $n$ the interior points of its
$n$-cells, are indexed by $A$. At the point with index $(n, a)$ attach $\kappa(n, a)$ cells of
dimension $n + 1$, collapsing the boundary sphere of each to that point. The space carries the
weak topology determined by the characteristic maps of the cells.

## Description

This [CW complex](cw-complex.md) is [rigid](rigid.md): the label of a point is the largest
size of a disjoint family of nonclosed sets each made closed by adjoining that point, so every
homeomorphism preserves labels and fixes every point. The sets of points lying above the
different vertices form an uncountable family of disjoint open sets, so the complex fails the
[countable chain condition](countable-chain-condition.md), is not [separable](separable.md) and is
not [Lindelöf](lindelof.md). It is not [first countable](first-countable.md), and its
$|A|$ vertices make it [larger than $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
