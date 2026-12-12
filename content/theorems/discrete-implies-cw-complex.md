---
name: Every discrete space is a CW-complex
kind: implication
hypotheses: [discrete]
conclusion: cw-complex
status: lean
lean: TopologyByExample.CWComplexes.discrete_cwComplexSpace
---
## Statement

Every [discrete space](../properties/discrete.md) is a
[CW-complex](../properties/cw-complex.md).

## Proof

Take each point as a zero-dimensional cell and use no other cells.
All attaching boundaries are empty. Every subset meets each closed
cell in a closed set, so the weak topology is the discrete topology.
$\blacksquare$
