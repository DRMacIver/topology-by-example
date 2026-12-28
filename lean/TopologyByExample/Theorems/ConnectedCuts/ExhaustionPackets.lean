/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.WeakPackets
public import TopologyByExample.Theorems.ConnectedCuts.BasisBlock

/-!
# Evaluation limits from increasing finite samples

The punctured sample of a finite subspace pairs to one with an indicator
exactly when the two subspaces have a common nonzero vector. Exhausting
an infinite subspace therefore yields eventually stable responses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

open Classical in
/-- Weight one on a finite subspace except for its origin. -/
def Window.punctured (T : Window) : Packet where
  support := T.property.toFinset.erase 0
  toFun x := if x ≠ 0 ∧ x ∈ T.val then 1 else 0
  mem_support_toFun := by
    intro x
    simp

theorem pairing_punctured (T : Window) (g : Full) :
    pairing g T.punctured + g 0 = ∑ x ∈ T.property.toFinset, g x := by
  classical
  have hs : pairing g T.punctured = ∑ x ∈ T.property.toFinset.erase 0, g x := by
    rw [pairing_apply]
    refine Finset.sum_congr rfl fun x hx ↦ ?_
    have hp : T.punctured x = 1 :=
      (bit_cases _).resolve_left (Finsupp.mem_support_iff.mp hx)
    rw [hp, one_mul]
  rw [hs]
  exact Finset.sum_erase_add _ _ (T.property.mem_toFinset.mpr T.val.zero_mem)

open Classical in
theorem punctured_test (T : Window) (L : Flat) :
    pairing (fullCode L) T.punctured =
      if ∃ v ∈ T.val, v ≠ 0 ∧ v ∈ L then 1 else 0 := by
  classical
  split
  · next h =>
    obtain ⟨v, hv, hn, hm⟩ := h
    have h₁ := sum_indicator_coset_eq_zero T.val L T.property hn hv hm 0
    simp only [zero_add] at h₁
    apply add_right_cancel (b := (1 : Scalar))
    rw [← (fullCode_iff L 0).mpr L.zero_mem, pairing_punctured, ZModModule.add_self]
    exact h₁
  · next h =>
    rw [pairing_apply]
    apply Finset.sum_eq_zero
    intro v hv
    obtain ⟨hn, hm⟩ := Finset.mem_erase.mp
      (show v ∈ T.property.toFinset.erase 0 from hv)
    have hv' : v ∉ L := fun hvl ↦ h ⟨v, T.property.mem_toFinset.mp hm, hn, hvl⟩
    simp [fullCode, Conj5PolishCutSubgroup.indicator, hv']

/-- The punctured samples of the successive initial subspaces of `W`. -/
def exhaust (W : Flat) (n : ℕ) : Packet := ((initial n).cut W).punctured

open Classical in
theorem exhaust_limit (W : Flat) :
    PointLimit (exhaust W) (fun x ↦ if x ≠ 0 ∧ x ∈ W then 1 else 0) := by
  intro x
  obtain ⟨N, hN⟩ := exists_initial x
  filter_upwards [eventually_ge_atTop N] with n hn
  change (if x ≠ 0 ∧ x ∈ ((initial n).cut W).val then (1 : Scalar) else 0) = _
  simp [Window.cut, initial_mono hn hN]

open Classical in
theorem exhaust_test (W L : Flat) :
    ∀ᶠ n in atTop, pairing (fullCode L) (exhaust W n) =
      if ∃ v ∈ W, v ≠ 0 ∧ v ∈ L then 1 else 0 := by
  classical
  by_cases h : ∃ v ∈ W, v ≠ 0 ∧ v ∈ L
  · obtain ⟨v, hv, hn, hm⟩ := h
    obtain ⟨N, hN⟩ := exists_initial v
    filter_upwards [eventually_ge_atTop N] with n hi
    rw [exhaust, punctured_test, ite_eq_left, ite_eq_left]
    · exact ⟨v, hv, hn, hm⟩
    · exact ⟨v, ⟨initial_mono hi hN, hv⟩, hn, hm⟩
  · exact Eventually.of_forall fun n ↦ by
      rw [exhaust, punctured_test, ite_eq_right, ite_eq_right h]
      exact fun ⟨v, hv, hn, hm⟩ ↦ h ⟨v, hv.2, hn, hm⟩

theorem exhaust_stabilizes (W : Flat) {g : Full} (hg : g ∈ fullSubgroup V) :
    ∃ c, ∀ᶠ n in atTop, pairing g (exhaust W n) = c := by
  induction hg using Submodule.span_induction with
  | mem g hg =>
    obtain ⟨L, rfl⟩ := hg
    exact ⟨_, exhaust_test W L.val⟩
  | zero => exact ⟨0, Eventually.of_forall fun _ ↦ Finsupp.linearCombination_zero_apply _ _⟩
  | add _ _ _ _ ha hb =>
    obtain ⟨a, ha⟩ := ha
    obtain ⟨b, hb⟩ := hb
    refine ⟨a + b, ?_⟩
    filter_upwards [ha, hb] with n hn hn'
    rw [pairing_add, hn, hn']
  | smul c g _ h =>
    rcases bit_cases c with rfl | rfl
    · rw [zero_smul]
      exact ⟨0, Eventually.of_forall fun _ ↦ Finsupp.linearCombination_zero_apply _ _⟩
    · rwa [one_smul]

end TopologyByExample.ConnectedCuts.Boolean
