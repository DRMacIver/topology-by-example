---
name: Hereditarily Lindelöf Tychonoff spaces are hereditarily realcompact
kind: implication
hypotheses: [hereditarily-lindelof, tychonoff-space]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.hereditarilyRealcompact_of_lindelof
---
## Statement

Hereditarily Lindelöf Tychonoff spaces are hereditarily realcompact.

## Proof

Each subspace is Lindelöf by hypothesis and inherits the Tychonoff property.
Hence it is [realcompact](completely-regular-t0-lindelof-implies-realcompact.md). $\blacksquare$
