/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Elementary.DiamondTable

/-!
# A diamond sequence from predictions of countable forcing data

Read the predicted relations as conditions, a distinguished condition, the
order, dense sets, membership and decisions of bits, in that order. On every
row where this is possible, choose a directed family containing the distinguished
condition and meeting the dense sets cofinally. The guess consists of all bits
marked by some member of this family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderDiamond

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d b : ZFSet.{u}}

/-- The binary relation with tag `n` predicted at height `δ`. -/
@[expose] noncomputable def read (d b δ : ZFSet.{u}) (n : ℕ) :=
  DiamondTable.entry d b δ (zfNat n)

/-- A directed family through the distinguished condition meeting all predicted dense
sets cofinally, expressed entirely on the ordinal `δ`. -/
@[expose] def Meets (d b δ U : ZFSet.{u}) : Prop :=
  U ⊆ δ ∧ (∀ i ∈ U, read d b δ 1 i i) ∧ (∃ i ∈ U, read d b δ 2 i i) ∧
    (∀ i ∈ U, ∀ j ∈ U, ∃ k ∈ U, read d b δ 3 k i ∧ read d b δ 3 k j) ∧
    ∀ j ∈ δ, read d b δ 4 j j → ∀ i ∈ U, ∃ k ∈ U, read d b δ 5 k j ∧ read d b δ 3 k i

/-- Choose the guesses before knowing the forcing data to which we will apply them. -/
theorem exists_guesses (hd : DiamondTable V d b) :
    ∃ D ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V (aleph1In V)) D ∧
      (∀ δ ∈ aleph1In V, apply D δ ⊆ δ) ∧
      ∀ δ ∈ aleph1In V, (∃ U ∈ V, Meets d b δ U) →
        ∃ U ∈ V, Meets d b δ U ∧
          ∀ β ∈ δ, β ∈ apply D δ ↔ ∃ i ∈ U, read d b δ 6 i β := by
  have hD := hd.sequence
  have hB := hd.pairing
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hpow := powersetIn_mem ho
  have hm : Definable2 V (Meets d b) := by
    unfold Meets read DiamondTable.entry DiamondTable.code
    zfdef
  let C (δ U : ZFSet.{u}) := (∃ Y ∈ V, Meets d b δ Y) → Meets d b δ U
  have hC : Definable2 V C := by unfold C; zfdef [hm]
  obtain ⟨f, hf, hff, hc⟩ := exists_selector_of_definable ho hpow hC fun δ hδ ↦ by
    by_cases h : ∃ Y ∈ V, Meets d b δ Y
    · obtain ⟨Y, hY, h⟩ := h
      exact ⟨Y, (mem_powersetIn ho).mpr ⟨hY, fun _ hi ↦
        isOrdinal_aleph1In.isTransitive _ hδ (h.1 hi)⟩, fun _ ↦ h⟩
    · exact ⟨∅, (mem_powersetIn ho).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
        fun hh ↦ (h hh).elim⟩
  let A (δ β : ZFSet.{u}) := ∃ i ∈ apply f δ, read d b δ 6 i β
  have ha : Definable2 V A := by unfold A read DiamondTable.entry DiamondTable.code; zfdef
  let P (δ x : ZFSet.{u}) := x ⊆ δ ∧ ∀ β ∈ δ, β ∈ x ↔ A δ β
  have hp : Definable2 V P := by unfold P; zfdef [ha]
  obtain ⟨D, hDv, hDf, hDs⟩ := exists_selector_of_definable ho hpow hp fun δ hδ ↦ by
    have hδv := trans ho hδ
    have ht : Definable1 V (A δ) := by zfdef [ha]
    refine ⟨ZFSet.sep (A δ) δ, (mem_powersetIn ho).mpr ⟨sep_mem_of_definable ht hδv,
      fun _ h ↦ isOrdinal_aleph1In.isTransitive _ hδ (ZFSet.mem_sep.mp h).1⟩, ZFSet.sep_subset,
      fun β hβ ↦ ZFSet.mem_sep.trans (and_iff_right hβ)⟩
  exact ⟨D, hDv, hDf, fun δ hδ ↦ (hDs δ hδ).1, fun δ hδ h ↦
    ⟨apply f δ, trans hpow (apply_mem_codomain hff hδ), hc δ hδ h, (hDs δ hδ).2⟩⟩

end TopologyByExample.Forcing.LadderDiamond
