/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Levels

/-!
# Closure points of a maximal antichain

For a binary tree of height `ω₁` with countable levels and a maximal antichain `A`, the countable
ordinals `α` such that `A` is already maximal in the tree below `α` contain a club of limit
ordinals. Every antichain is contained in a maximal one.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Extend any antichain `A ⊆ T` (`T ⊆ binSeqsIn M`) in `M` to a maximal antichain `A' ∈ M` of
`T` using `c : binSeqsIn M ↪ ω₁^M`. -/
theorem exists_maxAntichain_extending {T c A : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hAM : A ∈ M) (hAT : A ⊆ T) (hAanti : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) :
    ∃ A' ∈ M, A ⊆ A' ∧ IsMaxAntichainIn T A' := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- Recursive step on `ξ ∈ ω₁^M`: return `{t}` if `c(t) = ξ` and `t ∈ T` is incomparable with
  -- `A` and all `⋃_{η ∈ ξ} r(η)`; else `∅`.
  let extStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun ξ r =>
    ZFSet.sep (fun t => ZFSet.pair t ξ ∈ c ∧
      (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
      (∀ η ∈ ξ, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ r →
        ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) T
  have hPowT : TransitiveModel.powersetIn M T ∈ M := TransitiveModel.powersetIn_mem hTM
  have hStepDef : Definable3 M (fun ξ r Y => Y = extStep ξ r) := by
    have hPred : Delta0Pred M (fun ρ =>
        -- `0 = t, 1 = ξ, 2 = r`
        ZFSet.pair (ρ 0) (ρ 1) ∈ c ∧
        (∀ a ∈ A, ¬ (a ⊆ ρ 0) ∧ ¬ (ρ 0 ⊆ a)) ∧
        (∀ η ∈ ρ 1, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 2 →
          ∀ a ∈ B, ¬ (a ⊆ ρ 0) ∧ ¬ (ρ 0 ⊆ a))) :=
      (Delta0Pred.pair_mem_const hTrans hNe hcM 0 1).and
        ((Delta0Pred.ball_const hTrans hAM
          ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).not.and
           (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).not)).and
         (Delta0Pred.ball hTrans 1 (Delta0Pred.ball_const hTrans hPowT
           ((Delta0Pred.pair_mem hTrans hNe 1 0 4).imp
             (Delta0Pred.ball hTrans 0
               ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 4)).not.and
                (Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 1)).not))))))
    have hMain : Delta0Pred M (fun ρ =>
        (∀ t ∈ ρ 2, t ∈ T ∧ ZFSet.pair t (ρ 0) ∈ c ∧
          (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
          (∀ η ∈ ρ 0, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 1 →
            ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) ∧
        (∀ t ∈ T, (ZFSet.pair t (ρ 0) ∈ c ∧
          (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
          (∀ η ∈ ρ 0, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 1 →
            ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) → t ∈ ρ 2)) :=
      (Delta0Pred.ball hTrans 2 ((Delta0Pred.mem_const hTM 0).and hPred)).and
      (Delta0Pred.ball_const hTrans hTM (hPred.imp (Delta0Pred.mem hNe 0 3)))
    refine hMain.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext t; rw [ZFSet.mem_sep]; exact ⟨hf t, fun ⟨a, b⟩ => hb t a b⟩
    · intro heq; rw [heq]; exact ⟨fun t ht => ZFSet.mem_sep.mp ht,
        fun t a b => ZFSet.mem_sep.mpr ⟨a, b⟩⟩
  have hGM : ∀ ξ ∈ M, ∀ r ∈ M, extStep ξ r ∈ M := fun ξ hξM r hrM => by
    have hP0 : Delta0Pred M (fun ρ =>
        ZFSet.pair (ρ 2) (ρ 0) ∈ c ∧
        (∀ a ∈ A, ¬ (a ⊆ ρ 2) ∧ ¬ (ρ 2 ⊆ a)) ∧
        (∀ η ∈ ρ 0, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 1 →
          ∀ a ∈ B, ¬ (a ⊆ ρ 2) ∧ ¬ (ρ 2 ⊆ a))) :=
      (Delta0Pred.pair_mem_const hTrans hNe hcM 2 0).and
        ((Delta0Pred.ball_const hTrans hAM
          ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 4)).not.and
           (Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 1)).not)).and
         (Delta0Pred.ball hTrans 0 (Delta0Pred.ball_const hTrans hPowT
           ((Delta0Pred.pair_mem hTrans hNe 1 0 3).imp
             (Delta0Pred.ball hTrans 0
               ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 6)).not.and
                (Delta0Pred.ball hTrans 5 (Delta0Pred.mem hNe 0 1)).not))))))
    have hP : Definable1 M (fun t => ZFSet.pair t ξ ∈ c ∧
        (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
        (∀ η ∈ ξ, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ r →
          ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) :=
      ((hP0.spec hξM).spec hrM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hTM
  let G := wfRecGraph extStep (aleph1In M)
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hStepDef aleph1In_mem
    have heq : G = restrict f (aleph1In M) := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨ξ, hξ, rfl⟩
        have hξd := haf.2.1.mem_trans hξ hdom
        exact ⟨haf.apply_eq hξd ▸ pair_apply_mem haf.1 hξd, ξ, hξ, wfRec extStep ξ, rfl⟩
      · rintro ⟨hzf, ξ, hξ, w, rfl⟩
        have hξd := haf.2.1.mem_trans hξ hdom
        exact ⟨ξ, hξ, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hξd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM aleph1In_mem
  have hwfMem : ∀ ξ ∈ aleph1In M, wfRec extStep ξ ∈ TransitiveModel.powersetIn M T := fun ξ hξ =>
    (TransitiveModel.mem_powersetIn hTM).mpr
      ⟨hTrans (ran_mem hGM_mem) (mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩⟩),
       by rw [wfRec_eq]; exact ZFSet.sep_subset⟩
  let A' := A ∪ ZFSet.sUnion (ran G)
  have hA'M : A' ∈ M := TransitiveModel.union_mem hAM (TransitiveModel.sUnion_mem (ran_mem hGM_mem))
  have hA'mem : ∀ x, x ∈ A' ↔ x ∈ A ∨ ∃ ξ ∈ aleph1In M, x ∈ wfRec extStep ξ := by
    intro x; rw [ZFSet.mem_union, ZFSet.mem_sUnion]; apply or_congr_right
    constructor
    · rintro ⟨B, hB, hxB⟩
      obtain ⟨ξ, hξB⟩ := mem_ran.mp hB
      obtain ⟨ξ', hξ', hp⟩ := mem_wfRecGraph.mp hξB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨ξ, hξ', hxB⟩
    · rintro ⟨ξ, hξ, hx⟩
      exact ⟨wfRec extStep ξ, mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩⟩, hx⟩
  refine ⟨A', hA'M, fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun x hx => ?_,
    fun x hx y hy hne hxy => ?_, fun t ht => ?_⟩
  · rcases (hA'mem x).mp hx with hxA | ⟨ξ, hξ, hxξ⟩
    · exact hAT hxA
    · exact ((TransitiveModel.mem_powersetIn hTM).mp (hwfMem ξ hξ)).2 hxξ
  · rcases (hA'mem x).mp hx with hxA | ⟨ξ₁, hξ₁, hx1⟩ <;>
    rcases (hA'mem y).mp hy with hyA | ⟨ξ₂, hξ₂, hy2⟩
    · exact hAanti x hxA y hyA hne hxy
    · rw [wfRec_eq] at hy2
      exact ((ZFSet.mem_sep.mp hy2).2.2.1 x hxA).1 hxy
    · rw [wfRec_eq] at hx1
      exact ((ZFSet.mem_sep.mp hx1).2.2.1 y hyA).2 hxy
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ₁)
          (isOrdinal_aleph1In.mem hξ₂) with hlt | rfl | hgt
      · rw [wfRec_eq] at hy2
        exact ((ZFSet.mem_sep.mp hy2).2.2.2 ξ₁ hlt (wfRec extStep ξ₁) (hwfMem ξ₁ hξ₁)
          (mem_wfRecGraph.mpr ⟨ξ₁, hlt, rfl⟩) x hx1).1 hxy
      · rw [wfRec_eq] at hx1 hy2
        exact hne (hcInj.2 x (hTB (ZFSet.mem_sep.mp hx1).1) y (hTB (ZFSet.mem_sep.mp hy2).1)
          ξ₁ hξ₁ (ZFSet.mem_sep.mp hx1).2.1 (ZFSet.mem_sep.mp hy2).2.1)
      · rw [wfRec_eq] at hx1
        exact ((ZFSet.mem_sep.mp hx1).2.2.2 ξ₂ hgt (wfRec extStep ξ₂) (hwfMem ξ₂ hξ₂)
          (mem_wfRecGraph.mpr ⟨ξ₂, hgt, rfl⟩) y hy2).2 hxy
  · -- Maximality: for `t ∈ T`, let `ξ = c(t) ∈ ω₁^M`. Either `t ∈ wfRec extStep ξ ⊆ A'` or some
    -- element of `A ∪ ⋃_{η ∈ ξ} wfRec extStep η ⊆ A'` is comparable with `t`!
    obtain ⟨ξ, htξ, _⟩ := hcInj.1.2 t (hTB ht)
    have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 htξ)).2
    by_cases hcomp : ∃ a ∈ A', a ⊆ t ∨ t ⊆ a
    · exact hcomp
    · push Not at hcomp
      refine ⟨t, (hA'mem t).mpr (Or.inr ⟨ξ, hξ1, ?_⟩), Or.inl fun _ h => h⟩
      rw [wfRec_eq]
      refine ZFSet.mem_sep.mpr ⟨ht, htξ,
        fun a ha => hcomp a ((hA'mem a).mpr (Or.inl ha)),
        fun η hη B _ hηB a haB => ?_⟩
      obtain ⟨η', hη'ξ, hp⟩ := mem_wfRecGraph.mp hηB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hcomp a ((hA'mem a).mpr (Or.inr ⟨η, isOrdinal_aleph1In.isTransitive.mem_trans hη'ξ hξ1,
        haB⟩))

/-- One closure step for the sealing club: for any `α ∈ ω₁^M`, find `β ∈ ω₁^M` above `α` closing
`c` and `A'` on `T_{<α}`. -/
private theorem sealing_step_exists {T c A' α : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') (hα1 : α ∈ aleph1In M) :
    ∃ β ∈ aleph1In M, α ∈ β ∧
      (∀ t ∈ T, dom t ∈ α → apply c t ∈ β) ∧
      (∀ t ∈ T, dom t ∈ α → ∃ a ∈ A', dom a ∈ β ∧ (a ⊆ t ∨ t ⊆ a)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let Tα := ZFSet.sep (fun t => dom t ∈ α) T
  have hTαEq : Tα = ZFSet.sep (fun t => ∃ β ∈ α, ZFSet.IsFunc β (zfNat.{u} 2) t) T := by
    ext t; simp only [Tα, ZFSet.mem_sep]; apply and_congr_right; intro ht
    obtain ⟨_, γ, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
    exact ⟨fun h => ⟨γ, (dom_eq_of_isFunc htF) ▸ h, htF⟩,
      fun ⟨β, hβ, hF⟩ => (dom_eq_of_isFunc hF).symm ▸ hβ⟩
  have hTαM : Tα ∈ M := by
    rw [hTαEq]
    have hP : Definable1 M (fun t => ∃ β ∈ α, ZFSet.IsFunc β (zfNat.{u} 2) t) :=
      (Delta0Pred.bex_const hTrans hαM (delta0Pred_isFunc h2M)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hTM
  let I₁ := ZFSet.sep (fun ξ => ∃ t ∈ Tα, ZFSet.pair t ξ ∈ c) (aleph1In M)
  have hI₁M : I₁ ∈ M := by
    have hP : Definable1 M (fun ξ => ∃ t ∈ Tα, ZFSet.pair t ξ ∈ c) :=
      (Delta0Pred.bex_const hTrans hTαM
        (Delta0Pred.pair_mem_const hTrans hNe hcM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hI₁Cnt : IsCountableIn M I₁ := by
    let f₁ := restrict c Tα
    have hf₁M : f₁ ∈ M := restrict_mem hcM hTαM
    refine isCountableIn_of_hasSurjectionIn hI₁M hTαM ⟨f₁, hf₁M, ⟨fun z hz => ?_, fun t ht => ?_⟩,
        fun ξ hξ => ?_⟩ hTcnt
    · obtain ⟨hzc, t, ht, ξ, rfl⟩ := mem_restrict.mp hz
      have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hzc)).2
      exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_sep.mpr ⟨hξ1, t, ht, hzc⟩⟩
    · obtain ⟨ξ, htξ, hu⟩ := hcInj.1.2 t (hTB (ZFSet.mem_sep.mp ht).1)
      refine ⟨ξ, mem_restrict.mpr ⟨htξ, t, ht, ξ, rfl⟩,
        fun ξ' hξ' => hu ξ' (mem_restrict.mp hξ').1⟩
    · obtain ⟨_, t, ht, htξ⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨t, ht, mem_restrict.mpr ⟨htξ, t, ht, ξ, rfl⟩⟩
  obtain ⟨β₁, hβ₁1, hβ₁bd⟩ := exists_bound_of_isCountableIn_aleph1 hI₁M ZFSet.sep_subset hI₁Cnt
  let GoodA : ZFSet.{u} → ZFSet.{u} → Prop := fun t a =>
    a ∈ A' ∧ (a ⊆ t ∨ t ⊆ a) ∧
    ∀ a' ∈ A', (a' ⊆ t ∨ t ⊆ a') →
      ∀ ξ' ∈ aleph1In M, ZFSet.pair a' ξ' ∈ c →
        ∀ ξ ∈ aleph1In M, ZFSet.pair a ξ ∈ c → ξ' ∉ ξ
  have hGoodADef : Delta0Pred M (fun ρ => GoodA (ρ 0) (ρ 1)) :=
    (Delta0Pred.mem_const hA'M 1).and
      (((Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).or
        (Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2))).and
       (Delta0Pred.ball_const hTrans hA'M
         (((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
           (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1))).imp
          (Delta0Pred.ball_const hTrans aleph1In_mem
            ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
              (Delta0Pred.ball_const hTrans aleph1In_mem
                ((Delta0Pred.pair_mem_const hTrans hNe hcM 4 0).imp
                  (Delta0Pred.mem hNe 1 0).not)))))))
  let I₂ := ZFSet.sep (fun γ => ∃ t ∈ Tα, ∃ a ∈ A',
      ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) (aleph1In M)
  have hI₂M : I₂ ∈ M := by
    have hP : Definable1 M (fun γ => ∃ t ∈ Tα, ∃ a ∈ A',
        ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) :=
      (Delta0Pred.bex_const hTrans hTαM (Delta0Pred.bex_const hTrans hA'M
        (((delta0Pred_isFunc h2M).reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
          (hGoodADef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hGoodAEx : ∀ t ∈ Tα, ∃ a ∈ A', GoodA t a := fun t ht => by
    have htT := (ZFSet.mem_sep.mp ht).1
    let R : Set Ordinal.{u} :=
      { d | ∃ a ∈ A', (a ⊆ t ∨ t ⊆ a) ∧ d = (apply c a).rank }
    have hRne : R.Nonempty :=
      let ⟨a, ha, hc⟩ := hA'Max.2.2 t htT; ⟨(apply c a).rank, a, ha, hc, rfl⟩
    obtain ⟨a₀, ha₀, hcmp₀, ha₀r⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    refine ⟨a₀, ha₀, ha₀, hcmp₀, fun a' ha' hcmp' ξ' _ h1' ξ _ h1 hlt => ?_⟩
    have hξ'eq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1'
    have hξeq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
      ⟨a', ha', hcmp', rfl⟩ (ha₀r ▸ hξ'eq ▸ hξeq ▸ ZFSet.rank_lt_of_mem hlt)
  have hGoodAUniq : ∀ t a₁ a₂, GoodA t a₁ → GoodA t a₂ → a₁ = a₂ := fun t a₁ a₂ h1 h2 => by
    obtain ⟨ξ1, hm1, _⟩ := hcInj.1.2 a₁ (hTB (hA'Max.1 h1.1))
    obtain ⟨ξ2, hm2, _⟩ := hcInj.1.2 a₂ (hTB (hA'Max.1 h2.1))
    have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm1)).2
    have hξ2 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm2)).2
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ1)
        (isOrdinal_aleph1In.mem hξ2) with hlt | heq | hgt
    · exact (h2.2.2 a₁ h1.1 h1.2.1 ξ1 hξ1 hm1 ξ2 hξ2 hm2 hlt).elim
    · exact hcInj.2 a₁ (hTB (hA'Max.1 h1.1)) a₂ (hTB (hA'Max.1 h2.1)) ξ2 hξ2 (heq ▸ hm1) hm2
    · exact (h1.2.2 a₂ h2.1 h2.2.1 ξ2 hξ2 hm2 ξ1 hξ1 hm1 hgt).elim
  have hI₂Cnt : IsCountableIn M I₂ := by
    let f₂ := ZFSet.sep (fun pr => ∃ t ∈ Tα, ∃ γ ∈ I₂, pr = ZFSet.pair t γ ∧
        ∃ a ∈ A', ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) (ZFSet.prod Tα I₂)
    have hf₂M : f₂ ∈ M := by
      have hP : Definable1 M (fun pr => ∃ t ∈ Tα, ∃ γ ∈ I₂, pr = ZFSet.pair t γ ∧
          ∃ a ∈ A', ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) :=
        (Delta0Pred.bex_const hTrans hTαM (Delta0Pred.bex_const hTrans hI₂M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.bex_const hTrans hA'M
              (((delta0Pred_isFunc h2M).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (hGoodADef.reindex (fun | 0 => 2 | 1 => 0 | n => n))))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTαM hI₂M)
    refine isCountableIn_of_hasSurjectionIn hI₂M hTαM
      ⟨f₂, hf₂M, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun γ hγ => ?_⟩ hTcnt
    · obtain ⟨a, ha, hga⟩ := hGoodAEx t ht
      obtain ⟨_, γ, hγ1, haF⟩ := ZFSet.mem_sep.mp (hTB (hA'Max.1 ha))
      have hγI : γ ∈ I₂ := ZFSet.mem_sep.mpr ⟨hγ1, t, ht, a, ha, haF, hga⟩
      refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hγI⟩,
          t, ht, γ, hγI, rfl, a, ha, haF, hga⟩, fun γ' hγ' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, a', _, ha'F, hga'⟩ := ZFSet.mem_sep.mp hγ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have haeq : a' = a := hGoodAUniq t a' a hga' hga
      rw [haeq] at ha'F
      exact (dom_eq_of_isFunc ha'F).symm.trans (dom_eq_of_isFunc haF)
    · obtain ⟨_, t, ht, a, ha, haF, hga⟩ := ZFSet.mem_sep.mp hγ
      exact ⟨t, ht, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hγ⟩, t, ht, γ, hγ, rfl, a, ha, haF, hga⟩⟩
  obtain ⟨β₂, hβ₂1, hβ₂bd⟩ := exists_bound_of_isCountableIn_aleph1 hI₂M ZFSet.sep_subset hI₂Cnt
  have hm1 : α ∪ β₁ ∈ aleph1In M := by
    rcases ord_union_eq_left_or_right (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ₁1) with ⟨h, _⟩ | ⟨h, _⟩
    · rw [h]; exact hα1
    · rw [h]; exact hβ₁1
  have hm2 : (α ∪ β₁) ∪ β₂ ∈ aleph1In M := by
    rcases ord_union_eq_left_or_right (isOrdinal_aleph1In.mem hm1)
        (isOrdinal_aleph1In.mem hβ₂1) with ⟨h, _⟩ | ⟨h, _⟩
    · rw [h]; exact hm1
    · rw [h]; exact hβ₂1
  let β := insert ((α ∪ β₁) ∪ β₂) ((α ∪ β₁) ∪ β₂)
  have hβ1 : β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 _ hm2
  have hle_m : ∀ x ∈ aleph1In M, x ⊆ (α ∪ β₁) ∪ β₂ → x ∈ β := fun x hx hsub => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hx)
        (isOrdinal_aleph1In.mem hm2) with hlt | rfl | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
  refine ⟨β, hβ1,
    hle_m α hα1 fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))),
    fun t ht hdt => ?_, fun t ht hdt => ?_⟩
  · have hctI : apply c t ∈ I₁ := ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hcInj.1 (hTB ht), t, ZFSet.mem_sep.mpr ⟨ht, hdt⟩,
        pair_apply_mem (isFunction_of_isFunc hcInj.1) ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB ht)⟩
    have hctβ₁ : apply c t ∈ β₁ := hβ₁bd _ hctI
    have hβ₁m : β₁ ⊆ (α ∪ β₁) ∪ β₂ := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
    exact ZFSet.mem_insert_of_mem _ (hβ₁m hctβ₁)
  · obtain ⟨a, ha, hga⟩ := hGoodAEx t (ZFSet.mem_sep.mpr ⟨ht, hdt⟩)
    obtain ⟨_, γ, hγ1, haF⟩ := ZFSet.mem_sep.mp (hTB (hA'Max.1 ha))
    have hγβ₂ : γ ∈ β₂ := hβ₂bd γ (ZFSet.mem_sep.mpr ⟨hγ1, t, ZFSet.mem_sep.mpr ⟨ht, hdt⟩,
      a, ha, haF, hga⟩)
    exact ⟨a, ha, (dom_eq_of_isFunc haF).symm ▸
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hγβ₂)), hga.2.1⟩

/-- Closure relation for one step of the sealing-club recursion. -/
private def SealingClose (M : Set ZFSet.{u}) [TransitiveModel M]
    (T c A' α β : ZFSet.{u}) : Prop :=
  β ∈ aleph1In M ∧ α ∈ β ∧
  (∀ t ∈ T, dom t ∈ α → apply c t ∈ β) ∧
  (∀ t ∈ T, dom t ∈ α → ∃ a ∈ A', dom a ∈ β ∧ (a ⊆ t ∨ t ⊆ a))

/-- Recursion step for iterating `SealingClose` `ω` times. -/
private def sealingNextStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (T c A' α₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then α₀
  else if h : ∃ k ∈ n, n = insert k k ∧ ∃ β ∈ aleph1In M,
      (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ r → SealingClose M T c A' α β) ∧
      ∀ β' ∈ β, ¬ (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ r → SealingClose M T c A' α β') then
    h.choose_spec.2.2.choose
  else ∅

/-- Definability of `sealingNextStep`. -/
private theorem definable3_sealingNextStep {T c A' α₀ : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') (hα₀M : α₀ ∈ M) :
    Definable3 M (fun n r y => y = sealingNextStep M T c A' α₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hDomIn : ∀ i j, Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ j, ZFSet.IsFunc β (zfNat.{u} 2) (ρ i)) := fun i j =>
    Delta0Pred.bex hTrans j ((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => i + 1 | n => n))
  have hCloseDef : Delta0Pred M (fun ρ => SealingClose M T c A' (ρ 0) (ρ 1)) := by
    have hRaw : Delta0Pred M (fun ρ =>
        ρ 1 ∈ aleph1In M ∧ ρ 0 ∈ ρ 1 ∧
        (∀ t ∈ T, (∃ γ ∈ ρ 0, ZFSet.IsFunc γ (zfNat.{u} 2) t) →
          ∃ ξ ∈ ρ 1, ZFSet.pair t ξ ∈ c) ∧
        (∀ t ∈ T, (∃ γ ∈ ρ 0, ZFSet.IsFunc γ (zfNat.{u} 2) t) →
          ∃ a ∈ A', (∃ γ ∈ ρ 1, ZFSet.IsFunc γ (zfNat.{u} 2) a) ∧ (a ⊆ t ∨ t ⊆ a))) :=
      (Delta0Pred.mem_const aleph1In_mem 1).and
        ((Delta0Pred.mem hNe 0 1).and
          ((Delta0Pred.ball_const hTrans hTM
            ((hDomIn 0 1).imp
              (Delta0Pred.bex hTrans 2 (Delta0Pred.pair_mem_const hTrans hNe hcM 1 0)))).and
           (Delta0Pred.ball_const hTrans hTM
            ((hDomIn 0 1).imp
              (Delta0Pred.bex_const hTrans hA'M
                ((hDomIn 0 3).and
                  ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
                   (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)))))))))
    have hDomIff : ∀ t ∈ T, ∀ x : ZFSet.{u},
        (∃ γ ∈ x, ZFSet.IsFunc γ (zfNat.{u} 2) t) ↔ dom t ∈ x :=
      fun t ht x => by
        obtain ⟨_, δ, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
        exact ⟨fun ⟨γ, hγ, hF⟩ => by rw [dom_eq_of_isFunc hF]; exact hγ,
          fun h => ⟨δ, (dom_eq_of_isFunc htF) ▸ h, htF⟩⟩
    exact hRaw.of_iff fun ρ _ => and_congr_right fun _ => and_congr_right fun _ => and_congr
      (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
        ⟨fun ⟨ξ, hξ, hm⟩ => (apply_eq_of_mem (isFunction_of_isFunc hcInj.1) hm) ▸ hξ,
         fun h => ⟨apply c t, h, pair_apply_mem (isFunction_of_isFunc hcInj.1)
           ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB ht)⟩⟩)
      (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
        (exists_congr fun a => and_congr_right fun ha =>
          and_congr_left fun _ => hDomIff a (hA'Max.1 ha) (ρ 1)))
  have hC0 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = α₀) :=
    (Delta0Pred.isEmpty hTrans hNe 0).and (Delta0Pred.eq_const hα₀M 2)
  have hAllC : Delta0Pred M (fun ρ =>
      ∀ α ∈ aleph1In M, ZFSet.pair (ρ 1) α ∈ ρ 2 → SealingClose M T c A' α (ρ 0)) :=
    Delta0Pred.ball_const hTrans aleph1In_mem
      ((Delta0Pred.pair_mem hTrans hNe 2 0 3).imp
        (hCloseDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)))
  have hMinC : Delta0Pred M (fun ρ =>
      ρ 0 ∈ aleph1In M ∧
      (∀ α ∈ aleph1In M, ZFSet.pair (ρ 1) α ∈ ρ 2 → SealingClose M T c A' α (ρ 0)) ∧
      ∀ β' ∈ ρ 0, ¬ (∀ α ∈ aleph1In M, ZFSet.pair (ρ 1) α ∈ ρ 2 → SealingClose M T c A' α β')) :=
    (Delta0Pred.mem_const aleph1In_mem 0).and
      (hAllC.and (Delta0Pred.ball hTrans 0
        (hAllC.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).not))
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        ρ 2 ∈ aleph1In M ∧
        (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α (ρ 2)) ∧
        ∀ β' ∈ ρ 2, ¬ (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α β')) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
        (hMinC.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | n => n))))
  have hC2 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ (¬ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ β ∈ aleph1In M,
        (β ∈ aleph1In M ∧
          (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α β) ∧
          ∀ β' ∈ β, ¬ (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α β'))) ∧
      ρ 2 = ∅) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (((Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
          (Delta0Pred.bex_const hTrans aleph1In_mem
            (hMinC.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n))))).not).and
        (Delta0Pred.isEmpty hTrans hNe 2))
  refine ((hC0.or hC1).or hC2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [sealingNextStep]
  split_ifs with h0 h1
  · constructor
    · rintro ((⟨_, hy⟩ | ⟨hne, _⟩) | ⟨hne, _⟩)
      · exact hy
      · exact (hne h0).elim
      · exact (hne h0).elim
    · intro hy; left; left; exact ⟨h0, hy⟩
  · obtain ⟨hk, hkeq, hbc⟩ := h1.choose_spec
    obtain ⟨hb1, hba, hbmin⟩ := hbc.choose_spec
    constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k', hk', hk'eq, hy1, hya, hymin⟩) | ⟨_, hno, _⟩)
      · exact (h0 heq0).elim
      · have hkEq : k' = h1.choose := by
          rcases ZFSet.mem_insert_iff.mp (by rw [← hkeq]; exact hk') with h | h
          · exact h
          · rcases ZFSet.mem_insert_iff.mp (by rw [← hk'eq]; exact hk) with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        rw [hkEq] at hya hymin
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hy1)
            (isOrdinal_aleph1In.mem hb1) with hlt | heq | hgt
        · exact (hbmin _ hlt hya).elim
        · exact heq
        · exact (hymin _ hgt hba).elim
      · exact (hno ⟨h1.choose, hk, hkeq, hbc.choose, hb1, hb1, hba, hbmin⟩).elim
    · intro hy; rw [hy]; left; right; exact ⟨h0, h1.choose, hk, hkeq, hb1, hba, hbmin⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k, hk, hkeq, hb1, hba, hbmin⟩) | ⟨_, _, hy⟩)
      · exact (h0 heq0).elim
      · exact (h1 ⟨k, hk, hkeq, ρ 2, hb1, hba, hbmin⟩).elim
      · exact hy
    · intro hy; right
      exact ⟨h0, fun ⟨k, hk, hkeq, β, hβ1, _, hba, hbmin⟩ =>
        h1 ⟨k, hk, hkeq, β, hβ1, hba, hbmin⟩, hy⟩

/-- Unboundedness of the sealing club via `ω`-iteration of `sealing_step_exists`. -/
private theorem sealing_club_unbounded {T c A' α₀ : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') (hα₀1 : α₀ ∈ aleph1In M) :
    ∃ lam ∈ aleph1In M, α₀ ∈ lam ∧ IsLimitOrdinal lam ∧
      (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
      (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hα₀M : α₀ ∈ M := hTrans aleph1In_mem hα₀1
  let nextStep := sealingNextStep M T c A' α₀
  have hGM : ∀ n ∈ M, ∀ r ∈ M, nextStep n r ∈ M := fun _ _ _ _ => by
    dsimp only [nextStep, sealingNextStep]; split_ifs with h0 h1
    · exact hα₀M
    · exact hTrans aleph1In_mem h1.choose_spec.2.2.choose_spec.1
    · exact TransitiveModel.empty_mem M
  have hStepDef := definable3_sealingNextStep hTM hTB hcM hcInj hA'M hA'Max hα₀M
  let G := wfRecGraph nextStep ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hStepDef hW
    have heq : G = restrict f ZFSet.omega := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec nextStep n, rfl⟩
      · rintro ⟨hzf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hSeq : ∀ n : ℕ, wfRec nextStep (zfNat.{u} n) ∈ aleph1In M ∧
      (n = 0 → wfRec nextStep (zfNat.{u} n) = α₀) ∧
      ∀ k, n = k + 1 →
        SealingClose M T c A' (wfRec nextStep (zfNat.{u} k)) (wfRec nextStep (zfNat.{u} n)) := by
    intro n; induction n with
    | zero =>
      have h0eq : wfRec nextStep (zfNat.{u} 0) = α₀ := by
        change wfRec nextStep ∅ = α₀; rw [wfRec_eq]; dsimp only [nextStep, sealingNextStep]; simp
      rw [h0eq]; exact ⟨hα₀1, fun _ => rfl, fun k hk => by omega⟩
    | succ k ih =>
      obtain ⟨hk1, _, _⟩ := ih
      obtain ⟨β₀, hβ₀1, hβ₀c⟩ :=
        sealing_step_exists hTM hTB (hTcnt _ hk1) hcM hcInj hA'M hA'Max hk1
      let R : Set Ordinal.{u} :=
        { d | ∃ β ∈ aleph1In M,
            SealingClose M T c A' (wfRec nextStep (zfNat.{u} k)) β ∧ d = β.rank }
      have hRne : R.Nonempty := ⟨β₀.rank, β₀, hβ₀1, ⟨hβ₀1, hβ₀c⟩, rfl⟩
      obtain ⟨β₁, hβ₁1, hβ₁c, hβ₁r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hne0 : zfNat.{u} (k + 1) ≠ ∅ := fun h => by
        have hm : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
        exact ZFSet.notMem_empty _ (h ▸ hm)
      have hex1 : ∃ m ∈ zfNat.{u} (k + 1), zfNat.{u} (k + 1) = insert m m ∧
          ∃ β ∈ aleph1In M,
            (∀ α ∈ aleph1In M, ZFSet.pair m α ∈ wfRecGraph nextStep (zfNat.{u} (k + 1)) →
              SealingClose M T c A' α β) ∧
            ∀ β' ∈ β, ¬ (∀ α ∈ aleph1In M,
              ZFSet.pair m α ∈ wfRecGraph nextStep (zfNat.{u} (k + 1)) →
              SealingClose M T c A' α β') := by
        refine ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl, β₁, hβ₁1, fun α _ hm => ?_,
          fun β' hβ' h => ?_⟩
        · obtain ⟨m', _, hp⟩ := mem_wfRecGraph.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hβ₁c
        · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
            ⟨β', isOrdinal_aleph1In.isTransitive.mem_trans hβ' hβ₁1,
              h _ hk1 (mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩), rfl⟩
            (hβ₁r ▸ ZFSet.rank_lt_of_mem hβ')
      have heval : SealingClose M T c A'
          (wfRec nextStep (zfNat.{u} k)) (wfRec nextStep (zfNat.{u} (k + 1))) := by
        have hmEq : hex1.choose = zfNat.{u} k := by
          rcases ZFSet.mem_insert_iff.mp hex1.choose_spec.1 with h | h
          · exact h
          · have hm' : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
            rw [hex1.choose_spec.2.1] at hm'
            rcases ZFSet.mem_insert_iff.mp hm' with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        have hStep : SealingClose M T c A' (wfRec nextStep (zfNat.{u} k))
            (nextStep (zfNat.{u} (k + 1)) (wfRecGraph nextStep (zfNat.{u} (k + 1)))) := by
          have hmem : ZFSet.pair hex1.choose (wfRec nextStep (zfNat.{u} k)) ∈
              wfRecGraph nextStep (zfNat.{u} (k + 1)) := by
            rw [hmEq]; exact mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
          have hres := hex1.choose_spec.2.2.choose_spec.2.1 _ hk1 hmem
          have hEq : nextStep (zfNat.{u} (k + 1)) (wfRecGraph nextStep (zfNat.{u} (k + 1))) =
              hex1.choose_spec.2.2.choose := by
            open Classical in
            change (if zfNat.{u} (k + 1) = ∅ then α₀ else if h : _ then _ else ∅) = _
            simp only [hne0, ↓reduceIte, hex1, ↓reduceDIte]
          exact hEq ▸ hres
        rw [wfRec_eq (G := nextStep) (x := zfNat.{u} (k + 1))]; exact hStep
      exact ⟨heval.1, fun h => by omega, fun k' hk' => by
        obtain rfl : k' = k := Nat.succ.inj hk'.symm; exact heval⟩
  let lam := ZFSet.sUnion (ran G)
  have hranSub : ran G ⊆ aleph1In M := fun y hy => by
    obtain ⟨n, hn⟩ := mem_ran.mp hy; obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    exact (hSeq k).1
  have hranCnt : IsCountableIn M (ran G) := by
    have hGFn : IsFunction G :=
      ⟨fun z hz => let ⟨n, _, h⟩ := mem_wfRecGraph.mp hz; h ▸ ⟨n, _, rfl⟩,
       fun a b₁ b₂ h1 h2 => by
         obtain ⟨_, _, h1⟩ := mem_wfRecGraph.mp h1; obtain ⟨_, _, h2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl⟩
    refine isCountableIn_of_hasSurjectionIn (ran_mem hGM_mem) hW
      ⟨G, hGM_mem, ⟨fun z hz => ?_, fun n hn => ?_⟩, fun y hy => ?_⟩ (hasInjectionIn_refl hW)
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩⟩
    · exact ⟨wfRec nextStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩,
        fun y hy => hGFn.2 n y (wfRec nextStep n) hy (mem_wfRecGraph.mpr ⟨n, hn, rfl⟩)⟩
    · obtain ⟨n, hn⟩ := mem_ran.mp hy; obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨n, hn'w, hn⟩
  have hlamOrd : ZFSet.IsOrdinal lam := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨a, ha, (isOrdinal_aleph1In.mem (hranSub ha)).isTransitive.mem_trans hy hxa⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph1In.mem (hranSub ha)).mem hxa
  have hlam1 : lam ∈ aleph1In M := by
    obtain ⟨β, hβ1, hbd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hGM_mem) hranSub hranCnt
    have hsub : lam ⊆ β := fun x hx =>
      let ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      (isOrdinal_aleph1In.mem hβ1).isTransitive.mem_trans hxa (hbd a ha)
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · exact isOrdinal_aleph1In.isTransitive.mem_trans hlt hβ1
    · exact hβ1
    · exact (ZFSet.mem_irrefl β (hsub hgt)).elim
  have hInRan : ∀ k : ℕ, wfRec nextStep (zfNat.{u} k) ∈ ran G := fun k =>
    mem_ran.mpr ⟨zfNat.{u} k, mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_omega k, rfl⟩⟩
  have hα₀lam : α₀ ∈ lam := ZFSet.mem_sUnion.mpr
    ⟨wfRec nextStep (zfNat.{u} 1), hInRan 1, (hSeq 0).2.1 rfl ▸ (hSeq 1).2.2 0 rfl |>.2.1⟩
  have hlamLim : IsLimitOrdinal lam := by
    refine ⟨hlamOrd, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hα₀lam), fun β hβ => ?_⟩
    obtain ⟨a, ha, hβa⟩ := ZFSet.mem_sUnion.mp hβ; obtain ⟨n, hn⟩ := mem_ran.mp ha
    obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    have h1 := ((hSeq (k + 1)).2.2 k rfl).2.1
    have hs : insert β β ∈ wfRec nextStep (zfNat.{u} (k + 1)) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hlamOrd.mem hβ))
          (isOrdinal_aleph1In.mem (hSeq (k + 1)).1) with hlt | heq | hgt
      · exact hlt
      · exfalso; have h1' : wfRec nextStep (zfNat.{u} k) ∈ insert β β := heq ▸ h1
        rcases ZFSet.mem_insert_iff.mp h1' with h | h
        · exact ZFSet.mem_irrefl _ (h ▸ hβa)
        · exact ZFSet.mem_asymm hβa h
      · exfalso; rcases ZFSet.mem_insert_iff.mp hgt with h | h
        · exact ZFSet.mem_asymm h1 (h ▸ hβa)
        · exact ZFSet.mem_asymm h1
            ((isOrdinal_aleph1In.mem (hSeq k).1).isTransitive.mem_trans h hβa)
    exact ZFSet.mem_sUnion.mpr ⟨wfRec nextStep (zfNat.{u} (k + 1)), hInRan (k + 1), hs⟩
  refine ⟨lam, hlam1, hα₀lam, hlamLim, fun t ht hdt => ?_, fun t ht hdt => ?_⟩
  · obtain ⟨a, ha, hdta⟩ := ZFSet.mem_sUnion.mp hdt; obtain ⟨n, hn⟩ := mem_ran.mp ha
    obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    exact ZFSet.mem_sUnion.mpr ⟨wfRec nextStep (zfNat.{u} (k + 1)), hInRan (k + 1),
      ((hSeq (k + 1)).2.2 k rfl).2.2.1 t ht hdta⟩
  · obtain ⟨a, ha, hdta⟩ := ZFSet.mem_sUnion.mp hdt; obtain ⟨n, hn⟩ := mem_ran.mp ha
    obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    obtain ⟨u, huA', hdu, hcmp⟩ := ((hSeq (k + 1)).2.2 k rfl).2.2.2 t ht hdta
    exact ⟨u, huA', ZFSet.mem_sUnion.mpr
      ⟨wfRec nextStep (zfNat.{u} (k + 1)), hInRan (k + 1), hdu⟩, hcmp⟩

/-- Club of limit ordinals `lam ∈ ω₁^M` closed under `c` and under a maximal antichain `A'`. -/
theorem exists_sealing_club {T c A' : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') :
    let C := ZFSet.sep (fun lam => IsLimitOrdinal lam ∧
      (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
      (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  intro C
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hDomIn : ∀ i j, Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ j, ZFSet.IsFunc β (zfNat.{u} 2) (ρ i)) := fun i j =>
    Delta0Pred.bex hTrans j ((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => i + 1 | n => n))
  have hLim : Delta0Pred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hTrans hNe 0).and
      ((Delta0Pred.isEmpty hTrans hNe 0).not.and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))).of_iff fun ρ _ =>
      and_congr_right fun _ => and_congr_right fun _ =>
        forall_congr' fun β => imp_congr_right fun _ =>
          ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  have hCM : C ∈ M := by
    have hP0 : Definable1 M (fun lam => IsLimitOrdinal lam ∧
        (∀ t ∈ T, (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) →
          ∃ ξ ∈ lam, ZFSet.pair t ξ ∈ c) ∧
        (∀ t ∈ T, (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) →
          ∃ a ∈ A', (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) a) ∧ (a ⊆ t ∨ t ⊆ a))) :=
      (hLim.and
        ((Delta0Pred.ball_const hTrans hTM
          ((hDomIn 0 1).imp
            (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hcM 1 0)))).and
         (Delta0Pred.ball_const hTrans hTM
          ((hDomIn 0 1).imp
            (Delta0Pred.bex_const hTrans hA'M
              ((hDomIn 0 2).and
                ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
                 (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1))))))))).toDefinable
    have hDomIff : ∀ t ∈ T, ∀ lam : ZFSet.{u},
        (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) ↔ dom t ∈ lam :=
      fun t ht lam => by
        obtain ⟨_, α, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
        have hEq := dom_eq_of_isFunc htF
        exact ⟨fun ⟨β, hβ, hF⟩ => by rw [dom_eq_of_isFunc hF]; exact hβ,
          fun h => ⟨α, hEq ▸ h, htF⟩⟩
    have hP : Definable1 M (fun lam => IsLimitOrdinal lam ∧
        (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
        (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) :=
      hP0.of_iff fun ρ _ => and_congr_right fun _ => and_congr
        (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
          ⟨fun ⟨ξ, hξ, hm⟩ => (apply_eq_of_mem (isFunction_of_isFunc hcInj.1) hm) ▸ hξ,
           fun h => ⟨apply c t, h, pair_apply_mem (isFunction_of_isFunc hcInj.1)
             ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB ht)⟩⟩)
        (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
          (exists_congr fun a => and_congr_right fun ha =>
            and_congr_left fun _ => hDomIff a (hA'Max.1 ha) (ρ 0)))
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  refine ⟨hCM, ZFSet.sep_subset, fun α₀ hα₀1 => ?_, fun lam hlam1 hne hlim => ?_⟩
  · obtain ⟨lam, hlam1, hα₀lam, hlamLim, hcCl, hA'Cl⟩ :=
      sealing_club_unbounded hTM hTB hTcnt hcM hcInj hA'M hA'Max hα₀1
    exact ⟨lam, ZFSet.mem_sep.mpr ⟨hlam1, hlamLim, hcCl, hA'Cl⟩, hα₀lam⟩
  · refine ZFSet.mem_sep.mpr ⟨hlam1, ⟨isOrdinal_aleph1In.mem hlam1, hne, fun β hβ => ?_⟩,
      fun t ht hdt => ?_, fun t ht hdt => ?_⟩
    · obtain ⟨γ, hγC, hβγ, hγlam⟩ := hlim β hβ
      exact (isOrdinal_aleph1In.mem hlam1).isTransitive.mem_trans
        ((ZFSet.mem_sep.mp hγC).2.1.2.2 β hβγ) hγlam
    · obtain ⟨γ, hγC, hdtγ, hγlam⟩ := hlim (dom t) hdt
      exact (isOrdinal_aleph1In.mem hlam1).isTransitive.mem_trans
        ((ZFSet.mem_sep.mp hγC).2.2.1 t ht hdtγ) hγlam
    · obtain ⟨γ, hγC, hdtγ, hγlam⟩ := hlim (dom t) hdt
      obtain ⟨a, ha, hdaγ, hcmp⟩ := (ZFSet.mem_sep.mp hγC).2.2.2 t ht hdtγ
      exact ⟨a, ha, (isOrdinal_aleph1In.mem hlam1).isTransitive.mem_trans hdaγ hγlam, hcmp⟩

end TopologyByExample.Forcing
