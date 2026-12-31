---
name: Moving a compact set with small disjoint box covers into a perfect set
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homogeneous]}
status: lean
lean: TopologyByExample.FixedPointIndex.HasSmallChartBoxes.place_in_perfect
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space in which every
point is the image of $0$ under an open embedding $\mathbb R^m\to X$,
for some fixed $m\ge 2$. An *open chart box* is the image under such
an embedding of the open unit ball in the maximum norm. A subset is
*perfect* if it is closed and has no isolated points.

Suppose that $K\subseteq X$ is compact and for every $\delta>0$ it has
a finite cover by pairwise disjoint open chart boxes of diameter less
than $\delta$. For any nonempty perfect set $P\subseteq X$, there is a
homeomorphism $\psi$ of $X$ with $\psi(K)\subseteq P$.

## Proof

We move finite sets into $P$ and then use the box covers to control
the movement of both the homeomorphisms and their inverses.

*Finite sets.* Two given points lie in a
[common chart](manifold-isotopy-move-compact-subset.md). After deleting
finitely many other points this chart remains connected. Indeed in
$\mathbb R^m$ one can join the given points by two line segments
through a point outside finitely many lines, since $m\ge 2$.

In any connected open part of the chart, the homeomorphisms fixing
its complement act transitively. Each orbit is open, since
[small translations with a cutoff](manifold-small-isotopy-nowhere-dense.md)
move any point to each of its near neighbours.

It follows that any finite set can be moved into $P$. Move its points
one at a time, fixing those already placed, since there is always a
fresh point of $P$ available. The same argument works inside any open
chart box meeting $P$, with the complement of the box fixed. Indeed
the open cube is homeomorphic to $\mathbb R^m$, and its intersection
with $P$ in chart coordinates has no isolated points.

*Refinement.* Measure the distance between two homeomorphisms by the
maximum of the uniform distances between the maps and between their
inverses. This is the restriction of the product metric on two copies
of the space of continuous self-maps with the uniform metric. It is
complete, since both inverse identities are closed conditions under
uniform limits.

Say that a homeomorphism $g$ works at scale $\varepsilon>0$ if some
open neighbourhood $U$ of $K$ has the following property. For every
finite subset of $U$ there is a homeomorphism within $\varepsilon$
of $g$ carrying that subset into $P$. The identity works at any scale
larger than the diameter of $X$ by the finite case.

Suppose $g$ works at scale $\varepsilon$ and let $\delta>0$. Cover
$K$ by finitely many disjoint open chart boxes $B_i$ of diameter less
than both $\delta$ and $\varepsilon$. Discard boxes missing $K$. By
compactness and uniform continuity take the boxes so small that they
lie in $U$ and all $g(B_i)$ have diameter less than $\varepsilon$.
Choose $q$ within $\varepsilon$ of $g$ carrying all the box centres
to $P$.

Take a smaller concentric box $W_i$ inside each $B_i$ so that $q(W_i)$
has diameter less than $\delta$. Each $K\cap B_i$ is compact, since its
complement in $K$ is covered by the other boxes. Use a
[radial compression](manifold-isotopy-move-compact-subset.md) in each
box to get a homeomorphism $\sigma$ carrying $K\cap B_i$ into $W_i$,
preserving each $B_i$ and fixing the complement of their union.

Put $g'=q\sigma$. This is within $2\varepsilon$ of $g$. For the
forward estimate compare $q\sigma$ with $g\sigma$ and then with $g$,
using the diameters of $g(B_i)$. For the inverse estimate compare
$\sigma^{-1}q^{-1}$ with $q^{-1}$ and then with $g^{-1}$, using the
diameters of $B_i$.

Now $g'$ works at scale $\delta$. Use the neighbourhood
$\bigcup_i\sigma^{-1}(W_i)$ of $K$. To place a finite subset, apply
$g'$ and then move its images into $P$ inside the disjoint boxes
$q(W_i)$ by the finite case. The change in the forward map is bounded
by the diameters of these boxes, and the change in the inverse map by
the diameters of their preimages under $g'$, each contained in $B_i$.

*Passage to the limit.* Starting with the identity, halve the scale
at each refinement. The resulting homeomorphisms form a Cauchy sequence
by the geometric bound, with limit a homeomorphism $\psi$. At each
stage the image of every $x\in K$ is within the current scale of $P$
by applying the finite condition to $\{x\}$. Since $P$ is closed,
$\psi(x)\in P$. $\blacksquare$
