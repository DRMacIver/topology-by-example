---
name: Winning the Rothberger game gives a Lindelöf $G_\delta$ modification
kind: implication
hypotheses: [strategically-rothberger]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_strategicallyRothberger
---
## Statement

Every [strategically Rothberger](../properties/strategically-rothberger.md) space has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

The [single-selection theorem](strategic-single-selection-gdelta-covers.md)
with singleton targets gives the
[required countable subcovers](lindelof-gdelta-modification-covers.md). $\blacksquare$
