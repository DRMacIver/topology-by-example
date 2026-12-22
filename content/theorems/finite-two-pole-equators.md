---
name: Finite equators with prescribed symmetries and simply connected two-pole extensions
kind: general
concerns:
  properties: [finite, t0, connected, rigid, abelian-homeomorphism-group,
    nontrivial-point-stabilizers, homeomorphism-fixed-point-property, simply-connected,
    acyclic, rationally-acyclic, torsion-free-homology, contractible, pointed-contractions]
  operators: [two-pole-extension]
status: lean
lean: TopologyByExample.FinitePoset.Extended.Poles.tip_examples
---
## Statement

There are nonempty connected finite T₀ spaces $F$ with the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
whose [two-pole extensions](../operators/two-pole-extension.md)
are simply connected and have any of the following three descriptions.

* Contractible, with a point admitting no pointed contraction.
* Acyclic and noncontractible.
* Rationally acyclic with torsion in integral homology.

In each case $F$ may be chosen either rigid or with a nonabelian
homeomorphism group. In both choices some point of $F$ has trivial
stabiliser.

## Proof

Write $S(F)$ for the extension and order finite spaces so that opens
are upper sets. The two poles are then below the whole equator.

For the first case start with the
[eight-point space](../spaces/eight-point-single-beat/index.md).
Its extension is [contractible](two-pole-extension-finite-contractible.md).
The only beat point remains $e$, since the old order has no least
element and the two poles are incomparable. Thus a
[dismantling fixing $e$](finite-t0-pointed-dismantling.md) is impossible.

For the second case take the 77-element order underlying the
[acyclic binary icosahedral complex](../spaces/poincare-homology-sphere-minus-open-ball/index.md).
It has no beat points, so is
[noncontractible](finite-t0-relative-beat-points.md). Its acyclicity
passes to the [extension](two-pole-extension-acyclic.md), as does
[noncontractibility](two-pole-extension-finite-contractible.md).
For the third case take the [projective plane face order](../spaces/projective-plane-face-order/index.md).
Its [rational acyclicity](../spaces/projective-plane-face-order/rationally-acyclic.md)
and [integral torsion](../spaces/projective-plane-face-order/torsion-free-homology.md)
both [pass to the extension](two-pole-extension-homology.md).
In each case the equator is path connected, so the extension is
[simply connected](two-pole-extension-simply-connected.md).

We can make any of these equators rigid. First adjoin a distinct
leaf above each point, with that point as its greatest strict
predecessor. Next distinguish the original points one at a time.
At each step put a new leaf above every current maximum and above
the chosen original point. Deleting the entire layer of maxima
recovers the previous order. The chosen point is the only
nonmaximal point of that previous order receiving a leaf.
Thus all original points can be distinguished, and the added
points are determined by their predecessors and layers. Each step
retracts by lowering the new leaves, also after adding the two poles.
This preserves homotopy type and retains failures of pointed
contractions by retraction.

For the nonabelian case add one further layer of leaves above all
points. Call the resulting rigid order $A$. It has a maximal point
$x$ with just two points in its principal ideal. Multiply $A$ by
the following 14-element order $M$. Above a least element put seven
incomparable elements representing the six edges of a hexagon and
one alternating triple of vertices. Above those put the six vertices,
ordered above precisely the sets that contain them. The symmetries
preserving the triple include noncommuting reflections. A symmetry
fixing a particular edge fixes both endpoints, distinguished by
membership in the triple, and hence the whole hexagon.

Every automorphism of $A\times M$ acts separately on the factors.
Indeed $(x,\bot)$ has principal ideal of size two and principal
filter of size fourteen. Each atom of $M$ has principal filter
of size three or four, neither dividing fourteen. Thus $(x,\bot)$
must map to $(x',\bot)$ with $x'$ maximal. Its filter is a whole
copy of $M$. The induced permutation of the second coordinate
propagates to every comparable column. To see this, for $z\le x$
the point $(z,m)$ has $(x,m)$ as the least point of the $x$-column
above it. Its image therefore has second coordinate prescribed by
the image of $(x,m)$. The dual argument applies for a column above
a known one.

Once the second coordinate on a column is a permutation, its
image must itself be a column. Indeed, suppose the images of
$(z,\bot)$ and $(z,m)$ are $(u,p)$ and $(v,q)$. The point
$(u,q)$ lies between them, so its preimage lies between
$(z,\bot)$ and $(z,m)$. Since the second coordinates on this
column are all different, that preimage must be $(z,m)$,
giving $u=v$. Thus the argument propagates along every chain
of comparisons, which reaches the whole order by connectedness.

Consequently the group acts only through $M$. It fixes points with
second coordinate $\bot$, and has a trivial stabiliser over the
chosen edge. Projection to $A$ with section at $\bot$ again retracts
by lowering points, so the two-pole extension retains all required
properties. $\blacksquare$
