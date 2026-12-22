---
name: A free involution with arbitrarily long initial chains
kind: general
concerns:
  properties: [artinian, t0, ultraconnected, connected, has-closed-point, has-cut-point,
    locally-finite, locally-countable, coherent, compact, countably-compact, lindelof,
    homeomorphism-fixed-point-property, finite-homeomorphism-group,
    abelian-homeomorphism-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.MinChains.interval_properties
---
## Statement

For a nonzero limit ordinal $\alpha$ and $k\ge 0$, take the
[paired interval space](artinian-paired-intervals.md) $I(\alpha)$.
Extend each of its two minimal points to an
[initial chain of length $k+2$](artinian-minimal-chains.md).

The resulting space is Artinian, T₀, connected, ultraconnected and
noncompact, with neither closed points nor cut points. It has
cardinality $|\alpha|$, is coherent and locally finite exactly for
$\alpha=\omega$, and is locally countable exactly for
$\alpha\le\omega_1$. It agrees with the ordinal in its lower set
topology on Lindelöfness, countable compactness and existence of a
nonempty countable closed set.

The homeomorphism group has order two and acts freely. Its
nonidentity element exchanges the sheets and the two initial
chains. Every point is [controlled](commuting-marked-indiscrete-fibres.md).

## Proof

The [paired interval theorem](artinian-paired-intervals.md) gives
the properties of $I(\alpha)$. They pass to the extension by the
[initial chain construction](artinian-minimal-chains.md), which
also gives control at each point. The exchange of the sheets
extends by exchanging corresponding positions on the two chains.
