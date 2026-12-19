---
name: Fan of lines with repeated origins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitLineFan.Space
  module: TopologyByExample.Spaces.SplitLineFan
forms:
  subject: the fan of lines with repeated origins
---
## Definition

Take disjoint copies $L_i$ of the punctured line $\mathbb R\setminus\{0\}$,
one for each $i\in\mathbb N$. For each $i$ add distinct origins
$o_{ij}$ indexed by $j\in\mathbb N$. Finally add an apex $p$.
Write $X$ for the resulting set.

Regard $L_i\cup\{o_{ij}\}$ as a real line with $o_{ij}$ at zero.
Declare $U\subseteq X$ open if both conditions hold.

* The trace of $U$ on each such line is open in the ordinary topology.
* If $p\in U$, then some $N\in\mathbb N$ satisfies
  $o_{ij}\in U$ for every $i$ and every $j\ge N$.

These conditions hold for the empty set and $X$ and pass to arbitrary
unions. For an intersection of two open sets containing $p$ take the
larger of the two bounds.

## Description

The fan is [$T_1$](t1.md), [weakly first countable](weakly-first-countable.md)
and [Fréchet–Urysohn](frechet-urysohn.md). It is
[locally path connected](locally-path-connected.md), so its
[path components](../../theorems/locally-path-connected-implies-open-path-components.md)
and [components](../../theorems/open-path-components-implies-open-components.md)
are open. Yet it [fails $\alpha_4$](alpha-4.md).
