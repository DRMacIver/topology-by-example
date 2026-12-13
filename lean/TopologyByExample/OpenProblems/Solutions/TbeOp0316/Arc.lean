/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc.Translation
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc.Abelian

/-!
# A nonconstant path in a compact connected group

An infinite-order character on the compact closure of a cyclic subgroup gives a path
starting at the identity with distinct endpoints. Composing with the inclusion of the
subgroup gives the desired path in the ambient group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- A nontrivial compact connected Hausdorff group has a nonconstant path from the identity. -/
public theorem exists_path (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [CompactSpace G] [ConnectedSpace G] [Nontrivial G] :
    ∃ γ : C(unitInterval, G), γ 0 = 1 ∧ γ 1 ≠ 1 := by
  obtain ⟨x, χ, hχ⟩ := Arc.exists_infinite_character G
  let H := (Subgroup.zpowers x).topologicalClosure
  have : CompactSpace H := isCompact_iff_compactSpace.mp
    (Subgroup.zpowers x).isClosed_topologicalClosure.isCompact
  let _ : CommGroup H := { (inferInstance : Group H) with mul_comm := mul_comm' }
  obtain ⟨γ, hγ, hne⟩ := exists_path_abelian H χ hχ
  refine ⟨⟨fun t => γ t, continuous_subtypeVal.comp γ.continuous⟩, ?_, ?_⟩
  · exact congrArg Subtype.val hγ
  · exact fun he => hne (Subtype.ext he)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
