/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Forces.Semantic

/-!
# Countably closed forcing

A forcing poset is countably closed if decreasing sequences of conditions of length `ω` have lower
bounds. Such a poset adds no new sequences of length `ω` of elements of the ground model, hence no
new subsets of `ω`, and preserves `ω₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A forcing poset `poset` in `M` is **`σ`-closed** (countably closed) if every descending
`ω`-sequence in `M` has a lower bound in `poset.P`. -/
def IsSigmaClosed (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega poset.P s →
    (∀ n : ℕ, poset.Le (apply s (zfNat.{u} (n + 1))) (apply s (zfNat.{u} n))) →
    ∃ q ∈ poset.P, ∀ n : ℕ, poset.Le q (apply s (zfNat.{u} n))

/-- Extract the previous condition from `r` at stage `n` (`p` if `n = ∅`, otherwise the first
component of `r(k)` for `n = insert k k`). -/
private def prevCond {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (p x n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then p
  else ZFSet.sUnion (ZFSet.sep (fun q => ∃ k ∈ n, n = insert k k ∧
    ∃ y ∈ x, ZFSet.pair k (ZFSet.pair q y) ∈ r) poset.P)

private theorem prevCond_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p x n r : ZFSet.{u}} (hpM : p ∈ M) (hxM : x ∈ M) (hn : n ∈ M) (hr : r ∈ M) :
    prevCond poset p x n r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  unfold prevCond
  split_ifs
  · exact hpM
  · have hP : Definable1 M (fun q => ∃ k ∈ n, n = insert k k ∧
        ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair k u ∈ r) :=
      (DefinablePred.bex_const hTrans hn
        (((Delta0Pred.isSucc hTrans hNe 1 0).spec hn).toDefinable.and
          (DefinablePred.bex_const hTrans hxM
            (DefinablePred.ex
              ((Delta0Pred.isPair hTrans hNe 3 1 0).toDefinable.and
                (Delta0Pred.pair_mem_const hTrans hNe hr 2 0).toDefinable))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun q => ∃ k ∈ n, n = insert k k ∧
        ∃ y ∈ x, ZFSet.pair k (ZFSet.pair q y) ∈ r) := by
      refine hP.of_iff fun ρ hρ => exists_congr fun k => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun y => and_congr_right fun hy => ?_
      exact ⟨fun ⟨u, _, hu, hku⟩ => hu ▸ hku, fun hku =>
        ⟨_, TransitiveModel.pair_mem (hρ 0) (hTrans hxM hy), rfl, hku⟩⟩
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hP' poset.P_mem)

private theorem prevCond_definable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p x : ZFSet.{u}} (hpM : p ∈ M) (hxM : x ∈ M) :
    Definable3 M (fun n r pv => pv = prevCond poset p x n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCond : DefinablePred M (fun ρ =>
      ∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair (ρ 0) y ∧
        ZFSet.pair k u ∈ ρ 2) :=
    (DefinablePred.bex hTrans 1
      ((Delta0Pred.isSucc hTrans hNe 0 2).toDefinable.and
        (DefinablePred.bex_const hTrans hxM
          (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 3 1 0).toDefinable.and
              (Delta0Pred.pair_mem hTrans hNe 2 0 5).toDefinable))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hCase0 : DefinablePred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = p) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).and ((Delta0Pred.eq hNe 3 0).spec hpM)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hFwd : DefinablePred M (fun ρ =>
      ∀ w ∈ ρ 2, ∃ q ∈ poset.P,
        (∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧
          ZFSet.pair k u ∈ ρ 1) ∧ w ∈ q) :=
    (DefinablePred.ball hTrans 2
      (DefinablePred.bex_const hTrans poset.P_mem
        ((hCond.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).and
          (Delta0Pred.mem hNe 1 0).toDefinable))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBwd : DefinablePred M (fun ρ =>
      ∀ q ∈ poset.P,
        (∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧
          ZFSet.pair k u ∈ ρ 1) → q ⊆ ρ 2) :=
    (DefinablePred.ball_const hTrans poset.P_mem
      ((hCond.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).imp
        (Delta0Pred.subset hTrans hNe 0 3).toDefinable)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hCase0.or ((Delta0Pred.isEmpty hTrans hNe 0).not.toDefinable.and
    (hFwd.and hBwd))).of_iff fun ρ _ => ?_
  dsimp only
  unfold prevCond
  have haux : ∀ q, q ∈ poset.P →
      ((∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧
          ZFSet.pair k u ∈ ρ 1) ↔
        ∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ZFSet.pair k (ZFSet.pair q y) ∈ ρ 1) := by
    intro q hq
    refine exists_congr fun k => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun y => and_congr_right fun hy => ?_
    exact ⟨fun ⟨u, _, hu, hku⟩ => hu ▸ hku, fun hku =>
      ⟨_, TransitiveModel.pair_mem (hTrans poset.P_mem hq) (hTrans hxM hy), rfl, hku⟩⟩
  split_ifs with h0
  · exact ⟨fun h => h.elim And.right (fun ⟨hne, _⟩ => (hne h0).elim), fun heq => Or.inl ⟨h0, heq⟩⟩
  · constructor
    · rintro (⟨h0', _⟩ | ⟨_, hf, hb⟩)
      · exact (h0 h0').elim
      · ext w
        rw [ZFSet.mem_sUnion]
        constructor
        · intro hw
          obtain ⟨q, hqP, hc, hwq⟩ := hf w hw
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, (haux q hqP).mp hc⟩, hwq⟩
        · rintro ⟨q, hq, hwq⟩
          obtain ⟨hqP, hc⟩ := ZFSet.mem_sep.mp hq
          exact hb q hqP ((haux q hqP).mpr hc) hwq
    · intro heq
      right
      refine ⟨h0, fun w hw => ?_, fun q hqP hc w hwq => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hw
        obtain ⟨q, hq, hwq⟩ := hw
        obtain ⟨hqP, hc⟩ := ZFSet.mem_sep.mp hq
        exact ⟨q, hqP, (haux q hqP).mpr hc, hwq⟩
      · rw [heq, ZFSet.mem_sUnion]
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, (haux q hqP).mp hc⟩, hwq⟩

/-- Step function for constructing a descending `ω`-chain of conditions and values
`(p_n, y_n) ∈ P × x` deciding `τ(n) = y_n` inside `M`. -/
private def decideSeqStep {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (p x τ γ e : ZFSet.{u}) (n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let pv := prevCond poset p x n r
  if h : ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
      ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ then
    let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
          ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
          ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := h
      exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
    apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ZFSet.pair p ∅

private theorem decideSeqStep_pos {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p x τ γ e n r pv : ZFSet.{u}} (hγOrd : ZFSet.IsOrdinal γ)
    (heFunc : ZFSet.IsFunc γ (ZFSet.prod poset.P x) e)
    (hpv : prevCond poset p x n r = pv)
    (hex : ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
      ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ) :
    ∃ q ∈ poset.P, ∃ y ∈ x,
      decideSeqStep poset p x τ γ e n r = ZFSet.pair q y ∧ poset.Le q pv ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ := by
  unfold decideSeqStep
  dsimp only
  have hex' : ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
      ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q (prevCond poset p x n r) ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ :=
    hpv.symm ▸ hex
  split_ifs
  let S : Set Ordinal.{u} :=
    { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
        ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q (prevCond poset p x n r) ∧
        ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ }
  have hSne : S.Nonempty := by
    obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := hex'
    exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
  obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, y₀, hy₀x, hξ₀e, hq₀le, hq₀F⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  refine ⟨q₀, hq₀P, y₀, hy₀x, ?_, hpv ▸ hq₀le, hq₀F⟩
  rw [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq,
    apply_eq_of_mem (isFunction_of_isFunc heFunc) hξ₀e]

private theorem decideSeqStep_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p x τ γ e : ZFSet.{u}}
    (hpM : p ∈ M) (hxM : x ∈ M) (hτM : τ ∈ M)
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heFunc : ZFSet.IsFunc γ (ZFSet.prod poset.P x) e) :
    Definable3 M (fun n r z => z = decideSeqStep poset p x τ γ e n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hFPM := definable3_forcesPairMem poset hτM
  have hPrevDef := prevCond_definable poset hpM hxM
  have hGood : DefinablePred M (fun ρ =>
      ∃ u ∈ M, u = ZFSet.pair (ρ 1) (ρ 0) ∧ ZFSet.pair (ρ 2) u ∈ e ∧
      poset.Le (ρ 1) (ρ 3) ∧
      ForcesMem poset (ρ 1)
        (opairName poset.one (check poset.one (ρ 4)) (check poset.one (ρ 0))) τ) :=
    (DefinablePred.ex
      ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
        ((Delta0Pred.pair_mem_const hTrans hNe heM 3 0).toDefinable.and
          ((poset.delta0_le 2 4).toDefinable.and
            (hFPM.reindex (fun | 0 => 2 | 1 => 5 | 2 => 1 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hExistsGood : DefinablePred M (fun ρ =>
      ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
        (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q (ρ 0) ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 1)) (check poset.one y)) τ) ∧
        ρ 3 = ZFSet.pair q y ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ∀ y' ∈ x,
          ¬ (∃ u ∈ M, u = ZFSet.pair q' y' ∧ ZFSet.pair η u ∈ e ∧ poset.Le q' (ρ 0) ∧
            ForcesMem poset q'
              (opairName poset.one (check poset.one (ρ 1)) (check poset.one y')) τ)) :=
    (DefinablePred.bex_const hTrans hγM
      (DefinablePred.bex_const hTrans poset.P_mem
        (DefinablePred.bex_const hTrans hxM
          ((hGood.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | n => n)).and
            ((Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable.and
              (DefinablePred.ball hTrans 2
                (DefinablePred.ball_const hTrans poset.P_mem
                  (DefinablePred.ball_const hTrans hxM
                    (hGood.reindex
                      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 7 | n => n)).not)))))))
        ).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hNoneGood : DefinablePred M (fun ρ =>
      (∀ ξ ∈ γ, ∀ q ∈ poset.P, ∀ y ∈ x,
        ¬ (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q (ρ 0) ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 1)) (check poset.one y)) τ)) ∧
      ρ 3 = ZFSet.pair p ∅) :=
    ((DefinablePred.ball_const hTrans hγM
      (DefinablePred.ball_const hTrans poset.P_mem
        (DefinablePred.ball_const hTrans hxM
          (hGood.reindex
            (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | n => n)).not))).and
      (((Delta0Pred.isPair hTrans hNe 1 0 5).spec (TransitiveModel.empty_mem M)).spec
        hpM).toDefinable).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      ∃ pv ∈ M, pv = prevCond poset p x (ρ 0) (ρ 1) ∧
        ((∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
          (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q pv ∧
            ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ) ∧
          ρ 2 = ZFSet.pair q y ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ∀ y' ∈ x,
            ¬ (∃ u ∈ M, u = ZFSet.pair q' y' ∧ ZFSet.pair η u ∈ e ∧ poset.Le q' pv ∧
              ForcesMem poset q'
                (opairName poset.one (check poset.one (ρ 0)) (check poset.one y')) τ)) ∨
        ((∀ ξ ∈ γ, ∀ q ∈ poset.P, ∀ y ∈ x,
          ¬ (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q pv ∧
            ForcesMem poset q
              (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ)) ∧
          ρ 2 = ZFSet.pair p ∅))) :=
    (DefinablePred.ex
      ((hPrevDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (hExistsGood.or hNoneGood))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  have hGoodIff : ∀ pv ξ q y, q ∈ poset.P → y ∈ x →
      ((∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q pv ∧
        ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ) ↔
      (ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
        ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ)) :=
    fun _ _ q y hq hy =>
      ⟨fun ⟨u, _, hu, h1, h2, h3⟩ => ⟨hu ▸ h1, h2, h3⟩,
       fun ⟨h1, h2, h3⟩ =>
        ⟨_, TransitiveModel.pair_mem (hTrans poset.P_mem hq) (hTrans hxM hy), rfl, h1, h2, h3⟩⟩
  have hfnE := isFunction_of_isFunc heFunc
  dsimp only
  unfold decideSeqStep
  dsimp only
  split_ifs with hex
  · let pv := prevCond poset p x (ρ 0) (ρ 1)
    let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
          ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := hex
      exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, y₀, hy₀x, hξ₀e, hq₀pv, hq₀F⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hα₀eq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = ξ₀ := by
      rw [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]
    have hmin : ∀ η ∈ ξ₀, ∀ q' ∈ poset.P, ∀ y' ∈ x,
        ¬ (ZFSet.pair η (ZFSet.pair q' y') ∈ e ∧ poset.Le q' pv ∧
          ForcesMem poset q'
            (opairName poset.one (check poset.one (ρ 0)) (check poset.one y')) τ) := by
      intro η hη q' hq' y' hy' ⟨he', hle', hF'⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, q', hq', y', hy', he', hle', hF'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    constructor
    · rintro ⟨pv', _, rfl, ⟨ξ, hξγ, q, hqP, y, hyx, hg, hz, hmin'⟩ | ⟨hnone, _⟩⟩
      · obtain ⟨he', hle', hF'⟩ := (hGoodIff pv ξ q y hqP hyx).mp hg
        have hξeq : ξ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ₀γ) with
            hlt | heq | hgt
          · exact (hmin ξ hlt q hqP y hyx ⟨he', hle', hF'⟩).elim
          · exact heq
          · exact (hmin' ξ₀ hgt q₀ hq₀P y₀ hy₀x
              ((hGoodIff pv ξ₀ q₀ y₀ hq₀P hy₀x).mpr ⟨hξ₀e, hq₀pv, hq₀F⟩)).elim
        rw [hα₀eq, ← hξeq, hz, apply_eq_of_mem hfnE he']
      · exact (hnone ξ₀ hξ₀γ q₀ hq₀P y₀ hy₀x
          ((hGoodIff pv ξ₀ q₀ y₀ hq₀P hy₀x).mpr ⟨hξ₀e, hq₀pv, hq₀F⟩)).elim
    · intro hz
      refine ⟨pv, prevCond_mem poset hpM hxM (hρ 0) (hρ 1), rfl,
        Or.inl ⟨ξ₀, hξ₀γ, q₀, hq₀P, y₀, hy₀x,
          (hGoodIff pv ξ₀ q₀ y₀ hq₀P hy₀x).mpr ⟨hξ₀e, hq₀pv, hq₀F⟩, ?_,
          fun η hη q' hq' y' hy' hg' =>
            hmin η hη q' hq' y' hy' ((hGoodIff pv η q' y' hq' hy').mp hg')⟩⟩
      rw [hz, hα₀eq, apply_eq_of_mem hfnE hξ₀e]
  · constructor
    · rintro ⟨pv', _, rfl, ⟨ξ, hξγ, q, hqP, y, hyx, hg, _, _⟩ | ⟨_, hz⟩⟩
      · obtain ⟨he', hle', hF'⟩ := (hGoodIff _ ξ q y hqP hyx).mp hg
        exact (hex ⟨ξ, hξγ, q, hqP, y, hyx, he', hle', hF'⟩).elim
      · exact hz
    · intro hz
      refine ⟨prevCond poset p x (ρ 0) (ρ 1), prevCond_mem poset hpM hxM (hρ 0) (hρ 1), rfl,
        Or.inr ⟨fun ξ hξγ q hqP y hyx hg => ?_, hz⟩⟩
      obtain ⟨he', hle', hF'⟩ := (hGoodIff _ ξ q y hqP hyx).mp hg
      exact hex ⟨ξ, hξγ, q, hqP, y, hyx, he', hle', hF'⟩

/-- Split a function `F ∈ M` on `ω` with values in `A × B` into its two coordinate projections
`s : ω → A` and `g : ω → B` in `M`. -/
private theorem split_pair_func {M : Set ZFSet.{u}} [TransitiveModel M]
    {A B F : ZFSet.{u}} (hAM : A ∈ M) (hBM : B ∈ M) (hFM : F ∈ M)
    (hFFn : IsFunction F) (hFdom : dom F = ZFSet.omega)
    (hFval : ∀ n : ℕ, ∃ a ∈ A, ∃ b ∈ B, apply F (zfNat.{u} n) = ZFSet.pair a b) :
    ∃ s ∈ M, ZFSet.IsFunc ZFSet.omega A s ∧ ∃ g ∈ M, ZFSet.IsFunc ZFSet.omega B g ∧
      ∀ n : ℕ, ∀ a b, a ∈ A → b ∈ B → apply F (zfNat.{u} n) = ZFSet.pair a b →
        apply s (zfNat.{u} n) = a ∧ apply g (zfNat.{u} n) = b := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let s := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ a ∈ A, pr = ZFSet.pair n a ∧
      ∃ b ∈ B, ZFSet.pair n (ZFSet.pair a b) ∈ F) (ZFSet.prod ZFSet.omega A)
  let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, pr = ZFSet.pair n b ∧
      ∃ a ∈ A, ZFSet.pair n (ZFSet.pair a b) ∈ F) (ZFSet.prod ZFSet.omega B)
  have hsM : s ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ a ∈ A, pr = ZFSet.pair n a ∧
        ∃ b ∈ B, ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair n u ∈ F) :=
      DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hAM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hBM (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
              (Delta0Pred.pair_mem_const hTrans hNe hFM 3 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ a ∈ A, pr = ZFSet.pair n a ∧
        ∃ b ∈ B, ZFSet.pair n (ZFSet.pair a b) ∈ F) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun a => and_congr_right fun ha => and_congr_right fun _ =>
        exists_congr fun b => and_congr_right fun hb => ?_
      exact ⟨fun ⟨u, _, hu, h⟩ => hu ▸ h, fun h =>
        ⟨_, TransitiveModel.pair_mem (hTrans hAM ha) (hTrans hBM hb), rfl, h⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hAM)
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, pr = ZFSet.pair n b ∧
        ∃ a ∈ A, ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair n u ∈ F) :=
      DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hBM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hAM (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 1 2 0).toDefinable.and
              (Delta0Pred.pair_mem_const hTrans hNe hFM 3 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, pr = ZFSet.pair n b ∧
        ∃ a ∈ A, ZFSet.pair n (ZFSet.pair a b) ∈ F) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun b => and_congr_right fun hb => and_congr_right fun _ =>
        exists_congr fun a => and_congr_right fun ha => ?_
      exact ⟨fun ⟨u, _, hu, h⟩ => hu ▸ h, fun h =>
        ⟨_, TransitiveModel.pair_mem (hTrans hAM ha) (hTrans hBM hb), rfl, h⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hBM)
  have hsmem : ∀ n a, ZFSet.pair n a ∈ s ↔ n ∈ ZFSet.omega ∧ a ∈ A ∧
      ∃ b ∈ B, ZFSet.pair n (ZFSet.pair a b) ∈ F := by
    intro n a; simp only [s, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hn, ha⟩, n', _, a', _, hp, h⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hn, ha, h⟩,
      fun ⟨hn, ha, h⟩ => ⟨⟨hn, ha⟩, n, hn, a, ha, rfl, h⟩⟩
  have hgmem : ∀ n b, ZFSet.pair n b ∈ g ↔ n ∈ ZFSet.omega ∧ b ∈ B ∧
      ∃ a ∈ A, ZFSet.pair n (ZFSet.pair a b) ∈ F := by
    intro n b; simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hn, hb⟩, n', _, b', _, hp, h⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hn, hb, h⟩,
      fun ⟨hn, hb, h⟩ => ⟨⟨hn, hb⟩, n, hn, b, hb, rfl, h⟩⟩
  have hsFunc : ZFSet.IsFunc ZFSet.omega A s := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, ha, b, hb, hFk⟩ := hFval k
    have hpairF := hFk ▸ pair_apply_mem hFFn (hFdom ▸ hn)
    refine ⟨a, (hsmem _ _).mpr ⟨hn, ha, b, hb, hpairF⟩, fun a' ha' => ?_⟩
    obtain ⟨_, _, b', _, hpairF'⟩ := (hsmem _ _).mp ha'
    exact (ZFSet.pair_inj.mp (hFFn.2 _ _ _ hpairF' hpairF)).1
  have hgFunc : ZFSet.IsFunc ZFSet.omega B g := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, ha, b, hb, hFk⟩ := hFval k
    have hpairF := hFk ▸ pair_apply_mem hFFn (hFdom ▸ hn)
    refine ⟨b, (hgmem _ _).mpr ⟨hn, hb, a, ha, hpairF⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, a', _, hpairF'⟩ := (hgmem _ _).mp hb'
    exact (ZFSet.pair_inj.mp (hFFn.2 _ _ _ hpairF' hpairF)).2
  refine ⟨s, hsM, hsFunc, g, hgM, hgFunc, fun n a b ha hb hFn => ?_⟩
  have hpF := hFn ▸ pair_apply_mem hFFn (hFdom ▸ zfNat_mem_omega n)
  exact ⟨apply_eq_of_mem (isFunction_of_isFunc hsFunc)
      ((hsmem _ _).mpr ⟨zfNat_mem_omega n, ha, b, hb, hpF⟩),
    apply_eq_of_mem (isFunction_of_isFunc hgFunc)
      ((hgmem _ _).mpr ⟨zfNat_mem_omega n, hb, a, ha, hpF⟩)⟩

/-- Helper for `sigmaClosed_no_new_omega_seq`: builds the descending chain `s : ω → P` and the
decided function `g : ω → x` in `M` below any `p ≤ p₀`. -/
private theorem sigmaClosed_build_chain (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {x τ p₀ p : ZFSet.{u}} (hxM : x ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName poset.P τ) (hp₀P : p₀ ∈ poset.P) (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one ZFSet.omega)
        (envCons (check poset.one x) (envCons τ (fun _ => ∅))))) :
    ∃ s ∈ M.carrier, ZFSet.IsFunc ZFSet.omega poset.P s ∧
      poset.Le (apply s (zfNat.{u} 0)) p ∧
      (∀ n : ℕ, poset.Le (apply s (zfNat.{u} (n + 1))) (apply s (zfNat.{u} n))) ∧
      ∃ g ∈ M.carrier, ZFSet.IsFunc ZFSet.omega x g ∧
        ∀ n : ℕ, ForcesMem poset (apply s (zfNat.{u} n))
          (opairName poset.one (check poset.one (zfNat.{u} n))
            (check poset.one (apply g (zfNat.{u} n)))) τ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hpM : p ∈ M.carrier := hTrans poset.P_mem hpP
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one ZFSet.omega) (envCons (check poset.one x) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => check_mem poset.one_mem hxM
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P ZFSet.omega | 1 => isName_check poset.one_mem_P x
    | 2 => hτName | _ + 3 => isName_empty poset.P
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ :=
    TransitiveModel.choice (TransitiveModel.prod_mem poset.P_mem hxM)
  have hStepDef := decideSeqStep_definable poset hpM hxM hτM hγM hγOrd heM heFunc
  have hStepMem : ∀ n ∈ M.carrier, ∀ r ∈ M.carrier,
      decideSeqStep poset p x τ γ e n r ∈ M.carrier := by
    intro n _ r _
    unfold decideSeqStep
    dsimp only
    split_ifs with h
    · let pv := prevCond poset p x n r
      let S : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
            ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
            ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ }
      have hSne : S.Nonempty := by
        obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := h
        exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, _⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      exact apply_mem heM (hTrans hγM (by rwa [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]))
    · exact TransitiveModel.pair_mem hpM (TransitiveModel.empty_mem M.carrier)
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ :=
    mkFuncIn_mem hW
      (fun n hn => wfRec_mem hStepMem hStepDef (hTrans hW hn))
      (wfRec_definable hStepMem hStepDef)
  have hCanDecide : ∀ n ∈ ZFSet.omega, ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ q ∈ poset.P, ∃ y ∈ x, poset.Le q r ∧
        ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ := by
    intro n hn r hrP hrp₀
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H : p₀ ∈ H := hH.upward hrH hp₀P hrp₀
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransMH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransMH
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
    obtain ⟨y, hny, _⟩ := hRealH.2 n hn
    have hyx : y ∈ x := (ZFSet.pair_mem_prod.mp (hRealH.1 hny)).2
    have hval : val H (opairName poset.one (check poset.one n) (check poset.one y)) ∈ val H τ := by
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]
    obtain ⟨t, htH, htF⟩ := (truth_mem hH
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hn))
        (check_mem poset.one_mem (hTrans hxM hyx))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P y)) hτName).mp hval
    obtain ⟨q, hqH, hqr, hqt⟩ := hH.directed hrH htH
    exact ⟨q, hH.subset hqH, y, hyx, hqr, ForcesMem.mono htF hqt⟩
  have hChain : ∀ n : ℕ, ∃ q ∈ poset.P, ∃ y ∈ x,
      apply F (zfNat.{u} n) = ZFSet.pair q y ∧ poset.Le q p ∧
      ForcesMem poset q
        (opairName poset.one (check poset.one (zfNat.{u} n)) (check poset.one y)) τ ∧
      (∀ m : ℕ, n = m + 1 → ∀ q' y',
        apply F (zfNat.{u} m) = ZFSet.pair q' y' → poset.Le q q') := by
    intro n
    induction n with
    | zero =>
      have h0eq : apply F (zfNat.{u} 0) =
          decideSeqStep poset p x τ γ e ∅ (wfRecGraph (decideSeqStep poset p x τ γ e) ∅) := by
        rw [hFapp (zfNat.{u} 0) (zfNat_mem_omega 0), wfRec_eq]; rfl
      have hpv0 : prevCond poset p x ∅ (wfRecGraph (decideSeqStep poset p x τ γ e) ∅) = p := by
        unfold prevCond; simp
      obtain ⟨q₁, hq₁P, y₁, hy₁x, hq₁p, hq₁F⟩ := hCanDecide ∅ ZFSet.omega_zero p hpP hpp₀
      obtain ⟨ξ₁, hξ₁γ, hξ₁e⟩ := heSurj (ZFSet.pair q₁ y₁) (ZFSet.pair_mem_prod.mpr ⟨hq₁P, hy₁x⟩)
      obtain ⟨q₀, hq₀P, y₀, hy₀x, hstep, hq₀p, hq₀F⟩ :=
        decideSeqStep_pos poset hγOrd heFunc hpv0
          ⟨ξ₁, hξ₁γ, q₁, hq₁P, y₁, hy₁x, hξ₁e, hq₁p, hq₁F⟩
      exact ⟨q₀, hq₀P, y₀, hy₀x, h0eq.trans hstep, hq₀p, hq₀F, fun _ h => by omega⟩
    | succ n ih =>
      obtain ⟨qPrev, hqPrevP, yPrev, hyPrevx, hFprev, hqPrev_le, _, _⟩ := ih
      have hne0 : zfNat.{u} (n + 1) ≠ ∅ := fun h => by
        have hmem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := ZFSet.mem_insert _ _
        exact ZFSet.notMem_empty _ (h ▸ hmem)
      have hprev_eq : prevCond poset p x (zfNat.{u} (n + 1))
          (wfRecGraph (decideSeqStep poset p x τ γ e) (zfNat.{u} (n + 1))) = qPrev := by
        unfold prevCond
        simp only [hne0, ↓reduceIte]
        have hsep : ZFSet.sep (fun q => ∃ k ∈ zfNat.{u} (n + 1),
            zfNat.{u} (n + 1) = insert k k ∧ ∃ y ∈ x,
              ZFSet.pair k (ZFSet.pair q y) ∈
                wfRecGraph (decideSeqStep poset p x τ γ e) (zfNat.{u} (n + 1)))
            poset.P = {qPrev} := by
          ext q
          rw [ZFSet.mem_sep, ZFSet.mem_singleton]
          constructor
          · rintro ⟨_, k, hk, hks, y, _, hpair⟩
            have hkn : k = zfNat.{u} n := by
              have hkw := isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (n + 1))
              obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkw
              exact congrArg zfNat (Nat.succ.inj (zfNat_injective hks.symm))
            subst hkn
            obtain ⟨k', _, hp'⟩ := mem_wfRecGraph.mp hpair
            obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hp'
            have hFeq : wfRec (decideSeqStep poset p x τ γ e) (zfNat.{u} n) =
                apply F (zfNat.{u} n) := (hFapp (zfNat.{u} n) (zfNat_mem_omega n)).symm
            rw [hFeq, hFprev] at hval
            exact (ZFSet.pair_inj.mp hval).1
          · intro hqeq
            rw [hqeq]
            refine ⟨hqPrevP, zfNat.{u} n, ZFSet.mem_insert _ _, rfl, yPrev, hyPrevx, ?_⟩
            have hFeq : wfRec (decideSeqStep poset p x τ γ e) (zfNat.{u} n) =
                ZFSet.pair qPrev yPrev := by
              rw [← hFapp (zfNat.{u} n) (zfNat_mem_omega n), hFprev]
            exact mem_wfRecGraph.mpr ⟨zfNat.{u} n, ZFSet.mem_insert _ _, hFeq ▸ rfl⟩
        rw [hsep, ZFSet.sUnion_singleton]
      have hseq : apply F (zfNat.{u} (n + 1)) =
          decideSeqStep poset p x τ γ e (zfNat.{u} (n + 1))
            (wfRecGraph (decideSeqStep poset p x τ γ e) (zfNat.{u} (n + 1))) := by
        rw [hFapp (zfNat.{u} (n + 1)) (zfNat_mem_omega (n + 1)), wfRec_eq]
      obtain ⟨q₁, hq₁P, y₁, hy₁x, hq₁le, hq₁F⟩ :=
        hCanDecide (zfNat.{u} (n + 1)) (zfNat_mem_omega (n + 1)) qPrev hqPrevP
          (hqPrev_le.trans hpp₀)
      obtain ⟨ξ₁, hξ₁γ, hξ₁e⟩ := heSurj (ZFSet.pair q₁ y₁) (ZFSet.pair_mem_prod.mpr ⟨hq₁P, hy₁x⟩)
      obtain ⟨q₀, hq₀P, y₀, hy₀x, hstep, hq₀le, hq₀F⟩ :=
        decideSeqStep_pos poset hγOrd heFunc hprev_eq
          ⟨ξ₁, hξ₁γ, q₁, hq₁P, y₁, hy₁x, hξ₁e, hq₁le, hq₁F⟩
      refine ⟨q₀, hq₀P, y₀, hy₀x, hseq.trans hstep, hq₀le.trans hqPrev_le, hq₀F,
        fun m hm q' y' hFm => ?_⟩
      have hmn : m = n := Nat.succ.inj hm.symm
      subst hmn
      rw [hFprev] at hFm
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hFm
      exact hq₀le
  obtain ⟨s, hsM, hsFunc, g, hgM, hgFunc, hs_app⟩ :=
    split_pair_func poset.P_mem hxM hFM hFFn hFdom fun n => by
      obtain ⟨q, hq, y, hy, hFn, _, _, _⟩ := hChain n
      exact ⟨q, hq, y, hy, hFn⟩
  refine ⟨s, hsM, hsFunc, ?_, ?_, g, hgM, hgFunc, ?_⟩
  · obtain ⟨q₀, hq₀P, y₀, hy₀x, hF0, hq₀p, _, _⟩ := hChain 0
    rw [(hs_app 0 q₀ y₀ hq₀P hy₀x hF0).1]; exact hq₀p
  · intro n
    obtain ⟨q₀, hq₀P, y₀, hy₀x, hF0, _, _, _⟩ := hChain n
    obtain ⟨q₁, hq₁P, y₁, hy₁x, hF1, _, _, hdesc⟩ := hChain (n + 1)
    rw [(hs_app n q₀ y₀ hq₀P hy₀x hF0).1, (hs_app (n + 1) q₁ y₁ hq₁P hy₁x hF1).1]
    exact hdesc n rfl q₀ y₀ hF0
  · intro n
    obtain ⟨qn, hqnP, yn, hynx, hFn, _, hqnF, _⟩ := hChain n
    rw [(hs_app n qn yn hqnP hynx hFn).1, (hs_app n qn yn hqnP hynx hFn).2]
    exact hqnF

/-- **`σ`-Closed Forcing Adds No New `ω`-Sequences:** if `poset` is `σ`-closed in `M : CTM`,
`G` is `M`-generic, `x ∈ M`, and `f ∈ M[G]` is a function `ω → x`, then `f ∈ M`. -/
theorem sigmaClosed_no_new_omega_seq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsSigmaClosed M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {x f : ZFSet.{u}} (hxM : x ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc ZFSet.omega x f) :
    f ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one ZFSet.omega) (envCons (check poset.one x) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => check_mem poset.one_mem hxM
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P ZFSet.omega | 1 => isName_check poset.one_mem_P x
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  let Q : ZFSet.{u} → Prop := fun q =>
    ∃ g ∈ M.carrier, ZFSet.IsFunc ZFSet.omega x g ∧ ForcesEq poset q (check poset.one g) τ
  have hQDef : Definable1 M.carrier Q := by
    have hCk := definable2_check (M := M.carrier) poset.one_mem
    have hFEq := definable3_forcesEq poset
    have hFEqτ : Definable2 M.carrier (fun q c => ForcesEq poset q c τ) :=
      ((hFEq.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD : DefinablePred M.carrier (fun ρ =>
        ∃ g ∈ M.carrier, ZFSet.IsFunc ZFSet.omega x g ∧
          ∃ c ∈ M.carrier, c = check poset.one g ∧ ForcesEq poset (ρ 0) c τ) :=
      (DefinablePred.ex
        ((((Delta0Pred.isFunc hTrans hNe 1 0 2).spec hxM).spec hW).toDefinable.and
          (DefinablePred.ex
            ((hCk.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (hFEqτ.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine hD.of_iff fun ρ _ => exists_congr fun g => and_congr_right fun hgM =>
      and_congr_right fun _ => ?_
    exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF, fun hF => ⟨_, check_mem poset.one_mem hgM, rfl, hF⟩⟩
  have hQdense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ q ∈ poset.P, poset.Le q p ∧ Q q := by
    intro p hpP hpp₀
    obtain ⟨s, hsM, hsFunc, hs0, hsDesc, g, hgM, hgFunc, hDec⟩ :=
      sigmaClosed_build_chain M poset hxM hτM hτName hp₀P hpP hpp₀ hp₀F
    obtain ⟨q, hqP, hqle⟩ := hclosed s hsM hsFunc hsDesc
    have hqp : poset.Le q p := (hqle 0).trans hs0
    have hqEq : ForcesEq poset q (check poset.one g) τ := by
      rw [forcesEq_iff_forall_generic M poset hqP (check_mem poset.one_mem hgM) hτM
        (isName_check poset.one_mem_P g) hτName]
      intro H hH hqH
      rw [val_check hH.one_mem]
      have hp₀H : p₀ ∈ H := hH.upward hqH hp₀P (hqp.trans hpp₀)
      have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
      have hTransMH := isTransitiveClass_genericExtension hTrans poset.P H
      rw [ZFFormula.realize_isFunc hTransMH
        ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
      simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
      have hsub : g ⊆ val H τ := by
        intro pr hpr
        obtain ⟨n, hn, y, hyx, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hyeq : y = apply g (zfNat.{u} k) :=
          (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hpr).symm
        subst hyeq
        have hskP : apply s (zfNat.{u} k) ∈ poset.P := apply_mem_codomain hsFunc hn
        have hskH : apply s (zfNat.{u} k) ∈ H := hH.upward hqH hskP (hqle k)
        have hm := (truth_mem hH
          (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hn))
            (check_mem poset.one_mem (hTrans hxM hyx))) hτM
          (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P (zfNat.{u} k))
            (isName_check poset.one_mem_P (apply g (zfNat.{u} k)))) hτName).mpr
          ⟨apply s (zfNat.{u} k), hskH, hDec k⟩
        rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
      ext pr
      refine ⟨fun h => hsub h, fun h => ?_⟩
      obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hRealH.1 h)
      obtain ⟨y', hny', _⟩ := hgFunc.2 n hn
      have hy'eq : y = y' := (isFunction_of_isFunc hRealH).2 n y y' h (hsub hny')
      exact hy'eq ▸ hny'
    exact ⟨q, hqP, hqp, g, hgM, hgFunc, hqEq⟩
  obtain ⟨q, hqG, ⟨g, hgM, _, hqEq⟩, _⟩ := hG.meets_definable_denseBelow hp₀G hQDef hQdense
  have heq : val G (check poset.one g) = val G τ :=
    (truth_eq hG (check_mem poset.one_mem hgM) hτM (isName_check poset.one_mem_P g) hτName).mpr
      ⟨q, hqG, hqEq⟩
  rw [val_check hG.one_mem] at heq
  exact heq ▸ hgM

/-- **`σ`-Closed Forcing Adds No New Subsets of `ω`**: `𝒫^{M[G]}(ω) = 𝒫^M(ω)`. -/
theorem sigmaClosed_powersetIn_omega_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsSigmaClosed M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWMG : ZFSet.omega.{u} ∈ (M.extend poset hG).carrier := TransitiveModel.omega_mem
  ext a
  rw [TransitiveModel.mem_powersetIn hWMG, TransitiveModel.mem_powersetIn hW]
  refine ⟨fun ⟨haMG, hasub⟩ => ⟨?_, hasub⟩,
    fun ⟨haM, hasub⟩ => ⟨subset_genericExtension poset hG.one_mem haM, hasub⟩⟩
  -- Build indicator function `f : ω → zfNat 2` in `M[G]`, pull it into `M`, recover `a ∈ M`!
  let two := zfNat.{u} 2
  have h2M : two ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h2MG : two ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem h2M
  have h02 : zfNat.{u} 0 ∈ two := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ two := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  have hTransMG := TransitiveModel.trans (M := (M.extend poset hG).carrier)
  have hNeMG := TransitiveModel.nonempty (M := (M.extend poset hG).carrier)
  let f := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega, ∃ b ∈ two, p = ZFSet.pair n b ∧
      ((n ∈ a ∧ b = zfNat.{u} 1) ∨ (n ∉ a ∧ b = zfNat.{u} 0))) (ZFSet.prod ZFSet.omega two)
  have hfMG : f ∈ (M.extend poset hG).carrier := by
    have h0MG : zfNat.{u} 0 ∈ (M.extend poset hG).carrier := hTransMG h2MG h02
    have h1MG : zfNat.{u} 1 ∈ (M.extend poset hG).carrier := hTransMG h2MG h12
    have hP : Definable1 (M.extend poset hG).carrier (fun p =>
        ∃ n ∈ ZFSet.omega, ∃ b ∈ two, p = ZFSet.pair n b ∧
          ((n ∈ a ∧ b = zfNat.{u} 1) ∨ (n ∉ a ∧ b = zfNat.{u} 0))) :=
      ((Delta0Pred.bex_const hTransMG hWMG
        (Delta0Pred.bex_const hTransMG h2MG
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).and
            (((Delta0Pred.mem_const haMG 1).and ((Delta0Pred.eq hNeMG 1 0).spec h1MG)).or
              (((Delta0Pred.mem_const haMG 1).not).and
                ((Delta0Pred.eq hNeMG 1 0).spec h0MG)))))).toDefinable).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hWMG h2MG)
  have hfmem : ∀ n b, ZFSet.pair n b ∈ f ↔ n ∈ ZFSet.omega ∧ b ∈ two ∧
      ((n ∈ a ∧ b = zfNat.{u} 1) ∨ (n ∉ a ∧ b = zfNat.{u} 0)) := by
    intro n b; simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hn, hb⟩, n', _, b', _, hp, h⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hn, hb, h⟩,
      fun ⟨hn, hb, h⟩ => ⟨⟨hn, hb⟩, n, hn, b, hb, rfl, h⟩⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega two f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    by_cases hna : n ∈ a
    · refine ⟨zfNat.{u} 1, (hfmem _ _).mpr ⟨hn, h12, Or.inl ⟨hna, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := (hfmem _ _).mp hb
      · rfl
      · exact (hno hna).elim
    · refine ⟨zfNat.{u} 0, (hfmem _ _).mpr ⟨hn, h02, Or.inr ⟨hna, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := (hfmem _ _).mp hb
      · exact (hna hyes).elim
      · rfl
  have hfM : f ∈ M.carrier := sigmaClosed_no_new_omega_seq M poset hclosed hG h2M hfMG hfFunc
  have haeq : a = ZFSet.sep (fun n => ZFSet.pair n (zfNat.{u} 1) ∈ f) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep, hfmem]
    constructor
    · intro hna; exact ⟨hasub hna, hasub hna, h12, Or.inl ⟨hna, rfl⟩⟩
    · rintro ⟨_, _, _, ⟨hna, _⟩ | ⟨_, heq⟩⟩
      · exact hna
      · exact (h01 heq.symm).elim
  rw [haeq]
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans h2M h12
  have hP : Definable1 M.carrier (fun n => ZFSet.pair n (zfNat.{u} 1) ∈ f) :=
    (((Delta0Pred.pair_mem_const (TransitiveModel.trans (M := M.carrier))
      (TransitiveModel.nonempty (M := M.carrier)) hfM 1 0).spec h1M).toDefinable).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP hW

/-- **`σ`-Closed Forcing Preserves `ω₁^M`**. -/
theorem sigmaClosed_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsSigmaClosed M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1MG : aleph1In M.carrier ∈ (M.extend poset hG).carrier :=
    subset_genericExtension poset hG.one_mem aleph1In_mem
  refine (eq_aleph1In_of_char (M := (M.extend poset hG).carrier) h1MG isOrdinal_aleph1In ?_
    fun α hα => ?_).symm
  · -- `aleph1In M` remains uncountable in `M[G]` because any surjection `ω ↠ ω₁^M` in `M[G]`
    -- is already in `M`!
    intro hcnt
    have h0mem : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨f, hfMG, hfFunc, hfSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h1MG TransitiveModel.omega_mem h0mem hcnt
    have hfM : f ∈ M.carrier :=
      sigmaClosed_no_new_omega_seq M poset hclosed hG aleph1In_mem hfMG hfFunc
    exact not_isCountableIn_aleph1In (M := M.carrier)
      (hasInjectionIn_of_hasSurjectionIn aleph1In_mem TransitiveModel.omega_mem
        ⟨f, hfM, hfFunc, hfSurj⟩)
  · obtain ⟨f, hfM, hfinj⟩ := isCountableIn_of_mem_aleph1In (M := M.carrier) hα
    exact ⟨f, subset_genericExtension poset hG.one_mem hfM, hfinj⟩

end TopologyByExample.Forcing
