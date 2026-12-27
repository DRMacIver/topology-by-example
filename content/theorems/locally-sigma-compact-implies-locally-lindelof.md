---
name: "Locally σ-compact spaces are locally Lindelöf"
kind: implication
hypotheses: [locally-sigma-compact]
conclusion: locally-lindelof
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.lindelof
---
## Statement

If $X$ is [locally σ-compact](../properties/locally-sigma-compact.md), then $X$ is [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

A σ-compact neighbourhood is Lindelöf. Given an open cover of it,
cover each compact piece by finitely many members and take the union
of these countably many finite subfamilies. $\blacksquare$
