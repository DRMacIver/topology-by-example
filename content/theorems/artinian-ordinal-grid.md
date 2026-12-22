---
name: A locally countable rigid Artinian space with no small nonempty closed sets
kind: general
concerns:
  properties: [artinian, t0, rigid, cardinality-aleph-one, coherent, ultraconnected,
    locally-countable, lindelof, countably-compact]
status: lean
lean: TopologyByExample.LowerOrdinal.grid_properties
---
## Statement

Give $\omega$ and $\omega_1$ their lower set topologies.
The product $\omega\times\omega_1$ is an
[Artinian](../properties/artinian.md) T₀ space of size $\aleph_1$.
It is [rigid](../properties/rigid.md), [coherent](../properties/coherent.md),
[ultraconnected](../properties/ultraconnected.md) and
[locally countable](../properties/locally-countable.md).
It is neither [Lindelöf](../properties/lindelof.md) nor
[countably compact](../properties/countably-compact.md).
All its nonempty closed sets are uncountable.

## Proof

The [two ordinals](ordinal-lower-topology-sizes-and-covers.md) are
locally countable Artinian T₀ spaces. The product inherits
[local countability](product-locally-countable.md), the
[Artinian property](product-artinian.md) and T₀, and has cardinality
$\aleph_0\cdot\aleph_1=\aleph_1$. Both factors are hereditarily
connected, hence [rigid](artinian-hereditarily-connected-t0-implies-rigid.md)
and [coherent](hereditarily-connected-implies-coherent.md).
[Rigidity of the product](product-rigid-uncountable-chain.md)
follows from the different sizes, and
[coherence](product-coherent-alexandrov.md) from the Alexandrov topologies.
The coordinatewise maximum of two points belongs to both their
closures, proving ultraconnectedness.

The second projection maps onto $\omega_1$, which is not Lindelöf
by its uncountable cofinality. The first projection maps onto the
noncompact Lindelöf space $\omega$, ruling out countable compactness.
Finally, any nonempty closed set has a nonempty closed vertical
section, and this contains an
[uncountable tail](ordinal-lower-closed-tails.md) of $\omega_1$.
