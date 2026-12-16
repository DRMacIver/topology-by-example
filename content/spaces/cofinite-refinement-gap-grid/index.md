---
name: Gap grid with finite deletions
construction:
  operator: cofinite-refinement
  args: [gap-grid]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨⟨0, 0⟩⟩⟩"}
lean:
  type: TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
  module: TopologyByExample.Spaces.General.Bundle28
forms:
  subject: the gap grid with finite deletions
---
## Definition

Take the [cofinite refinement](../../operators/cofinite-refinement.md)
of the [gap grid](../gap-grid/index.md). Basic neighbourhoods of $x$ are
its upper cone $\uparrow x$ with finitely many points other than $x$ deleted.

## Description

The space is T₁. Its homeomorphisms are still exactly the
[translations](abelian-homeomorphism-group.md), and inversion is
[discontinuous](compact-open-homeo-group.md) in the compact-open topology.
