---
name: Alster spaces with scattered compact subsets
kind: general
concerns: {properties: [alster, compact, scattered, lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_compact_scattered
---
## Statement

If $X$ is [Alster](../properties/alster.md) and all its [compact](../properties/compact.md)
subsets are [scattered](../properties/scattered.md), then $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

A compact space is Lindelöf and countably metacompact, since
each open cover has a finite subcover. If it is scattered it is
[strategically Rothberger](countably-metacompact-lindelof-scattered-implies-strategically-rothberger.md)
and thus has a [Lindelöf modification](strategically-rothberger-implies-lindelof-gdelta-modification.md).
Apply the [compact subspace criterion](alster-compact-implies-lindelof-gdelta-modification.md). $\blacksquare$
