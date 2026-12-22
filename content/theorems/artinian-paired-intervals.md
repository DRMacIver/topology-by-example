---
name: An Artinian space of intervals with a free involution
kind: general
concerns:
  properties: [artinian, t0, ultraconnected, has-closed-point, has-cut-point, compact,
    locally-finite, locally-countable, coherent, countably-compact, lindelof, rigid,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers,
    finite-homeomorphism-group, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.PairedInterval.properties
---
## Statement

For a linear order $A$, take two copies of its nonempty closed order
intervals. Denote the copy of $[s,t]$ on sheet $b\in\{0,1\}$
by $[s,t]_b$. Order these points by
$$
 [s,t]_b\le [u,v]_c
 \quad\Longleftrightarrow\quad
 s\le u,\quad t\le v,\quad
 \text{and}\quad (b=c\ \text{or}\ t<u).
$$
Give the resulting set $I(A)$ the topology of all lower sets.

Let $\alpha$ be a nonzero limit ordinal, with its
[lower set topology](ordinal-lower-topology-sizes-and-covers.md).
Then $I(\alpha)$ is an [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space of cardinality $|\alpha|$.
It is [ultraconnected](../properties/ultraconnected.md), noncompact
and has neither [closed points](../properties/has-closed-point.md)
nor [cut points](../properties/has-cut-point.md).

* It is [locally finite](../properties/locally-finite.md) precisely
  when $\alpha=\omega$, and [locally countable](../properties/locally-countable.md)
  precisely when $\alpha\le\omega_1$.
* It is [coherent](../properties/coherent.md) precisely when $\alpha=\omega$.
* It agrees with $\alpha$ on the [Lindelöf property](../properties/lindelof.md),
  [countable compactness](../properties/countably-compact.md) and
  existence of a nonempty countable closed subset.
* Its [homeomorphism group](../properties/finite-homeomorphism-group.md)
  has order two. The nonidentity element exchanges the sheets and
  fixes no point. Thus every point stabiliser is trivial.

## Proof

*Order and size.* The relation is reflexive. Mutual comparison forces
both endpoints equal and then forces equality of sheets. Transitivity
follows by comparing endpoints, since a strict gap in either comparison
gives a strict gap between the first and last intervals. The lower set
topology therefore gives a T₀ space whose specialisation order is the
displayed order. The diagonal intervals give the lower bound on size,
and two copies of $\alpha\times\alpha$ give the upper bound.

*Artinianity.* In any sequence of intervals pass to an infinite
subsequence on one sheet. In the [Artinian product](product-artinian.md)
$\alpha\times\alpha$, the endpoint pairs have an earlier term below
a later one. The same holds for the intervals, proving Artinianity
by the [well-quasi-order test](artinian-well-quasi-order.md).

*Specialisations.* Since $\alpha$ has no greatest point, any two
intervals lie strictly below some $[t,t]_0$. This gives
ultraconnectedness and rules out closed points, hence also
[compactness](compact-t0-nonempty-implies-has-closed-point.md).
After removing any one point we can still choose $t$ beyond the
endpoints of that point too. The remaining space is ultraconnected,
so there is no cut point.

*From the ordinal to the interval space.* The least neighbourhood
of $[s,t]_b$ uses only endpoints at most $t$. Finiteness or
countability of all principal lower sets in $\alpha$ therefore gives
the corresponding local bound on $I(\alpha)$. The continuous map
$t\mapsto [t,t]_0$ has cofinal image. An open cover restricts to
a cover of $\alpha$ along this map, and any subfamily covering the
image covers every interval by downward closure. Thus the Lindelöf
property and countable compactness pass to $I(\alpha)$. If $K$ is
nonempty, closed and countable in $\alpha$, pull it back by the
continuous lower endpoint map. Both endpoints of every interval in
this inverse image lie in $K$ since $K$ is an upper set. The inverse
image is therefore countable, and it contains $[t,t]_0$ for $t\in K$.

*From the interval space to the ordinal.* The continuous upper
endpoint projection is onto, so the covering properties pass back.
It is a left inverse of the diagonal map, making the latter an
embedding, so the local bounds also pass back. The inverse image
along the diagonal of a nonempty countable closed subset is closed
and countable, and is nonempty by cofinality.

The [coherence criterion](paired-intervals-coherence.md) and the
[description of the action](paired-intervals-actions.md) give the
remaining assertions.
