/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck.Ramsey
public import TopologyByExample.Theorems.BaireSouslin

/-!
# Analytic families of infinite subsets of the natural numbers

Ellentuck's characterization makes completely Ramsey families closed under the Souslin
operation. The characteristic-function map is continuous from the Ellentuck topology to
the ordinary subspace of Cantor space. The category theorem for continuous preimages
of analytic sets therefore gives Silver's theorem in its completely Ramsey form.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set MeasureTheory

namespace TopologyByExample.Ellentuck

/-- The Souslin operation preserves complete Ramseyness. -/
theorem CompletelyRamsey.souslinOperation {ι : Type*} [Countable ι] {A : List ι → Set Ellentuck}
    (hA : ∀ s, CompletelyRamsey (A s)) : CompletelyRamsey (souslinOperation A) :=
  completelyRamsey_of_baireMeasurableSet
    (baireMeasurableSet_souslinOperation fun s ↦ (hA s).baireMeasurableSet)

/-- The characteristic function of the underlying infinite set. -/
def characteristic (X : Ellentuck) (i : ℕ) : Bool := by
  classical
  exact decide (i ∈ val X)

/-- Reading the true coordinates of the characteristic function recovers the set. -/
theorem support_characteristic (X : Ellentuck) : {i | characteristic X i = true} = val X := by
  ext i
  simp only [mem_ofPred_eq, characteristic, decide_eq_true_eq]

/-- Each coordinate is fixed on an Ellentuck neighbourhood, by adding it to the
stem if present or omitting it from the reservoir if absent. -/
theorem continuous_characteristic : Continuous characteristic := by
  apply continuous_pi
  intro i
  rw [continuous_def]
  intro U _ X hX
  change characteristic X i ∈ U at hX
  by_cases hi : i ∈ val X
  · refine ⟨{i}, by simpa using singleton_subset_iff.mpr hi, fun Y hY ↦ ?_⟩
    have hy : i ∈ val Y := hY.1 (Finset.mem_singleton_self i)
    change characteristic Y i ∈ U
    simpa only [characteristic, hi, hy, decide_true] using hX
  · refine ⟨∅, by simp, fun Y hY ↦ ?_⟩
    have hy : i ∉ val Y := mt (@hY.2 i) hi
    change characteristic Y i ∈ U
    simpa only [characteristic, hi, hy, decide_false] using hX

/-- Identify the points with infinite subsets in the ordinary Cantor-space coding. -/
def toCantor : Ellentuck ≃ {x : ℕ → Bool // {i | x i = true}.Infinite} where
  toFun X := ⟨characteristic X, by rw [support_characteristic]; exact infinite_val X⟩
  invFun x := ⟨{i | x.val i = true}, x.property⟩
  left_inv X := val_injective (support_characteristic X)
  right_inv x := by
    apply Subtype.ext
    funext i
    apply Bool.eq_iff_iff.mpr
    exact Set.ext_iff.mp (support_characteristic ⟨_, x.property⟩) i

/-- Passing from the Ellentuck topology to the ordinary topology is continuous. -/
theorem continuous_toCantor : Continuous toCantor :=
  continuous_characteristic.subtype_mk _

/-- Analytic subsets of Cantor space induce completely Ramsey families. -/
theorem completelyRamsey_preimage_characteristic {D : Set (ℕ → Bool)} (hD : AnalyticSet D) :
    CompletelyRamsey (characteristic ⁻¹' D) :=
  completelyRamsey_of_baireMeasurableSet
    (baireMeasurableSet_preimage_analytic continuous_characteristic hD)

/-- Ellentuck's Corollary 11. An analytic family in the usual topology on the
infinite subsets of the natural numbers is completely Ramsey. -/
theorem completelyRamsey_of_analytic {S : Set Ellentuck} (hS : AnalyticSet (toCantor '' S)) :
    CompletelyRamsey S := by
  have h := baireMeasurableSet_preimage_analytic continuous_toCantor hS
  rw [toCantor.injective.preimage_image] at h
  exact completelyRamsey_of_baireMeasurableSet h

/-- In particular complete Ramseyness gives an infinite homogeneous subset of
any prescribed infinite set of natural numbers. -/
theorem CompletelyRamsey.ramsey {S : Set Ellentuck} (h : CompletelyRamsey S)
    (A : Set ℕ) (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ((∀ X, val X ⊆ B → X ∈ S) ∨ ∀ X, val X ⊆ B → X ∉ S) := by
  obtain ⟨B, hBA, hB, hb⟩ := h ∅ A hA
  have hX (X : Ellentuck) (hx : val X ⊆ B) : X ∈ interval ∅ B :=
    ⟨by simp, hx.trans subset_union_right⟩
  exact ⟨B, hBA, hB, hb.imp (fun hp X hx ↦ hp (hX X hx))
    (fun hn X hx ↦ disjoint_left.mp hn (hX X hx))⟩

end TopologyByExample.Ellentuck
