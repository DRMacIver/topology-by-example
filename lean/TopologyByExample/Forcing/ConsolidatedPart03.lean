/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConsolidatedPart01
public import TopologyByExample.Forcing.ConsolidatedPart02

/-!
# `TopologyByExample.Forcing.ConsolidatedPart03`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Internal.Combinatorics
section _Consolidated_001

/-!
# Internal Club Arithmetic, Towers under `CH`, and `♣*` from `♢*`

This file develops the club-filter basics and two classical combinatorial constructions
inside any `[TransitiveModel M]`:

* Club basics: `exists_bound_of_isCountableIn_aleph1`, `unbounded_of_uncountable_aleph1`,
  `isClubIn_inter`, `isClubIn_limitPoints`.
* `chIn_implies_towerNumberEqAleph1In`: under `CH`, there exists a tower of length `ω₁^M`.
* `diamondStarIn_implies_clubGuessingStarIn`: `♢*` implies Good's club-guessing principle `♣*`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Basic Club Arithmetic in `ω₁^M` -/

/-- Every countable subset `A ∈ M` of `ω₁^M` is strictly bounded below `ω₁^M`. -/
theorem exists_bound_of_isCountableIn_aleph1 {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAsub : A ⊆ aleph1In M) (hAcnt : IsCountableIn M A) :
    ∃ β ∈ aleph1In M, ∀ α ∈ A, α ∈ β := by
  let U := ZFSet.sUnion A
  have hUM : U ∈ M := TransitiveModel.sUnion_mem hAM
  have hUord : ZFSet.IsOrdinal U := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨α, hαA, hxα⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨α, hαA, (isOrdinal_aleph1In.mem (hAsub hαA)).isTransitive.mem_trans hy hxα⟩
    · obtain ⟨α, hαA, hxα⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph1In.mem (hAsub hαA)).mem hxα
  have hUcnt : IsCountableIn M U :=
    isCountableIn_sUnion_of_isCountableIn hAM hAcnt fun α hαA =>
      isCountableIn_of_mem_aleph1In (hAsub hαA)
  have hU1 : U ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hUord (isOrdinal_aleph1In (M := M)) with
      hlt | heq | hgt
    · exact hlt
    · exact (not_isCountableIn_aleph1In (heq ▸ hUcnt)).elim
    · exact (not_isCountableIn_aleph1In
        (isCountableIn_of_hasInjectionIn aleph1In_mem hUM
          (hasInjectionIn_of_subset aleph1In_mem (hUord.isTransitive _ hgt)) hUcnt)).elim
  refine ⟨insert U U, isLimitOrdinal_aleph1In.2.2 U hU1, fun α hαA => ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hAsub hαA)) hUord with
    hlt | rfl | hgt
  · exact ZFSet.mem_insert_of_mem _ hlt
  · exact ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl U (ZFSet.mem_sUnion.mpr ⟨α, hαA, hgt⟩)).elim

/-- Every uncountable subset `A ∈ M` of `ω₁^M` is unbounded in `ω₁^M`. -/
theorem unbounded_of_uncountable_aleph1 {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAsub : A ⊆ aleph1In M) (hAUnc : ¬ IsCountableIn M A) :
    ∀ α ∈ aleph1In M, ∃ β ∈ A, α ∈ β := by
  intro α hα1
  by_contra hno
  push Not at hno
  have hsub : A ⊆ insert α α := by
    intro β hβA
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem (hAsub hβA)) with hlt | rfl | hgt
    · exact (hno β hβA hlt).elim
    · exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ hgt
  exact hAUnc (isCountableIn_of_hasInjectionIn hAM
    (TransitiveModel.trans aleph1In_mem (isLimitOrdinal_aleph1In.2.2 α hα1))
    (hasInjectionIn_of_subset hAM hsub)
    (isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 α hα1)))

/-- Pick the least element of a subset `S ⊆ ω₁^M` strictly above `α`. -/
private def leastAbove (S α : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ β ∈ S, α ∈ β then
    let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, α ∈ β ∧ γ = β.rank }
    have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := h; ⟨β.rank, β, hβS, hαβ, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  else ∅

private theorem leastAbove_spec {S α : ZFSet.{u}} (hSsub : S ⊆ aleph1In M)
    (hex : ∃ β ∈ S, α ∈ β) : leastAbove S α ∈ S ∧ α ∈ leastAbove S α := by
  unfold leastAbove
  split_ifs
  let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, α ∈ β ∧ γ = β.rank }
  have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := hex; ⟨β.rank, β, hβS, hαβ, rfl⟩
  obtain ⟨β, hβS, hαβ, hβr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have heq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = β := by
    rw [hβr, (isOrdinal_aleph1In.mem (hSsub hβS)).toZFSet_rank_eq]
  rw [heq]; exact ⟨hβS, hαβ⟩

private theorem leastAbove_mem {S α : ZFSet.{u}} (hSM : S ∈ M) (hSsub : S ⊆ aleph1In M) :
    leastAbove S α ∈ M := by
  unfold leastAbove
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, α ∈ β ∧ γ = β.rank }
    have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := h; ⟨β.rank, β, hβS, hαβ, rfl⟩
    obtain ⟨β, hβS, _, hβr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have heq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = β := by
      rw [hβr, (isOrdinal_aleph1In.mem (hSsub hβS)).toZFSet_rank_eq]
    rw [heq]; exact TransitiveModel.trans hSM hβS
  · exact TransitiveModel.empty_mem M

private theorem definable2_leastAbove {S : ZFSet.{u}} (hSM : S ∈ M) (hSsub : S ⊆ aleph1In M) :
    Definable2 M (fun α y => y = leastAbove S α) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Delta0Pred M (fun ρ =>
      ((ρ 1 ∈ S ∧ ρ 0 ∈ ρ 1) ∧ ∀ z ∈ ρ 1, z ∈ S → ρ 0 ∉ z) ∨
      ((∀ β ∈ S, ρ 0 ∉ β) ∧ ρ 1 = ∅)) :=
    (((Delta0Pred.mem_const hSM 1).and (Delta0Pred.mem hNe 0 1)).and
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const hSM 0).imp (Delta0Pred.mem hNe 1 0).not))).or
    ((Delta0Pred.ball_const hTrans hSM (Delta0Pred.mem hNe 1 0).not).and
      (Delta0Pred.isEmpty hTrans hNe 1))
  refine hD.toDefinable.of_iff fun ρ _ => ?_
  unfold leastAbove
  dsimp only
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, ρ 0 ∈ β ∧ γ = β.rank }
    have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := h; ⟨β.rank, β, hβS, hαβ, rfl⟩
    obtain ⟨β₀, hβ₀S, hαβ₀, hβ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have heq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = β₀ := by
      rw [hβ₀r, (isOrdinal_aleph1In.mem (hSsub hβ₀S)).toZFSet_rank_eq]
    rw [heq]
    constructor
    · rintro (⟨⟨h1S, h01⟩, hmin⟩ | ⟨hno, _⟩)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hSsub h1S))
          (isOrdinal_aleph1In.mem (hSsub hβ₀S)) with hlt | heq' | hgt
        · exfalso
          exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
            ⟨ρ 1, h1S, h01, rfl⟩ (hβ₀r ▸ ZFSet.rank_lt_of_mem hlt)
        · exact heq'
        · exact (hmin β₀ hgt hβ₀S hαβ₀).elim
      · exact (hno β₀ hβ₀S hαβ₀).elim
    · intro h1
      rw [h1]; left
      refine ⟨⟨hβ₀S, hαβ₀⟩, fun z hz hzs h0z => ?_⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨z, hzs, h0z, rfl⟩ (hβ₀r ▸ ZFSet.rank_lt_of_mem hz)
  · constructor
    · rintro (⟨⟨h1S, h01⟩, _⟩ | ⟨_, h1⟩)
      · exact (h ⟨ρ 1, h1S, h01⟩).elim
      · exact h1
    · intro h1; right; exact ⟨fun β hβS h0β => h ⟨β, hβS, h0β⟩, h1⟩

/-- Extract the previous upper bound from a partial alternating pair-sequence on `ω`. -/
private def altBase (M : Set ZFSet.{u}) [TransitiveModel M] (α₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then α₀
  else if h : ∃ k ∈ n, n = insert k k then
    ZFSet.sUnion (ZFSet.sep (fun b => ∃ a ∈ aleph1In M,
      ZFSet.pair (Classical.choose h) (ZFSet.pair a b) ∈ r) (aleph1In M))
  else ∅

private theorem altBase_mem {α₀ n r : ZFSet.{u}} (hα₀M : α₀ ∈ M) (hnM : n ∈ M) (hrM : r ∈ M) :
    altBase M α₀ n r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  unfold altBase
  split_ifs with h0 hex
  · exact hα₀M
  · have hkM := hTrans hnM (Classical.choose_spec hex).1
    have hP : Definable1 M (fun b => ∃ a ∈ aleph1In M, ∃ u ∈ M,
        u = ZFSet.pair a b ∧ ZFSet.pair (Classical.choose hex) u ∈ r) :=
      (DefinablePred.bex_const hTrans aleph1In_mem
        (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 1 2 0).toDefinable.and
            ((Delta0Pred.pair_mem_const hTrans hNe hrM 0 1).spec hkM).toDefinable))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun b => ∃ a ∈ aleph1In M,
        ZFSet.pair (Classical.choose hex) (ZFSet.pair a b) ∈ r) :=
      hP.of_iff fun σ hσ => exists_congr fun a => and_congr_right fun ha =>
        ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
         fun hm => ⟨_, TransitiveModel.pair_mem (hTrans aleph1In_mem ha) (hσ 0), rfl, hm⟩⟩
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hP' aleph1In_mem)
  · exact TransitiveModel.empty_mem M

