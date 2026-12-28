---
name: Cocountable refinement of the right order topology on the reals
construction:
  operator: cocountable-refinement
  args: [right-order-reals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RefinedRightRays.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RefinedRightRays.nontrivial}
lean:
  type: TopologyByExample.CocountableRefinement (Topology.WithUpper ℝ)
  module: TopologyByExample.Spaces.RefinedRightRays
forms:
  subject: the cocountable refinement of the right order topology on the reals
---
## Definition

Give $\mathbb R$ the [cocountable refinement](../../operators/cocountable-refinement.md)
of the [right order topology](../right-order-reals/index.md). A base consists of
the sets $(a,\infty)\setminus C$ for real $a$ and countable $C$.

## Description

Every neighbourhood of $x$ contains all but countably many reals above
$x$. This gives both [hyperconnectedness](hyperconnected.md) and the
[almost P property](almost-p-space.md). Yet the whole space is
[meagre](second-category.md), since the closed initial segments
$(-\infty,n]$ for $n\in\mathbb N$ have empty interior.
