---
name: Sparse diagonal grid
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨⟨0, 0⟩⟩⟩"}
lean:
  type: TopologyByExample.Spaces.SparseGapGrid.X
  module: TopologyByExample.Spaces.SparseGapGrid
forms:
  subject: the sparse diagonal grid
---
## Definition

Use the order of the [gap grid](../gap-grid/index.md) on $\mathbb Z^2$.
Thus $(i,j)\le(k,l)$ when $i\le k$ and either $j=l$ or $j+2\le l$.
Set $t_0=2$ and $t_{n+1}=t_n+2n+4$ for $n\ge0$.

A set $U$ is open if for each $x\in U$ and each $y\ge x$, all three sequences
$$
y+(n,0),\qquad y+(0,n),\qquad y+(t_n,t_n)
$$
eventually lie in $U$. This condition is preserved under arbitrary unions
and finite intersections, and holds for both the empty set and the whole grid.

## Description

The topology is [T₁](t1.md) and [hyperconnected](hyperconnected.md).
Every [homeomorphism](abelian-homeomorphism-group.md) is a translation.
The sparse diagonal sequence and its limit at the origin form a compact
set that isolates each translation in the
[compact-open topology](compact-open-homeo-group.md).
