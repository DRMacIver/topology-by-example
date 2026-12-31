/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Stable

/-!
# Approximation by bounded initial segments

We use sets of strings that admit stable approximations with arbitrarily small
error. This gives an algebra, closed also under approximation to arbitrary
accuracy by its own members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T U S R : ZFSet.{u}}

/-- A code can be approximated by stable sets at each dyadic scale. -/
structure Code (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop where
  /-- The code belongs to the model. -/
  mem : T ∈ V
  /-- All its elements are finite strings. -/
  sub : T ⊆ rndBinSeqs
  /-- Approximation in level density. -/
  approx : ∀ k ∈ ZFSet.omega, ∃ S ∈ blocks V, Tiny k (gap T S)

/-- The set of codes in the model. -/
def codes (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun T ↦ ∀ k ∈ ZFSet.omega, ∃ S ∈ blocks V, Tiny k (gap T S))
    (powersetIn V rndBinSeqs)

theorem diff_eq (T U : ZFSet.{u}) : T \ U = ZFSet.sep (fun s ↦ s ∉ U) T := rfl

theorem codes_mem : codes V ∈ V := by
  have hm : blocks V ∈ V := blocks_mem
  exact sep_mem_of_definable (by simp only [gap, diff_eq]; zfdef [def_tiny])
    (powersetIn_mem rndBinSeqs_mem)

theorem mem_codes : T ∈ codes V ↔ Code V T := by
  rw [codes, ZFSet.mem_sep, mem_powersetIn rndBinSeqs_mem]
  exact ⟨fun h ↦ ⟨h.1.1, h.1.2, h.2⟩, fun h ↦ ⟨⟨h.mem, h.sub⟩, h.approx⟩⟩

theorem Code.of_block (h : T ∈ blocks V) : Code V T := by
  have hm := (mem_blocks.mp h).1
  refine ⟨hm.1, hm.2, fun k hk ↦ ⟨T, h, (null_empty k hk).mono ?_⟩⟩
  exact fun _ hx ↦ (mem_gap.mp hx Iff.rfl).elim

theorem code_top : Code V rndBinSeqs := by
  refine Code.of_block (mem_blocks.mpr ⟨⟨rndBinSeqs_mem, fun _ h ↦ h⟩,
    _, zfNat_mem_omega 0, fun s hs h ↦ ?_⟩)
  exact iff_of_true hs (prefix_mem hs (zfNat_mem_omega 0) h)

theorem Code.union (ht : Code V T) (hu : Code V U) : Code V (T ∪ U) := by
  refine ⟨union_mem ht.mem hu.mem, fun _ hx ↦ (ZFSet.mem_union.mp hx).elim
    (fun h ↦ ht.sub h) (fun h ↦ hu.sub h), fun k hk ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨S, hs, h⟩ := ht.approx _ (zfNat_mem_omega (i + 1))
  obtain ⟨R, hr, h'⟩ := hu.approx _ (zfNat_mem_omega (i + 1))
  refine ⟨_, blocks_union hs hr, (h.union h').mono fun s hx ↦ ?_⟩
  simp only [mem_gap, ZFSet.mem_union] at hx ⊢
  tauto

theorem Code.diff (ht : Code V T) (hu : Code V U) : Code V (T \ U) := by
  refine ⟨sdiff_mem ht.mem hu.mem, fun _ hx ↦ ht.sub (ZFSet.mem_sdiff.mp hx).1, fun k hk ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨S, hs, h⟩ := ht.approx _ (zfNat_mem_omega (i + 1))
  obtain ⟨R, hr, h'⟩ := hu.approx _ (zfNat_mem_omega (i + 1))
  refine ⟨_, blocks_diff hs hr, (h.union h').mono fun s hx ↦ ?_⟩
  simp only [mem_gap, ZFSet.mem_union, ZFSet.mem_sdiff] at hx ⊢
  tauto

theorem Code.inter (ht : Code V T) (hu : Code V U) : Code V (T ∩ U) := by
  have he : T ∩ U = T \ (T \ U) := by
    ext
    simp only [ZFSet.mem_inter, ZFSet.mem_sdiff]
    tauto
  rw [he]
  exact ht.diff (ht.diff hu)

theorem Code.both (ht : Code V T) (hu : Code V U) : Code V (gap T U) :=
  (ht.diff hu).union (hu.diff ht)

theorem code_bot : Code V ∅ := by
  have he : (∅ : ZFSet.{u}) = rndBinSeqs.{u} \ rndBinSeqs.{u} := by
    ext
    simp only [ZFSet.mem_sdiff, ZFSet.notMem_empty]
    tauto
  rw [he]
  exact code_top.diff code_top

theorem Code.of_approximations (ht : T ∈ V) (hs : T ⊆ rndBinSeqs)
    (h : ∀ k : ℕ, ∃ S, Code V S ∧ Tiny (zfNat k) (gap T S)) : Code V T := by
  refine ⟨ht, hs, fun k hk ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨S, hS, he⟩ := h (i + 1)
  obtain ⟨R, hR, ha⟩ := hS.approx _ (zfNat_mem_omega (i + 1))
  rw [gap_swap] at ha
  exact ⟨R, hR, he.gap ha⟩

end TopologyByExample.Forcing.LabelCovers.Build
