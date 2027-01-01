/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Supports

/-!
# Extending a finite table

A new test can be zero. A new upper bound can exceed all existing
test values. A delay only provides additional excuses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {κ e p x y r w : ZFSet.{u}}

/-- Adjoin a value which meets all comparisons in the table. -/
theorem Body.adjoin (h : Body κ e p) (hm : cell x y r w ∈ entries κ)
    (hn : ∀ a, cell x y r a ∉ p)
    (h0 : r = zfNat 0 → ∀ ⦃s k c⦄, k ∈ ZFSet.omega → cell s k (zfNat 1) c ∈ p → c ∈ w →
      Outside e x s → Excused e p x y s k)
    (h1 : r = zfNat 1 → ∀ ⦃i n a⦄, cell i n (zfNat 0) a ∈ p → a ∈ w)
    (h2 : r = zfNat 2 → Late e x y w) : Body κ e (insert (cell x y r w) p) := by
  have hsub : p ⊆ insert (cell x y r w) p :=
    fun _ hz ↦ ZFSet.mem_insert_iff.mpr (.inr hz)
  refine ⟨fun z hz ↦ ?_, (h.finite.insert _).subset (fun _ hz ↦ ZFSet.mem_insert_iff.mp hz),
    ?_, ?_, ?_⟩
  · obtain rfl | hz := ZFSet.mem_insert_iff.mp hz
    · exact hm
    exact h.sub hz
  · intro i _ j _ k _ a _ b _ hfa hfb
    rcases ZFSet.mem_insert_iff.mp hfa with ha | ha <;>
      rcases ZFSet.mem_insert_iff.mp hfb with hb | hb
    · exact (cell_inj.mp (ha.trans hb.symm)).2.2.2
    · obtain ⟨rfl, rfl, rfl, rfl⟩ := cell_inj.mp ha
      exact (hn _ hb).elim
    · obtain ⟨rfl, rfl, rfl, rfl⟩ := cell_inj.mp hb
      exact (hn _ ha).elim
    exact h.agree ha hb
  · intro i hi s hs a ha he
    rcases ZFSet.mem_insert_iff.mp he with he | he
    · obtain ⟨rfl, rfl, rfl, rfl⟩ := cell_inj.mp he
      exact h2 rfl
    exact h.delayed i hi s hs a ha he
  intro i hi n hn s hs k hk a ha c hc ht' hg' hlt hout
  rcases ZFSet.mem_insert_iff.mp ht' with ht | ht
  · obtain ⟨rfl, rfl, rfl, rfl⟩ := cell_inj.mp ht
    rcases ZFSet.mem_insert_iff.mp hg' with hg | hg
    · have := zfNat_injective (cell_inj.mp hg).2.2.1
      omega
    exact (h0 rfl hk hg hlt hout).mono hsub
  rcases ZFSet.mem_insert_iff.mp hg' with hg | hg
  · obtain ⟨rfl, rfl, rfl, rfl⟩ := cell_inj.mp hg
    exact (ZFSet.mem_asymm hlt (h1 rfl ht)).elim
  exact (h.compare _ hi _ hn _ hs _ hk _ ha _ hc ht hg hlt hout).mono hsub

theorem exists_late (e i s : ZFSet.{u}) : ∃ w ∈ ZFSet.omega, Late e i s w := by
  by_cases h : Outside e i s
  · exact ⟨_, ZFSet.omega_zero, .inl h⟩
  unfold Outside at h
  push Not at h
  obtain ⟨j, hj, he⟩ := h
  exact ⟨_, ZFSet.omega_succ hj, .inr ⟨j, hj, ZFSet.mem_insert _ _, he⟩⟩

/-- Every single coordinate can be given a value. -/
theorem Body.extend (h : Body κ e p) (hx : x ∈ κ) (hy : y ∈ κ)
    (hr : r ∈ ZFSet.omega) :
    ∃ q, Body κ e q ∧ p ⊆ q ∧ ∃ w ∈ ZFSet.omega, cell x y r w ∈ q := by
  by_cases hh : ∃ w, cell x y r w ∈ p
  · obtain ⟨w, hw⟩ := hh
    exact ⟨p, h, fun _ h ↦ h, w, (h.data hw).2.2.2, hw⟩
  have hn : ∀ a, cell x y r a ∉ p := fun a ha ↦ hh ⟨a, ha⟩
  have hval : ∃ w ∈ ZFSet.omega, (r = zfNat 0 → w = ∅) ∧
      (r = zfNat 1 → ∀ ⦃i n a⦄, cell i n (zfNat 0) a ∈ p → a ∈ w) ∧
        (r = zfNat 2 → Late e x y w) := by
    by_cases h2 : r = zfNat 2
    · obtain ⟨w, hw, hw'⟩ := exists_late e x y
      exact ⟨w, hw, fun h0 ↦ (by have := zfNat_injective (h2.symm.trans h0); omega),
        fun h1 ↦ (by have := zfNat_injective (h2.symm.trans h1); omega), fun _ ↦ hw'⟩
    by_cases h1 : r = zfNat 1
    · obtain ⟨w, hw, -, hw'⟩ := table_bound h.finite ZFSet.omega_zero
      exact ⟨w, hw, fun h0 ↦ (by have := zfNat_injective (h1.symm.trans h0); omega),
        fun _ _ _ _ ha ↦ (hw' ha).2 (h.data ha).2.2.2, fun hr ↦ (h2 hr).elim⟩
    exact ⟨_, ZFSet.omega_zero, fun _ ↦ rfl, fun hr ↦ (h1 hr).elim, fun hr ↦ (h2 hr).elim⟩
  obtain ⟨w, hw, h0, h1, h2⟩ := hval
  exact ⟨_, h.adjoin (cell_mem.mpr ⟨hx, hy, hr, hw⟩) hn
    (fun he _ _ c _ _ hc ↦ (ZFSet.notMem_empty c (h0 he ▸ hc)).elim) h1 h2,
    fun _ hz ↦ ZFSet.mem_insert_iff.mpr (.inr hz), w, hw, ZFSet.mem_insert _ _⟩

end TopologyByExample.Forcing.RowBounds

end
