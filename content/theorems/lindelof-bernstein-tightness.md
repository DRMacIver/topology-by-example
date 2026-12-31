---
name: The one-point Lindelöf extension of a Bernstein set is a countably tight pseudoradial KC space that is not compactly coherent
kind: general
concerns:
  spaces: [lindelof-bernstein]
  properties: [pseudoradial, kc-space, countable-k-network, k-lindelof, countable-tightness, k1-space, countable-fan-tightness]
status: lean
lean: TopologyByExample.LindelofExtension.bernstein
---
## Statement

The [one-point Lindelöf extension of a Bernstein set](../spaces/lindelof-bernstein/index.md)
is a [pseudoradial](../properties/pseudoradial.md) [KC space](../properties/kc-space.md)
with a [countable $k$-network](../properties/countable-k-network.md).
It is [$k$-Lindelöf](../properties/k-lindelof.md) and has
[countable tightness](../properties/countable-tightness.md), but is neither
[compactly coherent](../properties/k1-space.md) nor of
[countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

The Bernstein set $B$ is an uncountable metrizable space with a
countable base. Its [compact subsets are countable](../spaces/bernstein-set/compact-sets-countable.md).
Hence its extension is [KC](one-point-lindelof-extension-kc.md) and
[fails compact coherence](one-point-lindelof-extension-coherence.md).

Pseudoradiality [passes to the extension](one-point-lindelof-extension-pseudoradial.md).
The countable base of $B$ [is a $k$-network](second-countable-implies-countable-k-network.md),
and [adjoining the new singleton](one-point-lindelof-extension-k-network.md)
gives a countable $k$-network for the extension. This implies the
[$k$-Lindelöf property](countable-k-network-implies-k-lindelof.md)
and gives a [countable network](countable-k-network-implies-countable-network.md),
so the extension is [hereditarily separable](countable-network-implies-hereditarily-separable.md)
and therefore [countably tight](hereditarily-separable-implies-countable-tightness.md).

A countable network is a countable union of locally finite families,
one member per family. Hence countable fan tightness would imply
[compact coherence](network-fan-k1.md). $\blacksquare$
