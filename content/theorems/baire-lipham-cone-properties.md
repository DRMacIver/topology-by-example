---
name: Cone blow-ups of Baire Lipham spaces under coanalytic induction
kind: transfer
operator: baire-lipham-cone
axioms: [vidnyanszky-coanalytic-induction]
clauses:
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.nondegenerate]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.t1]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.biconnected]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.has-dispersion-point]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.separable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.baire]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.sigma-compact]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.locally-connected]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.homogeneous, arg1.locally-metrizable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.t2, arg1.t2]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.t2, result.t2]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.regular, arg1.regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.regular, result.regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.completely-regular, arg1.completely-regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.completely-regular, result.completely-regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.normal, arg1.normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.normal, result.normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.perfectly-normal, result.perfectly-normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.first-countable, arg1.first-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.first-countable, result.first-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.second-countable, arg1.second-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.second-countable, result.second-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.lindelof, arg1.lindelof]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.lindelof, result.lindelof]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.paracompact, arg1.paracompact]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.compact, result.paracompact]
status: lean
lean: TopologyByExample.LiphamCategoryCones.properties
lean_proof: >-
  let P := fun (_ : Nontrivial X) (_ : TopologicalSpace.SeparableSpace X)
    (_ : T1Space X) (_ : TotallyDisconnectedSpace X) ↦
    TopologyByExample.LiphamCategoryCones.properties X
      (TopologyByExample.LiphamCategoryCones.models a1 true)
  ⟨fun a b c d ↦ (P a b c d).nt, fun a b c d ↦ (P a b c d).t1,
  fun a b c d ↦ (P a b c d).bic, fun a b c d ↦ (P a b c d).free,
  fun a b c d ↦ (P a b c d).disp, fun a b c d ↦ (P a b c d).sep,
  fun a b c d ↦ (P a b c d).category.mpr rfl,
  fun a b c d ↦ (P a b c d).sigma, fun a b c d ↦ (P a b c d).localConn,
  fun a b c d ↦ (P a b c d).symm,
  fun a b c d ↦ (P a b c d).t2.mp, fun a b c d ↦ (P a b c d).t2.mpr,
  fun a b c d ↦ (P a b c d).reg.mp, fun a b c d ↦ (P a b c d).reg.mpr,
  fun a b c d ↦ (P a b c d).creg.mp, fun a b c d ↦ (P a b c d).creg.mpr,
  fun a b c d ↦ (P a b c d).normal.mp, fun a b c d ↦ (P a b c d).normal.mpr,
  fun a b c d ↦ (P a b c d).perfect.mp, fun a b c d ↦ (P a b c d).perfect.mpr,
  fun a b c d ↦ (P a b c d).first.mp, fun a b c d ↦ (P a b c d).first.mpr,
  fun a b c d ↦ (P a b c d).second.mp, fun a b c d ↦ (P a b c d).second.mpr,
  fun a b c d ↦ (P a b c d).lind.mp, fun a b c d ↦ (P a b c d).lind.mpr,
  fun a b c d ↦ (P a b c d).para, fun a b c d ↦ (P a b c d).compact⟩
---
## Statement

For every nondegenerate separable totally disconnected $T_1$ space $X$,
under [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md),
the [cone blow-up](../operators/baire-lipham-cone.md) with fibre $X$ has
the following properties.

