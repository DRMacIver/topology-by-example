---
name: 'Connectedness after deletions'
order: 12
when: [higher]
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.connected_delete
---
## Statement

If $\dim_{\mathbb R}V>1$ and $D\subseteq X$ has size less than
$\mathfrak c$, then $X\setminus D$ is nonempty and connected.

## Proof

The set $X\setminus D$ is [still Bernstein](small-deletions.md).
Hence it is [dense](density.md) in the nonempty space $V$ and
[connected](../values/connected.md). $\blacksquare$