private theorem definable3_altBase {α₀ : ZFSet.{u}} (hα₀M : α₀ ∈ M) :
    Definable3 M (fun n r base => base = altBase M α₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hC1 : DefinablePred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = α₀) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).and
      ((Delta0Pred.eq hNe 3 0).spec hα₀M)).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hSnd : DefinablePred M (fun ρ =>
      (∀ z ∈ ρ 3, ∃ b ∈ aleph1In M, (∃ a ∈ aleph1In M, ∃ u ∈ M, u = ZFSet.pair a b ∧
          ZFSet.pair (ρ 0) u ∈ ρ 2) ∧ z ∈ b) ∧
      (∀ b ∈ aleph1In M, (∃ a ∈ aleph1In M, ∃ u ∈ M, u = ZFSet.pair a b ∧
          ZFSet.pair (ρ 0) u ∈ ρ 2) → ∀ z ∈ b, z ∈ ρ 3)) :=
    ((DefinablePred.ball hTrans 3
      (DefinablePred.bex_const hTrans aleph1In_mem
        ((DefinablePred.bex_const hTrans aleph1In_mem
          (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 1 2 0).toDefinable.and
            (Delta0Pred.pair_mem hTrans hNe 4 0 6).toDefinable))).and
          (Delta0Pred.mem hNe 1 0).toDefinable))).and
     (DefinablePred.ball_const hTrans aleph1In_mem
      ((DefinablePred.bex_const hTrans aleph1In_mem
        (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 1 2 0).toDefinable.and
          (Delta0Pred.pair_mem hTrans hNe 3 0 5).toDefinable))).imp
        (DefinablePred.ball hTrans 0 (Delta0Pred.mem hNe 0 5).toDefinable)))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hC2 : DefinablePred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        (∀ z ∈ ρ 2, ∃ b ∈ aleph1In M, (∃ a ∈ aleph1In M, ∃ u ∈ M, u = ZFSet.pair a b ∧
            ZFSet.pair k u ∈ ρ 1) ∧ z ∈ b) ∧
        (∀ b ∈ aleph1In M, (∃ a ∈ aleph1In M, ∃ u ∈ M, u = ZFSet.pair a b ∧
            ZFSet.pair k u ∈ ρ 1) → ∀ z ∈ b, z ∈ ρ 2)) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).not.toDefinable.and
      (DefinablePred.bex hTrans 0
        ((Delta0Pred.isSucc hTrans hNe 0 1).toDefinable.and hSnd))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hC3 : DefinablePred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧ ρ 2 = ∅) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).not.and
      ((Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)).not.and
        (Delta0Pred.isEmpty hTrans hNe 2))).toDefinable
  refine (hC1.or (hC2.or hC3)).of_iff fun ρ _ => ?_
  unfold altBase
  dsimp only
  split_ifs with h0 hex
  · simp [h0]
  · have huniq : ∀ k₁ k₂, k₁ ∈ ρ 0 → ρ 0 = insert k₁ k₁ →
        k₂ ∈ ρ 0 → ρ 0 = insert k₂ k₂ → k₁ = k₂ := by
      intro k₁ k₂ _ heq1 _ heq2
      have h12 : k₁ ∈ insert k₂ k₂ := heq2 ▸ (heq1 ▸ ZFSet.mem_insert k₁ k₁)
      have h21 : k₂ ∈ insert k₁ k₁ := heq1 ▸ (heq2 ▸ ZFSet.mem_insert k₂ k₂)
      rcases ZFSet.mem_insert_iff.mp h12 with h | h
      · exact h
      · rcases ZFSet.mem_insert_iff.mp h21 with h' | h'
        · exact h'.symm
        · exact (ZFSet.mem_asymm h h').elim
    have hEx_iff : ∀ k b, b ∈ aleph1In M →
        ((∃ a ∈ aleph1In M, ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair k u ∈ ρ 1) ↔
         (∃ a ∈ aleph1In M, ZFSet.pair k (ZFSet.pair a b) ∈ ρ 1)) := fun k b hb =>
      exists_congr fun a => and_congr_right fun ha =>
        ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
         fun hm => ⟨_, TransitiveModel.pair_mem (hTrans aleph1In_mem ha) (hTrans aleph1In_mem hb),
           rfl, hm⟩⟩
    constructor
    · rintro (⟨h0', _⟩ | ⟨_, k, hkn, hkeq, hf, hb⟩ | ⟨_, hno, _⟩)
      · exact (h0 h0').elim
      · have hkc := huniq k (Classical.choose hex) hkn hkeq
          (Classical.choose_spec hex).1 (Classical.choose_spec hex).2
        rw [← hkc]
        ext z; rw [ZFSet.mem_sUnion]
        constructor
        · intro hz
          obtain ⟨b, hb1, hex', hzb⟩ := hf z hz
          exact ⟨b, ZFSet.mem_sep.mpr ⟨hb1, (hEx_iff k b hb1).mp hex'⟩, hzb⟩
        · rintro ⟨b, hbsep, hzb⟩
          obtain ⟨hb1, hex'⟩ := ZFSet.mem_sep.mp hbsep
          exact hb b hb1 ((hEx_iff k b hb1).mpr hex') z hzb
      · exact (hno hex).elim
    · intro heq
      right; left
      refine ⟨h0, Classical.choose hex, (Classical.choose_spec hex).1,
        (Classical.choose_spec hex).2, fun z hz => ?_, fun b hb1 hex' z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hbsep, hzb⟩ := hz
        obtain ⟨hb1, hex'⟩ := ZFSet.mem_sep.mp hbsep
        exact ⟨b, hb1, (hEx_iff _ b hb1).mpr hex', hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hb1, (hEx_iff _ b hb1).mp hex'⟩, hzb⟩
  · constructor
    · rintro (⟨h0', _⟩ | ⟨_, k, hkn, hkeq, _⟩ | ⟨_, _, hy⟩)
      · exact (h0 h0').elim
      · exact (hex ⟨k, hkn, hkeq⟩).elim
      · exact hy
    · intro hy; exact Or.inr (Or.inr ⟨h0, hex, hy⟩)

/-- Recursive step alternating between `S₁` and `S₂` above `α₀`. -/
private def altPairStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₁ S₂ α₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  let b₁ := leastAbove S₁ (altBase M α₀ n r)
  ZFSet.pair b₁ (leastAbove S₂ b₁)

private theorem definable3_altPairStep {S₁ S₂ α₀ : ZFSet.{u}}
    (hS₁M : S₁ ∈ M) (hS₁sub : S₁ ⊆ aleph1In M)
    (hS₂M : S₂ ∈ M) (hS₂sub : S₂ ⊆ aleph1In M) (hα₀M : α₀ ∈ M) :
    Definable3 M (fun n r y => y = altPairStep M S₁ S₂ α₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hB := definable3_altBase hα₀M
  have hL1 := definable2_leastAbove hS₁M hS₁sub
  have hL2 := definable2_leastAbove hS₂M hS₂sub
  have hFull : Definable3 M (fun n r y =>
      ∃ base ∈ M, base = altBase M α₀ n r ∧
        ∃ b₁ ∈ M, b₁ = leastAbove S₁ base ∧
          ∃ b₂ ∈ M, b₂ = leastAbove S₂ b₁ ∧ y = ZFSet.pair b₁ b₂) :=
    (DefinablePred.ex
      ((hB.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (DefinablePred.ex
          ((hL1.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hL2.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  exact ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hy⟩ => hy,
    fun hy => ⟨_, altBase_mem hα₀M (hρ 0) (hρ 1), rfl, _, leastAbove_mem hS₁M hS₁sub, rfl,
      _, leastAbove_mem hS₂M hS₂sub, rfl, hy⟩⟩

private theorem altPairStep_props {S₁ S₂ α₀ : ZFSet.{u}}
    (hS₁sub : S₁ ⊆ aleph1In M) (hS₁unb : ∀ α ∈ aleph1In M, ∃ β ∈ S₁, α ∈ β)
    (hS₂sub : S₂ ⊆ aleph1In M) (hS₂unb : ∀ α ∈ aleph1In M, ∃ β ∈ S₂, α ∈ β)
    (hα₀ : α₀ ∈ aleph1In M) (n : ℕ) :
    let pairStep := altPairStep M S₁ S₂ α₀
    ∃ a b, wfRec pairStep (zfNat.{u} n) = ZFSet.pair a b ∧
      a ∈ S₁ ∧ b ∈ S₂ ∧ a ∈ b ∧ (n = 0 → α₀ ∈ a) ∧
      ∀ k, n = k + 1 → ∀ a' b', wfRec pairStep (zfNat.{u} k) = ZFSet.pair a' b' → b' ∈ a := by
  intro pairStep
  induction n with
  | zero =>
    change ∃ a b, wfRec pairStep ∅ = ZFSet.pair a b ∧ _
    rw [wfRec_eq]; dsimp only [pairStep, altPairStep, altBase]; simp only [↓reduceIte]
    have h1 := leastAbove_spec hS₁sub (hS₁unb α₀ hα₀)
    have h2 := leastAbove_spec hS₂sub (hS₂unb _ (hS₁sub h1.1))
    exact ⟨leastAbove S₁ α₀, leastAbove S₂ (leastAbove S₁ α₀), rfl, h1.1, h2.1, h2.2,
      fun _ => h1.2, fun k hk => by omega⟩
  | succ k ih =>
    obtain ⟨a', b', hab', ha'S, hb'S, _, _, _⟩ := ih
    have hsn : zfNat.{u} (k + 1) = insert (zfNat.{u} k) (zfNat.{u} k) := rfl
    have hne : insert (zfNat.{u} k) (zfNat.{u} k) ≠ (∅ : ZFSet.{u}) := fun h =>
      ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert _ _)
    have hex : ∃ m ∈ insert (zfNat.{u} k) (zfNat.{u} k),
        insert (zfNat.{u} k) (zfNat.{u} k) = insert m m :=
      ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
    have hch : Classical.choose hex = zfNat.{u} k := by
      rcases ZFSet.mem_insert_iff.mp (Classical.choose_spec hex).1 with h | h
      · exact h
      · rcases ZFSet.mem_insert_iff.mp
          ((Classical.choose_spec hex).2 ▸ ZFSet.mem_insert (zfNat.{u} k) (zfNat.{u} k)) with
          h' | h'
        · exact h'.symm
        · exact (ZFSet.mem_asymm h h').elim
    have hbaseEq : altBase M α₀ (insert (zfNat.{u} k) (zfNat.{u} k))
        (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) = b' := by
      dsimp only [altBase]
      split_ifs with h0
      · exact (hne h0).elim
      · rw [hch]
        have hsep : ZFSet.sep (fun b => ∃ a ∈ aleph1In M,
            ZFSet.pair (zfNat.{u} k) (ZFSet.pair a b) ∈
              wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) (aleph1In M) = {b'} := by
          ext b; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
          constructor
          · rintro ⟨_, a, _, hmem⟩
            obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
            obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
            exact (ZFSet.pair_inj.mp (hab' ▸ hval)).2
          · rintro rfl
            exact ⟨hS₂sub hb'S, a', hS₁sub ha'S,
              mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, hab' ▸ rfl⟩⟩
        rw [hsep, ZFSet.sUnion_singleton]
    rw [hsn, wfRec_eq]
    change ∃ a b, ZFSet.pair (leastAbove S₁ (altBase M α₀ (insert (zfNat.{u} k) (zfNat.{u} k))
        (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))
      (leastAbove S₂ (leastAbove S₁ (altBase M α₀ (insert (zfNat.{u} k) (zfNat.{u} k))
        (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))) = ZFSet.pair a b ∧ _
    rw [hbaseEq]
    have h1 := leastAbove_spec hS₁sub (hS₁unb b' (hS₂sub hb'S))
    have h2 := leastAbove_spec hS₂sub (hS₂unb _ (hS₁sub h1.1))
    refine ⟨leastAbove S₁ b', leastAbove S₂ (leastAbove S₁ b'), rfl, h1.1, h2.1, h2.2,
      fun h => by omega, fun k' hk' a'' b'' hab'' => ?_⟩
    obtain rfl : k' = k := Nat.succ.inj hk'.symm
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hab''.symm.trans hab')
    exact h1.2

/-- Given two unbounded subsets `S₁, S₂ ∈ M` of `ω₁^M` and `α₀ ∈ ω₁^M`, there exists a nonzero
limit ordinal `lam ∈ ω₁^M` strictly above `α₀` that is simultaneously a limit point of `S₁` and
of `S₂`. -/
theorem exists_common_limit_above {S₁ S₂ α₀ : ZFSet.{u}}
    (hS₁M : S₁ ∈ M) (hS₁sub : S₁ ⊆ aleph1In M) (hS₁unb : ∀ α ∈ aleph1In M, ∃ β ∈ S₁, α ∈ β)
    (hS₂M : S₂ ∈ M) (hS₂sub : S₂ ⊆ aleph1In M) (hS₂unb : ∀ α ∈ aleph1In M, ∃ β ∈ S₂, α ∈ β)
    (hα₀ : α₀ ∈ aleph1In M) :
    ∃ lam ∈ aleph1In M, α₀ ∈ lam ∧ IsLimitOrdinal lam ∧
      (∀ β ∈ lam, ∃ γ ∈ S₁, β ∈ γ ∧ γ ∈ lam) ∧ (∀ β ∈ lam, ∃ γ ∈ S₂, β ∈ γ ∧ γ ∈ lam) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hα₀M : α₀ ∈ M := hTrans aleph1In_mem hα₀
  let pairStep := altPairStep M S₁ S₂ α₀
  have hGM : ∀ n ∈ M, ∀ r ∈ M, pairStep n r ∈ M := fun _ _ _ _ =>
    TransitiveModel.pair_mem (leastAbove_mem hS₁M hS₁sub) (leastAbove_mem hS₂M hS₂sub)
  let G := wfRecGraph pairStep ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_altPairStep hS₁M hS₁sub hS₂M hS₂sub hα₀M) hW
    have heq : G = restrict f ZFSet.omega := by
      ext p; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec pairStep n, rfl⟩
      · rintro ⟨hpf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hGprops := altPairStep_props hS₁sub hS₁unb hS₂sub hS₂unb hα₀
  -- Take `B := { b ∈ ω₁^M | ∃ n ∈ ω, ∃ a ∈ ω₁^M, (n, (a, b)) ∈ G }` and `λ := ⋃₀ B`.
  let B := ZFSet.sep (fun b => ∃ n ∈ ZFSet.omega, ∃ a ∈ aleph1In M,
      ZFSet.pair n (ZFSet.pair a b) ∈ G) (aleph1In M)
  have hBM : B ∈ M := by
    have hP : Definable1 M (fun b => ∃ n ∈ ZFSet.omega, ∃ a ∈ aleph1In M,
        ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair n u ∈ G) :=
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans aleph1In_mem
        (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 1 3 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hGM_mem 2 0).toDefinable)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun b => ∃ n ∈ ZFSet.omega, ∃ a ∈ aleph1In M,
        ZFSet.pair n (ZFSet.pair a b) ∈ G) :=
      hP.of_iff fun ρ hρ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun a => and_congr_right fun ha =>
          ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
           fun hm => ⟨_, TransitiveModel.pair_mem (hTrans aleph1In_mem ha) (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' aleph1In_mem
  have hBmem : ∀ b, b ∈ B ↔ ∃ n : ℕ, ∃ a, wfRec pairStep (zfNat.{u} n) = ZFSet.pair a b := by
    intro b; simp only [B, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, n, hnw, a, _, hmem⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnw
      obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
      obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨k, a, hval.symm⟩
    · rintro ⟨k, a, hk⟩
      obtain ⟨a', b', hk', ha'S, hb'S, _, _, _⟩ := hGprops k
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hk.symm.trans hk')
      exact ⟨hS₂sub hb'S, zfNat.{u} k, zfNat_mem_omega k, a, hS₁sub ha'S,
        mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_omega k, hk ▸ rfl⟩⟩
  have hBcnt : IsCountableIn M B := by
    -- Surjection `ω ↠ B` via `k ↦ b_k`.
    let surj := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, p = ZFSet.pair n b ∧
        ∃ a ∈ aleph1In M, ZFSet.pair n (ZFSet.pair a b) ∈ G) (ZFSet.prod ZFSet.omega B)
    have hsurjM : surj ∈ M := by
      have hP : Definable1 M (fun p => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, p = ZFSet.pair n b ∧
          ∃ a ∈ aleph1In M, ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair n u ∈ G) :=
        (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hBM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans aleph1In_mem
              (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 1 2 0).toDefinable.and
                (Delta0Pred.pair_mem_const hTrans hNe hGM_mem 3 0).toDefinable)))))).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      have hP' : Definable1 M (fun p => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, p = ZFSet.pair n b ∧
          ∃ a ∈ aleph1In M, ZFSet.pair n (ZFSet.pair a b) ∈ G) :=
        hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
          exists_congr fun b => and_congr_right fun hb => and_congr_right fun _ =>
            exists_congr fun a => and_congr_right fun ha =>
              ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
               fun hm => ⟨_, TransitiveModel.pair_mem (hTrans aleph1In_mem ha) (hTrans hBM hb),
                 rfl, hm⟩⟩
      exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hBM)
    refine isCountableIn_of_hasSurjectionIn hBM hW
        ⟨surj, hsurjM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun b hb => ?_⟩
        (hasInjectionIn_refl hW)
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨a, b, hk, haS, hbS, _, _, _⟩ := hGprops k
      have hbB : b ∈ B := (hBmem b).mpr ⟨k, a, hk⟩
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hbB⟩, zfNat.{u} k, hn, b, hbB,
          rfl, a, hS₁sub haS, mem_wfRecGraph.mpr ⟨zfNat.{u} k, hn, hk ▸ rfl⟩⟩, fun b' hb' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, a', _, hmem⟩ := ZFSet.mem_sep.mp hb'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
      obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
      exact (ZFSet.pair_inj.mp (hval.trans hk)).2
    · obtain ⟨k, a, hk⟩ := (hBmem b).mp hb
      obtain ⟨a', b', hk', ha'S, _, _, _, _⟩ := hGprops k
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hk.symm.trans hk')
      exact ⟨zfNat.{u} k, zfNat_mem_omega k, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hb⟩, zfNat.{u} k, zfNat_mem_omega k, b, hb,
          rfl, a, hS₁sub ha'S, mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_omega k, hk ▸ rfl⟩⟩⟩
  let lam := ZFSet.sUnion B
  have hlamOrd : ZFSet.IsOrdinal lam := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨b, hbB, (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hbB).1).isTransitive.mem_trans hy hxb⟩
    · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hbB).1).mem hxb
  have hlam1 : lam ∈ aleph1In M := by
    obtain ⟨β, hβ1, hBbd⟩ := exists_bound_of_isCountableIn_aleph1 hBM ZFSet.sep_subset hBcnt
    have hsub : lam ⊆ β := fun x hx => by
      obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph1In.mem hβ1).isTransitive.mem_trans hxb (hBbd b hbB)
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd (isOrdinal_aleph1In.mem hβ1) with
      hlt | rfl | hgt
    · exact isOrdinal_aleph1In.isTransitive.mem_trans hlt hβ1
    · exact hβ1
    · exact (ZFSet.mem_irrefl β (hsub hgt)).elim
  obtain ⟨a₀, b₀, h0eq, ha₀S, hb₀S, ha₀b₀, hα₀a₀, _⟩ := hGprops 0
  have hα₀lam : α₀ ∈ lam := ZFSet.mem_sUnion.mpr ⟨b₀, (hBmem b₀).mpr ⟨0, a₀, h0eq⟩,
    (isOrdinal_aleph1In.mem (hS₂sub hb₀S)).isTransitive.mem_trans (hα₀a₀ rfl) ha₀b₀⟩
  have hlamLim : IsLimitOrdinal lam := by
    refine ⟨hlamOrd, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hα₀lam), fun β hβ => ?_⟩
    obtain ⟨b, hbB, hβb⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨k, a, hkeq⟩ := (hBmem b).mp hbB
    obtain ⟨a', b', hk1eq, ha'S, hb'S, ha'b', _, hstep⟩ := hGprops (k + 1)
    have hba' : b ∈ a' := hstep k rfl a b hkeq
    have hbb' : b ∈ b' := (isOrdinal_aleph1In.mem (hS₂sub hb'S)).isTransitive.mem_trans hba' ha'b'
    have hβb' : β ∈ b' := (isOrdinal_aleph1In.mem (hS₂sub hb'S)).isTransitive.mem_trans hβb hbb'
    have hsb' : insert β β ∈ b' := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hlamOrd.mem hβ))
          (isOrdinal_aleph1In.mem (hS₂sub hb'S)) with hlt | heq | hgt
      · exact hlt
      · exfalso
        have hβlt : insert β β ∈ b ∨ insert β β = b := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hlamOrd.mem hβ))
              (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hbB).1) with h1 | h2 | h3
          · exact Or.inl h1
          · exact Or.inr h2
          · rcases ZFSet.mem_insert_iff.mp h3 with rfl | hlt'
            · exact (ZFSet.mem_irrefl _ hβb).elim
            · exact (ZFSet.mem_asymm hβb hlt').elim
        rcases hβlt with h1 | h2
        · exact ZFSet.mem_asymm hbb' (heq ▸ h1)
        · exact ZFSet.mem_irrefl _ (h2 ▸ heq ▸ hbb')
      · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt'
        · exact (ZFSet.mem_irrefl _ hβb').elim
        · exact (ZFSet.mem_asymm hβb' hlt').elim
    exact ZFSet.mem_sUnion.mpr ⟨b', (hBmem b').mpr ⟨k + 1, a', hk1eq⟩, hsb'⟩
  refine ⟨lam, hlam1, hα₀lam, hlamLim, fun β hβ => ?_, fun β hβ => ?_⟩
  · obtain ⟨b, hbB, hβb⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨k, a, hkeq⟩ := (hBmem b).mp hbB
    obtain ⟨a', b', hk1eq, ha'S, hb'S, ha'b', _, hstep⟩ := hGprops (k + 1)
    have hba' : b ∈ a' := hstep k rfl a b hkeq
    exact ⟨a', ha'S, (isOrdinal_aleph1In.mem (hS₁sub ha'S)).isTransitive.mem_trans hβb hba',
      ZFSet.mem_sUnion.mpr ⟨b', (hBmem b').mpr ⟨k + 1, a', hk1eq⟩, ha'b'⟩⟩
  · obtain ⟨b, hbB, hβb⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨k, a, hkeq⟩ := (hBmem b).mp hbB
    obtain ⟨a', b', hk1eq, ha'S, hb'S, ha'b', _, hstep⟩ := hGprops (k + 1)
    obtain ⟨a'', b'', hk2eq, _, hb''S, ha''b'', _, hstep2⟩ := hGprops (k + 2)
    have hba' : b ∈ a' := hstep k rfl a b hkeq
    have hbb' : b ∈ b' := (isOrdinal_aleph1In.mem (hS₂sub hb'S)).isTransitive.mem_trans hba' ha'b'
    have hb'b'' : b' ∈ b'' :=
      (isOrdinal_aleph1In.mem (hS₂sub hb''S)).isTransitive.mem_trans
        (hstep2 (k + 1) rfl a' b' hk1eq) ha''b''
    exact ⟨b', hb'S, (isOrdinal_aleph1In.mem (hS₂sub hb'S)).isTransitive.mem_trans hβb hbb',
      ZFSet.mem_sUnion.mpr ⟨b'', (hBmem b'').mpr ⟨k + 2, a'', hk2eq⟩, hb'b''⟩⟩

/-- The intersection of two clubs in `ω₁^M` is a club in `ω₁^M`. -/
theorem isClubIn_inter {C₁ C₂ : ZFSet.{u}} (hC₁M : C₁ ∈ M) (hC₂M : C₂ ∈ M)
    (hC₁ : IsClubIn M C₁) (hC₂ : IsClubIn M C₂) : IsClubIn M (C₁ ∩ C₂) := by
  refine ⟨fun x hx => hC₁.1 (ZFSet.mem_inter.mp hx).1, fun α hα => ?_, fun α hα hne hlim => ?_⟩
  · obtain ⟨lam, hlam1, hαlam, hlamLim, hl1, hl2⟩ :=
      exists_common_limit_above hC₁M hC₁.1 hC₁.2.1 hC₂M hC₂.1 hC₂.2.1 hα
    exact ⟨lam, ZFSet.mem_inter.mpr ⟨hC₁.2.2 lam hlam1 hlamLim.2.1 hl1,
      hC₂.2.2 lam hlam1 hlamLim.2.1 hl2⟩, hαlam⟩
  · exact ZFSet.mem_inter.mpr
      ⟨hC₁.2.2 α hα hne fun β hβ => let ⟨γ, hγ, h1, h2⟩ := hlim β hβ;
          ⟨γ, (ZFSet.mem_inter.mp hγ).1, h1, h2⟩,
       hC₂.2.2 α hα hne fun β hβ => let ⟨γ, hγ, h1, h2⟩ := hlim β hβ;
          ⟨γ, (ZFSet.mem_inter.mp hγ).2, h1, h2⟩⟩

/-- The set of limit points of any uncountable `A ⊆ ω₁^M` in `M` belongs to `M` and is a club
in `ω₁^M`. -/
theorem isClubIn_limitPoints {A : ZFSet.{u}} (hAM : A ∈ M) (hAsub : A ⊆ aleph1In M)
    (hAUnc : ¬ IsCountableIn M A) :
    let LimA := ZFSet.sep (fun α => IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α)
      (aleph1In M)
    LimA ∈ M ∧ IsClubIn M LimA := by
  intro LimA
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hLimM : LimA ∈ M := by
    have hLim : Delta0Pred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
      ((Delta0Pred.isOrdinal hTrans hNe 0).and
        ((Delta0Pred.isEmpty hTrans hNe 0).not.and
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))).of_iff fun ρ _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
          forall_congr' fun β => imp_congr_right fun _ =>
            ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
    have hP : Definable1 M (fun α => IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α) :=
      (hLim.and (Delta0Pred.ball hTrans 0 (Delta0Pred.bex_const hTrans hAM
        ((Delta0Pred.mem hNe 1 0).and (Delta0Pred.mem hNe 0 2))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hUnb := unbounded_of_uncountable_aleph1 hAM hAsub hAUnc
  refine ⟨hLimM, ZFSet.sep_subset, fun α hα => ?_, fun α hα hne hlim => ?_⟩
  · obtain ⟨lam, hlam1, hαlam, hlamLim, hl, _⟩ :=
      exists_common_limit_above hAM hAsub hUnb hAM hAsub hUnb hα
    exact ⟨lam, ZFSet.mem_sep.mpr ⟨hlam1, hlamLim, hl⟩, hαlam⟩
  · refine ZFSet.mem_sep.mpr ⟨hα, ⟨isOrdinal_aleph1In.mem hα, hne, fun β hβ => ?_⟩, fun β hβ => ?_⟩
    · obtain ⟨γ, hγL, hβγ, hγα⟩ := hlim β hβ
      have hγLim := (ZFSet.mem_sep.mp hγL).2.1
      exact (isOrdinal_aleph1In.mem hα).isTransitive.mem_trans (hγLim.2.2 β hβγ) hγα
    · obtain ⟨γ, hγL, hβγ, hγα⟩ := hlim β hβ
      obtain ⟨δ, hδA, hβδ, hδγ⟩ := (ZFSet.mem_sep.mp hγL).2.2 β hβγ
      exact ⟨δ, hδA, hβδ, (isOrdinal_aleph1In.mem hα).isTransitive.mem_trans hδγ hγα⟩

/-! ### `CH` Implies `𝔱 = ℵ₁` -/

/-- Build pairs `(x_n, y_n) ∈ S × S` with `x_0 < y_0 < x_1 < y_1 < ...`. -/
private def splitPairStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (S n r : ZFSet.{u}) : ZFSet.{u} :=
  let x := leastAbove S (altBase M ∅ n r)
  ZFSet.pair x (leastAbove S x)

private theorem definable3_splitPairStep {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSsub1 : S ⊆ aleph1In M) :
    Definable3 M (fun n r y => y = splitPairStep M S n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hB := definable3_altBase (M := M) (TransitiveModel.empty_mem M)
  have hL := definable2_leastAbove hSM hSsub1
  have hFull : Definable3 M (fun n r y =>
      ∃ base ∈ M, base = altBase M ∅ n r ∧
        ∃ x ∈ M, x = leastAbove S base ∧
          ∃ z ∈ M, z = leastAbove S x ∧ y = ZFSet.pair x z) :=
    (DefinablePred.ex
      ((hB.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (DefinablePred.ex
          ((hL.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hL.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  exact ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hy⟩ => hy,
    fun hy => ⟨_, altBase_mem (TransitiveModel.empty_mem M) (hρ 0) (hρ 1), rfl,
      _, leastAbove_mem hSM hSsub1, rfl, _, leastAbove_mem hSM hSsub1, rfl, hy⟩⟩

/-- Every infinite subset `S ⊆ ω` in `M` splits into two disjoint infinite subsets `S₀, S₁ ∈ M`. -/
theorem exists_disjoint_infinite_split {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSinf : IsInfiniteSubOmega S) :
    ∃ S₀ ∈ M, ∃ S₁ ∈ M, S₀ ⊆ S ∧ S₁ ⊆ S ∧ S₀ ∩ S₁ = ∅ ∧
      IsInfiniteSubOmega S₀ ∧ IsInfiniteSubOmega S₁ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hSsub1 : S ⊆ aleph1In M := fun x hx => omega_subset_aleph1In (hSinf.1 hx)
  let pairStep := splitPairStep M S
  have hGM : ∀ n ∈ M, ∀ r ∈ M, pairStep n r ∈ M := fun _ _ _ _ =>
    TransitiveModel.pair_mem (leastAbove_mem hSM hSsub1) (leastAbove_mem hSM hSsub1)
  let G := wfRecGraph pairStep ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_splitPairStep hSM hSsub1) hW
    have heq : G = restrict f ZFSet.omega := by
      ext p; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec pairStep n, rfl⟩
      · rintro ⟨hpf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hGprops : ∀ n : ℕ, ∃ x y, wfRec pairStep (zfNat.{u} n) = ZFSet.pair x y ∧
      x ∈ S ∧ y ∈ S ∧ x ∈ y ∧
      ∀ k, n = k + 1 → ∀ x' y', wfRec pairStep (zfNat.{u} k) = ZFSet.pair x' y' → y' ∈ x := by
    intro n
    induction n with
    | zero =>
      change ∃ x y, wfRec pairStep ∅ = ZFSet.pair x y ∧ _
      rw [wfRec_eq]; dsimp only [pairStep, splitPairStep, altBase]; simp only [↓reduceIte]
      have h1 := leastAbove_spec hSsub1 (hSinf.2 ∅ ZFSet.omega_zero)
      have h2 := leastAbove_spec hSsub1 (hSinf.2 _ (hSinf.1 h1.1))
      exact ⟨leastAbove S ∅, leastAbove S (leastAbove S ∅), rfl, h1.1, h2.1, h2.2,
        fun k hk => by omega⟩
    | succ k ih =>
      obtain ⟨x', y', hxy', hx'S, hy'S, _, _⟩ := ih
      have hsn : zfNat.{u} (k + 1) = insert (zfNat.{u} k) (zfNat.{u} k) := rfl
      have hne : insert (zfNat.{u} k) (zfNat.{u} k) ≠ (∅ : ZFSet.{u}) := fun h =>
        ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert _ _)
      have hex : ∃ m ∈ insert (zfNat.{u} k) (zfNat.{u} k),
          insert (zfNat.{u} k) (zfNat.{u} k) = insert m m :=
        ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
      have hch : Classical.choose hex = zfNat.{u} k := by
        rcases ZFSet.mem_insert_iff.mp (Classical.choose_spec hex).1 with h | h
        · exact h
        · rcases ZFSet.mem_insert_iff.mp
            ((Classical.choose_spec hex).2 ▸ ZFSet.mem_insert (zfNat.{u} k) (zfNat.{u} k)) with
            h' | h'
          · exact h'.symm
          · exact (ZFSet.mem_asymm h h').elim
      have hbaseEq : altBase M ∅ (insert (zfNat.{u} k) (zfNat.{u} k))
          (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) = y' := by
        dsimp only [altBase]
        split_ifs with h0
        · exact (hne h0).elim
        · rw [hch]
          have hsep : ZFSet.sep (fun b => ∃ a ∈ aleph1In M,
              ZFSet.pair (zfNat.{u} k) (ZFSet.pair a b) ∈
                wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) (aleph1In M) = {y'} := by
            ext b; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
            constructor
            · rintro ⟨_, a, _, hmem⟩
              obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
              obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
              exact (ZFSet.pair_inj.mp (hxy' ▸ hval)).2
            · rintro rfl
              exact ⟨hSsub1 hy'S, x', hSsub1 hx'S,
                mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, hxy' ▸ rfl⟩⟩
          rw [hsep, ZFSet.sUnion_singleton]
      rw [hsn, wfRec_eq]
      change ∃ x y, ZFSet.pair (leastAbove S (altBase M ∅ (insert (zfNat.{u} k) (zfNat.{u} k))
          (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))
        (leastAbove S (leastAbove S (altBase M ∅ (insert (zfNat.{u} k) (zfNat.{u} k))
          (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))) = ZFSet.pair x y ∧ _
      rw [hbaseEq]
      have h1 := leastAbove_spec hSsub1 (hSinf.2 y' (hSinf.1 hy'S))
      have h2 := leastAbove_spec hSsub1 (hSinf.2 _ (hSinf.1 h1.1))
      refine ⟨leastAbove S y', leastAbove S (leastAbove S y'), rfl, h1.1, h2.1, h2.2,
        fun k' hk' x'' y'' hxy'' => ?_⟩
      obtain rfl : k' = k := Nat.succ.inj hk'.symm
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hxy''.symm.trans hxy')
      exact h1.2
  -- Define `S₀ = { x ∈ S | ∃ n ∈ ω, ∃ y ∈ S, (n, (x, y)) ∈ G }` and `S₁ = { y ∈ S | ... }`.
  let S₀ := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega, ∃ y ∈ S, ZFSet.pair n (ZFSet.pair x y) ∈ G) S
  let S₁ := ZFSet.sep (fun y => ∃ n ∈ ZFSet.omega, ∃ x ∈ S, ZFSet.pair n (ZFSet.pair x y) ∈ G) S
  have hS₀M : S₀ ∈ M := by
    have hP : Definable1 M (fun x => ∃ n ∈ ZFSet.omega, ∃ y ∈ S,
        ∃ u ∈ M, u = ZFSet.pair x y ∧ ZFSet.pair n u ∈ G) :=
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hSM
        (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 1 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hGM_mem 2 0).toDefinable)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun x => ∃ n ∈ ZFSet.omega, ∃ y ∈ S,
        ZFSet.pair n (ZFSet.pair x y) ∈ G) :=
      hP.of_iff fun ρ hρ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun y => and_congr_right fun hy =>
          ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
           fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTrans hSM hy), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hSM
  have hS₁M : S₁ ∈ M := by
    have hP : Definable1 M (fun y => ∃ n ∈ ZFSet.omega, ∃ x ∈ S,
        ∃ u ∈ M, u = ZFSet.pair x y ∧ ZFSet.pair n u ∈ G) :=
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hSM
        (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 1 3 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hGM_mem 2 0).toDefinable)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun y => ∃ n ∈ ZFSet.omega, ∃ x ∈ S,
        ZFSet.pair n (ZFSet.pair x y) ∈ G) :=
      hP.of_iff fun ρ hρ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun x => and_congr_right fun hx =>
          ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
           fun hm => ⟨_, TransitiveModel.pair_mem (hTrans hSM hx) (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hSM
  have hmono : ∀ m n : ℕ, m < n →
      ∀ x₁ y₁ x₂ y₂, wfRec pairStep (zfNat.{u} m) = ZFSet.pair x₁ y₁ →
        wfRec pairStep (zfNat.{u} n) = ZFSet.pair x₂ y₂ → y₁ ∈ x₂ := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      intro x₁ y₁ x₂ y₂ h1 h2
      obtain ⟨xa, ya, hka, hxaS, hyaS, hxaya, hstep⟩ := hGprops (k + 1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h2.symm.trans hka)
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · obtain ⟨xb, yb, hkb, _, hybS, hxbyb, _⟩ := hGprops k
        have hy₁xb : y₁ ∈ xb := ih hlt x₁ y₁ xb yb h1 hkb
        have hy₁yb : y₁ ∈ yb :=
          (isOrdinal_omega.mem (hSinf.1 hybS)).isTransitive.mem_trans hy₁xb hxbyb
        exact (isOrdinal_omega.mem (hSinf.1 hxaS)).isTransitive.mem_trans hy₁yb
          (hstep k rfl xb yb hkb)
      · exact hstep m rfl x₁ y₁ h1
  have hdisj : S₀ ∩ S₁ = ∅ := by
    ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false]
    rintro ⟨h0, h1⟩
    obtain ⟨_, n₁, hn₁, y₁, _, hm₁⟩ := ZFSet.mem_sep.mp h0
    obtain ⟨_, n₂, hn₂, x₂, _, hm₂⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
    obtain ⟨_, _, hp₁⟩ := mem_wfRecGraph.mp hm₁
    obtain ⟨rfl, hv₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨_, _, hp₂⟩ := mem_wfRecGraph.mp hm₂
    obtain ⟨rfl, hv₂⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨xa₁, ya₁, hka₁, _, hya₁S, hxy₁, _⟩ := hGprops k₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv₁.trans hka₁)
    obtain ⟨xa₂, ya₂, hka₂, _, hya₂S, hxy₂, _⟩ := hGprops k₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv₂.trans hka₂)
    rcases lt_trichotomy k₁ k₂ with hlt | rfl | hgt
    · have hy₁x₂ := hmono k₁ k₂ hlt z y₁ x₂ z hka₁ hka₂
      have h1' := (isOrdinal_omega.mem (hSinf.1 hya₂S)).isTransitive.mem_trans hy₁x₂ hxy₂
      exact ZFSet.mem_asymm hxy₁ h1'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hka₁.symm.trans hka₂)
      exact ZFSet.mem_irrefl _ hxy₁
    · exact ZFSet.mem_irrefl _ (hmono k₂ k₁ hgt x₂ z z y₁ hka₂ hka₁)
  have hge : ∀ n : ℕ, ∀ x y, wfRec pairStep (zfNat.{u} n) = ZFSet.pair x y →
      zfNat.{u} n ⊆ x := by
    intro n
    induction n with
    | zero => intro _ _ _; exact ZFSet.empty_subset _
    | succ k ih =>
      intro x y hxy z hz
      obtain ⟨x', y', hxy', hx'S, hy'S, hx'y', _⟩ := hGprops k
      obtain ⟨x₂, y₂, hk2, hx₂S, _, _, hstep⟩ := hGprops (k + 1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hxy.symm.trans hk2)
      have hy'x : y' ∈ x := hstep k rfl x' y' hxy'
      have hx'x : x' ∈ x := (isOrdinal_omega.mem (hSinf.1 hx₂S)).isTransitive.mem_trans hx'y' hy'x
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzk
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega k))
            (isOrdinal_omega.mem (hSinf.1 hx'S)) with hl | he | hg
        · exact (isOrdinal_omega.mem (hSinf.1 hx₂S)).isTransitive.mem_trans hl hx'x
        · rwa [he]
        · exact (ZFSet.mem_irrefl _ (ih x' y' hxy' hg)).elim
      · exact (isOrdinal_omega.mem (hSinf.1 hx₂S)).isTransitive.mem_trans (ih x' y' hxy' hzk) hx'x
  refine ⟨S₀, hS₀M, S₁, hS₁M, ZFSet.sep_subset, ZFSet.sep_subset, hdisj,
    ⟨fun x hx => hSinf.1 (ZFSet.sep_subset hx), fun N hN => ?_⟩,
    ⟨fun y hy => hSinf.1 (ZFSet.sep_subset hy), fun N hN => ?_⟩⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨x, y, hk, hxS, hyS, _, _⟩ := hGprops (k + 1)
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hxS, zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), y, hyS,
      mem_wfRecGraph.mpr ⟨zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), hk ▸ rfl⟩⟩,
      hge (k + 1) x y hk (ZFSet.mem_insert _ _)⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨x, y, hk, hxS, hyS, hxy, _⟩ := hGprops (k + 1)
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hyS, zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), x, hxS,
      mem_wfRecGraph.mpr ⟨zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), hk ▸ rfl⟩⟩,
      (isOrdinal_omega.mem (hSinf.1 hyS)).isTransitive.mem_trans
        (hge (k + 1) x y hk (ZFSet.mem_insert _ _)) hxy⟩

/-- Candidate predicate for `towerBuildStep`: `ξ ∈ ω₁^M` indexes an infinite subset `a = e(ξ)` of
`ω` strictly almost below every earlier stage in `r` and not almost containing `e(α)` when `e(α)`
is infinite. -/
private def towerBuildGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (e α r ξ : ZFSet.{u}) : Prop :=
  ξ ∈ aleph1In M ∧
  ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ a ∈ e ∧
    IsInfiniteSubOmega a ∧
    (∀ β ∈ α, ∀ b ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β b ∈ r →
      AlmostSubset a b ∧ ¬ AlmostSubset b a) ∧
    (∀ c ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α c ∈ e →
      IsInfiniteSubOmega c → ¬ AlmostSubset c a)

/-- Recursive step for building a tower of length `ω₁^M` under `CH` using a surjection
`e : ω₁^M ↠ 𝒫^M(ω)`. -/
private def towerBuildStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (e α r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ ξ, towerBuildGood M e α r ξ then
    let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e α r ξ ∧ γ = ξ.rank }
    have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
    apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  else ∅

private theorem towerBuildStep_mem {e α r : ZFSet.{u}}
    (heFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) e) :
    towerBuildStep M e α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  dsimp only [towerBuildStep]
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e α r ξ ∧ γ = ξ.rank }
    have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
      rw [hξ₀r, (isOrdinal_aleph1In.mem hξ₀.1).toZFSet_rank_eq]
    change apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
    rw [hminEq]
    exact hTrans hPowW (apply_mem_codomain heFunc hξ₀.1)
  · exact TransitiveModel.empty_mem M

private theorem towerBuildStep_spec {e α r : ZFSet.{u}}
    (h : ∃ ξ, towerBuildGood M e α r ξ) :
    ∃ ξ, towerBuildGood M e α r ξ ∧ towerBuildStep M e α r = apply e ξ := by
  dsimp only [towerBuildStep]
  split_ifs
  let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e α r ξ ∧ γ = ξ.rank }
  have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
  obtain ⟨ξ₀, hξ₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
    rw [hξ₀r, (isOrdinal_aleph1In.mem hξ₀.1).toZFSet_rank_eq]
  exact ⟨ξ₀, hξ₀, hminEq ▸ rfl⟩

private theorem definable3_towerBuildStep {e : ZFSet.{u}} (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) e) :
    Definable3 M (fun α r y => y = towerBuildStep M e α r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hInf : ∀ i, Delta0Pred M (fun ρ => IsInfiniteSubOmega (ρ i)) := fun i =>
    (Delta0Pred.ball hTrans i (Delta0Pred.mem_const hW 0)).and
      (Delta0Pred.ball_const hTrans hW (Delta0Pred.bex hTrans (i + 1) (Delta0Pred.mem hNe 1 0)))
  have hAlm : ∀ i j, Delta0Pred M (fun ρ => AlmostSubset (ρ i) (ρ j)) := fun i j =>
    Delta0Pred.bex_const hTrans hW (Delta0Pred.ball hTrans (i + 1)
      ((Delta0Pred.mem hNe 1 0).imp (Delta0Pred.mem hNe 0 (j + 2))))
  -- Predicate `towerBuildGood M e (ρ 1) (ρ 2) (ρ 0)`:
  have hGood : Delta0Pred M (fun ρ => towerBuildGood M e (ρ 1) (ρ 2) (ρ 0)) :=
    (Delta0Pred.mem_const aleph1In_mem 0).and
      (Delta0Pred.bex_const hTrans hPowW
        ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
          ((hInf 0).and
            ((Delta0Pred.ball hTrans 2
              (Delta0Pred.ball_const hTrans hPowW
                ((Delta0Pred.pair_mem hTrans hNe 1 0 5).imp
                  ((hAlm 2 0).and (hAlm 0 2).not)))).and
             (Delta0Pred.ball_const hTrans hPowW
               ((Delta0Pred.pair_mem_const hTrans hNe heM 3 0).imp
                 ((hInf 0).imp (hAlm 0 1).not)))))))
  -- `ρ 0 = α, ρ 1 = r, ρ 2 = y`: either least good `ξ ∈ ω₁` with `(ξ, y) ∈ e`, or none and `y = ∅`.
  have hCase1 : Delta0Pred M (fun ρ =>
      ∃ ξ ∈ aleph1In M, towerBuildGood M e (ρ 0) (ρ 1) ξ ∧
        (∀ ζ ∈ ξ, ¬ towerBuildGood M e (ρ 0) (ρ 1) ζ) ∧
        ZFSet.pair ξ (ρ 2) ∈ e) :=
    Delta0Pred.bex_const hTrans aleph1In_mem
      ((hGood.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).and
        ((Delta0Pred.ball hTrans 0
          (hGood.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).not).and
         (Delta0Pred.pair_mem_const hTrans hNe heM 0 3)))
  have hCase2 : Delta0Pred M (fun ρ =>
      (∀ ξ ∈ aleph1In M, ¬ towerBuildGood M e (ρ 0) (ρ 1) ξ) ∧ ρ 2 = ∅) :=
    (Delta0Pred.ball_const hTrans aleph1In_mem
      (hGood.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2)
  refine (hCase1.or hCase2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [towerBuildStep]
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e (ρ 0) (ρ 1) ξ ∧ γ = ξ.rank }
    have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
      rw [hξ₀r, (isOrdinal_aleph1In.mem hξ₀.1).toZFSet_rank_eq]
    change _ ↔ ρ 2 = apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    rw [hminEq]
    constructor
    · rintro (⟨ξ, _, hξG, hmin, hpair⟩ | ⟨hno, _⟩)
      · have hξeq : ξ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξG.1)
              (isOrdinal_aleph1In.mem hξ₀.1) with hlt | heq | hgt
          · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
              ⟨ξ, hξG, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
          · exact heq
          · exact (hmin ξ₀ hgt hξ₀).elim
        rw [hξeq] at hpair
        exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hpair).symm
      · exact (hno ξ₀ hξ₀.1 hξ₀).elim
    · intro heq; rw [heq]; left
      refine ⟨ξ₀, hξ₀.1, hξ₀, fun ζ hζ hζG => ?_,
        pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hξ₀.1)⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨ζ, hζG, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hζ)
  · constructor
    · rintro (⟨ξ, _, hξG, _, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ξ, hξG⟩).elim
      · exact heq
    · intro heq; right
      exact ⟨fun ξ _ hξG => h ⟨ξ, hξG⟩, heq⟩

/-- Maximum of two natural numbers in `ZFSet.omega`. -/
private theorem omega_max {N₀ N₁ : ZFSet.{u}} (hN₀ : N₀ ∈ ZFSet.omega) (hN₁ : N₁ ∈ ZFSet.omega) :
    ∃ N ∈ ZFSet.omega, (∀ x ∈ ZFSet.omega, N ∈ x → N₀ ∈ x ∧ N₁ ∈ x) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hN₀)
      (isOrdinal_omega.mem hN₁) with hlt | rfl | hgt
  · exact ⟨N₁, hN₁, fun x hx hN₁x =>
      ⟨(isOrdinal_omega.mem hx).isTransitive.mem_trans hlt hN₁x, hN₁x⟩⟩
  · exact ⟨N₀, hN₀, fun _ _ h => ⟨h, h⟩⟩
  · exact ⟨N₀, hN₀, fun x hx hN₀x =>
      ⟨hN₀x, (isOrdinal_omega.mem hx).isTransitive.mem_trans hgt hN₀x⟩⟩

private theorem almostSubset_trans {a b c : ZFSet.{u}} (ha : a ⊆ ZFSet.omega)
    (hab : AlmostSubset a b) (hbc : AlmostSubset b c) : AlmostSubset a c := by
  obtain ⟨N₀, hN₀, h0⟩ := hab
  obtain ⟨N₁, hN₁, h1⟩ := hbc
  obtain ⟨N, hN, hmax⟩ := omega_max hN₀ hN₁
  exact ⟨N, hN, fun x hx hNx =>
    h1 x (h0 x hx (hmax x (ha hx) hNx).1) (hmax x (ha hx) hNx).2⟩

/-- `CH` implies `𝔱 = ℵ₁` inside `M`: under a surjection `ω₁^M ↠ 𝒫^M(ω)`, transfinite recursion
of length `ω₁^M` builds a strictly `⊆*`-decreasing tower diagonalizing against every infinite subset
of `ω` in `M`. -/
theorem chIn_implies_towerNumberEqAleph1In (hCH : CHIn M) : TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  obtain ⟨e, heM, heFunc, heSurj⟩ := chIn_iff_hasSurjectionIn.mp hCH
  have heFn := isFunction_of_isFunc heFunc
  have heDom := dom_eq_of_isFunc heFunc
  let step := towerBuildStep M e
  let T := wfRecGraph step (aleph1In M)
  have hGM : ∀ α ∈ M, ∀ r ∈ M, step α r ∈ M := fun _ _ _ _ => towerBuildStep_mem heFunc
  have hTM : T ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_towerBuildStep heM heFunc) aleph1In_mem
    have heq : T = restrict f (aleph1In M) := by
      ext p; dsimp only [T]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨α, hα, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨haf.apply_eq hαd ▸ pair_apply_mem haf.1 hαd, α, hα, wfRec step α, rfl⟩
      · rintro ⟨hpf, α, hα, w, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨α, hα, ((apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hαd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM aleph1In_mem
  have hTFn : IsFunction T := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨α, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨α, _, rfl⟩
    · obtain ⟨α₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨α₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hTApp : ∀ α ∈ aleph1In M, apply T α = wfRec step α := fun α hα =>
    apply_eq_of_mem hTFn (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  -- By strong transfinite induction on `α ∈ ω₁^M`, a good candidate exists at every stage `α`!
  have hGoodAll : ∀ α ∈ aleph1In M,
      wfRec step α ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
      IsInfiniteSubOmega (wfRec step α) ∧
      (∀ β ∈ α, AlmostSubset (wfRec step α) (wfRec step β) ∧
        ¬ AlmostSubset (wfRec step β) (wfRec step α)) ∧
      (IsInfiniteSubOmega (apply e α) → ¬ AlmostSubset (apply e α) (wfRec step α)) := by
    intro α hα
    have hAcc : ∀ γ : Ordinal.{u}, ∀ δ ∈ aleph1In M, δ.rank = γ →
        wfRec step δ ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
        IsInfiniteSubOmega (wfRec step δ) ∧
        (∀ β ∈ δ, AlmostSubset (wfRec step δ) (wfRec step β) ∧
          ¬ AlmostSubset (wfRec step β) (wfRec step δ)) ∧
        (IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) (wfRec step δ)) := by
      intro γ
      refine WellFounded.induction
        (C := fun γ => ∀ δ ∈ aleph1In M, δ.rank = γ →
          wfRec step δ ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
          IsInfiniteSubOmega (wfRec step δ) ∧
          (∀ β ∈ δ, AlmostSubset (wfRec step δ) (wfRec step β) ∧
            ¬ AlmostSubset (wfRec step β) (wfRec step δ)) ∧
          (IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) (wfRec step δ)))
        (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih δ hδ1 hδr => ?_
      have hδM : δ ∈ M := hTrans aleph1In_mem hδ1
      have hδOrd : ZFSet.IsOrdinal δ := isOrdinal_aleph1In.mem hδ1
      have hPrev : ∀ β ∈ δ, wfRec step β ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
          IsInfiniteSubOmega (wfRec step β) ∧
          (∀ η ∈ β, AlmostSubset (wfRec step β) (wfRec step η) ∧
            ¬ AlmostSubset (wfRec step η) (wfRec step β)) := fun β hβ => by
        have h := ih β.rank (hδr ▸ ZFSet.rank_lt_of_mem hβ) β
          (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1) rfl
        exact ⟨h.1, h.2.1, h.2.2.1⟩
      -- First find an infinite `S ∈ 𝒫^M(ω)` almost below `wfRec step β` for all `β ∈ δ`:
      have hPseudo : ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
          IsInfiniteSubOmega S ∧ ∀ β ∈ δ, AlmostSubset S (wfRec step β) := by
        by_cases hδ0 : δ = ∅
        · refine ⟨ZFSet.omega, (TransitiveModel.mem_powersetIn hW).mpr ⟨hW, fun _ h => h⟩,
            ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩,
            fun β hβ => (ZFSet.notMem_empty _ (hδ0 ▸ hβ)).elim⟩
        · -- `restrict T δ` has countable domain `δ ∈ ω₁^M`, so it CANNOT be a tower!
          let Tδ := restrict T δ
          have hTδM : Tδ ∈ M := restrict_mem hTM hδM
          have hTδFn : IsFunction Tδ := by
            refine ⟨fun p hp => hTFn.1 p (mem_restrict.mp hp).1,
              fun a b₁ b₂ h1 h2 => hTFn.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
          have hTδApp : ∀ β ∈ δ, apply Tδ β = wfRec step β := fun β hβ => by
            have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1
            exact apply_eq_of_mem hTδFn (mem_restrict.mpr
              ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩)
          have hTδFunc : ZFSet.IsFunc δ (TransitiveModel.powersetIn M ZFSet.omega) Tδ := by
            refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
            · obtain ⟨hpt, β, hβ, y, rfl⟩ := mem_restrict.mp hp
              have hy : y = wfRec step β :=
                (apply_eq_of_mem hTFn hpt).symm.trans
                  (hTApp β (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1))
              exact ZFSet.pair_mem_prod.mpr ⟨hβ, hy ▸ (hPrev β hβ).1⟩
            · have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1
              refine ⟨wfRec step β, mem_restrict.mpr
                ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩,
                fun y hy => hTδFn.2 β y (wfRec step β) hy (mem_restrict.mpr
                  ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩)⟩
          have hNotTower : ¬ IsTowerIn M δ Tδ := fun ht =>
            not_isCountableIn_of_isTowerIn hδM hTδM ht (isCountableIn_of_mem_aleph1In hδ1)
          by_contra hNo
          push Not at hNo
          apply hNotTower
          refine ⟨hδOrd, hTδFunc, fun β hβ => hTδApp β hβ ▸ (hPrev β hβ).2.1,
            fun β hβ η hη hβη => by
              rw [hTδApp β hβ, hTδApp η hη]; exact (hPrev η hη).2.2 β hβη,
            fun S hSP hSinf => ?_⟩
          obtain ⟨β, hβ, hnot⟩ := hNo S hSP hSinf
          exact ⟨β, hβ, hTδApp β hβ ▸ hnot⟩
      -- Now split `S` into two disjoint infinite subsets `S₀, S₁ ∈ M`!
      obtain ⟨S, hSP, hSinf, hSbelow⟩ := hPseudo
      have hSM : S ∈ M := hTrans hPowW hSP
      obtain ⟨S₀, hS₀M, S₁, hS₁M, hS₀sub, hS₁sub, hdisj, hS₀inf, hS₁inf⟩ :=
        exists_disjoint_infinite_split hSM hSinf
      -- At least one of `S₀, S₁` fails `AlmostSubset (apply e δ) Sᵢ` (if `apply e δ` is infinite)!
      have hPick : ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega,
          IsInfiniteSubOmega A ∧ A ⊆ S ∧ ¬ AlmostSubset S A ∧
          (IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) A) := by
        have hNotS0 : ¬ AlmostSubset S S₀ := fun ⟨N, hN, hsub⟩ => by
          obtain ⟨x, hx1, hNx⟩ := hS₁inf.2 N hN
          have hx0 : x ∈ S₀ := hsub x (hS₁sub hx1) hNx
          exact ZFSet.notMem_empty x (hdisj ▸ ZFSet.mem_inter.mpr ⟨hx0, hx1⟩)
        have hNotS1 : ¬ AlmostSubset S S₁ := fun ⟨N, hN, hsub⟩ => by
          obtain ⟨x, hx0, hNx⟩ := hS₀inf.2 N hN
          have hx1 : x ∈ S₁ := hsub x (hS₀sub hx0) hNx
          exact ZFSet.notMem_empty x (hdisj ▸ ZFSet.mem_inter.mpr ⟨hx0, hx1⟩)
        have hS₀P : S₀ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨hS₀M, hS₀inf.1⟩
        have hS₁P : S₁ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨hS₁M, hS₁inf.1⟩
        by_cases h0 : IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) S₀
        · exact ⟨S₀, hS₀P, hS₀inf, hS₀sub, hNotS0, h0⟩
        · push Not at h0
          refine ⟨S₁, hS₁P, hS₁inf, hS₁sub, hNotS1, fun _ h1 => ?_⟩
          obtain ⟨N₀, hN₀, hsub₀⟩ := h0.2
          obtain ⟨N₁, hN₁, hsub₁⟩ := h1
          obtain ⟨N, hN, hmax⟩ := omega_max hN₀ hN₁
          obtain ⟨x, hxE, hNx⟩ := h0.1.2 N hN
          have ⟨hN₀x, hN₁x⟩ := hmax x (h0.1.1 hxE) hNx
          exact ZFSet.notMem_empty x
            (hdisj ▸ ZFSet.mem_inter.mpr ⟨hsub₀ x hxE hN₀x, hsub₁ x hxE hN₁x⟩)
      obtain ⟨A, hAP, hAinf, hAsub, hNotSA, hNotEA⟩ := hPick
      obtain ⟨ξ, hξ1, hξA⟩ := heSurj A hAP
      have hexGood : ∃ ξ', towerBuildGood M e δ (wfRecGraph step δ) ξ' := by
        refine ⟨ξ, hξ1, A, hAP, hξA, hAinf, fun β hβ b _ hpair => ?_,
          fun c _ hδc hcinf => ?_⟩
        · obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hpair
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨N, hN, hSN⟩ := hSbelow β hβ
          refine ⟨⟨N, hN, fun x hx hNx => hSN x (hAsub hx) hNx⟩, fun hBA => ?_⟩
          exact hNotSA (almostSubset_trans hSinf.1 ⟨N, hN, hSN⟩ hBA)
        · have hceq : c = apply e δ := (apply_eq_of_mem heFn hδc).symm
          rw [hceq] at hcinf ⊢
          exact hNotEA hcinf
      obtain ⟨ξ₀, ⟨hξ₀1, a₀, ha₀P, hξ₀a₀, ha₀inf, ha₀prev, ha₀diag⟩, hstepeq⟩ :=
        towerBuildStep_spec hexGood
      have hwf : wfRec step δ = a₀ := by
        rw [wfRec_eq]; change towerBuildStep M e δ (wfRecGraph step δ) = a₀
        rw [hstepeq, apply_eq_of_mem heFn hξ₀a₀]
      rw [hwf]
      refine ⟨ha₀P, ha₀inf, fun β hβ =>
        ha₀prev β hβ (wfRec step β) (hPrev β hβ).1 (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩),
        fun hinf => ha₀diag (apply e δ) (apply_mem_codomain heFunc hδ1)
          (pair_apply_mem heFn (heDom.symm ▸ hδ1)) hinf⟩
    exact hAcc α.rank α hα rfl
  refine ⟨T, hTM, isOrdinal_aleph1In,
    ⟨fun p hp => ?_, fun α hα => ?_⟩,
    fun α hα => hTApp α hα ▸ (hGoodAll α hα).2.1,
    fun α hα β hβ hαβ => by rw [hTApp α hα, hTApp β hβ]; exact (hGoodAll β hβ).2.2.1 α hαβ,
    fun S hSP hSinf => ?_⟩
  · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hα, (hGoodAll α hα).1⟩
  · refine ⟨wfRec step α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩,
      fun y hy => hTFn.2 α y (wfRec step α) hy (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)⟩
  · obtain ⟨α, hα1, hαS⟩ := heSurj S hSP
    have hSeq : apply e α = S := apply_eq_of_mem heFn hαS
    exact ⟨α, hα1, hTApp α hα1 ▸ (hGoodAll α hα1).2.2.2 (hSeq ▸ hSinf) |> (hSeq ▸ ·)⟩

/-! ### `♢*` Implies `♣*` -/

/-- Step function for building a ladder in a limit ordinal `α ∈ ω₁^M` hitting every cofinal set in
a countable family `ℱ` (enumerated by `eF : ω ↠ ℱ_cof`, repeated via `p : ω × ω ↪ ω`), while staying
above `eA : ω ↠ α`. -/
private def ladderBuildStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (α eA eF p n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let P : ZFSet.{u} → Prop := fun γ =>
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
  if h : ∃ γ, P γ then
    let R : Set Ordinal.{u} := { ξ | ∃ γ, P γ ∧ ξ = γ.rank }
    have hRne : R.Nonempty := let ⟨γ, hγ⟩ := h; ⟨γ.rank, γ, hγ, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  else ∅

private theorem ladderBuildStep_mem {α eA eF p n r : ZFSet.{u}} (hαM : α ∈ M)
    (hαOrd : ZFSet.IsOrdinal α) : ladderBuildStep M α eA eF p n r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  dsimp only [ladderBuildStep]
  split_ifs with h
  · let P : ZFSet.{u} → Prop := fun γ =>
      γ ∈ α ∧
      (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
      (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
    let R : Set Ordinal.{u} := { ξ | ∃ γ, P γ ∧ ξ = γ.rank }
    have hRne : R.Nonempty := let ⟨γ, hγ⟩ := h; ⟨γ.rank, γ, hγ, rfl⟩
    obtain ⟨γ₀, hγ₀, hγ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = γ₀ := by
      rw [hγ₀r, (hαOrd.mem hγ₀.1).toZFSet_rank_eq]
    change (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
    rw [hminEq]
    exact hTrans hαM hγ₀.1
  · exact TransitiveModel.empty_mem M

private theorem ladderBuildStep_spec {α eA eF p n r : ZFSet.{u}}
    (hαOrd : ZFSet.IsOrdinal α)
    (hex : ∃ γ, γ ∈ α ∧
      (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
      (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)) :
    let γ := ladderBuildStep M α eA eF p n r
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X) := by
  dsimp only [ladderBuildStep]
  split_ifs
  let P : ZFSet.{u} → Prop := fun γ =>
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
  let R : Set Ordinal.{u} := { ξ | ∃ γ, P γ ∧ ξ = γ.rank }
  have hRne : R.Nonempty := let ⟨γ, hγ⟩ := hex; ⟨γ.rank, γ, hγ, rfl⟩
  obtain ⟨γ₀, hγ₀, hγ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = γ₀ := by
    rw [hγ₀r, (hαOrd.mem hγ₀.1).toZFSet_rank_eq]
  change P (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  rwa [hminEq]

private theorem definable3_ladderBuildStep {α eA eF p : ZFSet.{u}}
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α)
    (heAM : eA ∈ M) (heFM : eF ∈ M) (hpM : p ∈ M) :
    Definable3 M (fun n r y => y = ladderBuildStep M α eA eF p n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowA : TransitiveModel.powersetIn M α ∈ M := TransitiveModel.powersetIn_mem hαM
  have hWW : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M := TransitiveModel.prod_mem hW hW
  -- `hGood (γ, n, r)`: `0 = γ, 1 = n, 2 = r`
  have hGood : Delta0Pred M (fun ρ =>
      ρ 0 ∈ α ∧
      (∀ k ∈ ρ 1, ∀ x ∈ α, ZFSet.pair k x ∈ ρ 2 → x ∈ ρ 0) ∧
      (∀ y ∈ α, ZFSet.pair (ρ 1) y ∈ eA → y ∈ ρ 0) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        (∃ ij ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ij = ZFSet.pair i j ∧ ZFSet.pair ij (ρ 1) ∈ p) →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → ρ 0 ∈ X)) :=
    (Delta0Pred.mem_const hαM 0).and
      ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball_const hTrans hαM
        ((Delta0Pred.pair_mem hTrans hNe 1 0 4).imp (Delta0Pred.mem hNe 0 2)))).and
       ((Delta0Pred.ball_const hTrans hαM
         ((Delta0Pred.pair_mem_const hTrans hNe heAM 2 0).imp (Delta0Pred.mem hNe 0 1))).and
        (Delta0Pred.ball_const hTrans hW (Delta0Pred.ball_const hTrans hW
          ((Delta0Pred.bex_const hTrans hWW
            ((Delta0Pred.isPair hTrans hNe 2 1 0).and
              (Delta0Pred.pair_mem_const hTrans hNe hpM 0 4))).imp
           (Delta0Pred.ball_const hTrans hPowA
             ((Delta0Pred.pair_mem_const hTrans hNe heFM 2 0).imp
               (Delta0Pred.mem hNe 3 0))))))))
  have hGood' : Delta0Pred M (fun ρ =>
      ρ 0 ∈ α ∧
      (∀ k ∈ ρ 1, ∀ x ∈ α, ZFSet.pair k x ∈ ρ 2 → x ∈ ρ 0) ∧
      (∀ y ∈ α, ZFSet.pair (ρ 1) y ∈ eA → y ∈ ρ 0) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) (ρ 1) ∈ p →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → ρ 0 ∈ X)) :=
    hGood.of_iff fun ρ _ => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => forall_congr' fun i => imp_congr_right fun hi =>
        forall_congr' fun j => imp_congr_right fun hj => imp_congr
          ⟨fun ⟨ij, _, hij, hm⟩ => hij ▸ hm,
           fun hm => ⟨ZFSet.pair i j, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl, hm⟩⟩
          Iff.rfl
  let P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r γ =>
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
  have hCase1 : Delta0Pred M (fun ρ =>
      P (ρ 0) (ρ 1) (ρ 2) ∧ ∀ δ ∈ ρ 2, ¬ P (ρ 0) (ρ 1) δ) :=
    (hGood'.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).and
      (Delta0Pred.ball hTrans 2
        (hGood'.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not)
  have hCase2 : Delta0Pred M (fun ρ =>
      (∀ γ ∈ α, ¬ P (ρ 0) (ρ 1) γ) ∧ ρ 2 = ∅) :=
    (Delta0Pred.ball_const hTrans hαM
      (hGood'.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2)
  refine (hCase1.or hCase2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [ladderBuildStep]
  split_ifs with h
  · let R : Set Ordinal.{u} := { ξ | ∃ γ, P (ρ 0) (ρ 1) γ ∧ ξ = γ.rank }
    have hRne : R.Nonempty := let ⟨γ, hγ⟩ := h; ⟨γ.rank, γ, hγ, rfl⟩
    obtain ⟨γ₀, hγ₀, hγ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = γ₀ := by
      rw [hγ₀r, (hαOrd.mem hγ₀.1).toZFSet_rank_eq]
    change _ ↔ ρ 2 = (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    rw [hminEq]
    constructor
    · rintro (⟨hP2, hmin⟩ | ⟨hno, _⟩)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hP2.1) (hαOrd.mem hγ₀.1) with
          hlt | heq | hgt
        · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
            ⟨ρ 2, hP2, rfl⟩ (hγ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
        · exact heq
        · exact (hmin γ₀ hgt hγ₀).elim
      · exact (hno γ₀ hγ₀.1 hγ₀).elim
    · intro heq; rw [heq]; left
      exact ⟨hγ₀, fun δ hδ hδP => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨δ, hδP, rfl⟩ (hγ₀r ▸ ZFSet.rank_lt_of_mem hδ)⟩
  · constructor
    · rintro (⟨hP2, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ρ 2, hP2⟩).elim
      · exact heq
    · intro heq; right
      exact ⟨fun γ _ hγP => h ⟨γ, hγP⟩, heq⟩

/-- For any injection `p : ω × ω ↪ ω`, each fixed row `i ∈ ω` takes arbitrarily large values. -/
private theorem exists_nat_above_of_omega_prod_inj {p i : ZFSet.{u}}
    (hpInj : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega p)
    (hi : i ∈ ZFSet.omega) (k₀ : ℕ) :
    ∃ j m : ℕ, k₀ < m ∧ ZFSet.pair (ZFSet.pair i (zfNat.{u} j)) (zfNat.{u} m) ∈ p := by
  let f : ℕ → ℕ := fun j =>
    (mem_omega_iff.mp (apply_mem_codomain hpInj.1
      (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩))).choose
  have hf : ∀ j : ℕ, ZFSet.pair (ZFSet.pair i (zfNat.{u} j)) (zfNat.{u} (f j)) ∈ p := fun j => by
    have hspec := (mem_omega_iff.mp (apply_mem_codomain hpInj.1
      (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩))).choose_spec
    exact hspec ▸ pair_apply_mem (isFunction_of_isFunc hpInj.1)
      ((dom_eq_of_isFunc hpInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩)
  have hfinj : Function.Injective f := fun j₁ j₂ heq => by
    have h1 := hf j₁; have h2 := hf j₂; rw [heq] at h1
    have hpair := hpInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j₁⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j₂⟩) _ (zfNat_mem_omega (f j₂)) h1 h2
    exact zfNat_injective (ZFSet.pair_inj.mp hpair).2
  by_contra hall
  push Not at hall
  have hle : ∀ j : Fin (k₀ + 2), f j.val < k₀ + 1 := fun j =>
    Nat.lt_succ_of_le (Nat.not_lt.mp fun hlt => hall j.val (f j.val) hlt (hf j.val))
  let g : Fin (k₀ + 2) → Fin (k₀ + 1) := fun j => ⟨f j.val, hle j⟩
  have hcard : (Finset.univ.image g).card ≤ (Finset.univ : Finset (Fin (k₀ + 1))).card :=
    Finset.card_le_card (Finset.subset_univ _)
  have hginj : Function.Injective g := fun j₁ j₂ h => Fin.ext (hfinj (congrArg Fin.val h))
  rw [Finset.card_image_of_injective _ hginj, Finset.card_univ, Finset.card_univ,
    Fintype.card_fin, Fintype.card_fin] at hcard
  omega

/-- For any limit ordinal `α ∈ ω₁^M` and countable family `ℱ ∈ M` of subsets of `α`, there is a
ladder `L ∈ M` into `α` hitting every cofinal `X ∈ ℱ` cofinally. -/
private theorem exists_hitting_ladder {α F : ZFSet.{u}}
    (hα1 : α ∈ aleph1In M) (hαLim : IsLimitOrdinal α)
    (hFM : F ∈ M) (hFCnt : IsCountableIn M F) (hFSub : ∀ X ∈ F, X ⊆ α) :
    ∃ L ∈ M, IsLadder α L ∧
      ∀ X ∈ F, (∀ β ∈ α, ∃ γ ∈ X, β ∈ γ) →
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply L n ∧ apply L n ∈ X := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  have hαOrd : ZFSet.IsOrdinal α := hαLim.1
  have hPowA : TransitiveModel.powersetIn M α ∈ M := TransitiveModel.powersetIn_mem hαM
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | heq | h
    · exact h
    · exact (hαLim.2.1 heq.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  -- Surjection `eA : ω ↠ α` in `M`:
  obtain ⟨eA, heAM, heAFunc, heASurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hαM hW h0α (isCountableIn_of_mem_aleph1In hα1)
  -- Cofinal subfamily `Fcof = { X ∈ F | X is cofinal in α } ∪ {α}`:
  let Fcof0 := ZFSet.sep (fun X => ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ) F
  have hFcof0M : Fcof0 ∈ M := by
    have hP : Definable1 M (fun X => ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ) :=
      (Delta0Pred.ball_const hTrans hαM
        (Delta0Pred.bex hTrans 1 (Delta0Pred.mem hNe 1 0))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hFM
  let Fcof := insert α Fcof0
  have hFcofM : Fcof ∈ M := TransitiveModel.insert_mem hαM hFcof0M
  have hFcofSub : Fcof ⊆ TransitiveModel.powersetIn M α := by
    intro X hX
    rcases ZFSet.mem_insert_iff.mp hX with rfl | hX0
    · exact (TransitiveModel.mem_powersetIn hαM).mpr ⟨hαM, fun _ h => h⟩
    · have hXF := (ZFSet.mem_sep.mp hX0).1
      exact (TransitiveModel.mem_powersetIn hαM).mpr ⟨hTrans hFM hXF, hFSub X hXF⟩
  have hFcofCnt : IsCountableIn M Fcof := by
    have h0cnt : IsCountableIn M Fcof0 :=
      hasInjectionIn_trans hFcof0M hFM hW (hasInjectionIn_of_subset hFcof0M ZFSet.sep_subset) hFCnt
    exact isCountableIn_insert hαM hFcof0M h0cnt
  obtain ⟨eF, heFM, heFFunc, heFSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hFcofM hW (ZFSet.mem_insert α Fcof0) hFcofCnt
  obtain ⟨p, hpM, hpInj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  let step := ladderBuildStep M α eA eF p
  let L := wfRecGraph step ZFSet.omega
  have hGM : ∀ n ∈ M, ∀ r ∈ M, step n r ∈ M := fun _ _ _ _ => ladderBuildStep_mem hαM hαOrd
  have hLM : L ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_ladderBuildStep hαM hαOrd heAM heFM hpM) hW
    have heq : L = restrict f ZFSet.omega := by
      ext z; dsimp only [L]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec step n, rfl⟩
      · rintro ⟨hzf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hLFn : IsFunction L := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hz; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hLApp : ∀ n ∈ ZFSet.omega, apply L n = wfRec step n := fun n hn =>
    apply_eq_of_mem hLFn (mem_wfRecGraph.mpr ⟨n, hn, rfl⟩)
  -- Helper: every `X ∈ Fcof` is cofinal in `α`.
  have hFcofCof : ∀ X ∈ Fcof, ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ := by
    intro X hX β hβ
    rcases ZFSet.mem_insert_iff.mp hX with rfl | hX0
    · exact ⟨insert β β, hαLim.2.2 β hβ, ZFSet.mem_insert _ _⟩
    · exact (ZFSet.mem_sep.mp hX0).2 β hβ
  -- Prove by induction on `n : ℕ` that the candidate set at `zfNat n` is nonempty!
  have hProps : ∀ n : ℕ,
      wfRec step (zfNat.{u} n) ∈ α ∧
      (∀ k < n, wfRec step (zfNat.{u} k) ∈ wfRec step (zfNat.{u} n)) ∧
      apply eA (zfNat.{u} n) ∈ wfRec step (zfNat.{u} n) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair i j) (zfNat.{u} n) ∈ p →
        wfRec step (zfNat.{u} n) ∈ apply eF i) := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      -- Build an upper bound `B ∈ α` above `apply eA (zfNat n)` and all earlier steps.
      have hBound : ∃ B ∈ α, apply eA (zfNat.{u} n) ∈ B ∧
          ∀ k < n, wfRec step (zfNat.{u} k) ∈ B := by
        have hEA : apply eA (zfNat.{u} n) ∈ α := apply_mem_codomain heAFunc (zfNat_mem_omega n)
        cases n with
        | zero => exact ⟨insert (apply eA (zfNat.{u} 0)) (apply eA (zfNat.{u} 0)),
            hαLim.2.2 _ hEA, ZFSet.mem_insert _ _, fun k hk => by omega⟩
        | succ m =>
          have hm := (ih m (Nat.lt_succ_self m)).1
          have hmax : ∃ M₀ ∈ α, apply eA (zfNat.{u} (m + 1)) ⊆ M₀ ∧
              wfRec step (zfNat.{u} m) ⊆ M₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hEA) (hαOrd.mem hm) with
              hlt | heq | hgt
            · exact ⟨wfRec step (zfNat.{u} m), hm, (hαOrd.mem hm).isTransitive _ hlt, fun _ h => h⟩
            · exact ⟨wfRec step (zfNat.{u} m), hm, heq ▸ fun _ h => h, fun _ h => h⟩
            · exact ⟨apply eA (zfNat.{u} (m + 1)), hEA, fun _ h => h,
                (hαOrd.mem hEA).isTransitive _ hgt⟩
          obtain ⟨M₀, hM₀, h1, h2⟩ := hmax
          refine ⟨insert M₀ M₀, hαLim.2.2 M₀ hM₀, ?_, fun k hk => ?_⟩
          · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hEA) (hαOrd.mem hM₀) with
              hlt | heq | hgt
            · exact ZFSet.mem_insert_of_mem _ hlt
            · exact heq ▸ ZFSet.mem_insert _ _
            · exact (ZFSet.mem_irrefl _ (h1 hgt)).elim
          · rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
            · have hkm := (ih m (Nat.lt_succ_self m)).2.1 k hlt
              exact ZFSet.mem_insert_of_mem _ (h2 hkm)
            · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hm) (hαOrd.mem hM₀) with
                hlt | heq | hgt
              · exact ZFSet.mem_insert_of_mem _ hlt
              · exact heq ▸ ZFSet.mem_insert _ _
              · exact (ZFSet.mem_irrefl _ (h2 hgt)).elim
      obtain ⟨B, hB, hEAB, hPrevB⟩ := hBound
      -- Pick target set `T₀ ∈ Fcof` (`eF i` if `zfNat n = p(i, j)`, else `α`):
      have hexγ : ∃ γ, γ ∈ α ∧
          (∀ k ∈ zfNat.{u} n, ∀ x ∈ α, ZFSet.pair k x ∈ wfRecGraph step (zfNat.{u} n) → x ∈ γ) ∧
          (∀ y ∈ α, ZFSet.pair (zfNat.{u} n) y ∈ eA → y ∈ γ) ∧
          (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) (zfNat.{u} n) ∈ p →
            ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X) := by
        by_cases hhit : ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
            ZFSet.pair (ZFSet.pair i j) (zfNat.{u} n) ∈ p
        · obtain ⟨i₀, hi₀, j₀, hj₀, hp₀⟩ := hhit
          have hXi₀ : apply eF i₀ ∈ Fcof := apply_mem_codomain heFFunc hi₀
          obtain ⟨γ, hγX, hBγ⟩ := hFcofCof _ hXi₀ B hB
          have hγα : γ ∈ α := ((TransitiveModel.mem_powersetIn hαM).mp (hFcofSub hXi₀)).2 hγX
          refine ⟨γ, hγα, fun k hk x _ hpair => ?_, fun y _ hny => ?_,
            fun i hi j hj hpij X _ hiX => ?_⟩
          · obtain ⟨k', hk', hp'⟩ := mem_wfRecGraph.mp hpair
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega n))
            exact (hαOrd.mem hγα).isTransitive.mem_trans (hPrevB m (zfNat_mem_iff.mp hk')) hBγ
          · have hyeq : y = apply eA (zfNat.{u} n) :=
              (apply_eq_of_mem (isFunction_of_isFunc heAFunc) hny).symm
            exact hyeq ▸ (hαOrd.mem hγα).isTransitive.mem_trans hEAB hBγ
          · have hij := hpInj.2 (ZFSet.pair i j) (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)
              (ZFSet.pair i₀ j₀) (ZFSet.pair_mem_prod.mpr ⟨hi₀, hj₀⟩)
              (zfNat.{u} n) (zfNat_mem_omega n) hpij hp₀
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hij
            have hXeq : X = apply eF i := (apply_eq_of_mem (isFunction_of_isFunc heFFunc) hiX).symm
            exact hXeq ▸ hγX
        · push Not at hhit
          refine ⟨B, hB, fun k hk x _ hpair => ?_, fun y _ hny => ?_,
            fun i hi j hj hpij => (hhit i hi j hj hpij).elim⟩
          · obtain ⟨k', hk', hp'⟩ := mem_wfRecGraph.mp hpair
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega n))
            exact hPrevB m (zfNat_mem_iff.mp hk')
          · have hyeq : y = apply eA (zfNat.{u} n) :=
              (apply_eq_of_mem (isFunction_of_isFunc heAFunc) hny).symm
            exact hyeq ▸ hEAB
      -- Now evaluate `wfRec step (zfNat n)`:
      have hγ₀ := ladderBuildStep_spec (M := M) hαOrd hexγ
      rw [wfRec_eq]
      change ladderBuildStep M α eA eF p (zfNat.{u} n) (wfRecGraph step (zfNat.{u} n)) ∈ α ∧ _
      refine ⟨hγ₀.1, fun k hk => hγ₀.2.1 (zfNat.{u} k) (zfNat_mem_iff.mpr hk)
          (wfRec step (zfNat.{u} k)) (ih k hk).1
          (mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_iff.mpr hk, rfl⟩),
        hγ₀.2.2.1 (apply eA (zfNat.{u} n)) (apply_mem_codomain heAFunc (zfNat_mem_omega n))
          (pair_apply_mem (isFunction_of_isFunc heAFunc)
            ((dom_eq_of_isFunc heAFunc).symm ▸ zfNat_mem_omega n)),
        fun i hi j hj hpij => hγ₀.2.2.2 i hi j hj hpij (apply eF i)
          (hFcofSub (apply_mem_codomain heFFunc hi))
          (pair_apply_mem (isFunction_of_isFunc heFFunc)
            ((dom_eq_of_isFunc heFFunc).symm ▸ hi))⟩
  -- Assemble `IsLadder α L` and the hitting property!
  refine ⟨L, hLM, ⟨hαLim, ⟨fun z hz => ?_, fun n hn => ?_⟩, fun n hn => ?_, fun β hβ => ?_⟩,
    fun X hXF hXcof β hβ => ?_⟩
  · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, (hProps k).1⟩
  · refine ⟨wfRec step n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩,
      fun y hy => hLFn.2 n y (wfRec step n) hy (mem_wfRecGraph.mpr ⟨n, hn, rfl⟩)⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    rw [hLApp _ (zfNat_mem_omega k), hLApp _ (ZFSet.omega_succ (zfNat_mem_omega k))]
    exact (hProps (k + 1)).2.1 k (Nat.lt_succ_self k)
  · obtain ⟨n, hn, hnβ⟩ := heASurj β hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    have hβeq : apply eA (zfNat.{u} k) = β := apply_eq_of_mem (isFunction_of_isFunc heAFunc) hnβ
    exact ⟨zfNat.{u} k, zfNat_mem_omega k,
      hLApp _ (zfNat_mem_omega k) ▸ hβeq ▸ (hProps k).2.2.1⟩
  · -- `X ∈ Fcof`, so `X = apply eF i` for some `i ∈ ω`.
    have hXFcof : X ∈ Fcof := ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hXF, hXcof⟩)
    obtain ⟨i, hi, hiX⟩ := heFSurj X hXFcof
    have hXeq : apply eF i = X := apply_eq_of_mem (isFunction_of_isFunc heFFunc) hiX
    -- Pick `N ∈ ω` with `β ∈ L(N)`:
    obtain ⟨n₀, hn₀, hn₀β⟩ := heASurj β hβ
    obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hn₀
    have hβL : β ∈ wfRec step (zfNat.{u} k₀) :=
      (apply_eq_of_mem (isFunction_of_isFunc heAFunc) hn₀β) ▸ (hProps k₀).2.2.1
    obtain ⟨j, m, hk₀m, hpm⟩ := exists_nat_above_of_omega_prod_inj hpInj hi k₀
    refine ⟨zfNat.{u} m, zfNat_mem_omega m, ?_, ?_⟩
    · rw [hLApp _ (zfNat_mem_omega m)]
      exact (hαOrd.mem (hProps m).1).isTransitive.mem_trans hβL ((hProps m).2.1 k₀ hk₀m)
    · rw [hLApp _ (zfNat_mem_omega m), ← hXeq]
      exact (hProps m).2.2.2 i hi (zfNat.{u} j) (zfNat_mem_omega j) hpm

/-- `IsLadder (ρ 0) (ρ 1)` is `Δ₀`-definable in `M`. -/
private theorem delta0Pred_isLadder :
    Delta0Pred M (fun ρ => IsLadder (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hLim : Delta0Pred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hTrans hNe 0).and
      ((Delta0Pred.isEmpty hTrans hNe 0).not.and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))).of_iff fun ρ _ =>
      and_congr_right fun _ => and_congr_right fun _ =>
        forall_congr' fun β => imp_congr_right fun _ =>
          ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  have hFunc : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ n ∈ ZFSet.omega, ∃ x ∈ ρ 0, z = ZFSet.pair n x) ∧
      (∀ n ∈ ZFSet.omega, ∃ x ∈ ρ 0, ZFSet.pair n x ∈ ρ 1 ∧
        ∀ y ∈ ρ 0, ZFSet.pair n y ∈ ρ 1 → y = x)) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex hTrans 2
        (Delta0Pred.isPair hTrans hNe 1 0 2)))).and
    (Delta0Pred.ball_const hTrans hW
      (Delta0Pred.bex hTrans 1
        ((Delta0Pred.pair_mem hTrans hNe 1 0 3).and
          (Delta0Pred.ball hTrans 2
            ((Delta0Pred.pair_mem hTrans hNe 2 0 4).imp (Delta0Pred.eq hNe 0 1))))))
  have hInc : Delta0Pred M (fun ρ =>
      ∀ n ∈ ZFSet.omega, ∀ s ∈ ZFSet.omega, s = insert n n →
        ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, ZFSet.pair n x ∈ ρ 1 → ZFSet.pair s y ∈ ρ 1 → x ∈ y) :=
    Delta0Pred.ball_const hTrans hW (Delta0Pred.ball_const hTrans hW
      ((Delta0Pred.isSucc hTrans hNe 1 0).imp
        (Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 3
          ((Delta0Pred.pair_mem hTrans hNe 3 1 5).imp
            ((Delta0Pred.pair_mem hTrans hNe 2 0 5).imp (Delta0Pred.mem hNe 1 0)))))))
  have hCof : Delta0Pred M (fun ρ =>
      ∀ β ∈ ρ 0, ∃ n ∈ ZFSet.omega, ∃ x ∈ ρ 0, ZFSet.pair n x ∈ ρ 1 ∧ β ∈ x) :=
    Delta0Pred.ball hTrans 0 (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex hTrans 2
      ((Delta0Pred.pair_mem hTrans hNe 1 0 4).and (Delta0Pred.mem hNe 2 0))))
  refine (hLim.and (hFunc.and (hInc.and hCof))).of_iff fun ρ _ => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨⟨hsub, huniq⟩, hinc, hcof⟩
    have hIsF : ZFSet.IsFunc ZFSet.omega (ρ 0) (ρ 1) := by
      refine ⟨fun z hz => ?_, fun n hn => ?_⟩
      · obtain ⟨n, hn, x, hx, rfl⟩ := hsub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
      · obtain ⟨x, hx, hnx, hu⟩ := huniq n hn
        refine ⟨x, hnx, fun y hny => ?_⟩
        obtain ⟨n', _, y', hy', hp⟩ := hsub _ hny
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hu y hy' hny
    refine ⟨hIsF, fun n hn => ?_, fun β hβ => ?_⟩
    · have hfn := isFunction_of_isFunc hIsF; have hdom := dom_eq_of_isFunc hIsF
      exact hinc n hn (insert n n) (ZFSet.omega_succ hn) rfl
        (apply (ρ 1) n) (apply_mem_codomain hIsF hn)
        (apply (ρ 1) (insert n n)) (apply_mem_codomain hIsF (ZFSet.omega_succ hn))
        (pair_apply_mem hfn (hdom.symm ▸ hn))
        (pair_apply_mem hfn (hdom.symm ▸ ZFSet.omega_succ hn))
    · obtain ⟨n, hn, x, _, hnx, hβx⟩ := hcof β hβ
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hIsF) hnx).symm ▸ hβx⟩
  · rintro ⟨hIsF, hinc, hcof⟩
    have hfn := isFunction_of_isFunc hIsF
    refine ⟨⟨fun z hz => ?_, fun n hn => ?_⟩, fun n hn s _ hseq x _ y _ hnx hsy => ?_,
      fun β hβ => ?_⟩
    · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hIsF.1 hz)
      exact ⟨n, hn, x, hx, rfl⟩
    · obtain ⟨x, hnx, hu⟩ := hIsF.2 n hn
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hIsF.1 hnx)).2, hnx, fun y _ hny => hu y hny⟩
    · rw [hseq] at hsy
      have hx : apply (ρ 1) n = x := apply_eq_of_mem hfn hnx
      have hy : apply (ρ 1) (insert n n) = y := apply_eq_of_mem hfn hsy
      exact hx ▸ hy ▸ hinc n hn
    · obtain ⟨n, hn, hβn⟩ := hcof β hβ
      exact ⟨n, hn, apply (ρ 1) n, apply_mem_codomain hIsF hn,
        pair_apply_mem hfn ((dom_eq_of_isFunc hIsF).symm ▸ hn), hβn⟩