- It is a nondegenerate separable $T_1$ [biconnected](../properties/biconnected.md)
  [Baire](../properties/baire.md) space with a
  [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and no [dispersion point](../properties/has-dispersion-point.md).
- It is neither $\sigma$-compact nor locally connected.
- It is Hausdorff, regular, completely regular, normal, perfectly normal,
  first countable, second countable or Lindelöf exactly when $X$ has the corresponding property.
- Paracompactness passes from the blow-up to $X$. If $X$ is compact the blow-up is paracompact.
  Homogeneity of the blow-up implies [local metrizability](../properties/locally-metrizable.md) of $X$.

## Proof

The [Polish biconnected space](../spaces/polish-biconnected-vl/index.md)
supplies a Baire model $M$. Its
[marks](../spaces/polish-biconnected-vl/biconnected.md) have the required
intersection property, and all finite deletions leave it connected.
We give the argument for an arbitrary model as in the definition, keeping
track of category in both directions.

*The graph and fibre.* Write $G$ for the open graph and $F$ for the closed copy
of $X$ above $p$. The projection $\pi$ onto $M$ restricts to a homeomorphism
of $G$ onto $M\setminus\{p\}$ by continuity of the curve. At a point of $F$
with coordinate $x$ a neighbourhood base consists of the sets $N(V,\varepsilon)$
with $V$ open about $x$ and $0<\varepsilon<1$. Each consists exactly of the points of $F$
with coordinate in $V$ and the points of $G$ whose distance coordinate
$d(y,p)$ is below $\varepsilon$, whose cone height exceeds $1-\varepsilon$
and whose ray is indexed by a member of $V$.

Every such set meets $G$. Indeed, $d(y,p)$ takes every sufficiently small
positive value by connectedness, and on arbitrarily small intervals the
curve reaches height one on a ray indexed by a member of $V$.
Thus $G$ is dense. It is connected and separable, hence so is the blow-up.
Since $M$ has no isolated points, $G$ is homeomorphic to a dense open
subspace of $M$. A space is Baire exactly when a
[dense open subspace is Baire](baire-dense-open-subspace.md), so the
blow-up and $M$ agree on this property.

*Connected subsets.* The fibres of $\pi$ are totally disconnected.
Thus a nondegenerate connected subset projects to a nondegenerate
connected set. Two such images meet at a point of $K$, whose preimage
is a singleton. This proves biconnectedness and shows that the countable
set $\pi^{-1}(K)$ disperses the space. After removal of any point, the
remaining graph is still connected and nondegenerate, being a copy of
$M$ with at most two points removed.

The blow-up cannot be $\sigma$-compact since then $M$ would be
[$\sigma$-compact and hence degenerate](sigma-compact-t2-normal-biconnected-implies-subsingleton.md).
Nor can it be locally connected. The open metrizable graph contains
disjoint nonempty open sets. In a locally connected space these would
contain disjoint nonempty connected open subsets. Neither could be a
singleton, since the space is connected, nondegenerate and $T_1$.

*Subspaces and products.* The uniform-height cone preserves
[$T_1$](uniform-cone-t1.md), [Hausdorffness](uniform-cone-t2.md),
[regularity](uniform-cone-regular.md), [complete regularity](uniform-cone-completely-regular.md),
[first countability](uniform-cone-first-countable.md) and
[second countability](uniform-cone-second-countable.md).
These pass to the product with $M$ and then to the blow-up. The graph
is second countable, so if $X$ is Lindelöf the two subspaces $G,F$
have Lindelöf union. All the properties claimed to pass to $X$ are
inherited by the closed subspace $F$. If the blow-up is homogeneous,
every point has an open metrizable neighbourhood by translation of $G$.
Intersecting these neighbourhoods with $F$ proves the assertion about $X$.

*Compact fibre.* Suppose $X$ is compact. In any open cover finitely many
members suffice to cover $F$. Their union $W$ contains a closed neighbourhood
$H$ of $F$. Indeed, lift $W$ to an ambient open set containing the entire
fibre at $(p,1)$ of the map $(y,z)\mapsto(y,\operatorname{height}(z))$.
This map is closed since the uniform cone is compact and the height coordinate
is Hausdorff. To see this, intersect the product of the ambient closed set
and the height line with the closed graph of height, then project out the
compact cone coordinate. Take a closed neighbourhood of $(p,1)$ missing the
image of the complement of the ambient open set. Its preimage restricted
to the blow-up gives $H$.

Refine the cover on the metrizable open graph by a locally finite open cover.
Remove $H$ from each member of this refinement. The resulting sets remain
locally finite on the graph and miss a neighbourhood of $F$. Adjoining the
finitely many original members covering $F$ gives a locally finite open
refinement of the whole cover.

*Normality.* Suppose $X$ is normal and $A,B$ are disjoint closed sets in the
blow-up. Separate their traces on $F$ by disjoint open sets $U_A,U_B$ of $X$.
For each point of $A\cap F$ take $N(V,\varepsilon)$ missing $B$ with
$V\subseteq U_A$ and $\varepsilon<1/2$. Let $W_A$ be the union of the
corresponding $N(V,\varepsilon/2)$, and form $W_B$ symmetrically.
These open sets are disjoint.

A graph point in $\overline{W_A}$ has positive distance coordinate $s$
and height $t\ge 3/4$. Its ray is constant in a graph neighbourhood,
since $s$ is interior to an oscillation interval. Take a nearby point
in $W_A$ on that ray with distance coordinate above $s/2$ and, if $t<1$,
height below $(1+t)/2$. Membership in a half-sized neighbourhood then
gives $s<\varepsilon$ and $t>1-\varepsilon$ for its original
$N(V,\varepsilon)$. This original neighbourhood contains the graph
point and misses $B$, so the point lies outside $B$. Thus $B\cap G$ avoids $\overline{W_A}$,
and symmetrically $A\cap G$ avoids $\overline{W_B}$. Separate the
closed traces on $G$ by disjoint open sets in $G$. Remove the opposite
closures from these sets and adjoin $W_A,W_B$ respectively.

Finally, if $X$ is perfectly normal, each closed set has a $G_\delta$
trace on $G$ and one on $F$. Both subspaces are $G_\delta$ in the
blow-up, since $G$ is open and $F=\pi^{-1}(\{p\})$. The union of the
two traces is therefore $G_\delta$. $\blacksquare$
