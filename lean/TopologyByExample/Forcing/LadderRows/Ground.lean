/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Principle

/-!
# Ladder systems under the diamond principle

The diamond principle gives two disjoint stationary sets `E` and `T` of countable ordinals: the
sets of the ordinals `δ` at which the diamond sequence guesses `ω₁` and the empty set. We may
assume that `E` consists of limit ordinals, and so there is a system of ladders with indices in `E`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E : ZFSet.{u}}

/-- The set of places at which a sequence guesses a given set is in the model. -/
private theorem guesses_mem {D A : ZFSet.{u}} (hD : D ∈ V) (hA : A ∈ V) :
    ZFSet.sep (fun α ↦ apply D α = A ∩ α) (aleph1In V) ∈ V := by
  have h : PureFormula fun (T : Set ZFSet.{u}) ρ ↦ ∃ v ∈ T, v = apply (ρ 1) (ρ 0) ∧
      ((∀ x ∈ v, x ∈ ρ 2 ∧ x ∈ ρ 0) ∧ ∀ x ∈ ρ 2, x ∈ ρ 0 → x ∈ v) :=
    .ex ((PureFormula.isApply 2 1 0).and ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
      (.mem 0 2))).and (.ball 3 ((PureDelta0.mem 0 2).imp (.mem 0 1)))).toPureFormula)
  refine sep_mem_of_definable ((h.toDefinable1 (M := V) [D, A] (by simp [hD, hA])).of_iff
    fun ρ hρ ↦ ?_) aleph1In_mem
  change (∃ v ∈ V, v = apply D (ρ 0) ∧ ((∀ x ∈ v, x ∈ A ∧ x ∈ ρ 0) ∧ ∀ x ∈ A, x ∈ ρ 0 → x ∈ v)) ↔ _
  constructor
  · rintro ⟨v, -, rfl, h1, h2⟩
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_inter.mpr (h1 x hx), fun hx ↦
      h2 x (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp hx).2⟩
  · exact fun h ↦ ⟨_, apply_mem hD (hρ 0), rfl, fun x hx ↦ ZFSet.mem_inter.mp (h ▸ hx),
      fun x hx hx' ↦ h ▸ ZFSet.mem_inter.mpr ⟨hx, hx'⟩⟩

/-- There is a closed unbounded set of limit ordinals. -/
private theorem exists_club_limits : ∃ C ∈ V, IsClubIn V C ∧ ∀ δ ∈ C, IsLimitOrdinal δ := by
  obtain ⟨C, hC, hCc, h⟩ := exists_club_closed (M := V) (R := fun γ β ↦ β = insert γ γ)
    (by zfdef) fun γ hγ ↦ ⟨_, succ_mem_aleph1 hγ, rfl⟩
  refine ⟨C, hC, hCc, fun δ hδ ↦ ?_⟩
  have ho := isOrdinal_aleph1In.mem (hCc.1 hδ)
  obtain ⟨h0, h⟩ := h δ hδ
  refine ⟨ho, fun he ↦ ZFSet.notMem_empty _ (he ▸ h0), fun γ hγ ↦ ?_⟩
  obtain ⟨β, hβ, -, _, hβ', rfl⟩ := h γ hγ
  exact ho.isTransitive _ hβ hβ'

/-- The model has a system of ladders for each of its sets of countable limit ordinals. -/
private theorem exists_ladders (hE : E ∈ V) (hs : E ⊆ aleph1In V)
    (hl : ∀ d ∈ E, IsLimitOrdinal d) : ∃ h ∈ V, ∀ d ∈ E, IsLadder d (apply h d) := by
  have hB : ZFSet.prod ZFSet.omega.{u} (aleph1In V) ∈ V := prod_mem omega_mem aleph1In_mem
  obtain ⟨h, hh, -, hl⟩ := exists_selector_of_definable (M := V) (P := IsLadder) hE
    (powersetIn_mem hB) (delta0Pred_isLadder.toDefinable) fun d hd ↦ by
      obtain ⟨L, hL, hl, -⟩ := exists_hitting_ladder (M := V) (F := ∅) (hs hd) (hl d hd)
        (empty_mem V) (hasInjectionIn_of_subset (empty_mem V) (ZFSet.empty_subset _))
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      refine ⟨L, (mem_powersetIn hB).mpr ⟨hL, fun z hz ↦ ?_⟩, hl⟩
      obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hl.2.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ (hs hd) hy⟩
  exact ⟨h, hh, hl⟩

/-- For a given diamond sequence take ladder indices only where it guesses the whole ordinal. -/
theorem exists_ground_of_sequence {D : ZFSet.{u}} (hDV : D ∈ V)
    (hg : ∀ A ∈ powersetIn V (aleph1In V),
      IsStationaryIn V (ZFSet.sep (fun α ↦ apply D α = A ∩ α) (aleph1In V))) :
    ∃ E L h T, System V E L ∧ Codes E L h ∧ h ∈ V ∧ IsStationaryIn V E ∧
      T ∈ V ∧ IsStationaryIn V T ∧ (∀ δ ∈ T, δ ∉ E) ∧ ∀ δ ∈ E, apply D δ = δ := by
  have hw := aleph1In_mem (M := V)
  obtain ⟨C, hC, hCc, hCl⟩ := exists_club_limits (V := V)
  have h1 := hg _ ((mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩)
  have h0 := hg ∅ ((mem_powersetIn hw).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩)
  have hEV := inter_mem (guesses_mem hDV hw) hC
  have hEs := h1.inter_club hC hCc
  have hEl (d) (hd : d ∈ ZFSet.sep (fun α ↦ apply D α = aleph1In V ∩ α) (aleph1In V) ∩ C) :
      IsLimitOrdinal d := hCl d (ZFSet.mem_inter.mp hd).2
  obtain ⟨h, hh, hl⟩ := exists_ladders hEV hEs.1 hEl
  obtain ⟨L, hS, hL⟩ := exists_codes hEV hEs.1 hh hl
  have hall (δ) (hδ : δ ∈ ZFSet.sep (fun α ↦ apply D α = aleph1In V ∩ α) (aleph1In V) ∩ C) :
      apply D δ = δ := by
    obtain ⟨hδo, he⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hδ).1
    rw [he]
    exact ZFSet.ext fun x ↦ ZFSet.mem_inter.trans
      (and_iff_right_of_imp (isOrdinal_aleph1In.isTransitive _ hδo ·))
  refine ⟨_, L, h, _, hS, hL, hh, hEs, guesses_mem hDV (empty_mem V), h0,
    fun δ hδ hE ↦ ?_, hall⟩
  have he := (hall δ hE).symm.trans (ZFSet.mem_sep.mp hδ).2
  exact (hEl δ hE).2.1 (he.trans (by simp))

/-- **The ground model.** Under the diamond principle there are a ladder system with a stationary
set of indices, and a stationary set disjoint from the set of indices. -/
theorem exists_ground (hD : DiamondIn V) : ∃ E L h T, System V E L ∧ Codes E L h ∧ h ∈ V ∧
    IsStationaryIn V E ∧ T ∈ V ∧ IsStationaryIn V T ∧ ∀ δ ∈ T, δ ∉ E := by
  obtain ⟨_, hD, -, -, hg⟩ := hD
  obtain ⟨E, L, h, T, hS, hL, hh, hE, hT, hTs, hd, -⟩ := exists_ground_of_sequence hD hg
  exact ⟨E, L, h, T, hS, hL, hh, hE, hT, hTs, hd⟩

end TopologyByExample.Forcing.LadderPoset
