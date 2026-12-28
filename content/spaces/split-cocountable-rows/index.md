---
name: Two limit points on uncountable discrete rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitCocountableRows.Space
  module: TopologyByExample.Spaces.SplitCocountableRows
forms:
  subject: the space of two limit points on uncountable discrete rows
---
## Definition

Adjoin points $p,q$ to the discrete set $D=\mathbb N\times\mathbb R$. Write $R_i=\{i\}\times\mathbb R$. A set $U$ is open if it satisfies both of the following conditions.

- If $p\in U$, then $R_i\setminus U$ is countable for all sufficiently large $i$.
- If $q\in U$, then $R_i\subseteq U$ for all sufficiently large $i$.

These conditions are preserved by arbitrary unions and finite intersections. Compare the [Arens–Fort space with a second limit point](../split-arens-fort-space/index.md), where the rows are countable and the first condition allows only finitely many exceptions per row.

## Description

The point $q$ makes the space [of countable type](countable-type.md), yet $p$ [fails countable tightness](countable-tightness.md). The space is [σ-closed-discrete](sigma-closed-discrete.md), so it has a [Gδ-diagonal](../../theorems/sigma-closed-discrete-implies-gdelta-diagonal.md) and thus a [small diagonal](../../theorems/gdelta-diagonal-implies-small-diagonal.md). It is [not Hausdorff](t2.md).
