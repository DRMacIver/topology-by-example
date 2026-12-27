/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Uniqueness
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Uniqueness for the two-component hyperspaces of dendrites

The closedness of the endpoints gives the closed leaf sets required by
the recognition argument. We identify the catalogue hyperspace with
the space defined by upper and lower tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DendriteC2Example

open DendriteC2 Opit2Ch18To37

/-- The two descriptions of the two-component Vietoris hyperspace agree. -/
def presentation (X : Type*) [TopologicalSpace X] : Member X ≃ₜ NFoldHyperspace X 2 where
  toFun K := ⟨⟨K.val, K.closed, K.nonempty⟩, K.covered⟩
  invFun K := ⟨K.val.val, K.val.property.1, K.val.property.2, K.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    refine continuous_induced_rng.mpr (continuous_generateFrom_iff.mpr ?_)
    rintro _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩)
    · exact Member.inside_open hu
    · exact Member.meets_open hu
  continuous_invFun := by
    refine Member.continuous_iff.mpr ⟨?_, ?_⟩
    · intro U hu
      have ho : IsOpen {K : VietorisHyperspace X | K.val ⊆ U} :=
        isOpen_generateFrom_of_mem (Or.inl ⟨U, hu, rfl⟩)
      exact ho.preimage continuous_subtypeVal
    · intro U hu
      have ho : IsOpen {K : VietorisHyperspace X | (K.val ∩ U).Nonempty} :=
        isOpen_generateFrom_of_mem (Or.inr ⟨U, hu, rfl⟩)
      exact ho.preimage continuous_subtypeVal

private theorem closed_leaves {X : Type*} [TopologicalSpace X] (h : DendriteSpace X)
    (he : IsClosed {x : X | IsEndpointInDendroid x}) : ClosedEnds X := by
  have : DendriteC2.Tree X := tree_of_dendrite h
  have heq : {x : X | Leaf x} = {x : X | IsEndpointInDendroid x} :=
    Set.ext fun _ ↦ leaf_iff
  exact { closed := heq.symm ▸ he }

/-- TBE-OP-4210, the uniqueness question for dendrites with closed endpoint sets. -/
theorem unique_c2 : HerreraCarrascoDendriteClosedEndpointsUniqueC2 := by
  rintro X Y τ τ' hx hy hcx hcy ⟨e⟩
  have : ClosedEnds X := closed_leaves hx hcx
  have : ClosedEnds Y := closed_leaves hy hcy
  exact uniqueness (((presentation X).trans e).trans (presentation Y).symm)

end TopologyByExample.OpenProblems.Solutions.DendriteC2Example
