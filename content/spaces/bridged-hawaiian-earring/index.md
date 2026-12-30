---
name: Bridged Hawaiian earring
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LineBridges.BridgedEarring.Space
  module: TopologyByExample.Spaces.LineBridges.EarringGroup
forms:
  subject: the bridged Hawaiian earring
---
## Definition

Write the [Hawaiian earring](../hawaiian-earring/index.md)
as a common point $o$ and a family of lines indexed by the
natural numbers. More precisely, by
[inversion](../hawaiian-earring/results/inversion.md) a point
of the $m$th circle other than $o$ corresponds to
$((m+1)/2,t)$ in the plane. Write $z_m(t)$ for this point
of the earring. The earring is the one-point compactification
of the sum of these lines.

Choose an enumeration $(r_j)$ of the rationals without repetition.
List all pairs $(i,j)$ of natural numbers, in increasing order of
$\max(i,j)$, and within each level $k$ in the order
$$
(0,k),\ldots,(k-1,k),(k,0),\ldots,(k,k).
$$
For each pair request the two points $z_{2i}(r_j)$ and
$z_{2i+1}(r_j)$ in that order. Let $d_k$ be request number $k$,
counting from zero. Use the marks
$$
p_{2k}=d_k,\qquad p_{2k+1}=z_{k+2}(\sqrt2).
$$
This interleaving ensures that consecutive marks lie on
different circles and no unordered pair of circles is used
twice. Indeed the circle of $d_k$ has index at most $k$,
and consecutive requests use indices of opposite parity.

Keep the earring open and adjoin points $b_n$ for $n\in\mathbb N$.
When $p_n=z_i(s)$ and $p_{n+1}=z_j(t)$, give $b_n$ the basic
neighbourhoods
$$
\{b_n\}\cup z_i((s-\epsilon,s))\cup z_j((t,t+\epsilon))
\qquad(\epsilon>0).
$$

## Description

The added points have open interval neighbourhoods. The earring
remains a dense open compact subspace. As a neighbourhood of $o$ it
shows that the space is [not $LC^1$](lc-one.md). In fact the space is
[not semilocally simply connected](semilocally-simply-connected.md),
since small loops of the earring still do not contract after the
points are added. The bridges add a
[free factor of countably infinite rank](results/fundamental-group.md)
to the fundamental group of the earring.
The space is [locally metrizable](locally-metrizable.md) and
[locally path connected](locally-path-connected.md), hence
[locally arc connected](../../theorems/locally-hausdorff-locally-path-connected-implies-locally-arc-connected.md).

The marks form a single
[dense row](../../theorems/line-bridges-constant.md), which
makes the space [strongly connected](strongly-connected.md)
and [rigid](rigid.md). It is not [finite-dimensional](finite-dimensional.md),
but a [countable dispersion set](has-countable-dispersion-set.md) makes it
[countable-dimensional](../../theorems/locally-metrizable-locally-compact-lindelof-dispersion-implies-countable-dimensional.md). Any two distinct points are nevertheless joined by an
[embedded arc](arc-connected.md).

Every nonconstant continuous selfmap
[fixes the common point](results/common-fixed-point.md) $o$, so the space has
the [fixed-point property](fixed-point-property.md). Its proper retracts
[are singletons](../../theorems/line-bridges-retracts.md).
