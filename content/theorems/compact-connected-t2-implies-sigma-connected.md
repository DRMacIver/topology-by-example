---
name: 'Compact connected Hausdorff spaces are σ-connected'
kind: implication
hypotheses: [compact, connected, t2]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.RadialMore.compact
---
## Statement

Compact connected Hausdorff spaces are σ-connected.

## Proof

By [Sierpiński’s theorem](sierpinski-theorem.md), a compact connected
set in a Hausdorff space covered by countably many disjoint closed
sets meets at most one of them. Apply this to the whole space. $\blacksquare$
