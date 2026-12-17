---
name: 'Injectively path connected Hausdorff spaces are arc connected'
kind: implication
hypotheses: [injectively-path-connected, t2]
conclusion: arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.of_arc
---
## Statement

Injectively path connected Hausdorff spaces are arc connected.

## Proof

An injective path maps each closed subset of $[0,1]$ to a compact
set, which is closed in a Hausdorff space. Hence its inverse on its
image is continuous. $\blacksquare$
