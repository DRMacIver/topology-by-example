---
name: Thick sequential fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThickFan TopologyByExample.ThickFan.spines
  module: TopologyByExample.Spaces.ThickSpines
forms:
  subject: the thick sequential fan
---
## Definition

Take disjoint rows $R_n=\{x_n\}\cup\{d_{n,m}:m\in\mathbb N\}$,
one for each $n\in\mathbb N$, and an apex $p$. Fix a bijection
$\pi:\mathbb N^2\to\mathbb N$. For each $i$ call the sequence of row
limits $(x_{\pi(i,j)})_{j\in\mathbb N}$ the $i$th *spine*.

A set $U$ is open if it satisfies both of the following conditions.

- For each $x_n\in U$, the set $U$ contains $d_{n,m}$ for all sufficiently
  large $m$.
- If $p\in U$, then $U$ contains all the isolated points $d_{n,m}$
  outside finitely many rows and contains a tail of each spine.

The tail on a spine may begin at a different index for each $i$.
These conditions are preserved by arbitrary unions and finite intersections.
Each $d_{n,m}$ is isolated, and $(d_{n,m})_m$ converges to $x_n$.

## Description

Each spine converges to the apex. A neighbourhood there may omit one
limit from every spine, but its closure contains all but finitely
many limits. Consequently the fan is [not semiregular](semiregular.md).
It is [Fréchet–Urysohn](frechet-urysohn.md) but
[not first countable](first-countable.md).
