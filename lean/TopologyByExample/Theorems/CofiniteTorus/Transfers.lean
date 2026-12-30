/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Basic
public import TopologyByExample.Theorems.CofiniteTorus.Character
public import TopologyByExample.Theorems.CofiniteTorus.Proper
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.ProperSecondCountable
import Mathlib.Topology.ContinuousOn

/-!
# Properties inherited by the cofinite mapping torus

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

variable {X : Type u} [TopologicalSpace X] (g : X ≃ₜ X) (ι : Type v)

/-- Every constant-height section embeds the base as a closed subspace. -/
theorem section_closed (t : Height ι) :
    IsClosedEmbedding (fun x ↦ fold g ι (x, t)) := by
  have he : IsClosedEmbedding (fun x : X ↦ (x, t)) := by
    refine ⟨isEmbedding_prodMkLeft t, ?_⟩
    have hr : range (fun x : X ↦ (x, t)) = Prod.snd ⁻¹' {t} := by ext ⟨x, u⟩; simp [eq_comm]
    rw [hr]
    exact isClosed_singleton.preimage continuous_snd
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨(proper_fold g ι).continuous.comp he.continuous, ?_,
      (closed_fold g ι).comp he.isClosedMap⟩
  intro x y h
  rcases height_cases t with rfl | rfl | ⟨i, rfl⟩ <;> simpa using h

instance [T1Space X] : T1Space (Space g ι) := by
  constructor
  intro y
  obtain ⟨p, rfl⟩ := surjective_fold g ι y
  simpa using closed_fold g ι {p} isClosed_singleton

instance [Countable X] [Countable ι] : Countable (Space g ι) :=
  (surjective_fold g ι).countable

instance [Nonempty X] : Nonempty (Space g ι) :=
  ⟨.vertex (Classical.arbitrary X)⟩

instance [Nontrivial X] : Nontrivial (Space g ι) :=
  (section_closed g ι start).injective.nontrivial

/-- Countable height preserves first countability. -/
instance [FirstCountableTopology X] [Countable ι] : FirstCountableTopology (Space g ι) := by
  have : FirstCountableTopology (Height ι) := CofiniteTopology.firstCountableTopology
  exact firstCountable_of_finite (closed_fold g ι) (proper_fold g ι).continuous
    (surjective_fold g ι) (finite_fibre g ι)

/-- Countable height preserves second countability. -/
instance [SecondCountableTopology X] [Countable ι] : SecondCountableTopology (Space g ι) := by
  have : SecondCountableTopology (Height ι) := CofiniteTopology.secondCountableTopology
  exact secondCountable_of_proper_surjective (proper_fold g ι) (surjective_fold g ι)

/-- Paracompactness of the cofinite mapping torus is equivalent to that of the
base, even without regularity assumptions. -/
theorem paracompact_iff : ParacompactSpace (Space g ι) ↔ ParacompactSpace X := by
  refine ⟨fun _ ↦ paracompact_preimage (section_closed g ι start).isProperMap, fun _ ↦ ?_⟩
  let f : Option Bool × (X × Height ι) → X × Height ι := fun p ↦
    match p.1 with
    | none => p.2
    | some false => (g.symm p.2.1, stop)
    | some true => (g p.2.1, start)
  let : TopologicalSpace (Option Bool) := ⊥
  have : DiscreteTopology (Option Bool) := ⟨rfl⟩
  have hf : Continuous f := by
    apply continuous_prod_of_discrete_left.mpr
    rintro (_ | (_ | _))
    exacts [continuous_id, (g.symm.continuous.comp continuous_fst).prodMk continuous_const,
      (g.continuous.comp continuous_fst).prodMk continuous_const]
  have ht : ∀ x z, fold g ι x = fold g ι z → ∃ h, f (h, x) = z := by
    intro x z h
    rcases (fold_eq g ι x z).mp h with h | ⟨_, h⟩ | ⟨_, h⟩
    exacts [⟨none, h⟩, ⟨some false, h⟩, ⟨some true, h⟩]
  exact (paracompact_iff_of_family (proper_fold g ι) (surjective_fold g ι) hf ht).mp inferInstance

/-- Every compact subset has empty interior as soon as the same holds in the base. -/
instance [NowhereLocallyCompactSpace X] : NowhereLocallyCompactSpace (Space g ι) := by
  have : NowhereLocallyCompactSpace (X × Height ι) := nowhere_source isOpenMap_fst continuous_fst
  exact nowhere_image (proper_fold g ι) (surjective_fold g ι)

end TopologyByExample.CofiniteTorus
