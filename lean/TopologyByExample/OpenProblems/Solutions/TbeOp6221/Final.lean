/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CosetTopologyGroup.Space
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# TBE-OP-6221: an alternative witness

TBE-OP-6221 was first resolved by Evgenii Pavlov, whose solution and credit are
`TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6221` (a product with an
uncountable compact Boolean incidence space). The library modules
`TopologyByExample.Spaces.CosetTopologyGroup.*` give an independent, single-space witness:
the Boolean group `A^ℕ`, `A = F₂[x, x⁻¹]`, carrying a coset topology whose closed sets
are intersections of finite unions of cosets of coordinate subgroups and edge-labelled subgroups of
an asymmetric graph, together with product-nowhere-dense sets. Its homeomorphisms are exactly the
translations, every compact set is finite and the space is hyperconnected. It is kept as a second
example and earns no separate credit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open TopologyByExample.CosetTopologyGroup

/-- TBE-OP-6221 has a positive answer. -/
theorem proved : HomeomorphismProfiles.HomeomorphismProfile00011011011100001001000 := by
  have h := concrete_rigid
  exact ⟨Tau concrete.setup, inferInstance, concrete.setup.uniquelyHomogeneous h,
    concrete.setup.not_compactSpace, concrete.setup.not_t2, concrete.setup.t1,
    concrete.setup.notCountableHomeo h, concrete.setup.abelian h, concrete.setup.torsion h,
    concrete.setup.bihomogeneous h, concrete.setup.not_compactOpenHomeoGroup h,
    concrete.setup.not_cdh h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
