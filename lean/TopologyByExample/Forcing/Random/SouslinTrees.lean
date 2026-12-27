/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Random forcing keeps Souslin trees

For every sequence of `ω₁` conditions some fixed bound is exceeded by the measures of uncountably
many of them, and among these the number of pairwise incompatible conditions is bounded. Hence
random forcing preserves normal binary Souslin trees.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomSouslin

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `rndHasK M κ p (zfNat k)` implies `p = (e, T)` with `rndMeas T ≥ 1 / (k + 1)`. -/
private theorem rndHasK_implies_meas {κ p : ZFSet.{u}} {k : ℕ}
    (hK : rndHasK M κ p (zfNat.{u} k)) :
    ∃ e T, p = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨e, _, T, hTT, hEq, hAll⟩ := hK
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  refine ⟨e, T, hEq, le_rndMeas_iff.mpr fun n => ?_⟩
  have hInjN : HasInjectionIn M (rndLevel (zfNat.{u} n))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) := by
    obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem hB hWSetM)).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨s, hsB, y, _, rfl, hDomS, a, _, t, htT, rfl, hak, hDomT⟩ := hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hak.symm,
          ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
    · obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨y, hyW, hsy⟩ := hC2 s hsB hDomS
      refine ⟨y, hsy, fun y' hy' => ?_⟩
      obtain ⟨_, _, y'', hy''W, hp, _⟩ := hC1 _ hy'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 s hsB y' hy''W y hyW hy' hsy
    · obtain ⟨s₁', hs₁'B, y', hy'W, hp1, _⟩ := hC1 _ h1
      obtain ⟨s₂', hs₂'B, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 s₁ hs₁'B s₂ hs₂'B y hy'W h1 h2
  have hCard := (rnd_level_inj_iff (M := M) hTM k n).mp hInjN
  unfold rndDensity
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hR : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
    exact_mod_cast hCard
  push_cast at hR; linarith

