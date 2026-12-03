---
name: Uniform cones with lexicographic height preserve countable metacompactness
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.countably-metacompact, result.countably-metacompact]
status: lean
lean: TopologyByExample.PathlessCone.countablyMetacompactSpace
lean_proof: "fun _ ↦ TopologyByExample.PathlessCone.countablyMetacompactSpace"
---
## Statement

If $X$ is [countably metacompact](../properties/countably-metacompact.md), then the [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is countably metacompact.

## Proof

For each $n \in \mathbb{N}$, let $c_n \in K$ be the sequence with $1$ in coordinate $n$ and $0$ elsewhere. Every positive element $t > 0_K$ of $K$ has a least coordinate $k$ with $t_k > 0$, so $0_K < c_{k+1} < t$. Thus the singleton $\{v\}$ and the closed slabs $X \times [c_n, 1_K]$ for $n \in \mathbb{N}$ form a countable closed cover of $C_K(X)$. Each slab is the product of $X$ with a compact interval $[c_n, 1_K]$ and is therefore [countably metacompact](product-countably-metacompact-compact-factor.md), so $C_K(X)$ is countably metacompact. $\blacksquare$
