---
name: Products with compact labels over the Polish biconnected space
kind: transfer
operator: polish-lipham-port-product
axioms: [vidnyanszky-coanalytic-induction]
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.nondegenerate]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.t1]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.biconnected]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.has-dispersion-point]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.has-countable-dispersion-set]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.lindelof]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.paracompact]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.baire]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.sigma-compact]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.locally-connected]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.has-isolated-point, ~result.homogeneous, result.separable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.separable, arg1.separable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.first-countable, arg1.first-countable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.first-countable, result.first-countable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.t2, arg1.t2]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.t2, result.t2]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.perfectly-normal, result.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamPortProducts.profile
lean_proof: >-
  let P := fun (_ : CompactSpace X) (_ : T1Space X) (_ : TotallyDisconnectedSpace X)
    (_ : BaireSpace X) ↦ TopologyByExample.LiphamPortProducts.profile X a1 true
  ⟨fun a b c d ↦ (P a b c d).nt, fun a b c d ↦ (P a b c d).t1,
  fun a b c d ↦ (P a b c d).bic, fun a b c d ↦ (P a b c d).free,
  fun a b c d ↦ (P a b c d).cds, fun a b c d ↦ (P a b c d).lind,
  fun a b c d ↦ (P a b c d).para, fun a b c d ↦ (P a b c d).cat.mpr rfl,
  fun a b c d ↦ (P a b c d).sigma, fun a b c d ↦ (P a b c d).localConn,
  fun a b c d ↦ (P a b c d).symm, fun a b c d ↦ (P a b c d).sep,
  fun a b c d ↦ ((P a b c d).first a).mp, fun a b c d ↦ ((P a b c d).first a).mpr,
  fun a b c d ↦ (P a b c d).t2.mp, fun a b c d ↦ (P a b c d).t2.mpr,
  fun a b c d ↦ (P a b c d).pn.mp, fun a b c d ↦ (P a b c d).pn.mpr⟩
---
## Statement

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
For a nonempty compact [totally disconnected](../properties/totally-disconnected.md)
$T_1$ [Baire](../properties/baire.md) space $X$, the
[port product of the Polish biconnected space with $X$](../operators/polish-lipham-port-product.md)
has the following properties.

- It is a nondegenerate $T_1$ [biconnected](../properties/biconnected.md) space with
  a [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and no [dispersion point](../properties/has-dispersion-point.md).
- It is Lindelöf, paracompact and Baire. It is neither $\sigma$-compact nor locally connected.
- It is Hausdorff, first countable or perfectly normal exactly when $X$ has the
  corresponding property. Its separability implies separability of $X$.
- If $X$ has an isolated point and the port product is homogeneous, the port product is separable.

## Proof

Write $M$ for the [Polish biconnected space](../spaces/polish-biconnected-vl/index.md),
$K$ for its marks and $Z$ for the port product. Let $q:M\times X\to Z$ be the
quotient map and $\pi:Z\to M$ the projection.

*The maps.* The saturation of a closed set $F\subseteq M\times X$ adds just the fibres over
$K\cap\operatorname{pr}_1(F)$, a closed set since $K$ is closed and discrete.
Thus $q$ is closed, so $Z$ is $T_1$. Over $M\setminus K$ the map $q$ restricts to a
homeomorphism onto an open subspace $G$ of $Z$. Each fibre there is a closed copy of $X$.
The map $\pi$ is a continuous open surjection, since $\pi q$ is projection on the
first coordinate. It is closed as well, since $X$ is compact. In particular, at a point
over a mark $k$ the sets $\pi^{-1}(U)$ for neighbourhoods $U$ of $k$ form a neighbourhood
base. For an open neighbourhood $W$ of that point take $U=M\setminus\pi(Z\setminus W)$.

*Connected sets.* The copies $q(M\times\{x\})$ are homeomorphic to $M$ by projection,
cover $Z$ and meet at each mark, so $Z$ is connected and nondegenerate. No single point
can disperse a copy since $M$ has [no dispersion point](../spaces/polish-biconnected-vl/has-dispersion-point.md).
All fibres of $\pi$ are totally disconnected, so nondegenerate connected subsets have
nondegenerate connected images. Any two such images
[meet at a mark](../spaces/polish-biconnected-vl/biconnected.md). Its fibre is a singleton,
so the original sets meet there too. This proves biconnectedness and, by applying the same
argument to a set twice, shows that $\pi^{-1}(K)$ disperses $Z$.
Local connectedness would imply [hyperconnectedness](t1-locally-connected-biconnected-implies-hyperconnected.md),
but disjoint nonempty open sets pull back from $M$.

*Coverings.* For every fibre of $\pi$ take finitely many members of a given open cover
of $Z$ covering that fibre. Since $\pi$ is closed, their union contains the inverse
image of a neighbourhood of the corresponding point in $M$. These neighbourhoods
have a countable subcover since $M$ is second countable. The associated finite
families give a countable subcover of $Z$. They also yield a locally finite open
refinement. Take a [locally finite open refinement](metrizable-implies-paracompact.md)
of the neighbourhood cover of $M$. For each member take its inverse image and intersect
with the associated finite family. These intersections cover $Z$ and are locally finite
by continuity and finiteness of each family. Finally, $Z$ cannot be $\sigma$-compact,
since otherwise $M$ would be $\sigma$-compact and hence
[have at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md).

*Separation and first countability.* Each of Hausdorffness,
first countability and perfect normality passes to a closed copy of $X$.
The product topology on $G$ and the neighbourhood bases over $K$ give first
countability if $X$ is first countable. When $X$ is Hausdorff, use disjoint open
sets in $G$ for distinct points in the same fibre, and inverse images of disjoint
open sets in $M$ for points in different fibres.

*Perfect normality.* Suppose $X$ is perfectly normal. Then it is Hausdorff and
[hereditarily Lindelöf](lindelof-perfectly-normal-implies-hereditarily-lindelof.md).
The product $M\times X$ is hereditarily Lindelöf too. To cover a subspace by open
rectangles, we may use a fixed countable base in the first coordinate. Group the
rectangles by this coordinate. Within each group the second coordinates have a
countable subfamily with the same union. The corresponding rectangles over all
groups give a countable subcover. Hereditary Lindelöfness passes to the continuous
image $Z$ by lifting covers of subspaces to their inverse images. Since $Z$ is
paracompact Hausdorff it is regular, so it is
[perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md).

*Category.* The subspace $G$ is dense because $M$ has no isolated points and $K$ is
closed and discrete. The product $M\times X$ is Baire. Indeed, for a sequence of dense
open sets $U_n$ and a countable base of nonempty open sets $V_i$ in $M$, each projection
of $U_n\cap(V_i\times X)$ onto $X$ is open dense. Their intersection is dense. For
each $x$ in this intersection the sections of all $U_n$ at $x$ are open dense in $M$.
Since $M$ is Baire their intersection meets every nonempty open subset of $M$.
Thus $\bigcap_n U_n$ meets every nonempty open rectangle. It follows that $G$ is Baire
as an open subspace of the product and [so is $Z$](baire-dense-open-subspace.md).

*Separability and homogeneity.* If $Z$ is separable, then so is the open set $G$,
which maps continuously onto $X$. An isolated point $x$ of $X$ gives a
nonempty open set $q((M\setminus K)\times\{x\})$ in $Z$ homeomorphic to a subspace
of the second countable space $M$. If $Z$ is homogeneous, images of this separable
open set by homeomorphisms cover $Z$. Take a countable subcover and unite countable
dense sets from its members. $\blacksquare$
