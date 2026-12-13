---
name: 'Arc connected Hausdorff spaces are connected by embedded arcs'
kind: implication
hypotheses: [arc-connected, t2]
conclusion: embedded-arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.of_arc
---
## Statement

Arc connected Hausdorff spaces are connected by embedded arcs.

## Proof

An injective path maps each closed subset of $[0,1]$ to a compact
set, which is closed in a Hausdorff space. Hence its inverse on its
image is continuous. $\blacksquare$
