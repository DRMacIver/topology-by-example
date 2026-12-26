/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Sets

/-!
# The order of a mixed iteration

We prove that the tails and the prefixes of a mixed iteration form a poset at each cut, by
induction on the cuts. The order between earlier tails does not change at a later stage.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

/-! ### Names for conditions of a forced poset -/

section Names

variable {M : CTM.{u}} {A : ForcingPoset M.carrier} {Q : ForcedPosetData M A}
  {p σ τ υ : ZFSet.{u}}

/-- The name `σ` belongs to the set of names of `Q` and is forced to be a condition. -/
@[expose] def IsCondName (Q : ForcedPosetData M A) (σ : ZFSet.{u}) : Prop :=
  σ ∈ Q.B ∧ ForcesMem A A.one σ Q.qP

theorem IsCondName.val_mem (h : IsCondName Q σ) {G : Set ZFSet.{u}} (hG : IsGeneric A G) :
    val G σ ∈ (Q.eval hG).P := by
  rw [Q.eval_P hG]
  exact (truth_mem hG (trans Q.B_mem h.1) Q.Q_P_mem (Q.B_names σ h.1) Q.Q_P_name).mpr
    ⟨A.one, hG.one_mem, h.2⟩

theorem isCondName_one : IsCondName Q Q.qOne := by
  refine ⟨Q.Q_one_mem_B, ?_⟩
  rw [forcesMem_iff_forall_generic M A A.one_mem_P Q.Q_one_mem Q.Q_P_mem Q.Q_one_name Q.Q_P_name]
  intro G hG _
  rw [← Q.eval_one hG, ← Q.eval_P hG]
  exact (Q.eval hG).one_mem_P

/-- A comparison between names is forced if and only if it holds in all extensions. -/
theorem forces_le_iff (hp : p ∈ A.P) (hσ : IsCondName Q σ) (hτ : IsCondName Q τ) :
    ForcesMem A p (opairName A.one σ τ) Q.qLe ↔
      ∀ G (hG : IsGeneric A G), p ∈ G → (Q.eval hG).Le (val G σ) (val G τ) := by
  rw [forcesMem_iff_forall_generic M A hp
    (opairName_mem A.one_mem (trans Q.B_mem hσ.1) (trans Q.B_mem hτ.1)) Q.Q_le_mem
    (isName_opairName A.one_mem_P (Q.B_names σ hσ.1) (Q.B_names τ hτ.1)) Q.Q_le_name]
  refine forall₂_congr fun G hG ↦ imp_congr_right fun _ ↦ ?_
  rw [val_opairName hG.one_mem, ← Q.eval_le hG]
  rfl

end Names

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {C i j q q' h h' h₁ h₂ h₃ ξ : ZFSet.{u}}

/-- The tails born before `i` are preordered, and the order becomes finer for stronger prefixes. -/
structure Orders (F : Frame M) (C i : ZFSet.{u}) : Prop where
  refl : ∀ h, InH C i h → ∀ q ∈ F.P.P, F.HLe C q h h
  trans : ∀ q ∈ F.P.P, ∀ h₁ h₂ h₃, InH C i h₁ → InH C i h₂ → InH C i h₃ → F.HLe C q h₁ h₂ →
    F.HLe C q h₂ h₃ → F.HLe C q h₁ h₃
  mono : ∀ q' q, F.P.Le q' q → ∀ h' h, InH C i h' → InH C i h → F.HLe C q h' h → F.HLe C q' h' h

theorem hLe_empty : F.HLe C q h ∅ := .inl rfl

theorem pre_restrict (hξ : ξ ∈ F.κ) (hq : q ∈ F.P.P) : F.Pre ξ (restrict q ξ) :=
  ⟨(F.le_restrict q hq ξ hξ).mem_right, fun x hx ↦ by
    rw [dom_restrict] at hx
    exact (ZFSet.mem_inter.mp hx).2⟩

theorem Pre.restrict_eq (hq : F.Pre ξ q) : restrict q ξ = q :=
  restrict_eq_self' (F.fn q hq.1) hq.2

namespace IsSystem

variable (hC : F.IsSystem C)

include hC

theorem inH_cases (hi : i ⊆ F.κ) (hh : InH C i h) : h = ∅ ∨ ∃ ξ ∈ i, ∃ y, h = F.elt ξ y := by
  refine hh.imp id fun ⟨ξ, hξ, h⟩ ↦ ⟨ξ, hξ, ?_⟩
  obtain ⟨y, rfl, -⟩ := (hC.born ξ (hi hξ) _).mp h
  exact ⟨y, rfl⟩

theorem isTail (hi : i ⊆ F.κ) (hh : InH C i h) : F.IsTail h :=
  (hC.inH_cases hi hh).imp id fun ⟨ξ, _, y, h⟩ ↦ ⟨ξ, y, h⟩

theorem ne_elt (hξ : ξ ∈ F.κ) (hh : InH C ξ h) (y : ZFSet.{u}) : h ≠ F.elt ξ y := by
  rintro rfl
  rcases hC.inH_cases (F.κ_ord.isTransitive _ hξ) hh with h | ⟨η, hη, z, h⟩
  · exact elt_ne_empty h
  · obtain ⟨rfl, -⟩ := elt_inj.mp h
    exact ZFSet.mem_irrefl _ hη

