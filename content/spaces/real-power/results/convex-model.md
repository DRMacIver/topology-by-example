---
name: 'A compact model for the space of real sequences'
order: 31
status: lean
lean: TopologyByExample.Banach.homeomorph_realPower_of_model
---
## Statement

Let $E$ be an infinite-dimensional real Banach space, that is, a complete
normed real vector space of infinite dimension. Let $L:E\to F$ be a
continuous linear injection into a normed real vector space. Suppose
$U\subseteq E$ is nonempty, open and convex, and
$K=\overline{L(U)}$ is compact in $F$.

Let a [completely metrizable](../../../properties/completely-metrizable.md)
space $X$ be embedded in $K$ with image $A$ disjoint from $L(U)$.
If continuous maps $K\to A$ approximate the identity of $K$ uniformly,
then $X$ is homeomorphic to $\mathbb R^{\mathbb N}$.

## Proof

The compact metric space $K$ has a countable base, using finite
$1/n$-nets for positive integers $n$. It is convex, and the differences
of its points span a space containing $L(E)$, since $U-U$ contains
a ball about zero. Continuous linear functionals separate points of
$F$ by the Hahn–Banach theorem. Thus $K$ is a
[Hilbert cube](../../hilbert-cube/results/compact-convex.md).

We show that $K\setminus A$ is an
[absorbing boundary](absorbing-boundaries.md). It is a countable union
of compact sets because
[$A$ is a $G_\delta$ in $K$](../../../theorems/completely-metrizable-subspace-g-delta.md).
The approximation from $A$ is a hypothesis. It remains to approximate
the identity by embeddings into $K\setminus A$ fixing a prescribed
compact subset $C$ of $K\setminus A$.

*Choosing a lift.* Fix $\varepsilon>0$. For $z\in V=K\setminus C$ put
$r(z)=\min(\varepsilon,d(z,C))$, using $r=\varepsilon$ if $C$ is empty.
We seek a continuous injection $u:V\to E$ satisfying
$$
u(z)\in U,\qquad \lVert L(u(z))-z\rVert<r(z).
$$
The allowed values are nonempty by density, form a convex set, and each
choice remains valid in a neighbourhood of $z$. Hence there is a
continuous choice. Indeed, refine these neighbourhoods by a locally
finite open cover, using
[paracompactness](../../../theorems/metrizable-implies-paracompact.md).
Average the associated choices with weights proportional to distance
from the complement of each member, using weight $1$ before normalisation
for a member equal to $V$. The sum is locally finite and positive.

*Separating points.* The space of continuous maps $V\to E$, with uniform
convergence on compact sets, is completely metrizable. For example, take
the sum with weights $2^{-n}$ of the supremum distances truncated at $1$
on $\{z:r(z)\ge 1/n\}$, for $n\ge1$, using zero on empty sets.
These compact sets have interiors covering $V$, so the sum separates
maps, satisfies the triangle inequality term by term and gives the
stated topology. A Cauchy sequence converges uniformly on each such
set by completeness of $E$, and the limits agree and are continuous
on the covering interiors. The two displayed conditions on each
compact set are open conditions by compactness. The space of choices
is therefore [completely metrizable](../../../theorems/g-delta-completely-metrizable.md).

For disjoint compact subsets $P,R$ of $V$, the choices with
$u(P)\cap u(R)=\varnothing$ form an open dense set. Openness follows
from compactness. For density, take a continuous scalar function equal
to $1$ on $P$ and supported in a compact neighbourhood disjoint from
$R$, using distance from $P$ with a small cutoff. Empty sets need no
perturbation. Add this function times a small vector $v$ to $u$.
Compactness of the support ensures that every sufficiently small
perturbation is allowed. Choose $v$ outside the compact set
$u(R)-u(P)$. Such vectors exist arbitrarily close to zero because no
compact set in $E$ contains a ball of positive radius. Indeed, in the
closed unit ball choose successive unit vectors at distance greater
than $1/2$ from the span of
their predecessors. For each step subtract from a point outside that
closed finite-dimensional span a point of the span within twice the
distance to it, and normalise. The sequence has no convergent subsequence.

A countable base of $V$ with compact closures in $V$ exists by taking
balls of sufficiently small positive rational radius about points of
a countable dense set. Apply the
[Baire category theorem](../../../theorems/completely-metrizable-implies-baire.md)
to the disjoint pairs of these closures. They separate any two points,
so some choice $u$ is injective.

*Restoring the fixed set.* Use $L\circ u$ on $V$ and the identity on $C$.
The error bound gives continuity at $C$ and prevents points of $V$ from
mapping into $C$. The resulting continuous injection is an embedding
by compactness, with image in $L(U)\cup C$ and error less than
$\varepsilon$. This proves absorption. Its
[complement](absorbing-boundaries.md) $A$, and hence $X$, is homeomorphic
to $\mathbb R^{\mathbb N}$. $\blacksquare$
