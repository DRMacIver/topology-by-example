---
name: Continuous maps identify the apices of Misra's two-sheet space
kind: general
status: lean
lean: TopologyByExample.MisraE0.apply_apex_eq
concerns:
  spaces: [misra-e0]
---
## Statement

Every continuous map from [Misra's two-sheet space](../spaces/misra-e0/index.md) to a first-countable Hausdorff space takes the same value at its two apices. In fact, the conclusion holds for any first-countable space in which singletons are closed.

## Proof

The inverse image of a point is closed. It is also open: a countable local base at that point expresses its singleton as a countable intersection of open sets, and $E_0$ is a P-space. The fibre containing either apex therefore contains an open apex neighbourhood. The closure of such a neighbourhood contains every sufficiently high row point. The two apex fibres, being closed, consequently share a row point and must be equal. $\blacksquare$
