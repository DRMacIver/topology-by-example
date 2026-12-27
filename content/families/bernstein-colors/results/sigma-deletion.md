---
name: 'σ-connectedness after small deletions'
order: 19
when: [higher]
status: lean
lean: TopologyByExample.BernsteinGroup.sigma_delete
---
## Statement

If $\dim_{\mathbb R}V>1$ and $D\subseteq V$ has size less than
$\mathfrak c$, then $X\setminus D$ is σ-connected.

## Proof

The remainder is [still Bernstein](small-deletions.md).
Apply [σ-connectedness of higher-dimensional Bernstein sets](../values/sigma-connected.md). $\blacksquare$
