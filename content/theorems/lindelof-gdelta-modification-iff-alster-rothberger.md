---
name: Characterizing spaces with Lindelöf $G_\delta$ modification
kind: general
concerns: {properties: [lindelof-gdelta-modification, alster, rothberger]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.iff_alster_rothberger
---
## Statement

A space has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) if and only if it is both [Alster](../properties/alster.md) and [Rothberger](../properties/rothberger.md).

## Proof

A Lindelöf modification gives the
[Alster property](lindelof-gdelta-modification-implies-alster.md)
and the [γ property](lindelof-gdelta-modification-implies-gamma-space.md).
The latter implies [ω-Rothberger](gamma-space-implies-omega-rothberger.md)
and hence [Rothberger](omega-rothberger-implies-rothberger.md).

Conversely, [the two properties together suffice](alster-rothberger-imply-lindelof-gdelta-modification.md)
by testing covers on compact subsets. $\blacksquare$
