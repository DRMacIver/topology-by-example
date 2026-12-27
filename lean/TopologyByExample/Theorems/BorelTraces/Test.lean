/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelTraces.Universal
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A single complete test for the third multiplicative class

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BorelTraces

open Set Topology TopologicalSpace

open Cardinal

/-- Read the first two tracks of a binary sequence as a code and a point. -/
def read (a : Cantor) : Cantor × Cantor :=
  (fun i ↦ a (Nat.pair 0 i), fun i ↦ a (Nat.pair 1 i))

theorem continuous_read : Continuous read :=
  (continuous_pi fun _ ↦ continuous_apply _).prodMk (continuous_pi fun _ ↦ continuous_apply _)

/-- The other tracks in this coding are redundant. -/
def write (c x : Cantor) : Cantor :=
  fun n ↦ if n.unpair.1 = 0 then c n.unpair.2 else x n.unpair.2

theorem continuous_write (c : Cantor) : Continuous (write c) := by
  apply continuous_pi
  intro i
  by_cases hi : i.unpair.1 = 0
  · simp only [write, hi, ite_true]
    exact continuous_const
  · simp only [write, hi, ite_false]
    exact continuous_apply _

@[simp]
theorem read_write (c x : Cantor) : read (write c x) = (c, x) := by
  simp [read, write]

/-- A fixed set of the third multiplicative class witnessing every such set
by continuous reduction. -/
def test : Set Cantor := read ⁻¹' (universal Cantor)ᶜ

theorem sigmaThree_compl_test : SigmaThree testᶜ := by
  rw [test, ← preimage_compl, compl_compl]
  exact (universal_sigmaThree _).preimage continuous_read

theorem reduce_compl {A : Set Cantor} (h : SigmaThree A) :
    ∃ f : Cantor → Cantor, Continuous f ∧ f ⁻¹' test = Aᶜ := by
  obtain ⟨c, hc⟩ := h.section_exists
  refine ⟨write c, continuous_write c, ?_⟩
  ext x
  simp only [test, mem_preimage, read_write, mem_compl_iff, hc]

/-- Complementation on the entire Cantor space would produce a section
that disagrees with itself at its own code. -/
theorem not_collapse_univ : ¬ CollapseOn (univ : Set Cantor) := by
  intro h
  obtain ⟨A, hA, ha⟩ := h _ ((universal_sigmaThree Cantor).preimage
    (continuous_id.prodMk continuous_id))
  obtain ⟨c, hc⟩ := hA.section_exists
  exact iff_not_self ((hc c).trans (ha c (mem_univ c)))

theorem not_sigmaThree_test : ¬ SigmaThree test := by
  intro h
  apply not_collapse_univ
  intro A hA
  obtain ⟨f, hf, e⟩ := reduce_compl hA
  refine ⟨f ⁻¹' test, h.preimage hf, fun x _ ↦ ?_⟩
  rw [e, mem_compl_iff]

/-- The test set can be represented on any set of the prescribed size. -/
def TestTraces (κ : Cardinal.{0}) : Prop :=
  ∀ S : Set Cantor, #S ≤ κ → ∃ A, SigmaThree A ∧ ∀ x ∈ S, x ∈ A ↔ x ∈ test

variable {κ : Cardinal.{0}}

/-- It suffices to approximate the test set on the continuously recoded domain. -/
theorem TestTraces.collapse (h : TestTraces κ) {S : Set Cantor} (hs : #S ≤ κ) :
    CollapseOn S := by
  intro A hA
  obtain ⟨f, hf, e⟩ := reduce_compl hA
  obtain ⟨B, hb, he⟩ := h (f '' S) (mk_image_le.trans hs)
  refine ⟨f ⁻¹' B, hb.preimage hf, fun x hx ↦ ?_⟩
  rw [mem_preimage, he (f x) (mem_image_of_mem f hx), ← mem_preimage, e, mem_compl_iff]

theorem testTraces_iff :
    TestTraces κ ↔ ∀ S : Set Cantor, #S ≤ κ → CollapseOn S := by
  refine ⟨fun h _ hs ↦ h.collapse hs, fun h S hs ↦ ?_⟩
  simpa only [mem_compl_iff, not_not] using h S hs _ sigmaThree_compl_test

/-- In particular at ℵ₁ the approximation hypothesis implies the failure of CH. -/
theorem TestTraces.lt_continuum (h : TestTraces κ) : κ < 𝔠 := by
  apply lt_of_not_ge
  intro he
  apply not_collapse_univ
  apply h.collapse
  simpa only [mk_univ, Cantor, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using he

end TopologyByExample.BorelTraces