/-- `♢*` implies `♣*` inside `M`: at each limit `α ∈ ω₁^M`, pick the `e`-least ladder hitting
every cofinal set in `A(α)` cofinally, where `e : γ ↠ 𝒫^M(ω × ω₁^M)` comes from `choice`. -/
theorem diamondStarIn_implies_clubGuessingStarIn (hDS : DiamondStarIn M) :
    ClubGuessingStarIn M := by
  obtain ⟨A, hAM, hAFunc, hACnt, hAClub⟩ := hDS
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowPow1 : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPow1
  let U := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega (aleph1In M))
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW aleph1In_mem)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hUM
  have heFn := isFunction_of_isFunc heFunc
  have heDom := dom_eq_of_isFunc heFunc
  let GoodL : ZFSet.{u} → ZFSet.{u} → Prop := fun α f =>
    IsLadder α f ∧
    ∀ a ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)),
      ZFSet.pair α a ∈ A →
      ∀ X ∈ a, (∀ β ∈ α, ∃ δ ∈ X, β ∈ δ) →
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, ∃ δ ∈ α, ZFSet.pair n δ ∈ f ∧ β ∈ δ ∧ δ ∈ X
  have hGoodLDef : Delta0Pred M (fun ρ => GoodL (ρ 0) (ρ 1)) :=
    delta0Pred_isLadder.and
      (Delta0Pred.ball_const hTrans hPowPow1
        ((Delta0Pred.pair_mem_const hTrans hNe hAM 1 0).imp
          (Delta0Pred.ball hTrans 0
            ((Delta0Pred.ball hTrans 2 (Delta0Pred.bex hTrans 1 (Delta0Pred.mem hNe 1 0))).imp
              (Delta0Pred.ball hTrans 2 (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex hTrans 4
                ((Delta0Pred.pair_mem hTrans hNe 1 0 6).and
                  ((Delta0Pred.mem hNe 2 0).and (Delta0Pred.mem hNe 0 3))))))))))
  -- For each `α ∈ ω₁^M`, pick the `e`-least `f ∈ U` satisfying `GoodL α f`, or `∅`:
  let chooseL : ZFSet.{u} → ZFSet.{u} := fun α =>
    open Classical in
    if h : ∃ ξ ∈ γ, GoodL α (apply e ξ) then
      let R : Set Ordinal.{u} := { δ | ∃ ξ ∈ γ, GoodL α (apply e ξ) ∧ δ = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hG⟩ := h; ⟨ξ.rank, ξ, hξ, hG, rfl⟩
      apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    else ∅
  have hChooseMem : ∀ α ∈ aleph1In M, chooseL α ∈ M := fun α _ => by
    dsimp only [chooseL]
    split_ifs with h
    · let R : Set Ordinal.{u} := { δ | ∃ ξ ∈ γ, GoodL α (apply e ξ) ∧ δ = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hG⟩ := h; ⟨ξ.rank, ξ, hξ, hG, rfl⟩
      obtain ⟨ξ₀, hξ₀, _, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
      rw [hminEq]
      exact hTrans hUM (apply_mem_codomain heFunc hξ₀)
    · exact TransitiveModel.empty_mem M
  have hChooseDef : Definable2 M (fun α f => f = chooseL α) := by
    have hGoodAt : Delta0Pred M (fun ρ =>
        ∃ u ∈ U, ZFSet.pair (ρ 0) u ∈ e ∧ GoodL (ρ 1) u) :=
      Delta0Pred.bex_const hTrans hUM
        ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
          (hGoodLDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)))
    -- `ρ 0 = α, ρ 1 = f`:
    have hC1 : Delta0Pred M (fun ρ =>
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 1) ∈ e ∧ GoodL (ρ 0) (ρ 1) ∧
          ∀ η ∈ ξ, ¬ (∃ u ∈ U, ZFSet.pair η u ∈ e ∧ GoodL (ρ 0) u)) :=
      Delta0Pred.bex_const hTrans hγM
        ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).and
          ((hGoodLDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (Delta0Pred.ball hTrans 0
              (hGoodAt.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not)))
    have hC2 : Delta0Pred M (fun ρ =>
        (∀ ξ ∈ γ, ¬ (∃ u ∈ U, ZFSet.pair ξ u ∈ e ∧ GoodL (ρ 0) u)) ∧ ρ 1 = ∅) :=
      (Delta0Pred.ball_const hTrans hγM
        (hGoodAt.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not).and
        (Delta0Pred.isEmpty hTrans hNe 1)
    refine (hC1.or hC2).toDefinable.of_iff fun ρ _ => ?_
    have hAtIff : ∀ ξ ∈ γ, (∃ u ∈ U, ZFSet.pair ξ u ∈ e ∧ GoodL (ρ 0) u) ↔
        GoodL (ρ 0) (apply e ξ) := fun ξ hξ =>
      ⟨fun ⟨u, _, hξu, hG⟩ => (apply_eq_of_mem heFn hξu) ▸ hG,
       fun hG => ⟨apply e ξ, apply_mem_codomain heFunc hξ,
         pair_apply_mem heFn (heDom.symm ▸ hξ), hG⟩⟩
    dsimp only [chooseL]
    split_ifs with h
    · let R : Set Ordinal.{u} := { δ | ∃ ξ ∈ γ, GoodL (ρ 0) (apply e ξ) ∧ δ = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hG⟩ := h; ⟨ξ.rank, ξ, hξ, hG, rfl⟩
      obtain ⟨ξ₀, hξ₀, hG₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change _ ↔ ρ 1 = apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
      rw [hminEq]
      constructor
      · rintro (⟨ξ, hξ, hξf, hGf, hmin⟩ | ⟨hno, _⟩)
        · have hfeq : ρ 1 = apply e ξ := (apply_eq_of_mem heFn hξf).symm
          have hξeq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ) (hγOrd.mem hξ₀) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
                ⟨ξ, hξ, hfeq ▸ hGf, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hmin ξ₀ hgt ((hAtIff ξ₀ hξ₀).mpr hG₀)).elim
          rwa [hξeq] at hfeq
        · exact (hno ξ₀ hξ₀ ((hAtIff ξ₀ hξ₀).mpr hG₀)).elim
      · intro heq; rw [heq]; left
        refine ⟨ξ₀, hξ₀, pair_apply_mem heFn (heDom.symm ▸ hξ₀), hG₀, fun η hη hηG => ?_⟩
        have hηγ := hγOrd.isTransitive.mem_trans hη hξ₀
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨η, hηγ, (hAtIff η hηγ).mp hηG, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    · constructor
      · rintro (⟨ξ, hξ, hξf, hGf, _⟩ | ⟨_, heq⟩)
        · exact (h ⟨ξ, hξ, (apply_eq_of_mem heFn hξf) ▸ hGf⟩).elim
        · exact heq
      · intro heq; right
        exact ⟨fun ξ hξ hξG => h ⟨ξ, hξ, (hAtIff ξ hξ).mp hξG⟩, heq⟩
  obtain ⟨L, hLM, _, _, hLapp⟩ := mkFuncIn_mem aleph1In_mem hChooseMem hChooseDef
  have hGoodAtLim : ∀ α ∈ aleph1In M, IsLimitOrdinal α → GoodL α (apply L α) := by
    intro α hα1 hαLim
    rw [hLapp α hα1]
    have hAαM : apply A α ∈ M := hTrans hPowPow1 (apply_mem_codomain hAFunc hα1)
    obtain ⟨f, hfM, hflad, hfhit⟩ :=
      exists_hitting_ladder hα1 hαLim hAαM (hACnt α hα1).1 (hACnt α hα1).2
    have hfU : f ∈ U := by
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW aleph1In_mem)).mpr
        ⟨hfM, fun z hz => ?_⟩
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hflad.2.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive.mem_trans hx hα1⟩
    obtain ⟨ξ, hξγ, hξf⟩ := heSurj f hfU
    have hGoodf : GoodL α f := by
      refine ⟨hflad, fun a _ hαa X hXa hXcof β hβ => ?_⟩
      have haeq : a = apply A α := (apply_eq_of_mem (isFunction_of_isFunc hAFunc) hαa).symm
      obtain ⟨n, hn, hβn, hnX⟩ := hfhit X (haeq ▸ hXa) hXcof β hβ
      exact ⟨n, hn, apply f n, apply_mem_codomain hflad.2.1 hn,
        pair_apply_mem (isFunction_of_isFunc hflad.2.1) ((dom_eq_of_isFunc hflad.2.1).symm ▸ hn),
        hβn, hnX⟩
    have hex : ∃ ξ' ∈ γ, GoodL α (apply e ξ') :=
      ⟨ξ, hξγ, (apply_eq_of_mem heFn hξf).symm ▸ hGoodf⟩
    dsimp only [chooseL]
    split_ifs
    let R : Set Ordinal.{u} := { δ | ∃ ξ' ∈ γ, GoodL α (apply e ξ') ∧ δ = ξ'.rank }
    have hRne : R.Nonempty := let ⟨ξ', hξ', hG⟩ := hex; ⟨ξ'.rank, ξ', hξ', hG, rfl⟩
    obtain ⟨ξ₀, hξ₀, hG₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
      rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
    change GoodL α (apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet)
    rwa [hminEq]
  refine ⟨L, hLM, fun α hα1 hαLim => (hGoodAtLim α hα1 hαLim).1, fun X hXP hXUnc => ?_⟩
  obtain ⟨hXM, hXsub⟩ := (TransitiveModel.mem_powersetIn aleph1In_mem).mp hXP
  obtain ⟨C₁, hC₁M, hC₁Club, hC₁hit⟩ := hAClub X hXP
  obtain ⟨hC₂M, hC₂Club⟩ := isClubIn_limitPoints hXM hXsub hXUnc
  let C₂ := ZFSet.sep (fun α => IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ ∧ γ ∈ α) (aleph1In M)
  refine ⟨C₁ ∩ C₂, TransitiveModel.inter_mem hC₁M hC₂M,
    isClubIn_inter hC₁M hC₂M hC₁Club hC₂Club, fun α hαC => ?_⟩
  obtain ⟨hαC₁, hαC₂⟩ := ZFSet.mem_inter.mp hαC
  obtain ⟨hα1, hαLim, hXcof⟩ := ZFSet.mem_sep.mp hαC₂
  have hG := hGoodAtLim α hα1 hαLim
  refine ⟨hαLim, fun β hβ => ?_⟩
  have hXαA : X ∩ α ∈ apply A α := hC₁hit α hαC₁
  have hXαCof : ∀ η ∈ α, ∃ δ ∈ X ∩ α, η ∈ δ := fun η hη => by
    obtain ⟨δ, hδX, hηδ, hδα⟩ := hXcof η hη
    exact ⟨δ, ZFSet.mem_inter.mpr ⟨hδX, hδα⟩, hηδ⟩
  obtain ⟨n, hn, δ, _, hnδ, hβδ, hδXα⟩ := hG.2 (apply A α) (apply_mem_codomain hAFunc hα1)
    (pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα1))
    (X ∩ α) hXαA hXαCof β hβ
  have hδeq : apply (apply L α) n = δ := apply_eq_of_mem (isFunction_of_isFunc hG.1.2.1) hnδ
  exact ⟨n, hn, hδeq ▸ hβδ, hδeq ▸ (ZFSet.mem_inter.mp hδXα).1⟩

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Internal.Poset
section _Consolidated_002

