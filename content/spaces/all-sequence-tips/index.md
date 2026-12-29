---
name: A tip for each injective sequence of reals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AllSequenceTips.Space
  module: TopologyByExample.Spaces.AllSequenceTipsCardinality
forms:
  subject: the space with a tip for each injective sequence of reals
---
## Definition

Start with a discrete copy $\{d_x:x\in\mathbb R\}$ of the reals.
For each injection $s\colon\mathbb N\to\mathbb R$ adjoin a point
$p_s$, called a *tip*. Distinct injections give distinct tips even
when their ranges agree. Keep the points $d_x$ isolated and give
$p_s$ the neighbourhood base
$$
K(s,k)=\{p_s\}\cup\{d_{s(n)}:n\ge k\},\qquad k\in\mathbb N.
$$
These sets decrease as $k$ increases. Basic neighbourhoods of
different tips intersect only in isolated points.

## Description

The space is [first countable](first-countable.md), [$T_1$](t1.md)
and the [union of two discrete subspaces](sigma-discrete.md).
The sets $K(s,k)$ are [countable](locally-countable.md) and,
together with the isolated singletons, form a
[compact open basis](compact-open-basis.md).

The isolated points are [dense](dense-isolated-points.md).
Their singletons belong to every $\pi$-base, yet only finitely many
can belong to any one locally finite family. Thus the space has
[no σ-locally finite $\pi$-base](sigma-locally-finite-pi-base.md).
