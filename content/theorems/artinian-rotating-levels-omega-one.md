---
name: Countably compact spaces with fixed-point-free homeomorphisms at the first uncountable ordinal
kind: general
concerns:
  properties: [artinian, t0, ultraconnected, connected, has-closed-point, has-cut-point,
    locally-finite, locally-countable, coherent, compact, countably-compact, lindelof,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers, finite-homeomorphism-group,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MinChains.uncountable_examples
---
## Statement

Among [countably compact](../properties/countably-compact.md),
[locally countable](../properties/locally-countable.md),
[ultraconnected](../properties/ultraconnected.md) Artinian T₀
spaces of cardinality $\aleph_1$, all four combinations of
[commutativity](../properties/abelian-homeomorphism-group.md)
and [torsion](../properties/torsion-homeomorphism-group.md) occur
for an infinite homeomorphism group with a fixed-point-free element.
Every point has a [nontrivial stabiliser](../properties/nontrivial-point-stabilizers.md).

These examples are connected, noncompact and non-Lindelöf.
They are neither coherent nor locally finite, have no cut points
and every nonempty closed set is uncountable. They admit
[initial chains](artinian-minimal-chains.md) of any prescribed
common length at least two, with every point
[controlled](commuting-marked-indiscrete-fibres.md).

## Proof

Use [paired intervals above rotating levels](artinian-rotating-levels-paired-intervals.md)
with $\alpha=\omega_1$. Since its cofinality is $\aleph_1$, the
[ordinal with its lower set topology](ordinal-lower-topology-sizes-and-covers.md)
is locally countable and non-Lindelöf. It is
[countably compact by hereditary connectedness](hereditarily-connected-not-lindelof-implies-countably-compact.md).
Every nonempty closed set in the ordinal contains an uncountable
final interval. All these assertions pass to the constructed space.
The [stabiliser assertion](artinian-infinite-group-point-stabilizers.md)
holds for every Artinian space with infinite homeomorphism group.