/-!
# Forcing Posets inside Transitive Models

This file defines forcing posets `ForcingPoset M` inside a transitive model `M` of ZFC,
following the Kunen / Halbeisen orientation:

* `poset.Le p q` (`p ≤ q`) means `p` is **stronger than** (extends) `q`.
* `poset.one` is the **weakest (largest)** condition (`∀ p ∈ P, p ≤ one`).

It also defines compatibility, density, density below a condition, antichains, and maximal
antichains, together with their `Delta0Pred` definability lemmas.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A forcing poset `(P, ≤, 1)` inside a transitive model `M` of ZFC.
We follow Kunen/Halbeisen: `pair p q ∈ le` (`p ≤ q`) means `p` extends / is stronger than `q`,
and `one` is the weakest (top) condition. -/
structure ForcingPoset (M : Set ZFSet.{u}) [TransitiveModel M] : Type (u + 1) where
  /-- The set of forcing conditions. -/
  P : ZFSet.{u}
  /-- The preorder relation `≤` as a subset of `P × P`. -/
  le : ZFSet.{u}
  /-- The weakest (top) condition `1 ∈ P`. -/
  one : ZFSet.{u}
  /-- `P` belongs to `M`. -/
  P_mem : P ∈ M
  /-- `le` belongs to `M`. -/
  le_mem : le ∈ M
  /-- `one` belongs to `M`. -/
  one_mem : one ∈ M
  /-- `one ∈ P`. -/
  one_mem_P : one ∈ P
  /-- `le ⊆ P × P`. -/
  le_subset : le ⊆ ZFSet.prod P P
  /-- Reflexivity on `P`. -/
  le_refl : ∀ p ∈ P, ZFSet.pair p p ∈ le
  /-- Transitivity. -/
  le_trans : ∀ ⦃p q r⦄, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le
  /-- `one` is above every condition in `P`. -/
  le_one : ∀ p ∈ P, ZFSet.pair p one ∈ le

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)

