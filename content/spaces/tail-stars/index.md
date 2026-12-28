---
name: Stars arranged in tails
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TailStars.Space
  module: TopologyByExample.Spaces.TailStars
forms:
  subject: the space of stars arranged in tails
---
## Definition

For each $n\in\mathbb N$ and $t\in\mathbb R$, take two points
$d_{n,t}$ and $p_{n,t}$. Take one more point $q$, with all these
points distinct. A set $U$ is open if it satisfies both conditions.

* If $p_{n,t}\in U$, then $d_{n,t}$ and $d_{0,0}$ belong to $U$.
* If $q\in U$, then for some $n$ every $d_{m,t}$ with $m\ge n$
  belongs to $U$.

Both conditions are preserved under arbitrary unions and finite
intersections. Call $\{d_{n,t}:t\in\mathbb R\}$ the $n$th level.

## Description

The two points $q,d_{0,0}$ witness
[strong star-compactness](strongly-star-compact.md) for every open
cover. Any individual level obstructs [weak Lindelöfness](weakly-lindelof.md),
and all the levels together obstruct
[local Lindelöfness](locally-lindelof.md) at $q$.
