---
name: Fundamental groups of locally orderable spaces with unique sequential limits
kind: implication
hypotheses: [locally-orderable, unique-sequential-limits]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.OrderedRecognition.abelian
---
## Statement

Every [locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
has [abelian fundamental group](../properties/abelian-fundamental-group.md).
In fact, each fundamental group is trivial or infinite cyclic. In the
second case the path component of the basepoint is a clopen circle.

## Proof

Let $p\colon [0,1]\to X$ be a loop. First we show that $p$ is a closed
map. For closed $F\subseteq [0,1]$ choose a countable dense subset $D$
of $p(F)$. A point $x$ in the closure of $p(F)$ is in the closure of
$D$. By [radiality](locally-orderable-implies-radial.md) there is a
well-ordered subset of $D$ converging to $x$. It is countable, so a
cofinal sequence in it converges to $x$ too, allowing a constant sequence
if it has a last element. Lift the sequence to $F$ and pass to a
convergent subsequence. Its limit maps to $x$ by uniqueness of sequential
limits, so $x\in p(F)$.

Put $K=p([0,1])$. For each open $U\subseteq[0,1]$, the set of points
of $K$ whose whole fibre lies in $U$ is open. Disjoint compact fibres
have disjoint open neighbourhoods, so $K$ is Hausdorff. Taking $U$ to
range over finite unions of members of a countable base gives a
countable base for $K$, again by compactness of each fibre. The map to
$K$ is quotient, so $K$ is locally path connected. Indeed the preimage
of each path component of an open set is a union of open path components.

At each point of $K$ take a path connected neighbourhood in $K$ inside
an ordered neighbourhood in $X$. It is convex in that order and thus
carries the order topology. Hence $K$ is locally orderable. If $p$ is
essential, $K$ is nondegenerate and connected, so it has no isolated
point. It therefore has
[half-line charts](locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line.md).
The [compact](compact-connected-one-manifold-characterisation.md)
[classification with boundary](compact-connected-one-manifold-with-boundary-not-manifold-characterisation.md)
leaves an arc or a circle. An arc would contract the loop.

This circle $K$ is closed by the first paragraph. It is also open.
At any point $z$ of $K$ take a subarc containing $z$ in its interior,
inside an ordered neighbourhood of $z$ in $X$. Its two halves are
order intervals meeting only at $z$. Their other endpoints must lie on
opposite sides of $z$, so the subarc contains a neighbourhood of $z$
in $X$. Thus $K$ is the entire path component, and the
[fundamental group of the circle](../spaces/circle/index.md) is
$\mathbb Z$. $\blacksquare$