/-- `poset.Le p q` means `p ≤ q` (`p` is stronger than `q`). -/
def Le (p q : ZFSet.{u}) : Prop := ZFSet.pair p q ∈ poset.le

theorem Le.mem_left {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) : p ∈ poset.P :=
  (ZFSet.pair_mem_prod.mp (poset.le_subset h)).1

theorem Le.mem_right {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) : q ∈ poset.P :=
  (ZFSet.pair_mem_prod.mp (poset.le_subset h)).2

theorem Le.refl {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) : poset.Le p p :=
  poset.le_refl p hp

theorem Le.trans {poset : ForcingPoset M} {p q r : ZFSet.{u}}
    (h₁ : poset.Le p q) (h₂ : poset.Le q r) : poset.Le p r :=
  poset.le_trans h₁ h₂

theorem le_one' {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    poset.Le p poset.one :=
  poset.le_one p hp

/-- Two conditions are compatible if they have a common extension in `P`. -/
def Compat (p q : ZFSet.{u}) : Prop :=
  ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q

/-- Two conditions are incompatible (`p ⊥ q`) if they have no common extension. -/
def Incompat (p q : ZFSet.{u}) : Prop :=
  ¬ poset.Compat p q

theorem Compat.symm {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Compat p q) :
    poset.Compat q p :=
  let ⟨r, hr, h₁, h₂⟩ := h; ⟨r, hr, h₂, h₁⟩

