/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Closed unbounded subsets of `ω₁`

Countable subsets of `ω₁` are bounded, the intersection of two clubs is a club, and the limit points
of an uncountable set form a club, all in a transitive model. The proofs build an increasing
sequence which alternates between two unbounded sets.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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
def leastMemAbove (S α : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ β ∈ S, α ∈ β then
    let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, α ∈ β ∧ γ = β.rank }
    have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := h; ⟨β.rank, β, hβS, hαβ, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  else ∅

/-- If `S` has an element above `α`, then `leastMemAbove S α` is the least one. -/
theorem leastMemAbove_spec {S α : ZFSet.{u}} (hSsub : S ⊆ aleph1In M)
    (hex : ∃ β ∈ S, α ∈ β) : leastMemAbove S α ∈ S ∧ α ∈ leastMemAbove S α := by
  unfold leastMemAbove
  split_ifs
  let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, α ∈ β ∧ γ = β.rank }
  have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := hex; ⟨β.rank, β, hβS, hαβ, rfl⟩
  obtain ⟨β, hβS, hαβ, hβr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have heq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = β := by
    rw [hβr, (isOrdinal_aleph1In.mem (hSsub hβS)).toZFSet_rank_eq]
  rw [heq]; exact ⟨hβS, hαβ⟩

/-- The least element of `S` above `α` is a countable ordinal of the model. -/
theorem leastMemAbove_mem {S α : ZFSet.{u}} (hSM : S ∈ M) (hSsub : S ⊆ aleph1In M) :
    leastMemAbove S α ∈ M := by
  unfold leastMemAbove
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ β ∈ S, α ∈ β ∧ γ = β.rank }
    have hRne : R.Nonempty := let ⟨β, hβS, hαβ⟩ := h; ⟨β.rank, β, hβS, hαβ, rfl⟩
    obtain ⟨β, hβS, _, hβr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have heq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = β := by
      rw [hβr, (isOrdinal_aleph1In.mem (hSsub hβS)).toZFSet_rank_eq]
    rw [heq]; exact TransitiveModel.trans hSM hβS
  · exact TransitiveModel.empty_mem M

/-- The function which takes `α` to the least element of `S` above `α` is definable. -/
theorem definable2_leastMemAbove {S : ZFSet.{u}} (hSM : S ∈ M) (hSsub : S ⊆ aleph1In M) :
    Definable2 M (fun α y => y = leastMemAbove S α) := by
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
  unfold leastMemAbove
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
def lastBound (M : Set ZFSet.{u}) [TransitiveModel M] (α₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then α₀
  else if h : ∃ k ∈ n, n = insert k k then
    ZFSet.sUnion (ZFSet.sep (fun b => ∃ a ∈ aleph1In M,
      ZFSet.pair (Classical.choose h) (ZFSet.pair a b) ∈ r) (aleph1In M))
  else ∅

/-- The last bound of a partial sequence belongs to the model. -/
theorem lastBound_mem {α₀ n r : ZFSet.{u}} (hα₀M : α₀ ∈ M) (hnM : n ∈ M) (hrM : r ∈ M) :
    lastBound M α₀ n r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  unfold lastBound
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

/-- The last bound of a partial sequence is definable from the sequence and its length. -/
theorem definable3_lastBound {α₀ : ZFSet.{u}} (hα₀M : α₀ ∈ M) :
    Definable3 M (fun n r base => base = lastBound M α₀ n r) := by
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
  unfold lastBound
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
  let b₁ := leastMemAbove S₁ (lastBound M α₀ n r)
  ZFSet.pair b₁ (leastMemAbove S₂ b₁)

private theorem definable3_altPairStep {S₁ S₂ α₀ : ZFSet.{u}}
    (hS₁M : S₁ ∈ M) (hS₁sub : S₁ ⊆ aleph1In M)
    (hS₂M : S₂ ∈ M) (hS₂sub : S₂ ⊆ aleph1In M) (hα₀M : α₀ ∈ M) :
    Definable3 M (fun n r y => y = altPairStep M S₁ S₂ α₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hB := definable3_lastBound hα₀M
  have hL1 := definable2_leastMemAbove hS₁M hS₁sub
  have hL2 := definable2_leastMemAbove hS₂M hS₂sub
  have hFull : Definable3 M (fun n r y =>
      ∃ base ∈ M, base = lastBound M α₀ n r ∧
        ∃ b₁ ∈ M, b₁ = leastMemAbove S₁ base ∧
          ∃ b₂ ∈ M, b₂ = leastMemAbove S₂ b₁ ∧ y = ZFSet.pair b₁ b₂) :=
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
    fun hy => ⟨_, lastBound_mem hα₀M (hρ 0) (hρ 1), rfl, _, leastMemAbove_mem hS₁M hS₁sub, rfl,
      _, leastMemAbove_mem hS₂M hS₂sub, rfl, hy⟩⟩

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
    rw [wfRec_eq]; dsimp only [pairStep, altPairStep, lastBound]; simp only [↓reduceIte]
    have h1 := leastMemAbove_spec hS₁sub (hS₁unb α₀ hα₀)
    have h2 := leastMemAbove_spec hS₂sub (hS₂unb _ (hS₁sub h1.1))
    exact ⟨leastMemAbove S₁ α₀, leastMemAbove S₂ (leastMemAbove S₁ α₀), rfl, h1.1, h2.1, h2.2,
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
    have hbaseEq : lastBound M α₀ (insert (zfNat.{u} k) (zfNat.{u} k))
        (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) = b' := by
      dsimp only [lastBound]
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
    change ∃ a b, ZFSet.pair (leastMemAbove S₁ (lastBound M α₀ (insert (zfNat.{u} k) (zfNat.{u} k))
        (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))
      (leastMemAbove S₂ (leastMemAbove S₁ (lastBound M α₀ (insert (zfNat.{u} k) (zfNat.{u} k))
        (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))) = ZFSet.pair a b ∧ _
    rw [hbaseEq]
    have h1 := leastMemAbove_spec hS₁sub (hS₁unb b' (hS₂sub hb'S))
    have h2 := leastMemAbove_spec hS₂sub (hS₂unb _ (hS₁sub h1.1))
    refine ⟨leastMemAbove S₁ b', leastMemAbove S₂ (leastMemAbove S₁ b'), rfl, h1.1, h2.1, h2.2,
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
    TransitiveModel.pair_mem (leastMemAbove_mem hS₁M hS₁sub) (leastMemAbove_mem hS₂M hS₂sub)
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

end TopologyByExample.Forcing
