/-
Copyright (c) 2026 Evgenii Pavlov and Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.RaikovCompleteAbelian
import TopologyByExample.Theorems.SparseTwin008

/-!
# Real-valued extension in an abelian overgroup

Use the Raĭkov completion of the ambient abelian group as a completion of
its dense subgroup. The Gδ-density assumption puts the whole ambient group
inside the Gδ-closure of the subgroup.

The completion construction follows Deklan Webster's
`MeasurableGroup.exists_completion` in `MeasurableSquares`.
This adaptation was written by Codex (OpenAI's GPT-6 model) under the
direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- A PT-group which is Gδ-dense in an abelian group is C-embedded there. -/
public theorem pt_ext (D M : Type) [Group D] [TopologicalSpace D]
    [CommGroup M] [TopologicalSpace M] [IsTopologicalGroup M] [T2Space M]
    (i : D →* M) (hi : IsEmbedding i)
    (hd : ArhangelskiiTkachenkoGroups2.IsGDeltaDense (range i))
    (h : RecentProgress2.IsPTGroup D) :
    ∀ f : D → ℝ, Continuous f → ∃ g : M → ℝ, Continuous g ∧ ∀ x, g (i x) = f x := by
  intro f hf
  have hid : DenseRange i := by
    intro x
    exact mem_closure_iff.mpr fun U hu hx ↦ hd _ hu.isGδ ⟨x, hx⟩
  have : T2Space (Additive M) := ‹T2Space M›
  let _ : UniformSpace (Additive M) := IsTopologicalAddGroup.rightUniformSpace (Additive M)
  have : IsUniformAddGroup (Additive M) := isUniformAddGroup_of_addCommGroup
  let R := Multiplicative (UniformSpace.Completion (Additive M))
  let c : M →* R := AddMonoidHom.toMultiplicative
    (UniformSpace.Completion.toCompl : Additive M →+ UniformSpace.Completion (Additive M))
  have hc : IsEmbedding c :=
    (UniformSpace.Completion.isUniformEmbedding_coe (Additive M)).isEmbedding
  have hcd : DenseRange c := (UniformSpace.Completion.denseRange_coe :
    DenseRange ((↑) : Additive M → UniformSpace.Completion (Additive M)))
  let j := c.comp i
  have hj : RecentProgress2.IsRaikovCompletion D R j :=
    ⟨raikovCompleteGroup_multiplicative _, hc.comp hi, hcd.comp hid hc.continuous⟩
  have hcl (x : M) : c x ∈ RecentProgress2.gDeltaClosure (range j) := by
    intro U hu hx
    obtain ⟨_, hmem, d, rfl⟩ := hd _ (hu.preimage hc.continuous) ⟨x, hx⟩
    exact ⟨j d, hmem, d, rfl⟩
  obtain ⟨g, hg, he⟩ := h.2.2 R j hj f hf
  exact ⟨fun x ↦ g ⟨c x, hcl x⟩, hg.comp (hc.continuous.subtype_mk hcl), he⟩

end TopologyByExample.OpenProblems.Resolved.Amplifier
