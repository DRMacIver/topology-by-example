/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Flipping the free coordinates of a binary cube

If flipping every coordinate outside any prescribed finite set
exchanges a family and its complement, that family cannot have the
Baire property. The argument uses a single flip chosen after seeing
an open approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Cube

open Filter

variable {D : Type*}

open Classical in
/-- Complement every bit outside a specified set of coordinates. -/
def flip (F : Set D) (a : D → Bool) (i : D) : Bool :=
  if i ∈ F then a i else !(a i)

theorem flip_continuous (F : Set D) : Continuous (flip F) := by
  classical
  refine continuous_pi fun i ↦ ?_
  by_cases h : i ∈ F
  · simp only [flip, h, ite_true]
    exact continuous_apply i
  have hc : Continuous (fun b : Bool ↦ !b) := continuous_of_discreteTopology
  simp only [flip, h, ite_false]
  exact hc.comp (continuous_apply i)

theorem flip_involutive (F : Set D) : Involutive (flip F) := by
  intro a
  funext i
  by_cases h : i ∈ F <;> simp [flip, h]

/-- A flip as a homeomorphism. -/
def flipHomeo (F : Set D) : (D → Bool) ≃ₜ (D → Bool) where
  toFun := flip F
  invFun := flip F
  left_inv := flip_involutive F
  right_inv := flip_involutive F
  continuous_toFun := flip_continuous F
  continuous_invFun := flip_continuous F

theorem flip_open {U : Set (D → Bool)} (ho : IsOpen U) :
    ∃ F : Set D, F.Finite ∧ ∃ V : Set (D → Bool), IsOpen V ∧ V.Nonempty ∧
      ∀ a ∈ V, a ∈ U ↔ flip F a ∈ U := by
  rcases U.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨∅, finite_empty, univ, isOpen_univ, univ_nonempty, fun _ _ ↦ by simp⟩
  have hn := ho.mem_nhds ha
  rw [nhds_pi, Filter.mem_pi] at hn
  obtain ⟨F, hf, T, ht, hu⟩ := hn
  have hm : flip F a ∈ U := by
    apply hu
    intro i hi
    simp only [flip, hi, ite_true]
    exact mem_of_mem_nhds (ht i)
  exact ⟨F, hf, U ∩ flip F ⁻¹' U, ho.inter (ho.preimage (flip_continuous F)),
    ⟨a, ha, hm⟩, fun _ h ↦ iff_of_true h.1 h.2⟩

theorem not_baire_of_flip {P : Set (D → Bool)}
    (h : ∀ F : Set D, F.Finite → ∀ a, flip F a ∈ P ↔ a ∉ P) : ¬ BaireMeasurableSet P := by
  intro hp
  obtain ⟨U, hu, he⟩ := hp.residualEq_isOpen
  obtain ⟨F, hf, V, hv, hn, hk⟩ := flip_open hu
  rw [Filter.eventuallyEqSet_iff] at he
  have ht := tendsto_residual_of_isOpenMap (flip_continuous F) (flipHomeo F).isOpenMap
  have hs : {a | (a ∈ P ↔ a ∈ U) ∧ (flip F a ∈ P ↔ flip F a ∈ U)} ∈ residual _ :=
    inter_mem he (ht he)
  obtain ⟨a, ha, h₁, h₂⟩ := (dense_of_mem_residual hs).inter_open_nonempty V hv hn
  have hh := (h₁.trans (hk a ha)).trans (h₂.symm.trans (h F hf a))
  exact iff_not_self hh

end Cube

end TopologyByExample.ConnectedCuts