/-- A comparison is made at the stage at which the later of the two tails is born. -/
theorem hLe_iff (hξ : ξ ∈ F.κ) (hh' : InH C (insert ξ ξ) h') (hh : InH C (insert ξ ξ) h)
    (hn : ¬(InH C ξ h' ∧ InH C ξ h)) (hq : F.Pre ξ (restrict q ξ)) :
    F.HLe C q h' h ↔ h = ∅ ∨ F.Rel C ξ (restrict q ξ) h' h := by
  refine or_congr_right ⟨fun ⟨η, hη, h⟩ ↦ ?_, fun h ↦
    ⟨ξ, hξ, (hC.rel ξ hξ _ _ _).mpr ⟨hq, hh', hh, hn, h⟩⟩⟩
  obtain ⟨-, h₁, h₂, h₃, h₄⟩ := (hC.rel η hη _ _ _).mp h
  rcases ZFSet.IsOrdinal.mem_trichotomous (F.κ_ord.mem hη) (F.κ_ord.mem hξ) with h | rfl | h
  · have hs : insert η η ⊆ ξ := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ h)
      ((F.κ_ord.mem hξ).isTransitive _ h ·)
    exact (hn ⟨h₁.mono hs, h₂.mono hs⟩).elim
  · exact h₄
  · have hs : insert ξ ξ ⊆ η := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ h)
      ((F.κ_ord.mem hη).isTransitive _ h ·)
    exact (h₃ ⟨hh'.mono hs, hh.mono hs⟩).elim

/-- The posets at the cuts. -/
theorem exists_stage (hi : i ∈ M.carrier) (hiκ : i ⊆ F.κ) (hj : j ∈ M.carrier)
    (ho : F.Orders C i) : ∃ A : ForcingPoset M.carrier,
      A.P = F.conds C i j ∧ A.le = F.leSet C i j ∧ A.one = ∅ := by
  have h1 : F.Pre j ∅ := ⟨F.one ▸ F.P.one_mem_P, fun x hx ↦ by simp [mem_dom] at hx⟩
  have h1' : ∅ ∈ F.conds C i j :=
    (mem_conds hC.mem hi).mpr ⟨∅, ∅, h1, inH_empty, by ext; simp⟩
  have hu : (∅ : ZFSet.{u}) = ∅ ∪ ∅ := by ext; simp
  refine ⟨⟨F.conds C i j, F.leSet C i j, ∅, conds_mem hC.mem hi hj, leSet_mem hC.mem hi hj,
    empty_mem _, h1', ZFSet.sep_subset, fun c hc ↦ ?_, fun c d e hcd hde ↦ ?_, fun c hc ↦ ?_⟩,
    rfl, rfl, rfl⟩
  · obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem hi).mp hc
    have ht := hC.isTail hiκ hh
    exact pair_mem_leSet.mpr ⟨hc, hc, (cle_union hq.1 ht hq.1 ht).mpr
      ⟨F.P.le_refl q hq.1, ho.refl h hh q hq.1⟩⟩
  · obtain ⟨hc, hd, h₁⟩ := pair_mem_leSet.mp hcd
    obtain ⟨-, he, h₂⟩ := pair_mem_leSet.mp hde
    obtain ⟨q₁, h₁, hq₁, hh₁, rfl⟩ := (mem_conds hC.mem hi).mp hc
    obtain ⟨q₂, h₂, hq₂, hh₂, rfl⟩ := (mem_conds hC.mem hi).mp hd
    obtain ⟨q₃, h₃, hq₃, hh₃, rfl⟩ := (mem_conds hC.mem hi).mp he
    have ht₁ := hC.isTail hiκ hh₁
    have ht₂ := hC.isTail hiκ hh₂
    have ht₃ := hC.isTail hiκ hh₃
    rw [cle_union hq₁.1 ht₁ hq₂.1 ht₂] at h₁
    rw [cle_union hq₂.1 ht₂ hq₃.1 ht₃] at h₂
    exact pair_mem_leSet.mpr ⟨hc, he, (cle_union hq₁.1 ht₁ hq₃.1 ht₃).mpr ⟨h₁.1.trans h₂.1,
      ho.trans _ hq₁.1 _ _ _ hh₁ hh₂ hh₃ h₁.2 (ho.mono _ _ h₁.1 _ _ hh₂ hh₃ h₂.2)⟩⟩
  · obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem hi).mp hc
    refine pair_mem_leSet.mpr ⟨hc, h1', ?_⟩
    rw [hu, cle_union hq.1 (hC.isTail hiκ hh) h1.1 isTail_empty]
    exact ⟨F.one ▸ F.P.le_one q hq.1, hLe_empty⟩

/-- The poset and the forced poset at a stage of an iterand. -/
theorem exists_data (hξ : ξ ∈ F.κ) (ho : F.Orders C ξ) :
    ∃ (A : ForcingPoset M.carrier) (Q : ForcedPosetData M A), A.P = F.conds C ξ ξ ∧
      A.le = F.leSet C ξ ξ ∧ A.one = ∅ ∧ Q.B = F.qB C ξ ∧ Q.qP = F.qP C ξ ∧ Q.qLe = F.qLe C ξ ∧
        Q.qOne = F.qOne C ξ := by
  have hξM := trans F.κ_mem hξ
  obtain ⟨A, hP, hle, h1⟩ := hC.exists_stage hξM (F.κ_ord.isTransitive _ hξ) hξM ho
  obtain ⟨Q, h₁, h₂, h₃, h₄⟩ := F.S.stage_forced ξ hξ A h1
  rw [hP, hle] at h₁ h₂ h₃ h₄
  exact ⟨A, Q, hP, hle, h1, h₁, h₂, h₃, h₄⟩

end IsSystem

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
