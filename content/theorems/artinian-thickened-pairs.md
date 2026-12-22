---
name: Thickening the nonclosed points of a paired Artinian extension
kind: general
concerns:
  properties: [artinian, finite, t0, connected, compact, ultraconnected,
    has-isolated-point, has-closed-point, coherent, has-cut-point, collectionwise-hausdorff,
    extremally-disconnected, dim-at-most-one, fixed-point-property,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers,
    rigid, abelian-homeomorphism-group, finite-homeomorphism-group,
    torsion-homeomorphism-group, h-space, contractible, pointed-contractions]
  operators: [two-pole-extension]
status: lean
lean: TopologyByExample.TipProduct.crown
---
## Statement

Let $X$ be an infinite, noncompact, [ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) T₀ space with exactly two
isolated points. Let $F$ be a nonempty connected finite T₀ space
with the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
Take the [paired extension](artinian-paired-endpoints.md)
$Y=E_k(X)$ with $k=|F|+1$. Replace its nonclosed points by copies
of $F$, retaining the two closed tips, as in the
[product with collapsed fibres](tip-product-homotopy.md).
Call the result $E$.

Then $E$ is a compact connected Artinian T₀ space of cardinality
$|Y|=|X|$, with closed points and no cut point. It has
[dimension at most one](../properties/dim-at-most-one.md) and
fails coherence, collectionwise Hausdorffness, extremal
disconnectedness and the fixed-point property. Every isolated
point specialises to a distinct nonclosed point.

The [two-pole extension](../operators/two-pole-extension.md) of
$F$ is a retract of $E$ by a homotopy equivalence. Hence they
agree on [algebraic properties](artinian-finite-algebraic-retract.md),
contractibility and existence of an H-space structure. Pointed
contractions at every point pass from $E$ to the retract.

The homeomorphism group of $E$ is the direct product of those
of $F$ and $Y$. The spaces $E$ and $Y$ agree on the homeomorphism
fixed-point property. Every point stabiliser in $E$ is nontrivial
exactly when this holds throughout at least one of $F$ and $Y$.

## Proof

Order points by $u\le v$ when $v\in\overline{\{u\}}$. In $Y$ the
points below both tips consist of $X$ and its added predecessors.
These form an ultraconnected space since any two points lie below
old points, which have a common specialisation in $X$. The only
other nonclosed points are the two links. Each link lies above
its own isolated point of the original $X$ and precisely the added
predecessors of that point. Thus the greatest predecessor condition
in the [retraction theorem](tip-product-homotopy.md) holds.
The nonclosed subspace $D$ is connected, since both links are
joined to its connected common part.

The projection $E\to Y$ has a continuous section at each $x\in F$.
The natural map $F\times Y\to E$ is continuous and onto, as it
preserves specialisation between Alexandrov spaces. Thus $E$ is
connected, compact and Artinian, with the stated cardinality.
The open product is T₀, and the two tips have closed singletons.
Preimages of compact sets under the projection are compact, being
finite unions of section images. Preimages of saturated sets are
saturated too. If $E$ were coherent, intersecting such preimages
and projecting back would give coherence of $Y$. Likewise if $E$
were extremally disconnected, then for each open $U\subseteq Y$,
pulling the closure of its preimage back along any section would
give an open set equal to $\overline U$. A fixed-point-free map
of $Y$ gives one of $E$ by projection and section.

Each point of $E$ lies below at least one of its two tips. Thus
from every open cover one can choose at most two members covering
the space. The tips share a predecessor, so they have no disjoint
neighbourhoods. Removing any one point leaves a union of section
images, each with at most one point removed. They remain connected
since $Y$ has no cut point, and all contain a surviving tip.

The [initial chains](product-parallel-initial-chains.md) in $Y$
have length $|F|+3$. Removing the tips leaves at least the first
$|F|+2$ terms of each chain, so every isolated point of the product
has a distinct nonclosed successor. The
[group calculation](tip-product-actions.md) applies. Since each
first-factor homeomorphism has a fixed point, a pair has a fixed
point exactly when the second homeomorphism does.

Nontrivial stabilisers throughout either factor give them throughout
$E$. Conversely, suppose $x\in F$ has trivial stabiliser. A
nonidentity symmetry fixing $(x,d)$ gives a nonidentity symmetry of
$Y$ fixing $d$. If this holds for every $d\in D$, it also holds at
each tip, since fixing the corresponding link fixes the only tip
above it. $\blacksquare$