theorem Compat.refl {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    poset.Compat p p :=
  ⟨p, hp, poset.le_refl p hp, poset.le_refl p hp⟩

theorem Compat.of_le {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) :
    poset.Compat p q :=
  ⟨p, h.mem_left, poset.le_refl p h.mem_left, h⟩

/-- A set `D` is dense in `poset` if every condition has an extension in `D`. -/
def IsDense (D : ZFSet.{u}) : Prop :=
  ∀ p ∈ poset.P, ∃ q ∈ D, poset.Le q p

/-- A set `D` is dense below `p` if every extension of `p` has a further extension in `D`. -/
def IsDenseBelow (p D : ZFSet.{u}) : Prop :=
  ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ D, poset.Le r q

theorem IsDense.denseBelow {poset : ForcingPoset M} {D : ZFSet.{u}} (hD : poset.IsDense D)
    (p : ZFSet.{u}) : poset.IsDenseBelow p D :=
  fun q hq _ => hD q hq

theorem IsDenseBelow.mono {poset : ForcingPoset M} {p q D : ZFSet.{u}}
    (hD : poset.IsDenseBelow p D) (hqp : poset.Le q p) : poset.IsDenseBelow q D :=
  fun r hr hrq => hD r hr (hrq.trans hqp)

/-- An antichain is a subset of `P` whose distinct elements are pairwise incompatible. -/
def IsAntichain (A : ZFSet.{u}) : Prop :=
  A ⊆ poset.P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q → poset.Incompat p q

/-- A maximal antichain is an antichain compatible with every condition in `P`. -/
def IsMaxAntichain (A : ZFSet.{u}) : Prop :=
  poset.IsAntichain A ∧ ∀ p ∈ poset.P, ∃ q ∈ A, poset.Compat p q

/-! ### `Δ₀` Definability of Poset Relations -/

theorem delta0_le (i j : ℕ) : Delta0Pred M (fun ρ => poset.Le (ρ i) (ρ j)) :=
  Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty poset.le_mem i j

theorem delta0_compat (i j : ℕ) : Delta0Pred M (fun ρ => poset.Compat (ρ i) (ρ j)) :=
  Delta0Pred.bex_const TransitiveModel.trans poset.P_mem
    ((poset.delta0_le 0 (i + 1)).and (poset.delta0_le 0 (j + 1)))

theorem delta0_incompat (i j : ℕ) : Delta0Pred M (fun ρ => poset.Incompat (ρ i) (ρ j)) :=
  (poset.delta0_compat i j).not

theorem delta0_isAntichain (i : ℕ) : Delta0Pred M (fun ρ => poset.IsAntichain (ρ i)) := by
  have h1 : Delta0Pred M (fun ρ => ∀ p ∈ ρ i, p ∈ poset.P) :=
    Delta0Pred.ball TransitiveModel.trans i (Delta0Pred.mem_const poset.P_mem 0)
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ i, ∀ q ∈ ρ i, p ≠ q → poset.Incompat p q) :=
    Delta0Pred.ball TransitiveModel.trans i
      (Delta0Pred.ball TransitiveModel.trans (i + 1)
        ((Delta0Pred.eq TransitiveModel.nonempty 1 0).not.imp (poset.delta0_incompat 1 0)))
  exact (h1.and h2).of_iff fun _ _ => Iff.rfl