/-- Let `poset` be any forcing poset and `F : ω₁ × T → antichainsIn M poset` a function in `M`. If
for each `α ∈ ω₁` there are `p ≤ p₀` and `t ∈ T` with `p` below a member of `F(α, t)`, then some
functions `f : ω₁ → P` and `h : ω₁ → T` in `M` choose such `p` and `t`. -/
private theorem souslin_pick_general (poset : ForcingPoset M) {T F p₀ : ZFSet.{u}}
    (hTM : T ∈ M) (hFM : F ∈ M) (hp₀M : p₀ ∈ M)
    (hFFunc : ZFSet.IsFunc (ZFSet.prod (aleph1In M) T) (antichainsIn M poset) F)
    (hExPick : ∀ α ∈ aleph1In M, ∃ p ∈ poset.P, ∃ t ∈ T, ZFSet.pair p p₀ ∈ poset.le ∧
      ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le) :
    ∃ f ∈ M, ZFSet.IsFunc (aleph1In M) poset.P f ∧
    ∃ h ∈ M, ZFSet.IsFunc (aleph1In M) T h ∧
      ∀ α ∈ aleph1In M, ZFSet.pair (apply f α) p₀ ∈ poset.le ∧
        ∃ q ∈ apply F (ZFSet.pair α (apply h α)), ZFSet.pair (apply f α) q ∈ poset.le := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPTM : ZFSet.prod poset.P T ∈ M := TransitiveModel.prod_mem poset.P_mem hTM
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPTM
  have hGoodIff : ∀ α ∈ aleph1In M, ∀ p ∈ poset.P, ∀ t ∈ T,
      (ZFSet.pair p p₀ ∈ poset.le ∧ ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le) ↔
      (ZFSet.pair p p₀ ∈ poset.le ∧ ∃ A ∈ ran F,
        (∃ u ∈ ZFSet.prod (aleph1In M) T, u = ZFSet.pair α t ∧ ZFSet.pair u A ∈ F) ∧
        ∃ q ∈ A, ZFSet.pair p q ∈ poset.le) := by
    intro α hα p _ t ht
    have hαt : ZFSet.pair α t ∈ ZFSet.prod (aleph1In M) T := ZFSet.pair_mem_prod.mpr ⟨hα, ht⟩
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hαt)
    refine and_congr_right fun _ => ⟨fun ⟨q, hq, hpq⟩ =>
      ⟨apply F (ZFSet.pair α t), mem_ran.mpr ⟨_, hPairF⟩, ⟨_, hαt, rfl, hPairF⟩, q, hq, hpq⟩,
      fun ⟨A, _, ⟨_, _, rfl, huA⟩, q, hq, hpq⟩ =>
        ⟨q, ((isFunction_of_isFunc hFFunc).2 _ A _ huA hPairF) ▸ hq, hpq⟩⟩
  let Good (α p t : ZFSet.{u}) : Prop :=
    ZFSet.pair p p₀ ∈ poset.le ∧ ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le
  let sel := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ z ∈ ZFSet.prod poset.P T,
      pr = ZFSet.pair α z ∧ ∃ p ∈ poset.P, ∃ t ∈ T, z = ZFSet.pair p t ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ z ∈ e ∧ Good α p t ∧
        ∀ ξ' ∈ ξ, ∀ z' ∈ ZFSet.prod poset.P T, ZFSet.pair ξ' z' ∈ e →
          ∀ p' ∈ poset.P, ∀ t' ∈ T, z' = ZFSet.pair p' t' → ¬ Good α p' t')
    (ZFSet.prod (aleph1In M) (ZFSet.prod poset.P T))
  have hSelM : sel ∈ M := by
    let goodRaw (iα ip it ip0 ile iF iW1T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ ip) (ρ ip0) ∈ ρ ile ∧ ∃ A ∈ ran (ρ iF),
          (∃ u ∈ ρ iW1T, u = ZFSet.pair (ρ iα) (ρ it) ∧ ZFSet.pair u A ∈ ρ iF) ∧
          ∃ q ∈ A, ZFSet.pair (ρ ip) q ∈ ρ ile) :=
      (PureDelta0.pair_mem ip ip0 ile).and (PureDelta0.bex_ran iF
        ((PureDelta0.bex (iW1T + 1) ((PureDelta0.isPair (iα + 2) (it + 2) 0).and
          (PureDelta0.pair_mem 0 1 (iF + 2)))).and
         (PureDelta0.bex 0 (PureDelta0.pair_mem (ip + 2) 0 (ile + 2)))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair α z ∧ ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, z = ZFSet.pair p t ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
            (ZFSet.pair p (ρ 7) ∈ ρ 8 ∧ ∃ A ∈ ran (ρ 9),
              (∃ u ∈ ρ 10, u = ZFSet.pair α t ∧ ZFSet.pair u A ∈ ρ 9) ∧
              ∃ q ∈ A, ZFSet.pair p q ∈ ρ 8) ∧
            ∀ ξ' ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair ξ' z' ∈ ρ 6 →
              ∀ p' ∈ ρ 3, ∀ t' ∈ ρ 4, z' = ZFSet.pair p' t' →
                ¬ (ZFSet.pair p' (ρ 7) ∈ ρ 8 ∧ ∃ A ∈ ran (ρ 9),
                  (∃ u ∈ ρ 10, u = ZFSet.pair α t' ∧ ZFSet.pair u A ∈ ρ 9) ∧
                  ∃ q ∈ A, ZFSet.pair p' q ∈ ρ 8)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
            ((goodRaw 4 2 1 12 13 14 15).and
             (PureDelta0.ball 0 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 13).imp
               (PureDelta0.ball 10 (PureDelta0.ball 12 ((PureDelta0.isPair 1 0 2).imp
                 (goodRaw 8 1 0 16 17 18 19).not))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ZFSet.prod poset.P T, poset.P, T, γ, e, p₀, poset.le, F,
       ZFSet.prod (aleph1In M) T]
      (by simp [h1M, hPTM, poset.P_mem, hTM, hγM, heM, hp₀M, poset.le_mem, hFM,
        TransitiveModel.prod_mem h1M hTM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun hα => exists_congr fun z =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun hp => exists_congr fun t => and_congr_right fun ht =>
        and_congr_right fun _ => exists_congr fun ξ => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr (hGoodIff α hα p hp t ht).symm
          (forall_congr' fun ξ' => imp_congr_right fun _ => forall_congr' fun z' =>
            imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun p' =>
              imp_congr_right fun hp' => forall_congr' fun t' => imp_congr_right fun ht' =>
                imp_congr_right fun _ => not_congr (hGoodIff α hα p' hp' t' ht').symm))
      (TransitiveModel.prod_mem h1M hPTM)
  have hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P T) sel := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    let SRk : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, ZFSet.rank ξ = rk ∧ ∃ p ∈ poset.P, ∃ t ∈ T,
        ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ Good α p t }
    have hNonempty : SRk.Nonempty := by
      obtain ⟨p, hpP, t, htT, hG⟩ := hExPick α hα
      obtain ⟨ξ, hξγ, heξ⟩ := heSurj (ZFSet.pair p t) (ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩)
      exact ⟨ZFSet.rank ξ, ξ, hξγ, rfl, p, hpP, t, htT, heξ, hG⟩
    obtain ⟨ξ, hξγ, hξrk, p, hpP, t, htT, heξ, hG⟩ :=
      WellFounded.min_mem Ordinal.lt_wf SRk hNonempty
    have hMin : ∀ ξ' ∈ ξ, ∀ z' ∈ ZFSet.prod poset.P T, ZFSet.pair ξ' z' ∈ e →
        ∀ p' ∈ poset.P, ∀ t' ∈ T, z' = ZFSet.pair p' t' → ¬ Good α p' t' := by
      intro ξ' hξ' z' _ heξ' p' hp' t' ht' rfl hG'
      exact WellFounded.not_lt_min Ordinal.lt_wf SRk
        ⟨ξ', hγOrd.isTransitive ξ hξγ hξ', rfl, p', hp', t', ht', heξ', hG'⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨ZFSet.pair p t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩⟩, α, hα, ZFSet.pair p t,
      ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, p, hpP, t, htT, rfl, ξ, hξγ, heξ, hG, hMin⟩,
      fun z' hz' => ?_⟩
    obtain ⟨_, _, _, _, hz'PT, hp', p', hp'P, t', ht'T, rfl, ξ', hξ'γ, heξ', hG', hMin'⟩ :=
      ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt _ hz'PT heξ' p' hp'P t' ht'T rfl hG').elim
    · exact (isFunction_of_isFunc heFunc).2 ξ _ _ (heq ▸ heξ') heξ
    · exact (hMin' ξ hgt _ (ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩) heξ p hpP t htT rfl hG).elim
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P, pr = ZFSet.pair α p ∧
      ∃ t ∈ T, ∃ z ∈ ZFSet.prod poset.P T, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ sel)
    (ZFSet.prod (aleph1In M) poset.P)
  let h := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ t ∈ T, pr = ZFSet.pair α t ∧
      ∃ p ∈ poset.P, ∃ z ∈ ZFSet.prod poset.P T, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ sel)
    (ZFSet.prod (aleph1In M) T)
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair α p ∧
          ∃ t ∈ ρ 3, ∃ z ∈ ρ 4, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, T, ZFSet.prod poset.P T, sel]
      (by simp [h1M, poset.P_mem, hTM, hPTM, hSelM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem h1M poset.P_mem)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair α t ∧
          ∃ p ∈ ρ 3, ∃ z ∈ ρ 4, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T, poset.P, ZFSet.prod poset.P T, sel]
      (by simp [h1M, hTM, poset.P_mem, hPTM, hSelM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hTM)
  have hfFunc : ZFSet.IsFunc (aleph1In M) poset.P f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨z, hαz, hU⟩ := hSelFunc.2 α hα
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαz)).2
    refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpP⟩, α, hα, p, hpP, rfl,
      t, htT, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, _, hpeq, _, _, _, _, rfl, hαz'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact (ZFSet.pair_inj.mp (hU _ hαz')).1
  have hhFunc : ZFSet.IsFunc (aleph1In M) T h := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨z, hαz, hU⟩ := hSelFunc.2 α hα
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαz)).2
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩, α, hα, t, htT, rfl,
      p, hpP, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, _, hpeq, _, _, _, _, rfl, hαz'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact (ZFSet.pair_inj.mp (hU _ hαz')).2
  refine ⟨f, hfM, hfFunc, h, hhM, hhFunc, fun α hα => ?_⟩
  obtain ⟨z, hαz, _⟩ := hSelFunc.2 α hα
  obtain ⟨_, _, _, _, _, hpeq, p, hpP, t, htT, rfl, _, _, _, hG, _⟩ := ZFSet.mem_sep.mp hαz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  have hαp : ZFSet.pair α p ∈ f := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpP⟩,
    α, hα, p, hpP, rfl, t, htT, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩
  have hαt : ZFSet.pair α t ∈ h := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩,
    α, hα, t, htT, rfl, p, hpP, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp,
    apply_eq_of_mem (isFunction_of_isFunc hhFunc) hαt]
  exact hG

