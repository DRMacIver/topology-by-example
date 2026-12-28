---
name: Branch tails
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchTails.Space
  module: TopologyByExample.Spaces.BranchTails
forms:
  subject: the branch tails space
---
## Definition

The points are pairs $(s,m)$ with $s$ a finite word of natural
numbers and $m\in\mathbb N$. Call $s$ the row and $m$ the height.
Each infinite word $b\in\mathbb N^{\mathbb N}$ specifies a set
$$
C_b=\{(b\mathbin{\upharpoonright} n,m): n\in\mathbb N,\ m\ge b(n)\},
$$
where $b\mathbin{\upharpoonright} n$ is the initial word of length $n$.
Thus the next letter of the branch gives the starting height of
the tail in that row.

A set $U$ is open if it satisfies both conditions below.

* In each row, $U$ contains every point below each of its points.
* For each $x\in U$, finitely many rows and finitely many sets $C_b$
  missing $x$ together cover the complement of $U$. The rows may
  contain $x$.

The conditions persist under unions and finite intersections. Each
$C_b$ is closed, as is any tail of a single row.

Distinct branch sets meet in only finitely many rows because two
distinct infinite words have only finitely many common initial words.
