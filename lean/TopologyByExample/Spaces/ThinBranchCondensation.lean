/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchNetwork
public import TopologyByExample.Cardinals.StandardOrdinals

/-!
# A lighter Hausdorff topology on the branch group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

/-- A continuous bijection onto a Hausdorff space of small weight. -/
def Light (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
    T2Space Y ∧ Continuous f ∧ Function.Bijective f ∧ weight Y ≤ κ

variable {I : Type} [Infinite I] {B : Set (ℕ → I)}

open Classical in
/-- Forget the countable-coordinate tests. -/
def forget (x : Space B) (t : Node I) : Bool := decide (t ∈ x.val)

theorem continuous_forget : Continuous (forget (B := B)) := by
  apply continuous_pi
  intro t
  apply continuous_def.mpr
  intro U _
  apply isOpen_iff.mpr
  intro x hx
  refine ⟨{t}, countable_singleton _, fun y h ↦ ?_⟩
  change forget y t ∈ U
  change forget x t ∈ U at hx
  have he : forget y t = forget x t := by
    rw [forget, forget, decide_eq_decide]
    exact h t rfl
  rwa [he]

theorem injective_forget : Function.Injective (forget (B := B)) := by
  intro x y h
  apply Row.ext
  ext t
  simpa only [forget, decide_eq_decide] using congrFun h t

theorem light (B : Set (ℕ → I)) : Light (Space B) #I := by
  let f := forget (B := B)
  have hw : weight (Node I → Bool) ≤ #I :=
    Standard.weight_power_le (node_size I).le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk I))
  exact ⟨range f, inferInstance, Set.rangeFactorization f, inferInstance,
    continuous_forget.subtype_mk _, ⟨fun _ _ h ↦ injective_forget (congrArg Subtype.val h),
      rangeFactorization_surjective⟩, (weight_subtype_le _).trans hw⟩

end TopologyByExample.ThinBranch