/-- Any subset `B ⊆ T` (in `M`) of a Souslin tree `T` having no strict `⊂`-chain of length `m + 1`
is countable in `M`. -/
private theorem souslin_no_chain_countable {T : ZFSet.{u}}
    (hNoUnc : ∀ A ∈ M, A ⊆ T → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) → IsCountableIn M A) :
    ∀ m : ℕ, ∀ B ∈ M, B ⊆ T →
      (¬ ∃ c : Fin (m + 1) → ZFSet.{u}, (∀ i, c i ∈ B) ∧
        ∀ i j : Fin (m + 1), i < j → c i ⊆ c j ∧ c i ≠ c j) →
      IsCountableIn M B := by
  intro m
  induction m with
  | zero =>
    intro B hBM _ hNo
    have hB0 : B = ∅ := ZFSet.ext fun x =>
      ⟨fun hx => (hNo ⟨fun _ => x, fun _ => hx, fun i j hlt => by omega⟩).elim,
       fun h => (ZFSet.notMem_empty _ h).elim⟩
    exact hB0 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  | succ m ih =>
    intro B hBM hBT hNo
    let MinB := ZFSet.sep (fun t => ∀ s ∈ B, s ⊆ t → s = t) B
    have hMinM : MinB ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ s ∈ ρ 1, s ⊆ ρ 0 → s = ρ 0) :=
        PureDelta0.ball 1 ((PureDelta0.subset 0 1).imp (PureDelta0.eq 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [B] (by simp [hBM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hBM
    have hMinCnt : IsCountableIn M MinB := hNoUnc MinB hMinM (fun _ h => hBT (ZFSet.sep_subset h))
      fun x hx y hy hne hxy => hne ((ZFSet.mem_sep.mp hy).2 x (ZFSet.sep_subset hx) hxy)
    let B' := ZFSet.sep (fun t => t ∉ MinB) B
    have hB'M : B' ∈ M := by
      have hD1 := (PureDelta0.mem 0 1).not.toDefinable1 (M := M) [MinB] (by simp [hMinM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hBM
    have hB'Cnt : IsCountableIn M B' :=
        ih B' hB'M (fun _ h => hBT (ZFSet.sep_subset h)) fun hC => by
      obtain ⟨c, hcB', hcStrict⟩ := hC
      have hc0Not : c 0 ∉ MinB := (ZFSet.mem_sep.mp (hcB' 0)).2
      have hEx : ∃ s ∈ B, s ⊆ c 0 ∧ s ≠ c 0 := by
        by_contra hAll; push Not at hAll
        exact hc0Not (ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset (hcB' 0), hAll⟩)
      obtain ⟨s, hsB, hsc0, hsne⟩ := hEx
      let c' : Fin (m + 2) → ZFSet.{u} := fun i =>
        if h : i.val = 0 then s else c ⟨i.val - 1, by omega⟩
      refine hNo ⟨c', fun i => ?_, fun i j hij => ?_⟩
      · dsimp only [c']; split_ifs
        · exact hsB
        · exact ZFSet.sep_subset (hcB' _)
      · dsimp only [c']
        by_cases hi : i.val = 0
        · have hj : j.val ≠ 0 := by omega
          simp only [hi, hj, ↓reduceDIte]
          by_cases hj1 : j.val - 1 = 0
          · have hEq0 : (⟨j.val - 1, by omega⟩ : Fin (m + 1)) = 0 := Fin.ext hj1
            rw [hEq0]; exact ⟨hsc0, hsne⟩
          · have h0lt : (0 : Fin (m + 1)) < ⟨j.val - 1, by omega⟩ := by
              change 0 < j.val - 1; omega
            obtain ⟨hsub, hne⟩ := hcStrict 0 ⟨j.val - 1, by omega⟩ h0lt
            exact ⟨fun z hz => hsub (hsc0 hz), fun hEq => hne (ZFSet.ext fun z =>
              ⟨fun hz => hsub hz, fun hz => hsc0 (hEq ▸ hz)⟩)⟩
        · have hj : j.val ≠ 0 := by omega
          simp only [hi, hj, ↓reduceDIte]
          exact hcStrict ⟨i.val - 1, by omega⟩ ⟨j.val - 1, by omega⟩
            (by change i.val - 1 < j.val - 1; omega)
    have hBSub : B ⊆ MinB ∪ B' := fun t ht => by
      by_cases h : t ∈ MinB
      · exact ZFSet.mem_union.mpr (Or.inl h)
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨ht, h⟩))
    exact isCountableIn_of_subset hBM (TransitiveModel.union_mem hMinM hB'M) hBSub
      (isCountableIn_union hMinM hB'M hMinCnt hB'Cnt)

/-- For any `f : ω₁ → (randomPoset M κ).P` in `M`, some measure-slice `S` of `ran f` has an
uncountable preimage in `ω₁`. -/
private theorem randomPoset_exists_uncountable_slice {κ f : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hfM : f ∈ M) (hfFunc : ZFSet.IsFunc (aleph1In M) (randomPoset M κ hκM hωκ).P f) :
    ∃ k : ℕ, ∃ S ∈ M, S ⊆ ran f ∧ (∀ p ∈ S, rndHasK M κ p (zfNat.{u} k)) ∧
      ZFSet.sep (fun α => ∃ p ∈ S, ZFSet.pair α p ∈ f) (aleph1In M) ∈ M ∧
      ¬ IsCountableIn M (ZFSet.sep (fun α => ∃ p ∈ S, ZFSet.pair α p ∈ f) (aleph1In M)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hFamM, hFamCnt, hSkMem⟩ := rnd_ccc_slice_family (M := M) hκM (ran_mem hfM)
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ ran f, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M (ran f))
  change Fam ∈ M at hFamM
  change IsCountableIn M Fam at hFamCnt
  have hPreM : ∀ S ∈ Fam, ZFSet.sep (fun α => ∃ p ∈ S, ZFSet.pair α p ∈ f) (aleph1In M) ∈ M := by
    intro S hSF
    have hSM := TransitiveModel.trans hFamM hSF
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 0) p ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := M) [S, f] (by simp [hSM, hfM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) h1M
  have hExUnc : ∃ S ∈ Fam, ¬ IsCountableIn M
      (ZFSet.sep (fun α => ∃ p ∈ S, ZFSet.pair α p ∈ f) (aleph1In M)) := by
    by_contra hAll; push Not at hAll
    let PreFam := ZFSet.sep (fun A => ∃ S ∈ Fam,
        (∀ α ∈ A, ∃ p ∈ S, ZFSet.pair α p ∈ f) ∧
        (∀ α ∈ aleph1In M, (∃ p ∈ S, ZFSet.pair α p ∈ f) → α ∈ A))
      (TransitiveModel.powersetIn M (aleph1In M))
    have hPreFamM : PreFam ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ S ∈ ρ 1,
          (∀ α ∈ ρ 0, ∃ p ∈ S, ZFSet.pair α p ∈ ρ 2) ∧
          (∀ α ∈ ρ 3, (∃ p ∈ S, ZFSet.pair α p ∈ ρ 2) → α ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 5))).and
          (PureDelta0.ball 4 ((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 5)).imp
            (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [Fam, f, aleph1In M] (by simp [hFamM, hfM, h1M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.powersetIn_mem h1M)
    have hPreMem : ∀ A, A ∈ PreFam ↔ ∃ S ∈ Fam,
        A = ZFSet.sep (fun α => ∃ p ∈ S, ZFSet.pair α p ∈ f) (aleph1In M) := by
      intro A; constructor
      · intro hA; obtain ⟨hAPow, S, hSF, h1, h2⟩ := ZFSet.mem_sep.mp hA
        have hASub := ((TransitiveModel.mem_powersetIn h1M).mp hAPow).2
        exact ⟨S, hSF, ZFSet.ext fun α => ⟨fun hα => ZFSet.mem_sep.mpr ⟨hASub hα, h1 α hα⟩,
          fun hα => h2 α (ZFSet.mem_sep.mp hα).1 (ZFSet.mem_sep.mp hα).2⟩⟩
      · rintro ⟨S, hSF, rfl⟩
        exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn h1M).mpr
          ⟨hPreM S hSF, ZFSet.sep_subset⟩, S, hSF, fun α hα => (ZFSet.mem_sep.mp hα).2,
          fun α hα h => ZFSet.mem_sep.mpr ⟨hα, h⟩⟩
    have hPreFamCnt : IsCountableIn M PreFam := by
      let sur := ZFSet.sep (fun pr => ∃ S ∈ Fam, ∃ A ∈ PreFam, pr = ZFSet.pair S A ∧
          (∀ α ∈ A, ∃ p ∈ S, ZFSet.pair α p ∈ f) ∧
          (∀ α ∈ aleph1In M, (∃ p ∈ S, ZFSet.pair α p ∈ f) → α ∈ A)) (ZFSet.prod Fam PreFam)
      have hSurM : sur ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ S ∈ ρ 1, ∃ A ∈ ρ 2,
            ρ 0 = ZFSet.pair S A ∧ (∀ α ∈ A, ∃ p ∈ S, ZFSet.pair α p ∈ ρ 3) ∧
            (∀ α ∈ ρ 4, (∃ p ∈ S, ZFSet.pair α p ∈ ρ 3) → α ∈ A)) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 7))).and
             (PureDelta0.ball 6 ((PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 7)).imp
               (PureDelta0.mem 0 1))))))
        have hD1 := hRaw.toDefinable1 (M := M) [Fam, PreFam, f, aleph1In M]
          (by simp [hFamM, hPreFamM, hfM, h1M])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hFamM hPreFamM)
      refine isCountableIn_of_hasSurjectionIn hPreFamM hFamM
        ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun S hSF => ?_⟩, fun A hA => ?_⟩ hFamCnt
      · refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSF, (hPreMem _).mpr ⟨S, hSF, rfl⟩⟩,
          S, hSF, _, (hPreMem _).mpr ⟨S, hSF, rfl⟩, rfl, fun α hα => (ZFSet.mem_sep.mp hα).2,
          fun α hα h => ZFSet.mem_sep.mpr ⟨hα, h⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, _, hA'P, hp, h1, h2⟩ := ZFSet.mem_sep.mp hA'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hA'Sub := ((TransitiveModel.mem_powersetIn h1M).mp (ZFSet.mem_sep.mp hA'P).1).2
        exact ZFSet.ext fun α => ⟨fun hα => ZFSet.mem_sep.mpr ⟨hA'Sub hα, h1 α hα⟩,
          fun hα => h2 α (ZFSet.mem_sep.mp hα).1 (ZFSet.mem_sep.mp hα).2⟩
      · obtain ⟨S, hSF, rfl⟩ := (hPreMem A).mp hA
        exact ⟨S, hSF, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSF, hA⟩, S, hSF, _, hA, rfl,
          fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα h => ZFSet.mem_sep.mpr ⟨hα, h⟩⟩⟩
    have hUniCnt := isCountableIn_sUnion_of_isCountableIn hPreFamM hPreFamCnt fun A hA => by
      obtain ⟨S, hSF, rfl⟩ := (hPreMem A).mp hA; exact hAll S hSF
    have hSubUni : aleph1In M ⊆ ZFSet.sUnion PreFam := fun α hα => by
      have hαp := pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hα)
      have hpP := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαp)).2
      obtain ⟨e, heF, T', hT'T, hEq, _, _, _, hPos⟩ := (mem_randomPoset_P hκM hωκ).mp hpP
      obtain ⟨hT'M, hT'Sub⟩ := (TransitiveModel.mem_powersetIn hB).mp hT'T
      obtain ⟨k, hkW, hkAll⟩ := (rnd_posMeas_iff_delta0 hT'M hT'Sub).mp hPos
      let Sk := ZFSet.sep (fun q => rndHasK M κ q k) (ran f)
      exact ZFSet.mem_sUnion.mpr ⟨_, (hPreMem _).mpr ⟨Sk, hSkMem k hkW, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hα, apply f α,
          ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨α, hαp⟩, e, heF, T', hT'T, hEq, hkAll⟩, hαp⟩⟩
    exact not_hasInjectionIn_cardSuccIn (M := M) hW
      (isCountableIn_of_subset h1M (TransitiveModel.sUnion_mem hPreFamM) hSubUni hUniCnt)
  obtain ⟨S, hSF, hAUnc⟩ := hExUnc
  obtain ⟨hSPow, kW, hkW, hSK, _⟩ := ZFSet.mem_sep.mp hSF
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
  obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn (ran_mem hfM)).mp hSPow
  exact ⟨k, S, hSM, hSSub, hSK, hPreM S hSF, hAUnc⟩

