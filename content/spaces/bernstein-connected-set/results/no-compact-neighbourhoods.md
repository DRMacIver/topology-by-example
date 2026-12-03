---
name: No compact neighbourhoods
status: lean
lean: TopologyByExample.BernsteinPlane.not_compact_mem_nhds
---
## Statement

No point of $A$ has a compact neighbourhood.

## Proof

Every compact subset of $A$ has [empty interior relative to $A$](compact-interior.md), whereas a neighbourhood of a point in $A$ contains that point in its interior. Hence no compact subset of $A$ is a neighbourhood of any point of $A$. $\blacksquare$