end ForcingPoset

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Generic
section _Consolidated_003

/-!
# Generic Filters and the Rasiowa–Sikorski Lemma

This file defines filters (`IsFilter`), `M`-generic filters (`IsGeneric`), and the ZFC set
representation `genericSet poset G : ZFSet.{u}` of a filter `G ⊆ poset.P`, and proves:

* `IsGeneric.meets_denseBelow`: an `M`-generic filter containing `p` meets every `D ∈ M` dense
  below `p` at a condition stronger than `p`.
* `exists_generic` (**Rasiowa–Sikorski Lemma**): for any countable transitive model `M : CTM`,
  forcing poset `poset : ForcingPoset M.carrier`, and `p ∈ poset.P`, there exists an `M`-generic
  filter `G` containing `p`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A filter on a forcing poset `poset` (with `p ≤ q` meaning `p` is stronger than `q`). -/
structure IsFilter (poset : ForcingPoset M) (G : Set ZFSet.{u}) : Prop where
  /-- Every element of `G` is a condition in `P`. -/
  subset : G ⊆ (poset.P : Set ZFSet.{u})
  /-- The weakest condition `1` belongs to `G`. -/
  one_mem : poset.one ∈ G
  /-- Upward closure: weaker conditions than an element of `G` lie in `G`. -/
  upward : ∀ ⦃p q⦄, p ∈ G → q ∈ poset.P → poset.Le p q → q ∈ G
  /-- Downward directedness: any two elements of `G` have a common extension in `G`. -/
  directed : ∀ ⦃p q⦄, p ∈ G → q ∈ G → ∃ r ∈ G, poset.Le r p ∧ poset.Le r q

