---
name: Small inductive dimension one
status: lean
lean: TopologyByExample.CompleteErdos.smallInductiveDimension_eq_one
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

Complete Erdős space $E_c$ has small inductive dimension exactly one. Here small inductive dimension at most one means that there is an open base whose members have zero-dimensional frontiers.

## Proof

For every open ball $B(c, r)$ in $E_c$, its closure lies in the closed ball $\{x \in E_c : \lVert x - c \rVert_2 \le r\}$, so its frontier $\overline{B(c, r)} \setminus B(c, r)$ is contained in the sphere $\{x \in E_c : \lVert x - c \rVert_2 = r\}$. Each [metric sphere is zero-dimensional](spheres.md), and subspaces of zero-dimensional spaces are zero-dimensional, so every open ball has zero-dimensional frontier. Because the open balls form a base for $E_c$, its small inductive dimension is at most one. Since $E_c$ is [not zero-dimensional](../zero-dimensional.md), its small inductive dimension is exactly one. $\blacksquare$
