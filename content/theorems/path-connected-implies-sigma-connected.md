---
name: 'Path connected spaces are σ-connected'
kind: implication
hypotheses: [path-connected]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.RadialMore.path
---
## Statement

Path connected spaces are σ-connected.

## Proof

Pull a countable partition into closed sets back along a path.
The nonempty preimages partition the compact connected Hausdorff
interval $[0,1]$, so [Sierpiński’s theorem](sierpinski-theorem.md)
puts both endpoints in the same part. Any two points can be joined this way. $\blacksquare$
