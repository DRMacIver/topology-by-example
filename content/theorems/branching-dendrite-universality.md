---
name: A universality criterion for dendrites
kind: general
status: lean
lean: TopologyByExample.DendriteSpace.exists_embedding_into_branching
references:
- source: nadler-continuum-theory
  locator: 10.37, pp. 183–185; 6.22(e), pp. 97–98
---
## Statement

Let $X$ and $Y$ be [dendrites](dendrite-hereditary-unicoherence.md).
Suppose $Y$ has a nonempty countable set $P$ meeting every nondegenerate
subcontinuum, and $Y\setminus\{p\}$ has infinitely many components for
every $p\in P$. Then $X$ embeds as a closed subset of $Y$.

## Proof

Fix $a\in X$ and a sequence $(x_n)$ with dense range. Let $H_n$ be the
union of $\{a\}$ and the arcs from $a$ to the first $n$ sequence points.
Each step either leaves the hull unchanged or adds the arc from the next
point to its first point on the old hull. The new arc meets the old hull
only at that gate. Mark $a$, all the points $x_n$, and every gate of this
fixed sequence. This is a countable set chosen before the embeddings.
The [first-point retractions](dendrite-first-point-map-continuous.md)
onto $H_n$ converge uniformly to the identity by the argument of
[finite-hull approximation](finite-arc-hull-approximation.md).

Start by mapping $a$ to a point of $P$. Suppose $H_n$ has been embedded
with all its marks sent into $P$. At a new gate, the old image meets only
[finitely many complementary components](finite-arc-cover-puncture-components.md).
Choose an unused component. Its closure contains the removed gate point:
otherwise the component would be both open and closed in the connected
space $Y$. A small connected neighbourhood of the gate therefore meets
this component, and the joining arc stays in that neighbourhood. A
nondegenerate subarc away from the gate meets $P$, giving a short new
arc with its other endpoint in $P$ and with interior disjoint from the
old image.

The inverse image of $P$ is dense in the interior of this target arc,
because every closed nondegenerate subarc meets $P$. Augment the countable
interior source marks to a countable dense subset and apply
[countable dense-set matching](countable-dense-interval-matching.md).
Gluing along the common gate extends the embedding exactly, preserves
all marks, and makes the new arc's image as small as desired.

Composing a finite-hull embedding with its retraction gives a continuous
map on $X$. Extending through finitely many further arcs can change this
map by less than any prescribed total error. Later retractions have
arbitrarily small fibres, and injective hull maps preserve those fibres.
The family of these approximations therefore satisfies the
[small-fibre embedding criterion](small-fiber-embedding-criterion.md).
Its resulting closed embedding is the required map $X\to Y$.
$\blacksquare$
