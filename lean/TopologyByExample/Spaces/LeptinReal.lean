/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinColumns
public import TopologyByExample.Spaces.LeptinGroup
public import TopologyByExample.Theorems.SparseTwin005

/-!
# Real-valued maps on the powers factor through countable tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J : Type}

theorem range_countable {A : Set I} (ha : A.Countable) : Countable (projection A).range := by
  let Q := {T : Set I | T.Finite ∧ T ⊆ A}
  let g (y : (projection A).range) : Q :=
    ⟨y.val.val, finite _, by
      obtain ⟨x, hx⟩ := y.property
      rw [← hx]
      exact inter_subset_right⟩
  have : Countable Q := (countable_ofPred_finite_subset ha).to_subtype
  have hg : Function.Injective g := fun _ _ h ↦
    Subtype.ext (RankedP.Row.ext (congrArg Subtype.val h))
  exact mk_le_aleph0_iff.mp ((mk_le_of_injective hg).trans mk_le_aleph0)

/-- Apply the projection on the chosen columns in each row. -/
def project (J : Type) (A : Set I) :
    Power I J →* (J → (projection A).range) where
  toFun x := fun j ↦ (projection A).rangeRestrict (x j)
  map_one' := funext fun _ ↦ map_one _
  map_mul' x y := funext fun j ↦ map_mul _ (x j) (y j)

theorem continuous_project (J : Type) (A : Set I) : Continuous (project J A) :=
  continuous_pi fun j ↦ ((continuous_trim A).comp (continuous_apply j)).subtype_mk _

theorem project_surjective (J : Type) (A : Set I) : Function.Surjective (project J A) := by
  intro x
  choose y hy using fun j ↦ (projection A).rangeRestrict_surjective (x j)
  exact ⟨y, funext hy⟩

/-- Countably many columns give a second countable topological quotient
through which any specified continuous real-valued function factors. -/
theorem factor (I J : Type) [Countable J] : RFactorizableGroup (Power I J) := by
  intro f hf
  have : LindelofSpace (Unit × Power I J) := lindelof I J Unit (compact Unit)
  obtain ⟨A, ha, he⟩ := columns le_rfl (weight_eq_aleph0_iff.mpr
    (inferInstanceAs (SecondCountableTopology ℝ))).le
    (hf.comp (continuous_snd (X := Unit)))
  have : Countable (projection A).range := range_countable (le_aleph0_iff_set_countable.mp ha)
  have : PSpace (projection A).range := PSpace.subtype (Set.range (projection A))
  have : DiscreteTopology (projection A).range := PSpace.discreteTopology_of_countable
  let g (y : J → (projection A).range) := f (fun j ↦ (y j).val)
  refine ⟨_, inferInstance, inferInstance, project J A, g, inferInstance, inferInstance,
    inferInstance, continuous_project _ _, project_surjective _ _,
    hf.comp (continuous_pi fun j ↦ continuous_subtypeVal.comp (continuous_apply j)), ?_⟩
  exact fun x ↦ he () x _ (match_retract A x)

end TopologyByExample.Leptin
