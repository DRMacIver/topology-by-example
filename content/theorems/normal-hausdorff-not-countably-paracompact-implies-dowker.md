---
name: Every normal Hausdorff space failing countable paracompactness is a Dowker space
kind: implication
hypotheses:
- normal-hausdorff
- ~countably-paracompact
conclusion: dowker
status: lean
lean: TopologyByExample.DowkerSpace.of_normal
cross_ids:
  pi-base:
  - T000159
---
## Statement

Every normal Hausdorff space failing countable paracompactness is a Dowker space.

## Proof

These are precisely the defining conditions for a Dowker space. $\blacksquare$
