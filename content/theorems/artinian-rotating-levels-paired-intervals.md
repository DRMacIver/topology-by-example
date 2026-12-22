---
name: Infinite homeomorphism groups on paired intervals above rotating levels
kind: general
concerns:
  properties: [artinian, t0, ultraconnected, connected, has-closed-point, has-cut-point,
    locally-finite, locally-countable, coherent, compact, countably-compact, lindelof,
    homeomorphism-fixed-point-property, finite-homeomorphism-group,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MinChains.levelled_properties
---
## Statement

Let $\alpha$ be a nonzero limit ordinal. There is a connected,
[ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
space of cardinality $|\alpha|$ with a fixed-point-free homeomorphism
and an infinite homeomorphism group. We may independently specify
whether the group is [abelian](../properties/abelian-homeomorphism-group.md)
and whether it is a [torsion group](../properties/torsion-homeomorphism-group.md).

* The space has neither closed points nor cut points. It is
  noncompact, fails to be [locally finite](../properties/locally-finite.md)
  and fails to be [coherent](../properties/coherent.md).
* It is [locally countable](../properties/locally-countable.md) precisely
  when $\alpha\le\omega_1$. It agrees with $\alpha$ in the
  [lower set topology](ordinal-lower-topology-sizes-and-covers.md) on
  Lindelöfness, countable compactness and existence of a nonempty
  countable closed set.
* We may prescribe [initial chains](artinian-minimal-chains.md) of
  any common finite length at least two, with every point
  [controlled](commuting-marked-indiscrete-fibres.md).

## Proof

Take the [ordinal sum](artinian-ordinal-sum-actions.md) $Z+I(\alpha)$,
where $Z$ consists of the [rotating levels](artinian-rotating-level-actions.md)
before extending the minimal points and $I(\alpha)$ is the
[paired interval space](artinian-paired-intervals.md). The latter
has a free action of its group of order two. Thus simultaneous
rotation and sheet exchange is fixed-point-free, and
[commutativity and torsion](artinian-ordinal-sum-action-properties.md)
are determined entirely by $Z$. In particular the sum
[cannot be coherent](artinian-ordinal-sum-coherent-fixed.md).

The sum is Artinian and T₀, of cardinality
$\aleph_0+|\alpha|=|\alpha|$. Every least neighbourhood of an
upper point gains exactly the countably infinite set $Z$, and the
lower points keep their finite least neighbourhoods. This gives
both local assertions. As in the
[ordinal sum calculation](artinian-ordinal-sum-properties.md),
the upper summand determines all three covering properties. It is
closed, and a subfamily covering it automatically covers the
whole space. Every nonempty closed set meets the upper summand,
which therefore determines the existence of nonempty countable
closed sets, closed points and ultraconnectedness.

Finally [extend the minimal points](artinian-minimal-chains.md)
to the required initial chains. This preserves all the stated
properties, excludes cut points and gives control at every point.
