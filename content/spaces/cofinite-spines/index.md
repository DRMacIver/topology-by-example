---
name: Spines of cofinite layers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteSpines.Space
  module: TopologyByExample.Spaces.CofiniteSpines
forms:
  subject: the space of spines of cofinite layers
---
## Definition

For each real $x$ take a spine consisting of disjoint countably
infinite layers $L_{x,n}$, one for each $n\in\mathbb N$ starting at
zero. Write $a_{x,n}$ for a distinguished point of $L_{x,n}$. Take
the disjoint union of the spines and add a single point $p$.

A set $U$ is open if it satisfies three conditions.

* Every layer that meets $U$ has only finitely many points outside $U$.
* If $a_{x,n}\in U$, then $U$ contains all but finitely many points
  of $L_{x,n+1}$.
* If $p\in U$, then for each $x$ there is an $N_x$ such that
  $L_{x,n}\subseteq U$ whenever $n\ge N_x$.

These conditions hold for the empty set and the whole space and
are preserved by arbitrary unions and finite intersections.

## Description

The space is [$T_1$](t1.md) and [paracompact](paracompact.md),
hence [countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md).
Every [continuous real function is constant](results/constant.md),
so the space is [pseudocompact](pseudocompact.md).
Nevertheless, the initial layers supply a
[closed discrete subset of cardinality $\mathfrak c$](closed-discrete-continuum.md).
