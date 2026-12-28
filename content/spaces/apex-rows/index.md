---
name: Convergent rows with an apex approached through isolated points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ApexRows.Point
  module: TopologyByExample.Spaces.ApexRows
forms:
  subject: the space of convergent rows with an apex approached through isolated points
---
## Definition

Take disjoint rows
$$
R_i=\{t_i\}\cup\{d_{i,m}:m\in\mathbb N\}, \qquad i\in\mathbb R,
$$
and one more point $p$. Each row is an open convergent sequence
with its limit. The points $d_{i,m}$ are isolated and the tails
$\{t_i\}\cup\{d_{i,m}:m\ge n\}$ form a neighbourhood base at $t_i$.
At the apex $p$ take the neighbourhood base
$$
\{p\}\cup\{d_{i,m}:i\notin F,\ m\in\mathbb N\}
\qquad(F\subseteq\mathbb R\text{ finite}).
$$
Thus even the largest of these basic neighbourhoods omits every row limit.

## Description

The space is [H-closed](h-closed.md) and
[strictly Fréchet–Urysohn](strictly-frechet-urysohn.md). It fails
[strong star-Lindelöfness](strongly-star-lindelof.md) and
[compact-boundedness](compact-bounded.md). The apex belongs to
[no compact set of countable character](pointwise-countable-type.md).
