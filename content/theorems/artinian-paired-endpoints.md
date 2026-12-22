---
name: Compact incoherent Artinian spaces from paired isolated and closed points
kind: general
concerns:
  properties: [artinian, t0, compact, coherent, locally-countable, ultraconnected,
    has-isolated-point, has-closed-point, has-cut-point, dim-at-most-one,
    collectionwise-hausdorff, extremally-disconnected, pointed-contractions,
    fixed-point-property, homeomorphism-fixed-point-property, nontrivial-point-stabilizers,
    rigid, finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.TipPair.properties
---
## Statement

Suppose $X$ is an infinite noncompact
[ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) T₀ space with $r\ge 2$
isolated points. Form the [paired extension](paired-isolated-closed-actions.md)
$C(X)$. For any $k\ge 0$, extend every minimum of $C(X)$ by
$k+1$ predecessors, giving the space $E_k(X)$.

The space $E_k(X)$ is a compact Artinian T₀ space of cardinality
$|X|$, with [initial chains](artinian-minimal-chains.md) of length
$k+2$ at all its minima.

* It has closed points and no cut point. It fails to be
  [coherent](../properties/coherent.md),
  [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  or [extremally disconnected](../properties/extremally-disconnected.md).
  It is locally countable precisely when $X$ is countable.
* Its covering dimension is $r-1$.
* It admits [pointed contractions](../properties/pointed-contractions.md)
  at every point and a continuous fixed-point-free self-map.
* Its homeomorphism group is isomorphic to that of $X$. Both spaces
  agree on the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  and on nontriviality of all point stabilisers.

## Proof

First consider $C(X)$. Since the isolated points form an antichain,
there are finitely many by the
[well-quasi-order property](artinian-well-quasi-order.md). Adding
these finitely many pairs preserves cardinality and the descending
chain condition on opens. The new comparisons preserve the T₀ property.

*Covering properties.* In any open cover it suffices to cover the
$r$ closed points $t_i$, as every point lies below one of them.
This proves compactness and the upper bound on dimension. Conversely
the $r$ opens $X\cup\{u_i,t_i\}$ form a cover in which no shrinking
can have multiplicity less than $r$, since each member alone covers its
$t_i$ and hence must retain all of $X$. These opens are compact
as each is the least neighbourhood of its tip. Two of them intersect
in the noncompact subspace $X$, ruling out coherence.

*Separation and cuts.* Two distinct tips have no disjoint
neighbourhoods, and together form a closed discrete set. Two
distinct isolated points have intersecting closures, excluding
extremal disconnectedness. Removing one point leaves at least one
original point and at least one tip. All remaining original points
are linked to all remaining tips by specialisation. Each remaining
$u_i$ is still linked to $i$ or $t_i$, so the complement is connected.

*Maps.* Use [pointed contractions in $X$](artinian-ultraconnected-pointed-contractions.md)
and [lift them](paired-isolated-closed-contractions.md). There exists
a continuous fixed-point-free map $f:X\to X$ by
[noncompactness](ultraconnected-fixed-point-implies-compact.md).
Extend it by sending $u_i$ to $f(i)$ and sending each tip to a different
tip. This preserves all the new specialisations, so continuity
follows from the definition of the open sets. The claims about
homeomorphisms follow from the [paired action](paired-isolated-closed-actions.md).

Now use the [extension at all minima](artinian-removing-isolated-cuts.md).
It preserves all these tests, and there was no closed cut point.
Finally a compact space is locally countable exactly when countable,
by taking a finite subcover by countable open sets. $\blacksquare$
