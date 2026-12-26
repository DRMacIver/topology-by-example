---
name: 'A locally finite space has a locally finite π-base'
kind: implication
hypotheses: [locally-finite]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_locallyFinite
---
## Statement

Every [locally finite](../properties/locally-finite.md) space has a locally finite
$\pi$-base and hence a [σ-locally finite π-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Take the family of minimal nonempty open sets. Each nonempty open $U$ contains a
finite nonempty open set, obtained by intersecting $U$ with the interior of a
finite neighbourhood of one of its points. A minimal nonempty open subset exists
inside this finite set. Furthermore, each member of the family meeting a finite
open neighbourhood is contained in it, by minimality. There are only finitely many
such subsets. $\blacksquare$
