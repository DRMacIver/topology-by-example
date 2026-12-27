---
name: Approximating maps through a dendroid
kind: general
concerns:
  properties: [compact, contractible, metrizable]
status: lean
lean: TopologyByExample.Dendroids.comp_mem_closure
---
## Statement

If $g:Y\to X$ and $f:X\to Z$ are continuous and $X$ is a
[dendroid](dendroid-endpoints-exist.md), then $f\circ g$ belongs
to the compact-open closure of the nullhomotopic maps $Y\to Z$.

## Proof

The operation $r\mapsto f\circ r\circ g$ is continuous for the
compact-open topologies, since $g$ takes compact sets to compact
sets and $f$ pulls open sets back to open sets. It preserves
nullhomotopy. Apply this operation to the
[approximation of the identity](dendroid-idempotent-approximation.md).
$\blacksquare$
