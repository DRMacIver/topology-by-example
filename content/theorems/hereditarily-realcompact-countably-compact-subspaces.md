---
name: Countably compact subspaces of hereditarily realcompact spaces are compact
kind: general
status: lean
lean: TopologyByExample.not_hereditaryRealcompact_of_embedding
concerns:
  properties: [hereditarily-realcompact, countably-compact, compact]
---
## Statement

A space containing a countably compact noncompact subspace cannot be hereditarily realcompact.

## Proof

Such a subspace is [pseudocompact](countably-compact-implies-pseudocompact.md).
If it were realcompact, it would be [compact](realcompact-pseudocompact-implies-compact.md). $\blacksquare$