/-- An `M`-generic filter on `poset` is a filter meeting every dense set `D ∈ M`. -/
structure IsGeneric (poset : ForcingPoset M) (G : Set ZFSet.{u}) : Prop
    extends IsFilter poset G where
  /-- `G` intersects every dense set belonging to `M`. -/
  meets_dense : ∀ D ∈ M, poset.IsDense D → ∃ p ∈ G, p ∈ D

namespace IsFilter

variable {poset : ForcingPoset M} {G : Set ZFSet.{u}}

/-- Elements of a filter are pairwise compatible. -/
theorem compat (hG : IsFilter poset G) {p q : ZFSet.{u}} (hp : p ∈ G) (hq : q ∈ G) :
    poset.Compat p q :=
  let ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  ⟨r, hG.subset hr, hrp, hrq⟩

end IsFilter

namespace IsGeneric

variable {poset : ForcingPoset M} {G : Set ZFSet.{u}}

/-- If `G` is `M`-generic, `p ∈ G`, and `D ∈ M` is dense below `p`, then `G` contains an element
of `D` stronger than `p`. -/
theorem meets_denseBelow (hG : IsGeneric poset G) {p D : ZFSet.{u}} (hp : p ∈ G) (hDM : D ∈ M)
    (hD : poset.IsDenseBelow p D) : ∃ q ∈ G, q ∈ D ∧ poset.Le q p := by
  have hpM : p ∈ M := TransitiveModel.trans poset.P_mem (hG.subset hp)
  -- Consider `D' = { r ∈ P | (r ∈ D ∧ r ≤ p) ∨ r ⊥ p } ∈ M`.
  let Ppred : ZFSet.{u} → Prop := fun r => (r ∈ D ∧ poset.Le r p) ∨ poset.Incompat r p
  have hPdef : Definable1 M Ppred := by
    have h1 : Delta0Pred M (fun ρ => ρ 0 ∈ D ∧ poset.Le (ρ 0) p) :=
      (Delta0Pred.mem_const hDM 0).and ((poset.delta0_le 1 0).spec hpM)
    have h2 : Delta0Pred M (fun ρ => poset.Incompat (ρ 0) p) :=
      (poset.delta0_incompat 1 0).spec hpM
    exact (h1.or h2).toDefinable
  let D' := ZFSet.sep Ppred poset.P
  have hD'M : D' ∈ M := TransitiveModel.sep_mem_of_definable hPdef poset.P_mem
  have hD'_dense : poset.IsDense D' := by
    intro q hq
    by_cases hcomp : poset.Compat q p
    · obtain ⟨s, hs, hsq, hsp⟩ := hcomp
      obtain ⟨r, hrD, hrs⟩ := hD s hs hsp
      have hrP : r ∈ poset.P := hrs.mem_left
      refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨hrD, hrs.trans hsp⟩⟩, hrs.trans hsq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hcomp⟩, poset.le_refl q hq⟩
  obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'M hD'_dense
  obtain ⟨_, ⟨hrD, hrp⟩ | hincomp⟩ := ZFSet.mem_sep.mp hrD'
  · exact ⟨r, hrG, hrD, hrp⟩
  · exact (hincomp (hG.toIsFilter.compat hrG hp)).elim

/-- A definable-subset variant of `meets_denseBelow`: if `Q` is definable in `M`, `p ∈ G`,
and `{q ∈ P | Q q}` is dense below `p`, then some `q ∈ G` satisfies `Q q ∧ q ≤ p`. -/
theorem meets_definable_denseBelow (hG : IsGeneric poset G) {p : ZFSet.{u}} (hp : p ∈ G)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 M Q)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Q r) :
    ∃ q ∈ G, Q q ∧ poset.Le q p := by
  let D := ZFSet.sep Q poset.P
  have hDM : D ∈ M := TransitiveModel.sep_mem_of_definable hQ poset.P_mem
  have hD : poset.IsDenseBelow p D := by
    intro q hq hqp
    obtain ⟨r, hrP, hrq, hQr⟩ := hdense q hq hqp
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, hQr⟩, hrq⟩
  obtain ⟨q, hqG, hqD, hqp⟩ := hG.meets_denseBelow hp hDM hD
  exact ⟨q, hqG, (ZFSet.mem_sep.mp hqD).2, hqp⟩

end IsGeneric

/-- The ZFC set corresponding to a subset `G ⊆ poset.P`. -/
def genericSet (poset : ForcingPoset M) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (· ∈ G) poset.P

theorem mem_genericSet {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : G ⊆ poset.P)
    {p : ZFSet.{u}} : p ∈ genericSet poset G ↔ p ∈ G := by
  unfold genericSet
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun hp => ⟨hG hp, hp⟩⟩

/-- **Rasiowa–Sikorski Lemma:** for any countable transitive model `M : CTM`, forcing poset
`poset` in `M`, and condition `p ∈ poset.P`, there exists an `M`-generic filter `G` with `p ∈ G`. -/
theorem exists_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) :
    ∃ G : Set ZFSet.{u}, IsGeneric poset G ∧ p ∈ G := by
  have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  -- Build a descending chain meeting every dense set `enum n` in `M`.
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    open Classical in
    if h : poset.IsDense (enum n).val ∧ q ∈ poset.P then
      Classical.choose (h.1 q h.2)
    else q
  let seq : ℕ → ZFSet.{u} := Nat.rec p step
  have hseqP : ∀ n, seq n ∈ poset.P := by
    intro n
    induction n with
    | zero => exact hp
    | succ n ih =>
      change step n (seq n) ∈ poset.P
      dsimp only [step]
      split_ifs with h
      · exact (Classical.choose_spec (h.1 (seq n) h.2)).2.mem_left
      · exact ih
  have hseq_le : ∀ n, poset.Le (seq (n + 1)) (seq n) := by
    intro n
    change poset.Le (step n (seq n)) (seq n)
    dsimp only [step]
    split_ifs with h
    · exact (Classical.choose_spec (h.1 (seq n) h.2)).2
    · exact poset.le_refl (seq n) (hseqP n)
  have hseq_mono : ∀ {m n}, m ≤ n → poset.Le (seq n) (seq m) := by
    intro m n hmn
    induction hmn with
    | refl => exact poset.le_refl (seq m) (hseqP m)
    | @step k _ ih => exact (hseq_le k).trans ih
  let G : Set ZFSet.{u} := { q | q ∈ poset.P ∧ ∃ n, poset.Le (seq n) q }
  refine ⟨G, ⟨⟨fun q hq => hq.1, ⟨poset.one_mem_P, 0, poset.le_one p hp⟩,
    fun q r ⟨_, n, hnq⟩ hrP hqr => ⟨hrP, n, hnq.trans hqr⟩,
    fun q₁ q₂ ⟨_, n₁, h₁⟩ ⟨_, n₂, h₂⟩ => ?_⟩, ?_⟩,
    ⟨hp, 0, poset.le_refl p hp⟩⟩
  · let n := max n₁ n₂
    refine ⟨seq n, ⟨hseqP n, n, poset.le_refl _ (hseqP n)⟩,
      (hseq_mono (le_max_left n₁ n₂)).trans h₁,
      (hseq_mono (le_max_right n₁ n₂)).trans h₂⟩
  · intro D hDM hDense
    obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
    have hval : (enum n).val = D := congrArg Subtype.val hn
    have hspec : poset.IsDense (enum n).val ∧ seq n ∈ poset.P := ⟨hval.symm ▸ hDense, hseqP n⟩
    have hmem : seq (n + 1) ∈ D := by
      have h1 : seq (n + 1) = Classical.choose (hspec.1 (seq n) hspec.2) := by
        change step n (seq n) = _
        dsimp only [step]
        split_ifs
        rfl
      rw [h1]
      exact hval ▸ (Classical.choose_spec (hspec.1 (seq n) hspec.2)).1
    exact ⟨seq (n + 1), ⟨hseqP (n + 1), n + 1, poset.le_refl _ (hseqP (n + 1))⟩, hmem⟩

end TopologyByExample.Forcing

end

end _Consolidated_003
