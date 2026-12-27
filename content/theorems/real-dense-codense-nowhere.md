---
name: Compacta in dense codense subspaces of the line
kind: general
concerns: {properties: [nowhere-locally-compact]}
status: lean
lean: TopologyByExample.RealBernstein.nowhere_of_dense
---
## Statement

If $S$ and $\mathbb R\setminus S$ are both dense in the real line,
then $S$ is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose a compact set in $S$ contains $U\cap S$ for some nonempty
open set $U$ of the line. Since $S$ is dense, the closure of $U\cap S$
in the line contains $U$. The compactum is closed in the line and so
contains $U$, contrary to density of the complement. $\blacksquare$