/-- If every antichain `A ⊆ T` in `M` is countable in `M`, then there are no `f : ω₁ → P` and
`h : ω₁ → T` in `M` such that `h α ⊄ h β` whenever `α ≠ β` and `f α`, `f β` are compatible. -/
private theorem randomPoset_souslin_contradiction {κ T f h : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hNoUnc : ∀ A ∈ M, A ⊆ T → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) → IsCountableIn M A)
    (hfM : f ∈ M) (hfFunc : ZFSet.IsFunc (aleph1In M) (randomPoset M κ hκM hωκ).P f)
    (hhM : h ∈ M) (hhFunc : ZFSet.IsFunc (aleph1In M) T h)
    (hIncomp : ∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ≠ β →
      (randomPoset M κ hκM hωκ).Compat (apply f α) (apply f β) → ¬ (apply h α ⊆ apply h β)) :
    False := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨k, S, _, _, hSK, hAM, hAUnc⟩ := randomPoset_exists_uncountable_slice hκM hωκ hfM hfFunc
  let A := ZFSet.sep (fun α => ∃ p ∈ S, ZFSet.pair α p ∈ f) (aleph1In M)
  change A ∈ M at hAM
  change ¬ IsCountableIn M A at hAUnc
  have hASub : A ⊆ aleph1In M := ZFSet.sep_subset
  let B := ran (restrict h A)
  have hBM : B ∈ M := ran_mem (restrict_mem hhM hAM)
  have hBSubT : B ⊆ T := fun t ht => by
    obtain ⟨α, hαt⟩ := mem_ran.mp ht
    exact (ZFSet.pair_mem_prod.mp (hhFunc.1 (mem_restrict.mp hαt).1)).2
  -- `B` has no strict `⊂`-chain of length `k + 2`, so `B` is countable in `M`.
  have hBCnt : IsCountableIn M B :=
      souslin_no_chain_countable hNoUnc (k + 1) B hBM hBSubT fun hC => by
    obtain ⟨c, hcB, hcStrict⟩ := hC
    have hPick : ∀ i : Fin (k + 2), ∃ α ∈ A, apply h α = c i := fun i => by
      obtain ⟨α, hαc⟩ := mem_ran.mp (hcB i)
      obtain ⟨hαch, α', hα'A, _, hp⟩ := mem_restrict.mp hαc
      exact ⟨α, (ZFSet.pair_inj.mp hp).1 ▸ hα'A,
        apply_eq_of_mem (isFunction_of_isFunc hhFunc) hαch⟩
    let αOf : Fin (k + 2) → ZFSet.{u} := fun i => Classical.choose (hPick i)
    have hαA : ∀ i, αOf i ∈ A := fun i => (Classical.choose_spec (hPick i)).1
    have hαH : ∀ i, apply h (αOf i) = c i := fun i => (Classical.choose_spec (hPick i)).2
    refine rnd_no_k_plus_2_antichain hκM hωκ k (fun i => apply f (αOf i))
      (fun i => apply_mem_codomain hfFunc (hASub (hαA i)))
      (fun i => ?_) (fun i j hij hComp => ?_)
    · obtain ⟨_, p, hpS, hαp⟩ := ZFSet.mem_sep.mp (hαA i)
      rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp]
      exact rndHasK_implies_meas (hSK p hpS)
    · have hNe : αOf i ≠ αOf j := fun hEq => by
        rcases lt_or_gt_of_ne hij with hlt | hgt
        · exact (hcStrict i j hlt).2 (by rw [← hαH i, ← hαH j, hEq])
        · exact (hcStrict j i hgt).2 (by rw [← hαH i, ← hαH j, hEq])
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact hIncomp (αOf i) (hASub (hαA i)) (αOf j) (hASub (hαA j)) hNe hComp
          (by rw [hαH i, hαH j]; exact (hcStrict i j hlt).1)
      · exact hIncomp (αOf j) (hASub (hαA j)) (αOf i) (hASub (hαA i)) hNe.symm
          (let ⟨w, hwP, hw1, hw2⟩ := hComp; ⟨w, hwP, hw2, hw1⟩)
          (by rw [hαH i, hαH j]; exact (hcStrict j i hgt).1)
  -- Each fiber `Fib t = { α ∈ A | apply h α = t }` maps injectively by `f` to an antichain, so is
  -- countable; hence `A = ⋃_{t ∈ B} Fib t` is countable, contradicting `hAUnc`.
  let FibFam := ZFSet.sep (fun C => ∃ t ∈ B,
      (∀ α ∈ C, ZFSet.pair α t ∈ h) ∧ (∀ α ∈ A, ZFSet.pair α t ∈ h → α ∈ C))
    (TransitiveModel.powersetIn M A)
  have hFibFamM : FibFam ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ t ∈ ρ 1,
        (∀ α ∈ ρ 0, ZFSet.pair α t ∈ ρ 2) ∧ (∀ α ∈ ρ 3, ZFSet.pair α t ∈ ρ 2 → α ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 4)).and
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, h, A] (by simp [hBM, hhM, hAM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hAM)
  have hFibMem : ∀ C, C ∈ FibFam ↔ ∃ t ∈ B, C = ZFSet.sep (fun α => ZFSet.pair α t ∈ h) A := by
    intro C; constructor
    · intro hC; obtain ⟨hCPow, t, htB, h1, h2⟩ := ZFSet.mem_sep.mp hC
      have hCSub := ((TransitiveModel.mem_powersetIn hAM).mp hCPow).2
      exact ⟨t, htB, ZFSet.ext fun α => ⟨fun hα => ZFSet.mem_sep.mpr ⟨hCSub hα, h1 α hα⟩,
        fun hα => h2 α (ZFSet.mem_sep.mp hα).1 (ZFSet.mem_sep.mp hα).2⟩⟩
    · rintro ⟨t, htB, rfl⟩
      have htM := TransitiveModel.trans hBM htB
      have hCM : ZFSet.sep (fun α => ZFSet.pair α t ∈ h) A ∈ M := by
        have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [t, h] (by simp [htM, hhM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hAM
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hAM).mpr ⟨hCM, ZFSet.sep_subset⟩,
        t, htB, fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα h => ZFSet.mem_sep.mpr ⟨hα, h⟩⟩
  have hFibFamCnt : IsCountableIn M FibFam := by
    let sur := ZFSet.sep (fun pr => ∃ t ∈ B, ∃ C ∈ FibFam, pr = ZFSet.pair t C ∧
        (∀ α ∈ C, ZFSet.pair α t ∈ h) ∧ (∀ α ∈ A, ZFSet.pair α t ∈ h → α ∈ C))
      (ZFSet.prod B FibFam)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ t ∈ ρ 1, ∃ C ∈ ρ 2,
          ρ 0 = ZFSet.pair t C ∧ (∀ α ∈ C, ZFSet.pair α t ∈ ρ 3) ∧
          (∀ α ∈ ρ 4, ZFSet.pair α t ∈ ρ 3 → α ∈ C)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6)).and
           (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [B, FibFam, h, A] (by simp [hBM, hFibFamM, hhM, hAM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hFibFamM)
    refine isCountableIn_of_hasSurjectionIn hFibFamM hBM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun t htB => ?_⟩, fun C hC => ?_⟩ hBCnt
    · refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htB, (hFibMem _).mpr ⟨t, htB, rfl⟩⟩,
        t, htB, _, (hFibMem _).mpr ⟨t, htB, rfl⟩, rfl, fun α hα => (ZFSet.mem_sep.mp hα).2,
        fun α hα h => ZFSet.mem_sep.mpr ⟨hα, h⟩⟩, fun C' hC' => ?_⟩
      obtain ⟨_, _, _, _, hC'F, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hC'Sub := ((TransitiveModel.mem_powersetIn hAM).mp (ZFSet.mem_sep.mp hC'F).1).2
      exact ZFSet.ext fun α => ⟨fun hα => ZFSet.mem_sep.mpr ⟨hC'Sub hα, h1 α hα⟩,
        fun hα => h2 α (ZFSet.mem_sep.mp hα).1 (ZFSet.mem_sep.mp hα).2⟩
    · obtain ⟨t, htB, rfl⟩ := (hFibMem C).mp hC
      exact ⟨t, htB, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htB, hC⟩, t, htB, _, hC, rfl,
        fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα h => ZFSet.mem_sep.mpr ⟨hα, h⟩⟩⟩
  have hEachCnt : ∀ C ∈ FibFam, IsCountableIn M C := by
    intro C hC
    have hCM := TransitiveModel.trans hFibFamM hC
    obtain ⟨t, _, rfl⟩ := (hFibMem C).mp hC
    let fC := restrict f (ZFSet.sep (fun α => ZFSet.pair α t ∈ h) A)
    have hfCM : fC ∈ M := restrict_mem hfM hCM
    let AC := ran fC
    have hACM : AC ∈ M := ran_mem hfCM
    have hACAnti : poset.IsAntichain AC := by
      refine ⟨fun p hp => ?_, fun p₁ hp₁ p₂ hp₂ hne hComp => ?_⟩
      · obtain ⟨α, hαp⟩ := mem_ran.mp hp
        exact (ZFSet.pair_mem_prod.mp (hfFunc.1 (mem_restrict.mp hαp).1)).2
      · obtain ⟨α₁, hα₁p⟩ := mem_ran.mp hp₁
        obtain ⟨α₂, hα₂p⟩ := mem_ran.mp hp₂
        obtain ⟨h1f, _, hα₁C, _, hp1⟩ := mem_restrict.mp hα₁p
        obtain ⟨h2f, _, hα₂C, _, hp2⟩ := mem_restrict.mp hα₂p
        have h1C := (ZFSet.pair_inj.mp hp1).1 ▸ hα₁C
        have h2C := (ZFSet.pair_inj.mp hp2).1 ▸ hα₂C
        have hαNe : α₁ ≠ α₂ := fun hEq => hne
          ((isFunction_of_isFunc hfFunc).2 α₁ p₁ p₂ h1f (hEq ▸ h2f))
        have hp₁Eq : apply f α₁ = p₁ := apply_eq_of_mem (isFunction_of_isFunc hfFunc) h1f
        have hp₂Eq : apply f α₂ = p₂ := apply_eq_of_mem (isFunction_of_isFunc hfFunc) h2f
        have hh₁Eq : apply h α₁ = t :=
          apply_eq_of_mem (isFunction_of_isFunc hhFunc) (ZFSet.mem_sep.mp h1C).2
        have hh₂Eq : apply h α₂ = t :=
          apply_eq_of_mem (isFunction_of_isFunc hhFunc) (ZFSet.mem_sep.mp h2C).2
        exact hIncomp α₁ (hASub (ZFSet.sep_subset h1C)) α₂ (hASub (ZFSet.sep_subset h2C))
          hαNe (hp₁Eq.symm ▸ hp₂Eq.symm ▸ hComp) (by rw [hh₁Eq, hh₂Eq])
    have hACCnt := randomPoset_hasCCC hκM hωκ AC hACM hACAnti
    refine hasInjectionIn_trans hCM hACM hW ⟨fC, hfCM, ⟨fun pr hpr => ?_, fun α hαC => ?_⟩,
        fun α₁ hα₁ α₂ hα₂ p _ h1 h2 => ?_⟩ hACCnt
    · obtain ⟨_, α, hαC, _, hE⟩ := mem_restrict.mp hpr
      exact hE ▸ ZFSet.pair_mem_prod.mpr ⟨hαC, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩
    · obtain ⟨p, hαp, hU⟩ := hfFunc.2 α (hASub (ZFSet.sep_subset hαC))
      exact ⟨p, mem_restrict.mpr ⟨hαp, α, hαC, p, rfl⟩, fun p' hp' => hU p' (mem_restrict.mp hp').1⟩
    · by_contra hNe
      have h1f := (mem_restrict.mp h1).1; have h2f := (mem_restrict.mp h2).1
      have hpP := (ZFSet.pair_mem_prod.mp (hfFunc.1 h1f)).2
      have hp₁Eq := apply_eq_of_mem (isFunction_of_isFunc hfFunc) h1f
      have hp₂Eq := apply_eq_of_mem (isFunction_of_isFunc hfFunc) h2f
      have hh₁Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (ZFSet.mem_sep.mp hα₁).2
      have hh₂Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (ZFSet.mem_sep.mp hα₂).2
      exact hIncomp α₁ (hASub (ZFSet.sep_subset hα₁)) α₂ (hASub (ZFSet.sep_subset hα₂)) hNe
        ⟨p, hpP, hp₁Eq.symm ▸ poset.le_refl p hpP, hp₂Eq.symm ▸ poset.le_refl p hpP⟩
        (by rw [hh₁Eq, hh₂Eq])
  have hASubUni : A ⊆ ZFSet.sUnion FibFam := fun α hαA => by
    have hαt := pair_apply_mem (isFunction_of_isFunc hhFunc)
      ((dom_eq_of_isFunc hhFunc).symm ▸ hASub hαA)
    have htB : apply h α ∈ B := mem_ran.mpr ⟨α, mem_restrict.mpr ⟨hαt, α, hαA, _, rfl⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨_, (hFibMem _).mpr ⟨apply h α, htB, rfl⟩,
      ZFSet.mem_sep.mpr ⟨hαA, hαt⟩⟩
  exact hAUnc (isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFibFamM) hASubUni
    (isCountableIn_sUnion_of_isCountableIn hFibFamM hFibFamCnt hEachCnt))

/-- Forcing with `randomPoset M κ` (`κ ∈ M`, `ω ⊆ κ`) preserves every ground-model normal binary
Souslin tree `T ∈ M`. -/
theorem randomPoset_preserves_binarySouslinTree (M : CTM.{u}) {κ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    IsBinarySouslinTreeIn MG T := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hccc := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨hLevels, hNe, hInit, hSplit, hNorm, hNoUnc⟩ := hST
  refine ⟨h1Eq.symm ▸ hLevels, hNe, hInit, hSplit, h1Eq.symm ▸ hNorm, ?_⟩
  intro A hAMG hAT hAnti
  by_contra hAUnc
  obtain ⟨g, hgMG, hgInj⟩ :=
    hasInjectionIn_aleph1_of_not_isCountableIn (M := MG) hAMG hAUnc
  obtain ⟨σ, hσM, hσName, rfl⟩ := hgMG
  let φInj : ZFFormula :=
    (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.bex 4 (ZFFormula.isPair 2 1 0)))).and
    (ZFFormula.ball 0 (ZFFormula.ball 1 (ZFFormula.ball 3 (ZFFormula.ball 4
      ((ZFFormula.bex 6 (ZFFormula.isPair 4 2 0)).imp
        ((ZFFormula.bex 6 (ZFFormula.isPair 3 1 0)).imp
          ((ZFFormula.eq 3 2).not.imp (ZFFormula.subset 1 0).not)))))))
  let ρ : ℕ → ZFSet.{u} := envCons (check poset.one (aleph1In M.carrier))
    (envCons (check poset.one T) (envCons σ (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem aleph1In_mem
      | 1 => check_mem poset.one_mem hTM
      | 2 => hσM
      | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => hσName | _ + 3 => isName_empty poset.P
  have hReal : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInj (val H ∘ ρ) ↔
        (∀ α ∈ aleph1In M.carrier, ∃ t ∈ T, ZFSet.pair α t ∈ val H σ) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ t₁ ∈ T, ∀ t₂ ∈ T,
          ZFSet.pair α t₁ ∈ val H σ → ZFSet.pair β t₂ ∈ val H σ → α ≠ β → ¬ (t₁ ⊆ t₂))) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have h1H : aleph1In M.carrier ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (aleph1In_mem (M := M.carrier))
    have hTH : T ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem hTM
    have hσH : val H σ ∈ genericExtension M.carrier poset.P H := ⟨σ, hσM, hσName, rfl⟩
    dsimp only [φInj]
    rw [realize_and,
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H),
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine and_congr (forall_congr' fun α => imp_congr_right fun hα => ?_)
      (forall_congr' fun α => imp_congr_right fun hα => ?_)
    · rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine exists_congr fun t => and_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact ⟨fun ⟨pr, hpr, hp⟩ => by
          have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
          simpa only using this ▸ hpr,
        fun hmem => ⟨ZFSet.pair α t, hmem,
          (ZFFormula.realize_isPair hTransH (hTransH hσH hmem)).mpr (by simp)⟩⟩
    · rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using h1H)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun β => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₁ => imp_congr_right fun ht₁ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_imp, realize_imp, realize_not, realize_not, realize_eq,
        ZFFormula.realize_subset hTransH (hTransH hTH ht₁),
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have hPair1 : (∃ pr ∈ val H σ,
            Realize (genericExtension M.carrier poset.P H) (ZFFormula.isPair 4 2 0)
              (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α
                (val H ∘ envCons (check poset.one (aleph1In M.carrier))
                  (envCons (check poset.one T) (envCons σ fun _ => ∅))))))))) ↔
          ZFSet.pair α t₁ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair α t₁, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      have hPair2 : (∃ pr ∈ val H σ,
            Realize (genericExtension M.carrier poset.P H) (ZFFormula.isPair 3 1 0)
              (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α
                (val H ∘ envCons (check poset.one (aleph1In M.carrier))
                  (envCons (check poset.one T) (envCons σ fun _ => ∅))))))))) ↔
          ZFSet.pair β t₂ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair β t₂, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      simp only [hPair1, hPair2]
  have hRealG : Realize MG φInj (val G ∘ ρ) := (hReal G hG).mpr ⟨fun α hα => by
      obtain ⟨t, hαt, _⟩ := hgInj.1.2 α (h1Eq.symm ▸ hα)
      exact ⟨t, hAT (ZFSet.pair_mem_prod.mp (hgInj.1.1 hαt)).2, hαt⟩,
    fun α hα β hβ t₁ _ t₂ _ h1 h2 hne => by
      have ht₁A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h1)).2
      have ht₂A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h2)).2
      have htne : t₁ ≠ t₂ := fun h => hne (hgInj.2 α (h1Eq.symm ▸ hα) β (h1Eq.symm ▸ hβ) t₁
        ht₁A h1 (h ▸ h2))
      exact hAnti t₁ ht₁A t₂ ht₂A htne⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInj hρM hρN).mp hRealG
  have : TransitiveModel M.carrier := M.model
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1TM : ZFSet.prod (aleph1In M.carrier) T ∈ M.carrier :=
    TransitiveModel.prod_mem aleph1In_mem hTM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1TM hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1TM (antichainsIn_mem poset)).mp hFFuns
  have hExPick : ∀ α ∈ aleph1In M.carrier, ∃ p ∈ poset.P, ∃ t ∈ T,
      ZFSet.pair p p₀ ∈ poset.le ∧
      ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le := by
    intro α hα
    obtain ⟨H, hH, hp₀H⟩ := exists_generic M poset hp₀P
    have hRH := (hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨t, htT, hαtH⟩ := hRH.1 α hα
    obtain ⟨q, hqF, hqH⟩ :=
      (hFIff (ZFSet.pair α t) (ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩) H hH).mp hαtH
    obtain ⟨p, hpH, hpp₀, hpq⟩ := hH.directed hp₀H hqH
    exact ⟨p, hH.subset hpH, t, htT, hpp₀, q, hqF, hpq⟩
  obtain ⟨f, hfM, hfFunc, h, hhM, hhFunc, hPickSpec⟩ :=
    souslin_pick_general poset hTM hFM hp₀M hFFunc hExPick
  exact randomPoset_souslin_contradiction hκM hωκ hNoUnc hfM hfFunc hhM hhFunc
    fun α hα β hβ hne ⟨w, hwP, hwfα, hwfβ⟩ => by
      obtain ⟨hfαp₀, q₁, hq₁F, hfαq₁⟩ := hPickSpec α hα
      obtain ⟨hfβp₀, q₂, hq₂F, hfβq₂⟩ := hPickSpec β hβ
      obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
      have hfαP := apply_mem_codomain hfFunc hα
      have hfβP := apply_mem_codomain hfFunc hβ
      have hhαT := apply_mem_codomain hhFunc hα
      have hhβT := apply_mem_codomain hhFunc hβ
      have hq₁P := ((mem_antichainsIn poset).mp
        (apply_mem_codomain hFFunc (ZFSet.pair_mem_prod.mpr ⟨hα, hhαT⟩))).2.1 hq₁F
      have hq₂P := ((mem_antichainsIn poset).mp
        (apply_mem_codomain hFFunc (ZFSet.pair_mem_prod.mpr ⟨hβ, hhβT⟩))).2.1 hq₂F
      have hp₀H := hH.upward (hH.upward hwH hfαP hwfα) hp₀P hfαp₀
      have hq₁H := hH.upward (hH.upward hwH hfαP hwfα) hq₁P hfαq₁
      have hq₂H := hH.upward (hH.upward hwH hfβP hwfβ) hq₂P hfβq₂
      have hRH := (hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      exact hRH.2 α hα β hβ (apply h α) hhαT (apply h β) hhβT
        ((hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hα, hhαT⟩) H hH).mpr ⟨q₁, hq₁F, hq₁H⟩)
        ((hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hβ, hhβT⟩) H hH).mpr ⟨q₂, hq₂F, hq₂H⟩) hne

end RandomSouslin

end TopologyByExample.Forcing
