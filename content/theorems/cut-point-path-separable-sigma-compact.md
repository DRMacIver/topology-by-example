---
name: Separable path connected cut-point spaces are $\sigma$-compact
kind: implication
hypotheses: [cut-point-space, path-connected, separable]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CutPointSpace.sigmaCompact_of_path
---
## Statement

A [separable](../properties/separable.md) [path connected](../properties/path-connected.md)
[cut-point space](../properties/cut-point-space.md) is
[$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Use a countable dense set in the [path cover](cut-point-path-cover.md).
Each path range is compact as a continuous image of $[0,1]$. $\blacksquare$
