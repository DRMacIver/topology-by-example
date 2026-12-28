---
name: Sobrification of the space of initial segments on countably many rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SoberRows.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SoberRows.nontrivial}
lean:
  type: TopologyByExample.SoberRows.Space
  module: TopologyByExample.Spaces.SoberRows
forms:
  subject: the sobrification of the initial-segment rows
---
## Definition

Let $X$ be the
[space of initial segments on countably many rows](../initial-segment-rows/index.md).
Take as points of $Y$ the nonempty irreducible closed subsets of $X$.
A set is irreducible if any two open sets meeting it have intersection
meeting it. The open sets of $Y$ are
$$
 U^*=\{C\in Y:C\cap U\ne\varnothing\}
$$
for $U$ open in $X$. This operation preserves unions, and irreducibility
gives $U^*\cap V^*=(U\cap V)^*$.

Write $p(x)=\overline{\{x\}}$. Then $p^{-1}(U^*)=U$, so $p$ is
continuous. The distinct points $(0,0),(1,0)$ have distinct images
since an open set can omit just the first row.

## Description

This [countable](countable.md) space is [$T_0$](t0.md) and
[quasi-sober](quasi-sober.md). It has
[countably many open sets](countably-many-open-sets.md) and is
[completely Baire](completely-baire.md). Nevertheless the covers
obtained by cutting a single row show that it is
[nowhere locally compact](nowhere-locally-compact.md)
and [fails the $k$-Menger property](k-menger.md).
