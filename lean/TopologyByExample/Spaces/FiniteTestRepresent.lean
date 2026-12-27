/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTranslate

/-!
# Cuts of the test space

Using one basic neighbourhood function for each test gives a
witness list on the actual closed discrete set of tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

/-- The basic neighbourhood function using only the indicated column. -/
def column (i : D.I) (t : D.tips) : Set D.Space := D.patch (D.asTip.symm t) {i} 0

theorem column_basic (i : D.I) (t : D.tips) : D.column i t ∩ D.tips = {t.val} := by
  obtain ⟨y, rfl⟩ := D.asTip.surjective t
  ext x
  rw [column, Equiv.symm_apply_apply]
  constructor
  · rintro ⟨hx, ⟨z, rfl⟩⟩
    exact congrArg tip (show z = y from hx)
  rintro rfl
  exact ⟨D.mem_patch y _ _, (D.asTip y).property⟩

theorem column_reads (A : Set D.tips) {i : D.I} (h : D.Reads (D.asTip ⁻¹' A) i) :
    Disjoint (⋃ y ∈ A, D.column i y) (⋃ z ∈ Aᶜ, D.column i z) := by
  apply disjoint_left.mpr
  intro x ha hb
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp ha
  obtain ⟨z, hz, hw⟩ := mem_iUnion₂.mp hb
  have hs := h (D.asTip.symm y) (by simpa only [mem_preimage, Equiv.apply_symm_apply])
    (D.asTip.symm z) (by
      simpa only [mem_preimage, Equiv.apply_symm_apply, mem_compl_iff] using hz)
  exact disjoint_left.mp (D.disjoint_iff.mpr
    ⟨i, Finset.mem_singleton_self _, Finset.mem_singleton_self _, hs⟩) hx hw

theorem witnesses (h : D.Universal) : Witnesses D.tips (range D.column) := by
  constructor
  · rintro _ ⟨i, rfl⟩ t
    exact ⟨D.patch_open _ _ _, D.column_basic i t⟩
  intro A
  obtain ⟨i, hi⟩ := h (D.asTip ⁻¹' A)
  exact ⟨_, mem_range_self i, D.column_reads A hi⟩

theorem cardinality_tips : #D.tips = #D.Y := Cardinal.mk_congr D.asTip.symm

theorem obstruction {κ : Cardinal.{0}} (hy : #D.Y = ℵ₁) (hi : #D.I < κ)
    (h : D.Universal) (hn : ¬ D.Separates) : Obstruction κ :=
  ⟨D.Space, inferInstance, D.tips, D.normal_of_universal h, inferInstance,
    D.closed_tips, D.discrete_tips, D.cardinality_tips.trans hy,
    ⟨range D.column, mk_range_le.trans_lt hi, D.witnesses h⟩,
    fun hs ↦ hn (D.separates_iff.mpr hs)⟩

end TopologyByExample.FiniteTests.Data
