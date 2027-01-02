/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Changing coordinates and testing distinct images

An injection of coordinates induces a continuous map of binary cubes.
For a fixed set of points the condition that only finitely many of them
occur among the selected images is Fσ, even when the enumeration has
repetitions. This gives an Fσδ bound for countably tested convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TallIdeal

namespace TopologyByExample.Alpha

variable {ι κ : Type*} {e : ι → κ} {z : ι → Bool} {k : κ}

open scoped Classical in
/-- Transport the selected coordinates along e, with zeros off its range. -/
noncomputable def bitImage (e : ι → κ) (z : ι → Bool) : κ → Bool :=
  fun k ↦ decide (∃ i, e i = k ∧ z i = true)

open scoped Classical in
/-- A coordinate is selected exactly when it is the image of a selected one. -/
theorem bitImage_true_iff : bitImage e z k = true ↔ ∃ i, e i = k ∧ z i = true :=
  decide_eq_true_iff

/-- An injection makes each output bit constant or a single input bit. -/
theorem continuous_bitImage (he : Injective e) : Continuous (bitImage e) := by
  apply continuous_pi
  intro j
  by_cases hj : j ∈ range e
  · obtain ⟨i, rfl⟩ := hj
    have h : (fun z ↦ bitImage e z (e i)) = fun z ↦ z i := by
      funext z
      apply Bool.eq_iff_iff.mpr
      simp only [bitImage_true_iff, he.eq_iff, exists_eq_left]
    rw [h]
    exact continuous_apply _
  have h : (fun z ↦ bitImage e z j) = fun _ ↦ false := by
    funext z
    exact Bool.eq_false_iff.mpr fun hx ↦
      let ⟨i, hi, _⟩ := bitImage_true_iff.mp hx
      hj ⟨i, hi⟩
  rw [h]
  exact continuous_const

/-- Decoding recovers the direct image of the selected coordinates. -/
theorem decode_bitImage (e : ι → ℕ) (z : ι → Bool) :
    decode (bitImage e z) = e '' {i | z i = true} := by
  ext j
  exact bitImage_true_iff.trans ⟨fun ⟨i, hi, hz⟩ ↦ ⟨i, hz, hi⟩,
    fun ⟨i, hz, hi⟩ ↦ ⟨i, hi, hz⟩⟩

variable {X : Type*} {f : ℕ → X}

/-- The finite-image test at a bounded number of output values. -/
def boundedTest (f : ℕ → X) (E : Set X) (k : ℕ) : Set (ℕ → Bool) :=
  {z | f '' decode z ∩ E ⊆ f '' Iic k}

/-- The bounded test is closed because a single selected coordinate
witnesses failure. -/
theorem boundedTest_closed (f : ℕ → X) (E : Set X) (k : ℕ) :
    IsClosed (boundedTest f E k) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro z hz
  obtain ⟨_, ⟨⟨i, hi, rfl⟩, he⟩, hn⟩ := not_subset.mp hz
  exact ⟨{w | w i = true}, fun w hw h ↦ hn (h ⟨⟨i, hw, rfl⟩, he⟩),
    (isOpen_discrete ({true} : Set Bool)).preimage
      (continuous_apply i : Continuous (fun w : ℕ → Bool ↦ w i)), hi⟩

/-- Bounding the distinct selected values is equivalent to finiteness. -/
theorem finite_iff_boundedTest (f : ℕ → X) (E : Set X) (z : ℕ → Bool) :
    (f '' decode z ∩ E).Finite ↔ z ∈ ⋃ k, boundedTest f E k := by
  constructor
  · intro h
    have he : ∀ᶠ k in atTop, ∀ x ∈ f '' decode z ∩ E, x ∈ f '' Iic k := by
      refine (eventually_all_finite h).mpr ?_
      rintro _ ⟨⟨i, -, rfl⟩, -⟩
      exact (eventually_ge_atTop i).mono fun k hk ↦ ⟨i, hk, rfl⟩
    obtain ⟨k, hk⟩ := he.exists
    exact mem_iUnion.mpr ⟨k, fun x hx ↦ hk x hx⟩
  intro h
  obtain ⟨k, hk⟩ := mem_iUnion.mp h
  exact ((finite_Iic k).image f).subset hk

variable [TopologicalSpace X] {x : X}

/-- Positive codes are Fσδ whenever convergence on the range is detected
by countably many tests. -/
theorem CountablyTested.convergingFamily_closed_representation
    (h : CountablyTested x (range f)) :
    ∃ C : ℕ → ℕ → Set (ℕ → Bool), (∀ i j, IsClosed (C i j)) ∧
      codes (convergingFamily x f) = ⋂ i, ⋃ j, C i j := by
  obtain ⟨E, he⟩ := h
  refine ⟨fun i ↦ boundedTest f (E i), fun _ ↦ boundedTest_closed _ _, ?_⟩
  ext z
  change Converges x (f '' decode z) ↔ _
  rw [he _ (image_subset_range _ _), mem_iInter]
  exact forall_congr' fun i ↦ finite_iff_boundedTest f (E i) z

end TopologyByExample.Alpha
