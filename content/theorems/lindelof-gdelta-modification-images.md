---
name: Lindelöf $G_\delta$ modifications and continuous images
kind: general
concerns: {properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.image
---
## Statement

Every continuous image of a space with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) has a Lindelöf
$G_\delta$ modification.

## Proof

The surjection stays [continuous](gdelta-modification-maps.md)
between the modifications. Lindelöfness passes to continuous images. $\blacksquare$
