/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonCohen
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.Examples.RandomModel

/-!
# Random-Real Souslin Preservation, Random Reals, and Measure-Algebra Toolkit

This module builds the core infrastructure for the Cichoń and Souslin profile of the random-real
model `L[Random(ω₂)]`:

* **Souslin tree preservation (`randomPoset_preserves_binarySouslinTree`)**: forcing with
  `randomPoset M κ` preserves every ground-model normal binary Souslin tree `T ∈ M`, via the
  countable measure-slice decomposition (`rndHasK`) and the `k + 2`-antichain bound
  (`rnd_no_k_plus_2_antichain`).
* **Random Cantor reals (`rndReal`)**: given a pairing injection `π : κ × ω ↪ κ` in `M`, each
  coordinate `α ∈ κ` defines a random real `rndReal M hκM hωκ π G α ∈ cantorRealsIn MG` on its
  disjoint `ω`-block `J_α = { π(α, n) | n ∈ ω }`.
* **Coordinate-support cardinality bound (`randomPoset_support_card_le`)**: any nice antichain map
  `Φ : Dom → antichainsIn M (randomPoset M κ)` with `Dom ↪ λ` (`λ` an infinite ordinal in `M`)
  has coordinate support injecting into `λ`.
* **Tree measure algebra, product cylinder density, and `e_I`-exhaustion**:
  - `rndMeas_union_add_inter`, `rndMeas_inter_ge`, `rndMeas_finUnion_eq_sum`, `rndMeas_iInter_ge`.
  - `rndCylTree` and `rndMeas_pullback_inter_cyl`: exact product measure of a pullback tree
    intersected with a finite-coordinate cylinder supported outside `ran e_I`.
  - `rnd_exhaustion_on_eI`: finite pairwise-incompatible exhaustion of measure `> 1 - δ` inside
    a fixed support `e_I`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 1: Random Forcing Preserves Binary Souslin Trees -/

section RandomSouslin

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: `rndHasK M κ p (zfNat k)` implies `p = (e, T)` with `rndMeas T ≥ 1 / (k + 1)`. -/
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

/-- General choice-selection helper for Souslin preservation under any forcing poset `poset`:
given `hExPick : ∀ α ∈ ω₁, ∃ p ∈ P, ∃ t ∈ T, p ≤ p₀ ∧ ∃ q ∈ F(α, t), p ≤ q`, extracts
functions `f : ω₁ → P` and `h : ω₁ → T` in `M` realizing this relation. -/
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

/-- Helper: for any `f : ω₁ → (randomPoset M κ).P` in `M`, some measure-slice `S` of `ran f`
has an uncountable preimage in `ω₁`. -/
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

/-- Helper: given `f : ω₁ → P` and `h : ω₁ → T` in `M` such that compatible conditions force
incomparable tree nodes, no `B` can contradict the Souslin property of `T` under `randomPoset`. -/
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

/-- **Random Preservation of Binary Souslin Trees**: forcing with `randomPoset M κ` (`κ ∈ M`,
`ω ⊆ κ`) preserves every ground-model normal binary Souslin tree `T ∈ M`. -/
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

/-! ## Part 2: Random Cantor Reals, Support Bounds, Measure Algebra, and Product Cylinders -/

section RandomRealAndMeasure

/-- The `α`-th generic random real in `2^ω` added by `randomPoset M κ` along a pairing injection
`π : κ × ω ↪ κ` in `M`: bit `n` is `1` iff some condition `(e, T) ∈ G` forces bit `1` (forbids `0`)
at coordinate `π(α, n)`, and `0` otherwise. -/
def rndReal (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (π : ZFSet.{u}) (G : Set ZFSet.{u}) (α : ZFSet.{u}) : ZFSet.{u} :=
  letI : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let GSet := genericSet poset G
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let oneBits := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
      ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
        ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
          ∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) ZFSet.omega.{u}
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
    (pr = ZFSet.pair n (zfNat.{u} 1) ∧ n ∈ oneBits) ∨
    (pr = ZFSet.pair n (zfNat.{u} 0) ∧ n ∉ oneBits))
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

/-- Dense set in `randomPoset M κ` deciding the bit at coordinate `x ∈ κ`. -/
private theorem rnd_decide_bit_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ x : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hxκ : x ∈ κ) :
    let poset := randomPoset M κ hκM hωκ
    let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
    let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
    let D := ZFSet.sep (fun p => ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e ∧
        ((∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) ∨
         (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 1) ∉ s))) poset.P
    D ∈ M ∧ poset.IsDense D := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hxM : x ∈ M := TransitiveModel.trans hκM hxκ
  have h0M : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  constructor
  · have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ i ∈ ρ 3, ZFSet.pair i (ρ 4) ∈ e ∧
            ((∀ s ∈ T, ZFSet.pair i (ρ 5) ∉ s) ∨ (∀ s ∈ T, ZFSet.pair i (ρ 6) ∉ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 7 2).and
          ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 9 0).not).or
           (PureDelta0.ball 1 (PureDelta0.pair_mem 1 10 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ESet, TSet, ZFSet.omega.{u}, x, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hESetM, hTSetM, hW, hxM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [ESet, TSet, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  · intro p₀ hp₀
    obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hp₀
    have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
    have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
    have hRan0Cnt : IsCountableIn M (ran e₀) :=
      isCountableIn_of_hasSurjectionIn (ran_mem he₀M) hW ⟨e₀, he₀M,
        ⟨fun pr hpr => let ⟨i, hi, _, _, hE⟩ := ZFSet.mem_prod.mp (he₀Inj.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hpr⟩⟩, he₀Inj.1.2⟩,
        fun y hy => let ⟨i, hiy⟩ := mem_ran.mp hy
          ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hiy)).1, hiy⟩⟩ isCountableIn_omega
    let U := insert x (ran e₀)
    have hUM : U ∈ M := TransitiveModel.insert_mem hxM (ran_mem he₀M)
    have hUκ : U ⊆ κ := fun y hy => by
      rcases ZFSet.mem_insert_iff.mp hy with rfl | h
      · exact hxκ
      · obtain ⟨i, hiy⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hiy)).2
    obtain ⟨e, heF, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
      (fun y hy => ZFSet.mem_insert_of_mem _ (hCov₀ hy)) hUκ
      (isCountableIn_insert hxM (ran_mem he₀M) hRan0Cnt)
    have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
    have hRanSub : ran e₀ ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_insert_of_mem _ h
    have hxRan : x ∈ ran e := by rw [hRanE]; exact ZFSet.mem_insert x (ran e₀)
    obtain ⟨iW, hix⟩ := mem_ran.mp hxRan
    have hiW : iW ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).1
    obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
    let S := rndPullbackTree e₀ e T₀
    have hSM : S ∈ M := rndPullbackTree_mem he₀M heM hT₀M
    have hSPr : rndIsPrunedTree S := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
    have hSPos : 0 < rndMeas S := by
      rw [rndMeas_rndPullbackTree he₀Inj heInj hRanSub hPr₀]; exact hPos₀
    -- Split `S` by bit `iv`: `S₀` forbids `1` at `iv`, `S₁` forbids `0` at `iv`.
    let S0 := ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 1) ∉ s) S
    let S1 := ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 0) ∉ s) S
    have hS0M : S0 ∈ M := by
      have hD1 := (PureDelta0.mem 1 0).not.toDefinable1 (M := M)
        [ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 1)]
        (by simp [TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega iv)) h1M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    have hS1M : S1 ∈ M := by
      have hD1 := (PureDelta0.mem 1 0).not.toDefinable1 (M := M)
        [ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 0)]
        (by simp [TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega iv)) h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    have hS0Tree : rndIsTree S0 := ⟨fun _ h => hSPr.1.1 (ZFSet.sep_subset h),
      fun s hs m hm hsub => ZFSet.mem_sep.mpr ⟨hSPr.1.2 s (ZFSet.sep_subset hs) m hm hsub,
        fun h => (ZFSet.mem_sep.mp hs).2 (mem_restrict.mp h).1⟩⟩
    have hS1Tree : rndIsTree S1 := ⟨fun _ h => hSPr.1.1 (ZFSet.sep_subset h),
      fun s hs m hm hsub => ZFSet.mem_sep.mpr ⟨hSPr.1.2 s (ZFSet.sep_subset hs) m hm hsub,
        fun h => (ZFSet.mem_sep.mp hs).2 (mem_restrict.mp h).1⟩⟩
    have hSum : rndMeas S ≤ rndMeas S0 + rndMeas S1 := by
      by_contra hLt; push Not at hLt
      let δ := (rndMeas S - (rndMeas S0 + rndMeas S1)) / 2
      have hδDef : 2 * δ = rndMeas S - (rndMeas S0 + rndMeas S1) := by dsimp only [δ]; ring
      have hδ : 0 < δ := by linarith
      obtain ⟨n₀, hn₀⟩ := exists_rndDensity_lt (T := S0) (by linarith : rndMeas S0 < rndMeas S0 + δ)
      obtain ⟨n₁, hn₁⟩ := exists_rndDensity_lt (T := S1) (by linarith : rndMeas S1 < rndMeas S1 + δ)
      let N := max n₀ n₁
      have hD0 : rndDensity S0 N < rndMeas S0 + δ :=
        lt_of_le_of_lt (rndDensity_antitone hS0Tree (le_max_left _ _)) hn₀
      have hD1 : rndDensity S1 N < rndMeas S1 + δ :=
        lt_of_le_of_lt (rndDensity_antitone hS1Tree (le_max_right _ _)) hn₁
      have hCov : rndLevelSet S N ⊆ rndLevelSet S0 N ∪ rndLevelSet S1 N := fun v hv => by
        rw [Finset.mem_union, mem_rndLevelSet, mem_rndLevelSet]
        by_cases h1 : ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 1) ∈ rndOfFinBool.{u} v
        · right; refine ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hv, fun h0 => ?_⟩
          exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc (rndOfFinBool_isFunc v)).2 _ _ _ h0
            h1)
        · left; exact ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hv, h1⟩
      have hCard : (rndLevelSet S N).card ≤ (rndLevelSet S0 N).card + (rndLevelSet S1 N).card :=
        le_trans (Finset.card_le_card hCov) (Finset.card_union_le _ _)
      have hDens : rndDensity S N ≤ rndDensity S0 N + rndDensity S1 N := by
        unfold rndDensity; rw [← add_div]
        exact div_le_div_of_nonneg_right (by exact_mod_cast hCard) (by positivity)
      linarith [rndMeas_le_density S N, hδDef]
    rcases lt_or_ge 0 (rndMeas S1) with hPos1 | hLe0
    · let Q := rndPrune S1
      have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hS1Tree hPos1
      have hQPos : 0 < rndMeas Q := (rndMeas_rndPrune hS1Tree).symm ▸ hPos1
      have hQPow : Q ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPrune_mem hS1M, hQPr.1.1⟩
      have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e, heF, Q, hQPow, rfl, heInj, fun y hy => hRanSub (hCov₀ hy), hQPr, hQPos⟩
      exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, zfNat iv,
        zfNat_mem_omega iv, hix, Or.inl fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩,
        (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRanSub, fun s hs =>
          ZFSet.sep_subset (ZFSet.sep_subset hs)⟩⟩
    · have hPos0 : 0 < rndMeas S0 := by linarith
      let Q := rndPrune S0
      have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hS0Tree hPos0
      have hQPos : 0 < rndMeas Q := (rndMeas_rndPrune hS0Tree).symm ▸ hPos0
      have hQPow : Q ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPrune_mem hS0M, hQPr.1.1⟩
      have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e, heF, Q, hQPow, rfl, heInj, fun y hy => hRanSub (hCov₀ hy), hQPr, hQPos⟩
      exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, zfNat iv,
        zfNat_mem_omega iv, hix, Or.inr fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩,
        (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRanSub, fun s hs =>
          ZFSet.sep_subset (ZFSet.sep_subset hs)⟩⟩

/-- Every `rndReal M hκM hωκ π G α` lies in `cantorRealsIn MG` and agrees with conditions in `G`
that force bits along `J_α = { π(α, n) | n ∈ ω }`. -/
theorem rndReal_mem_cantorRealsIn (M : CTM.{u}) {κ π α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let poset := randomPoset M.carrier κ hκM hωκ
    let MG := (M.extend poset hG).carrier
    letI : TransitiveModel MG := (M.extend poset hG).model
    rndReal M hκM hωκ π G α ∈ cantorRealsIn MG ∧
    (∀ e T i n x, ZFSet.pair e T ∈ G → i ∈ ZFSet.omega.{u} → n ∈ ZFSet.omega.{u} →
      ZFSet.pair (ZFSet.pair α n) x ∈ π → ZFSet.pair i x ∈ e →
      (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) →
      ZFSet.pair n (zfNat.{u} 1) ∈ rndReal M hκM hωκ π G α) ∧
    (∀ e T i n x, ZFSet.pair e T ∈ G → i ∈ ZFSet.omega.{u} → n ∈ ZFSet.omega.{u} →
      ZFSet.pair (ZFSet.pair α n) x ∈ π → ZFSet.pair i x ∈ e →
      (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 1) ∉ s) →
      ZFSet.pair n (zfNat.{u} 0) ∈ rndReal M hκM hωκ π G α) := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hESetM : TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ ∈ M.carrier :=
    TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hTSetM : TransitiveModel.powersetIn M.carrier rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 2)
  have hαM : α ∈ M.carrier := TransitiveModel.trans (M := M.carrier) hκM hακ
  let GSet := genericSet poset G
  have : TransitiveModel MG := (M.extend poset hG).model
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  let oneBits := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
            ∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) ZFSet.omega.{u}
  have hOneMG : oneBits ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
          ∃ i ∈ ρ 4, ∃ pa ∈ ρ 5, pa = ZFSet.pair (ρ 6) (ρ 0) ∧
            ∃ x ∈ ρ 7, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
              ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 5 0).and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 14).and ((PureDelta0.pair_mem 2 0 4).and
            (PureDelta0.ball 3 (PureDelta0.pair_mem 3 16 0).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [GSet, TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, κ, π, zfNat.{u} 0]
      (by simp [hGSetMG, hSubMG hESetM, hSubMG hTSetM, hWMG, hSubMG hκWM, hSubMG hαM,
        hSubMG hκM, hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hWMG
  have hRealMG : rndReal M hκM hωκ π G α ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ n ∈ ρ 1,
        (ρ 0 = ZFSet.pair n (ρ 2) ∧ n ∈ ρ 3) ∨ (ρ 0 = ZFSet.pair n (ρ 4) ∧ n ∉ ρ 3)) :=
      PureDelta0.bex 1 (((PureDelta0.isPair 0 3 1).and (PureDelta0.mem 0 4)).or
        ((PureDelta0.isPair 0 5 1).and (PureDelta0.mem 0 4).not))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega.{u}, zfNat.{u} 1, oneBits, zfNat.{u} 0]
      (by simp [hWMG, hSubMG h1M, hOneMG, hSubMG h0M])
    unfold rndReal
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [oneBits, GSet, poset, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hWMG (hSubMG h2M))
  have hRealFunc : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (rndReal M hκM hωκ π G α) := by
    unfold rndReal; refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    by_cases h1 : n ∈ oneBits
    · refine ⟨zfNat 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩, n, hnW, Or.inl ⟨rfl, h1⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, ⟨hp, _⟩ | ⟨hp, hNot⟩⟩ := ZFSet.mem_sep.mp hb
      · exact (ZFSet.pair_inj.mp hp).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNot h1).elim
    · refine ⟨zfNat 0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩, n, hnW, Or.inr ⟨rfl, h1⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, ⟨hp, hYes⟩ | ⟨hp, _⟩⟩ := ZFSet.mem_sep.mp hb
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 hYes).elim
      · exact (ZFSet.pair_inj.mp hp).2
  refine ⟨mem_cantorRealsIn.mpr ⟨hRealMG, hRealFunc⟩,
    fun e T i n x hpG hiW hnW hπα hix hForb0 => ?_,
    fun e T i n x hpG hiW hnW hπα hix hForb1 => ?_⟩
  · have : TransitiveModel M.carrier := M.model
    obtain ⟨_, heF, _, hTPow, hEq, _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hG.subset hpG)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hxκ : x ∈ κ := (ZFSet.pair_mem_prod.mp (hπInj.1.1 hπα)).2
    have hn1 : n ∈ oneBits := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T,
      (mem_genericSet hG.subset).mpr hpG, e, heF, T, hTPow, rfl, i, hiW, ZFSet.pair α n,
      ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩, rfl, x, hxκ, hπα, hix, hForb0⟩
    unfold rndReal
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩,
      n, hnW, Or.inl ⟨rfl, hn1⟩⟩
  · have hn0 : n ∉ oneBits := fun hn1 => by
      obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pa', _, hpa'Eq, x', _, hpa'π, hiqx,
          hForb0⟩ := ZFSet.mem_sep.mp hn1
      have hx'Eq : x' = x := (isFunction_of_isFunc hπInj.1).2 _ _ _ (hpa'Eq ▸ hpa'π) hπα
      exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
        (hG.toIsFilter.compat ((mem_genericSet hG.subset).mp hqGSet) hpG)
        hiqW hiW (hx'Eq ▸ hiqx) hix hForb0 hForb1
    unfold rndReal
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩,
      n, hnW, Or.inr ⟨rfl, hn0⟩⟩

/-- Distinct coordinates `α ≠ β ∈ κ` yield distinct random Cantor reals
`rndReal ... α ≠ rndReal ... β`. -/
theorem rndReal_injective (M : CTM.{u}) {κ π α β : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ) (hNe : α ≠ β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    rndReal M hκM hωκ π G α ≠ rndReal M hκM hωκ π G β := by
  intro hEq
  let poset := randomPoset M.carrier κ hκM hωκ
  have : TransitiveModel M.carrier := M.model
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hFunsM := TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hPowBM := TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM := TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M := TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M := TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  have hαM := TransitiveModel.trans (M := M.carrier) hκM hακ
  have hβM := TransitiveModel.trans (M := M.carrier) hκM hβκ
  let D := ZFSet.sep (fun p =>
    ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ pb ∈ ZFSet.prod κ ZFSet.omega.{u}, pb = ZFSet.pair β n ∧
          ∃ xa ∈ κ, ZFSet.pair pa xa ∈ π ∧ ZFSet.pair i xa ∈ e ∧
          ∃ xb ∈ κ, ZFSet.pair pb xb ∈ π ∧ ZFSet.pair j xb ∈ e ∧
          ((∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s ∧ ZFSet.pair j (zfNat.{u} 1) ∉ s) ∨
           (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 1) ∉ s ∧ ZFSet.pair j (zfNat.{u} 0) ∉ s)))
    poset.P
  have hDM : D ∈ M.carrier := by
    let pDisj :=
      (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 19 0).not.and
        (PureDelta0.pair_mem 5 20 0).not)).or
      (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 20 0).not.and
        (PureDelta0.pair_mem 5 19 0).not))
    let pXb := PureDelta0.bex 15 ((PureDelta0.pair_mem 2 0 17).and
      ((PureDelta0.pair_mem 4 0 8).and pDisj))
    let pXa := PureDelta0.bex 14 ((PureDelta0.pair_mem 2 0 16).and
      ((PureDelta0.pair_mem 4 0 7).and pXb))
    let pPb := PureDelta0.bex 10 ((PureDelta0.isPair 13 4 0).and pXa)
    let pPa := PureDelta0.bex 9 ((PureDelta0.isPair 11 3 0).and pPb)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ n ∈ ρ 3, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
            ∃ pa ∈ ρ 4, pa = ZFSet.pair (ρ 5) n ∧
            ∃ pb ∈ ρ 4, pb = ZFSet.pair (ρ 6) n ∧
            ∃ xa ∈ ρ 7, ZFSet.pair pa xa ∈ ρ 8 ∧ ZFSet.pair i xa ∈ e ∧
            ∃ xb ∈ ρ 7, ZFSet.pair pb xb ∈ ρ 8 ∧ ZFSet.pair j xb ∈ e ∧
            ((∀ s ∈ T, ZFSet.pair i (ρ 9) ∉ s ∧ ZFSet.pair j (ρ 10) ∉ s) ∨
             (∀ s ∈ T, ZFSet.pair i (ρ 10) ∉ s ∧ ZFSet.pair j (ρ 9) ∉ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 pPa)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, β, κ, π, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hFunsM, hPowBM, hWM, hκWM, hαM, hβM, hκM, hπM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := fun p₀ hp₀ => by
    obtain ⟨e, heF, Q, hQPow, hQP, hQLe, n, hnW, i, hiW, j, hjW, hix, hjx, hDisj⟩ :=
      rnd_diff_dense hκM hωκ hπM hπInj hακ hβκ hNe hp₀
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩
    have hpb := ZFSet.pair_mem_prod.mpr ⟨hβκ, hnW⟩
    exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, n, hnW, i, hiW, j, hjW,
      _, hpa, rfl, _, hpb, rfl, _, apply_mem_codomain hπInj.1 hpa,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa), hix,
      _, apply_mem_codomain hπInj.1 hpb,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpb), hjx,
      hDisj⟩, hQLe⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, e, _, T, _, rfl, n, hnW, i, hiW, j, hjW, pa, _, rfl, pb, _, rfl,
    xa, _, hpaπ, hix, xb, _, hpbπ, hjx, hCase⟩ := ZFSet.mem_sep.mp hpD
  have hαInfo := rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hακ hG
  have hβInfo := rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hβκ hG
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hαFn := isFunction_of_isFunc (mem_cantorRealsIn.mp hαInfo.1).2
  rcases hCase with h10 | h01
  · have h1 := hαInfo.2.1 e T i n xa hpG hiW hnW hpaπ hix fun s hs => (h10 s hs).1
    have h0 := hEq ▸ hβInfo.2.2 e T j n xb hpG hjW hnW hpbπ hjx fun s hs => (h10 s hs).2
    exact zfNat_zero_ne_zfNat_one (hαFn.2 n _ _ h0 h1)
  · have h0 := hαInfo.2.2 e T i n xa hpG hiW hnW hpaπ hix fun s hs => (h01 s hs).1
    have h1 := hEq ▸ hβInfo.2.1 e T j n xb hpG hjW hnW hpbπ hjx fun s hs => (h01 s hs).2
    exact zfNat_zero_ne_zfNat_one (hαFn.2 n _ _ h0 h1)

/-- General coordinate-support cardinality bound for a nice antichain map
`Φ : Dom → antichainsIn M (randomPoset M κ)`: if `Dom ↪ λ` for an infinite ordinal `λ ∈ M`, then
the coordinate support `I = ⋃_{u ∈ Dom} ⋃_{(e, T) ∈ apply Φ u} ran e ⊆ κ` lies in `M` and injects
into `λ`. -/
theorem randomPoset_support_card_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ Dom lam Φ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hDomM : Dom ∈ M) (hLamM : lam ∈ M) (hLamOrd : lam.IsOrdinal) (hWSub : ZFSet.omega.{u} ⊆ lam)
    (hDomInj : HasInjectionIn M Dom lam)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M Dom (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
    let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
    let I := ZFSet.sep (fun x => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
      ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ
    I ∈ M ∧ HasInjectionIn M I lam := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let U := ZFSet.sUnion (ran Φ)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hΦM)
  have hRanInj : HasInjectionIn M (ran Φ) lam :=
    hasInjectionIn_trans (ran_mem hΦM) hDomM hLamM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hDomM ⟨Φ, hΦM,
        ⟨fun pr hpr => let ⟨u, hu, _, _, hE⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hE ▸ hpr⟩⟩, hΦFunc.2⟩,
        fun A hA => let ⟨u, huA⟩ := mem_ran.mp hA
          ⟨u, (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1, huA⟩⟩) hDomInj
  have hUInj : HasInjectionIn M U lam := by
    refine hasInjectionIn_sUnion_countable_of_inj (ran_mem hΦM) hLamM hLamOrd hWSub hRanInj
      fun A hA => ?_
    obtain ⟨u, huA⟩ := mem_ran.mp hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2
    exact randomPoset_hasCCC hκM hωκ A hAM hAnti
  let I := ZFSet.sep (fun x => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
    ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ
  have hIEq : I = ZFSet.sep (fun x => ∃ p ∈ U,
      ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨u, hu, p, hp, e, he, T, hT, hpEq, i, hi, hix⟩
      have huPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hu)
      exact ⟨p, ZFSet.mem_sUnion.mpr ⟨apply Φ u, mem_ran.mpr ⟨u, huPair⟩, hp⟩,
        e, he, T, hT, hpEq, i, hi, hix⟩
    · rintro ⟨p, hpU, e, he, T, hT, hpEq, i, hi, hix⟩
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have huDom := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1
      have hAEq := apply_eq_of_mem (isFunction_of_isFunc hΦFunc) huA
      exact ⟨u, huDom, p, hAEq.symm ▸ hpA, e, he, T, hT, hpEq, i, hi, hix⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
          ∃ i ∈ ρ 4, ZFSet.pair i (ρ 0) ∈ e) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 7 (PureDelta0.pair_mem 0 4 2)))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, ESet, TSet, ZFSet.omega.{u}]
      (by simp [hUM, hESetM, hTSetM, hW])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  refine ⟨hIM, ?_⟩
  -- Build surjection `(U × ω) ↠ I` via `((e, T), i) ↦ apply e i`, so `I ↪ U × ω ↪ λ × ω ↪ λ`.
  let proj := ZFSet.sep (fun pr => ∃ p ∈ U, ∃ i ∈ ZFSet.omega.{u}, ∃ x ∈ I,
      pr = ZFSet.pair (ZFSet.pair p i) x ∧
      ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧ ZFSet.pair i x ∈ e)
    (ZFSet.prod (ZFSet.prod U ZFSet.omega.{u}) I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pi ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair pi x ∧
          ∃ p ∈ ρ 3, ∃ i ∈ ρ 4, pi = ZFSet.pair p i ∧
            ∃ e ∈ ρ 5, ∃ T ∈ ρ 6, p = ZFSet.pair e T ∧ ZFSet.pair i x ∈ e) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 3).and
            (PureDelta0.pair_mem 2 4 1)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod U ZFSet.omega.{u}, I, U, ZFSet.omega.{u},
        ESet, TSet] (by simp [TransitiveModel.prod_mem hUM hW, hIM, hUM, hW, hESetM, hTSetM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hUM hW) hIM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨pi, _, x, hxI, h0, p, hpU, i, hiW, rfl, e, he, T, hT, hpEq, hix⟩
      exact ⟨p, hpU, i, hiW, x, hxI, h0, e, he, T, hT, hpEq, hix⟩
    · rintro ⟨p, hpU, i, hiW, x, hxI, h0, e, he, T, hT, hpEq, hix⟩
      exact ⟨ZFSet.pair p i, ZFSet.pair_mem_prod.mpr ⟨hpU, hiW⟩, x, hxI, h0,
        p, hpU, i, hiW, rfl, e, he, T, hT, hpEq, hix⟩
  have hProjPart : ZFSet.IsFunc (dom proj) I proj ∧
      ∀ x ∈ I, ∃ z ∈ dom proj, ZFSet.pair z x ∈ proj := by
    refine ⟨⟨fun pr hpr => by
      obtain ⟨hProd, p, _, i, _, x, hxI, hEq, _⟩ := ZFSet.mem_sep.mp hpr
      exact hEq ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨x, hEq ▸ hpr⟩, hxI⟩,
      fun z hz => by
        obtain ⟨x, hzx⟩ := mem_dom.mp hz
        refine ⟨x, hzx, fun x' hzx' => ?_⟩
        obtain ⟨_, p, _, i, _, _, _, hEq1, e, heE, _, _, hpEq1, hix1⟩ := ZFSet.mem_sep.mp hzx
        obtain ⟨_, p', _, i', _, _, _, hEq2, e', _, _, _, hpEq2, hix2⟩ := ZFSet.mem_sep.mp hzx'
        obtain ⟨hz1, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨hz2, rfl⟩ := ZFSet.pair_inj.mp hEq2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hz1.symm.trans hz2)
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hpEq1.symm.trans hpEq2)
        exact (isFunction_of_isFunc
          ((TransitiveModel.mem_funsIn hW hκM).mp heE).2).2 i x' x hix2 hix1⟩,
      fun x hxI => by
        obtain ⟨_, p, hpU, e, heE, T, hT, hpEq, i, hiW, hix⟩ := ZFSet.mem_sep.mp (hIEq ▸ hxI)
        have hMem : ZFSet.pair (ZFSet.pair p i) x ∈ proj := ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpU, hiW⟩, hxI⟩,
            p, hpU, i, hiW, x, hxI, rfl, e, heE, T, hT, hpEq, hix⟩
        exact ⟨ZFSet.pair p i, mem_dom.mpr ⟨x, hMem⟩, hMem⟩⟩
  have hDomSub : dom proj ⊆ ZFSet.prod U ZFSet.omega.{u} := fun z hz => by
    obtain ⟨x, hzx⟩ := mem_dom.mp hz
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hzx)).1
  have hIInjUW : HasInjectionIn M I (ZFSet.prod U ZFSet.omega.{u}) :=
    hasInjectionIn_trans hIM (dom_mem hProjM) (TransitiveModel.prod_mem hUM hW)
      (hasInjectionIn_of_hasSurjectionIn hIM (dom_mem hProjM) ⟨proj, hProjM, hProjPart⟩)
      (hasInjectionIn_of_subset (dom_mem hProjM) hDomSub)
  exact hasInjectionIn_trans hIM (TransitiveModel.prod_mem hUM hW) hLamM hIInjUW
    (hasInjectionIn_trans (TransitiveModel.prod_mem hUM hW) (TransitiveModel.prod_mem hLamM hW)
      hLamM (hasInjectionIn_prod_map hUM hW hLamM hW hUInj (hasInjectionIn_refl hW))
      (hasInjectionIn_infinite_ord_prod_omega hLamM hLamOrd hWSub))

/-! ### Measure Algebra on Binary Trees -/

section MeasureAlgebra

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem rndIsTree_union {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndIsTree (A ∪ B) :=
  ⟨fun _ hs => (ZFSet.mem_union.mp hs).elim (fun h => hA.1 h) (fun h => hB.1 h),
   fun s hs m hm hsub => (ZFSet.mem_union.mp hs).elim
     (fun h => ZFSet.mem_union.mpr (Or.inl (hA.2 s h m hm hsub)))
     (fun h => ZFSet.mem_union.mpr (Or.inr (hB.2 s h m hm hsub)))⟩

theorem rndIsTree_inter {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndIsTree (A ∩ B) :=
  ⟨fun _ hs => hA.1 (ZFSet.mem_inter.mp hs).1,
   fun s hs m hm hsub => ZFSet.mem_inter.mpr
     ⟨hA.2 s (ZFSet.mem_inter.mp hs).1 m hm hsub,
      hB.2 s (ZFSet.mem_inter.mp hs).2 m hm hsub⟩⟩

private theorem rndDensity_union_add_inter (A B : ZFSet.{u}) (n : ℕ) :
    rndDensity (A ∪ B) n + rndDensity (A ∩ B) n = rndDensity A n + rndDensity B n := by
  unfold rndDensity
  rw [← add_div, ← add_div]
  congr 1
  have hU : rndLevelSet (A ∪ B) n = rndLevelSet A n ∪ rndLevelSet B n := by
    ext v; simp only [Finset.mem_union, mem_rndLevelSet, ZFSet.mem_union]
  have hI : rndLevelSet (A ∩ B) n = rndLevelSet A n ∩ rndLevelSet B n := by
    ext v; simp only [Finset.mem_inter, mem_rndLevelSet, ZFSet.mem_inter]
  rw [hU, hI]
  exact_mod_cast Finset.card_union_add_card_inter (rndLevelSet A n) (rndLevelSet B n)

private theorem rndMeas_union_add_inter {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndMeas (A ∪ B) + rndMeas (A ∩ B) = rndMeas A + rndMeas B := by
  apply le_antisymm
  · by_contra hGt; push Not at hGt
    let δ := (rndMeas (A ∪ B) + rndMeas (A ∩ B) - (rndMeas A + rndMeas B)) / 2
    have hδDef : 2 * δ = rndMeas (A ∪ B) + rndMeas (A ∩ B) - (rndMeas A + rndMeas B) := by
      dsimp only [δ]; ring
    have hδ : 0 < δ := by linarith
    obtain ⟨n₁, hn₁⟩ := exists_rndDensity_lt (T := A) (by linarith : rndMeas A < rndMeas A + δ)
    obtain ⟨n₂, hn₂⟩ := exists_rndDensity_lt (T := B) (by linarith : rndMeas B < rndMeas B + δ)
    let N := max n₁ n₂
    have h1 := lt_of_le_of_lt (rndDensity_antitone hA (le_max_left n₁ n₂)) hn₁
    have h2 := lt_of_le_of_lt (rndDensity_antitone hB (le_max_right n₁ n₂)) hn₂
    linarith [rndMeas_le_density (A ∪ B) N, rndMeas_le_density (A ∩ B) N,
      rndDensity_union_add_inter A B N, hδDef]
  · by_contra hLt; push Not at hLt
    let δ := (rndMeas A + rndMeas B - (rndMeas (A ∪ B) + rndMeas (A ∩ B))) / 2
    have hδDef : 2 * δ = rndMeas A + rndMeas B - (rndMeas (A ∪ B) + rndMeas (A ∩ B)) := by
      dsimp only [δ]; ring
    have hδ : 0 < δ := by linarith
    obtain ⟨n₁, hn₁⟩ := exists_rndDensity_lt (T := A ∪ B)
      (by linarith : rndMeas (A ∪ B) < rndMeas (A ∪ B) + δ)
    obtain ⟨n₂, hn₂⟩ := exists_rndDensity_lt (T := A ∩ B)
      (by linarith : rndMeas (A ∩ B) < rndMeas (A ∩ B) + δ)
    let N := max n₁ n₂
    have h1 := lt_of_le_of_lt
      (rndDensity_antitone (rndIsTree_union hA hB) (le_max_left n₁ n₂)) hn₁
    have h2 := lt_of_le_of_lt
      (rndDensity_antitone (rndIsTree_inter hA hB) (le_max_right n₁ n₂)) hn₂
    linarith [rndMeas_le_density A N, rndMeas_le_density B N,
      rndDensity_union_add_inter A B N, hδDef]

private theorem rndMeas_le_one (T : ZFSet.{u}) : rndMeas T ≤ 1 :=
  le_trans (rndMeas_le_density T 0) (rndDensity_le_one T 0)

private theorem rndMeas_inter_ge {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndMeas A + rndMeas B - 1 ≤ rndMeas (A ∩ B) := by
  linarith [rndMeas_union_add_inter hA hB, rndMeas_le_one (A ∪ B)]

private theorem rndMeas_union_le_add {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndMeas (A ∪ B) ≤ rndMeas A + rndMeas B := by
  linarith [rndMeas_union_add_inter hA hB, rndMeas_nonneg (A ∩ B)]

/-- Finite union of a family `f : Fin j → ZFSet` of binary trees. -/
def rndFinUnion : {j : ℕ} → (Fin j → ZFSet.{u}) → ZFSet.{u}
  | 0, _ => ∅
  | _ + 1, f => f 0 ∪ rndFinUnion (fun i => f i.succ)

theorem mem_rndFinUnion : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}} {s : ZFSet.{u}},
    s ∈ rndFinUnion f ↔ ∃ i : Fin j, s ∈ f i
  | 0, _, _ => by
    simp only [rndFinUnion, ZFSet.notMem_empty, false_iff, not_exists]
    intro i; exact Fin.elim0 i
  | _ + 1, f, s => by
    rw [rndFinUnion, ZFSet.mem_union, mem_rndFinUnion]
    constructor
    · rintro (h0 | ⟨i, hi⟩)
      · exact ⟨0, h0⟩
      · exact ⟨i.succ, hi⟩
    · rintro ⟨i, hi⟩; refine Fin.cases ?_ ?_ i hi
      · intro h0; exact Or.inl h0
      · intro j hj; exact Or.inr ⟨j, hj⟩

theorem rndFinUnion_mem : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, f i ∈ M) → rndFinUnion f ∈ M
  | 0, _, _ => TransitiveModel.empty_mem M
  | _ + 1, _, hf => TransitiveModel.union_mem (hf 0) (rndFinUnion_mem fun i => hf i.succ)

theorem rndFinUnion_isTree : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, rndIsTree (f i)) → rndIsTree (rndFinUnion f)
  | 0, _, _ => ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | _ + 1, _, hf => rndIsTree_union (hf 0) (rndFinUnion_isTree fun i => hf i.succ)

private theorem rndMeas_rndFinUnion_le : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, rndIsTree (f i)) → rndMeas (rndFinUnion f) ≤ ∑ i : Fin j, rndMeas (f i)
  | 0, _, _ => by
    dsimp only [rndFinUnion]; rw [Fin.sum_univ_zero]
    have h0 : rndDensity (∅ : ZFSet.{u}) 0 = 0 := by
      unfold rndDensity rndLevelSet
      simp only [ZFSet.notMem_empty, Finset.filter_false, Finset.card_empty,
        Nat.cast_zero, zero_div]
    linarith [rndMeas_le_density ∅ 0]
  | n + 1, f, hf => by
    dsimp only [rndFinUnion]
    rw [Fin.sum_univ_succ]
    have h1 := rndMeas_union_le_add (hf 0) (rndFinUnion_isTree fun i : Fin n => hf i.succ)
    have h2 := rndMeas_rndFinUnion_le (f := fun i : Fin n => f i.succ) fun i => hf i.succ
    linarith

private theorem rndMeas_rndFinUnion_eq_sum : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, rndIsTree (f i)) → (∀ a b, a ≠ b → rndMeas (f a ∩ f b) = 0) →
    rndMeas (rndFinUnion f) = ∑ i : Fin j, rndMeas (f i)
  | 0, _, _, _ => by
    dsimp only [rndFinUnion]; rw [Fin.sum_univ_zero]
    have h0 : rndDensity (∅ : ZFSet.{u}) 0 = 0 := by
      unfold rndDensity rndLevelSet
      simp only [ZFSet.notMem_empty, Finset.filter_false, Finset.card_empty,
        Nat.cast_zero, zero_div]
    linarith [rndMeas_le_density ∅ 0, rndMeas_nonneg (∅ : ZFSet.{u})]
  | n + 1, f, hf, hDisj => by
    dsimp only [rndFinUnion]
    rw [Fin.sum_univ_succ]
    have hTailTree := rndFinUnion_isTree (fun i : Fin n => hf i.succ)
    have hInter0 : rndMeas (f 0 ∩ rndFinUnion (fun i : Fin n => f i.succ)) = 0 := by
      apply le_antisymm _ (rndMeas_nonneg _)
      have hEq : f 0 ∩ rndFinUnion (fun i : Fin n => f i.succ) =
          rndFinUnion (fun i : Fin n => f 0 ∩ f i.succ) := by
        ext s; simp only [ZFSet.mem_inter, mem_rndFinUnion]
        exact ⟨fun ⟨h0, i, hi⟩ => ⟨i, h0, hi⟩, fun ⟨i, h0, hi⟩ => ⟨h0, i, hi⟩⟩
      rw [hEq]
      have hLe := rndMeas_rndFinUnion_le (f := fun i : Fin n => f 0 ∩ f i.succ)
        fun i => rndIsTree_inter (hf 0) (hf i.succ)
      have h0 : ∀ i : Fin n, rndMeas (f 0 ∩ f i.succ) = 0 :=
        fun i => hDisj 0 i.succ (Fin.succ_ne_zero i).symm
      simpa only [h0, Finset.sum_const_zero] using hLe
    have hAdd := rndMeas_union_add_inter (hf 0) hTailTree
    rw [hInter0, add_zero] at hAdd
    rw [hAdd, rndMeas_rndFinUnion_eq_sum (f := fun i : Fin n => f i.succ) (fun i => hf i.succ)
      (fun a b hab => hDisj a.succ b.succ (fun h => hab (Fin.succ_injective _ h)))]

/-- Finite intersection of the first `N` trees `G 0, ..., G (N - 1)` inside `S₀`. -/
def rndFinInter (S₀ : ZFSet.{u}) (G : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => S₀
  | n + 1 => rndFinInter S₀ G n ∩ G n

theorem mem_rndFinInter {S₀ : ZFSet.{u}} {G : ℕ → ZFSet.{u}} :
    ∀ {N : ℕ} {s : ZFSet.{u}}, s ∈ rndFinInter S₀ G N ↔ s ∈ S₀ ∧ ∀ m < N, s ∈ G m
  | 0, _ => by simp only [rndFinInter, Nat.not_lt_zero, false_implies, implies_true, and_true]
  | n + 1, s => by
    rw [rndFinInter, ZFSet.mem_inter, mem_rndFinInter]
    constructor
    · rintro ⟨⟨hS, hlt⟩, hn⟩
      refine ⟨hS, fun m hm => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hm with h | rfl
      · exact hlt m h
      · exact hn
    · rintro ⟨hS, hall⟩
      exact ⟨⟨hS, fun m hm => hall m (Nat.lt_succ_of_lt hm)⟩, hall n (Nat.lt_succ_self n)⟩

theorem rndFinInter_isTree {S₀ : ZFSet.{u}} {G : ℕ → ZFSet.{u}}
    (hS₀ : rndIsTree S₀) (hG : ∀ m, rndIsTree (G m)) :
    ∀ N, rndIsTree (rndFinInter S₀ G N)
  | 0 => hS₀
  | n + 1 => rndIsTree_inter (rndFinInter_isTree hS₀ hG n) (hG n)

/-- Compactness of finite levels: if a countable intersection `Q = { s ∈ S₀ | ∀ m, s ∈ G m }`
has every finite initial intersection of measure `≥ c`, then `rndMeas Q ≥ c`. -/
private theorem rndMeas_iInter_ge {S₀ Q : ZFSet.{u}} {G : ℕ → ZFSet.{u}} {c : ℝ}
    (hQChar : ∀ s, s ∈ Q ↔ s ∈ S₀ ∧ ∀ m : ℕ, s ∈ G m)
    (hFinGe : ∀ N : ℕ, c ≤ rndMeas (rndFinInter S₀ G N)) :
    c ≤ rndMeas Q := by
  refine le_rndMeas_iff.mpr fun L => ?_
  -- Every `v ∈ Fin L → Bool` outside `rndLevelSet Q L` fails some `G m`; take `N` above them all.
  let Bad := open Classical in
    (Finset.univ : Finset (Fin L → Bool)).filter
      (fun v => rndOfFinBool.{u} v ∈ S₀ ∧ ¬ ∀ m : ℕ, rndOfFinBool.{u} v ∈ G m)
  let witness (v : Fin L → Bool) : ℕ :=
    open Classical in
    if h : ∃ m : ℕ, rndOfFinBool.{u} v ∉ G m then Classical.choose h + 1 else 0
  let N := Bad.sup witness
  have hSub : rndLevelSet (rndFinInter S₀ G N) L ⊆ rndLevelSet Q L := fun v hv => by
    obtain ⟨hvS, hvAll⟩ := mem_rndFinInter.mp (mem_rndLevelSet.mp hv)
    refine mem_rndLevelSet.mpr ((hQChar _).mpr ⟨hvS, fun m => ?_⟩)
    by_contra hNot
    have hvBad : v ∈ Bad := by
      open Classical in
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ v, hvS, fun hall => hNot (hall m)⟩
    have hex : ∃ m' : ℕ, rndOfFinBool.{u} v ∉ G m' := ⟨m, hNot⟩
    have hLe : witness v ≤ N := Finset.le_sup hvBad
    have hWit : witness v = Classical.choose hex + 1 := by
      open Classical in simp only [witness, hex, ↓reduceDIte]
    exact Classical.choose_spec hex (hvAll (Classical.choose hex) (by omega))
  have hDensLe : rndDensity (rndFinInter S₀ G N) L ≤ rndDensity Q L := by
    unfold rndDensity
    exact div_le_div_of_nonneg_right (by exact_mod_cast Finset.card_le_card hSub) (by positivity)
  exact le_trans (hFinGe N) (le_trans (rndMeas_le_density _ L) hDensLe)

/-! ### Product Cylinder Trees and Disjoint-Support Measure Factorization -/

/-- Cylinder tree on `2^{<ω}` restricting the `m` coordinates `idx : Fin m → ℕ` to lie in `Pat`:
a finite sequence `s ∈ rndBinSeqs` belongs to `rndCylTree idx Pat` iff whenever `dom s` contains all
`idx r` (`r : Fin m`), the induced vector `r ↦ bit(s, idx r)` lies in `Pat`. -/
def rndCylTree {m : ℕ} (idx : Fin m → ℕ) (Pat : Finset (Fin m → Bool)) : ZFSet.{u} :=
  ZFSet.sep (fun s => (∀ r : Fin m, zfNat.{u} (idx r) ∈ dom s) →
    ∃ w ∈ Pat, ∀ r : Fin m,
      ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s)
    rndBinSeqs.{u}

theorem rndCylTree_isTree {m : ℕ} (idx : Fin m → ℕ) (Pat : Finset (Fin m → Bool)) :
    rndIsTree (rndCylTree.{u} idx Pat) := by
  refine ⟨ZFSet.sep_subset, fun s hs k hk hsub => ZFSet.mem_sep.mpr ⟨?_, fun hAll => ?_⟩⟩
  · exact (rndBinSeqs_isPrunedTree.1.2 s (ZFSet.sep_subset hs) k hk hsub)
  · have hAllS : ∀ r : Fin m, zfNat.{u} (idx r) ∈ dom s := fun r => by
      obtain ⟨b, hb⟩ := mem_dom.mp (hAll r); exact mem_dom.mpr ⟨b, (mem_restrict.mp hb).1⟩
    obtain ⟨w, hwP, hwS⟩ := (ZFSet.mem_sep.mp hs).2 hAllS
    refine ⟨w, hwP, fun r => ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp (hAll r)
    obtain ⟨_, x, hx, _, hp⟩ := mem_restrict.mp hb
    have hkr : zfNat.{u} (idx r) ∈ k := (ZFSet.pair_inj.mp hp).1 ▸ hx
    exact mem_restrict.mpr ⟨hwS r, zfNat (idx r), hkr, _, rfl⟩

theorem rndCylTree_mem {m : ℕ} (idx : Fin m → ℕ) (Pat : Finset (Fin m → Bool)) :
    rndCylTree.{u} idx Pat ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hTrue : Definable1 M (fun _ : ZFSet.{u} => True) :=
    ((PureDelta0.eq 0 0).toDefinable1 (M := M) [] (by simp)).of_iff fun _ _ => by simp
  have hFalse : Definable1 M (fun _ : ZFSet.{u} => False) :=
    ((PureDelta0.eq 0 0).not.toDefinable1 (M := M) [] (by simp)).of_iff fun _ _ => by simp
  have hDomFin : ∀ (S : Finset (Fin m)),
      Definable1 M (fun s : ZFSet.{u} => ∀ r ∈ S, zfNat.{u} (idx r) ∈ dom s) := by
    intro S; induction S using Finset.induction_on with
    | empty => exact hTrue.of_iff fun _ _ => by simp
    | @insert a S _ ih =>
      have hA : Definable1 M (fun s : ZFSet.{u} => zfNat.{u} (idx a) ∈ dom s) :=
        ((PureDelta0.mem_dom 1 0).toDefinable1 (M := M) [zfNat.{u} (idx a)]
          (by simp [TransitiveModel.trans hW (zfNat_mem_omega _)])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact (hA.and ih).of_iff fun _ _ => by simp
  have hAllDom : Definable1 M (fun s : ZFSet.{u} => ∀ r : Fin m, zfNat.{u} (idx r) ∈ dom s) :=
    (hDomFin Finset.univ).of_iff fun _ _ => by simp
  have hVecFin : ∀ (w : Fin m → Bool) (S : Finset (Fin m)),
      Definable1 M (fun s : ZFSet.{u} => ∀ r ∈ S,
        ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s) := by
    intro w S; induction S using Finset.induction_on with
    | empty => exact hTrue.of_iff fun _ _ => by simp
    | @insert a S _ ih =>
      let bSet := if w a then zfNat.{u} 1 else zfNat.{u} 0
      have hbM : bSet ∈ M := by
        dsimp only [bSet]; split_ifs
        · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
        · exact TransitiveModel.trans hW (zfNat_mem_omega 0)
      have hA : Definable1 M (fun s : ZFSet.{u} =>
          ZFSet.pair (zfNat.{u} (idx a)) bSet ∈ s) :=
        ((PureDelta0.mem 1 0).toDefinable1 (M := M) [ZFSet.pair (zfNat.{u} (idx a)) bSet]
          (by simp [TransitiveModel.pair_mem
            (TransitiveModel.trans hW (zfNat_mem_omega _)) hbM])).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact (hA.and ih).of_iff fun _ _ => by simp [bSet]
  have hPatDef : ∀ (P : Finset (Fin m → Bool)),
      Definable1 M (fun s : ZFSet.{u} => ∃ w ∈ P, ∀ r : Fin m,
        ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s) := by
    intro P; induction P using Finset.induction_on with
    | empty => exact hFalse.of_iff fun _ _ => by simp
    | @insert w P _ ih =>
      have hW1 : Definable1 M (fun s : ZFSet.{u} => ∀ r : Fin m,
          ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s) :=
        (hVecFin w Finset.univ).of_iff fun _ _ => by simp
      exact (hW1.or ih).of_iff fun _ _ => by simp
  exact TransitiveModel.sep_mem_of_definable
    ((hAllDom.imp (hPatDef Pat)).of_iff fun _ _ => Iff.rfl) hB

/-- Exact product density of `rndPullbackTree e_I e R ∩ rndCylTree idx Pat` at any level `L`
strictly above `idx r` (`r : Fin m`), whenever `idx` is injective and maps into coordinates outside
`ran e_I`. -/
private theorem rnd_pullback_inter_cyl_density {κ e_I e R : ZFSet.{u}} {m L : ℕ}
    (_he_I : IsInjection ZFSet.omega.{u} κ e_I) (he : IsInjection ZFSet.omega.{u} κ e)
    (_hRanSub : ran e_I ⊆ ran e) (_hR : R ⊆ rndBinSeqs)
    (idx : Fin m → ℕ) (hIdxInj : Function.Injective idx)
    (hDisj : ∀ r : Fin m, apply e (zfNat.{u} (idx r)) ∉ ran e_I)
    (hLt : ∀ r : Fin m, idx r < L) (Pat : Finset (Fin m → Bool)) :
    rndDensity (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) L =
      rndDensity (rndPullbackTree e_I e R) L * ((Pat.card : ℝ) / (2 : ℝ) ^ m) := by
  let ISet : Finset (Fin L) := Finset.univ.image fun r : Fin m => ⟨idx r, hLt r⟩
  have hISetCard : ISet.card = m := by
    rw [Finset.card_image_of_injective _ (fun r₁ r₂ h => hIdxInj (Fin.mk.inj h)), Finset.card_fin]
  let Rest : Finset (Fin L) := Finset.univ \ ISet
  let split : (Fin L → Bool) → (Fin m → Bool) × ({ j : Fin L // j ∈ Rest } → Bool) :=
    fun v => (fun r => v ⟨idx r, hLt r⟩, fun j => v j.val)
  have hSplitInj : Function.Injective split := fun v₁ v₂ hEq => by
    funext j
    by_cases hj : j ∈ ISet
    · obtain ⟨r, _, rfl⟩ := Finset.mem_image.mp hj
      exact congrFun (Prod.mk.inj hEq).1 r
    · exact congrFun (Prod.mk.inj hEq).2 ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, hj⟩⟩
  have hSplitSurj : Function.Surjective split := fun ⟨w, u⟩ => by
    let v : Fin L → Bool := fun j =>
      open Classical in
      if h : ∃ r : Fin m, idx r = j.val then w (Classical.choose h)
      else u ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, fun hj => by
        obtain ⟨r, _, hr⟩ := Finset.mem_image.mp hj
        exact h ⟨r, congrArg Fin.val hr⟩⟩⟩
    refine ⟨v, Prod.ext ?_ ?_⟩
    · funext r; dsimp only [split, v]
      have hex : ∃ r' : Fin m, idx r' = idx r := ⟨r, rfl⟩
      have hch : Classical.choose hex = r := hIdxInj (Classical.choose_spec hex)
      open Classical in simp only [hex, ↓reduceDIte, hch]
    · funext j; dsimp only [split, v]
      have hNo : ¬ ∃ r : Fin m, idx r = j.val.val := fun ⟨r, hr⟩ =>
        (Finset.mem_sdiff.mp j.property).2
          (Finset.mem_image.mpr ⟨r, Finset.mem_univ r, Fin.ext hr⟩)
      open Classical in simp only [hNo, ↓reduceDIte]
  -- Membership in `rndPullbackTree e_I e R` depends ONLY on `Rest`!
  have hPullIndep : ∀ v₁ v₂ : Fin L → Bool,
      (∀ j : Fin L, j ∈ Rest → v₁ j = v₂ j) →
      (rndOfFinBool.{u} v₁ ∈ rndPullbackTree e_I e R ↔
       rndOfFinBool.{u} v₂ ∈ rndPullbackTree e_I e R) := by
    have hDir : ∀ v₁ v₂ : Fin L → Bool, (∀ j : Fin L, j ∈ Rest → v₁ j = v₂ j) →
        rndOfFinBool.{u} v₁ ∈ rndPullbackTree e_I e R →
        rndOfFinBool.{u} v₂ ∈ rndPullbackTree e_I e R := by
      intro v₁ v₂ hAg h1
      obtain ⟨_, h1Spec⟩ := ZFSet.mem_sep.mp h1
      refine ZFSet.mem_sep.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat L, zfNat_mem_omega L, rndOfFinBool_isFunc v₂⟩, fun n hnW => ?_⟩
      obtain ⟨s, hsR, hDomS, hRel⟩ := h1Spec n hnW
      refine ⟨s, hsR, hDomS, fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      obtain ⟨jf, hjEq, rfl⟩ := (pair_mem_rndOfFinBool_iff v₂ _ _).mp hjb
      subst hjEq
      have hjRest : jf ∈ Rest := Finset.mem_sdiff.mpr ⟨Finset.mem_univ jf, fun hjI => by
        obtain ⟨r, _, hr⟩ := Finset.mem_image.mp hjI
        have hEqx : apply e (zfNat.{u} (idx r)) = x := by
          have : zfNat.{u} (idx r) = zfNat.{u} jf.val :=
            congrArg (fun z : Fin L => zfNat.{u} z.val) hr
          rw [this]; exact apply_eq_of_mem (isFunction_of_isFunc he.1) hjx
        exact hDisj r (hEqx.symm ▸ hx)⟩
      have hjb1 : ZFSet.pair (zfNat.{u} jf.val) (if v₂ jf then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} v₁ :=
        (pair_mem_rndOfFinBool_iff v₁ _ _).mpr ⟨jf, rfl, by rw [hAg jf hjRest]⟩
      have hjDom1 : zfNat.{u} jf.val ∈ dom (rndOfFinBool.{u} v₁) :=
        (dom_eq_of_isFunc (rndOfFinBool_isFunc v₁)).symm ▸ zfNat_mem_iff.mpr jf.isLt
      exact hRel (zfNat jf.val) hjDom1 i hi x hx hjx hix _ hb hjb1
    intro v₁ v₂ hAg
    exact ⟨hDir v₁ v₂ hAg, hDir v₂ v₁ fun j hj => (hAg j hj).symm⟩
  -- Membership in `rndCylTree idx Pat` depends ONLY on `fun r => v ⟨idx r, hLt r⟩`!
  have hCylIff : ∀ v : Fin L → Bool,
      rndOfFinBool.{u} v ∈ rndCylTree idx Pat ↔ (fun r => v ⟨idx r, hLt r⟩) ∈ Pat := by
    intro v; unfold rndCylTree; rw [ZFSet.mem_sep]
    have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨zfNat L, zfNat_mem_omega L, rndOfFinBool_isFunc v⟩
    have hAllDom : ∀ r : Fin m, zfNat.{u} (idx r) ∈ dom (rndOfFinBool.{u} v) := fun r =>
      (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr (hLt r)
    simp only [hvB, hAllDom, true_and, implies_true, true_implies]
    constructor
    · rintro ⟨w, hwP, hwV⟩
      have hEq : (fun r => v ⟨idx r, hLt r⟩) = w := by
        funext r
        obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp (hwV r)
        have hEqj : j = ⟨idx r, hLt r⟩ := Fin.ext (zfNat_injective hj).symm
        subst hEqj
        cases h1 : v ⟨idx r, hLt r⟩ <;> cases h2 : w r
        · rfl
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb.symm).elim
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb).elim
        · rfl
      exact hEq.symm ▸ hwP
    · intro hvP
      refine ⟨fun r => v ⟨idx r, hLt r⟩, hvP, fun r => ?_⟩
      refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨idx r, hLt r⟩, rfl, ?_⟩
      cases h : v ⟨idx r, hLt r⟩ <;> simp only [h, Bool.false_eq_true, ↓reduceIte]
      · rfl
  let RestGood : Finset ({ j : Fin L // j ∈ Rest } → Bool) :=
    open Classical in
    Finset.univ.filter fun u =>
      ∃ v : Fin L → Bool, (∀ j : { j : Fin L // j ∈ Rest }, v j.val = u j) ∧
        rndOfFinBool.{u} v ∈ rndPullbackTree e_I e R
  have hImgPull : (rndLevelSet (rndPullbackTree e_I e R) L).image split =
      (Finset.univ : Finset (Fin m → Bool)) ×ˢ RestGood := by
    ext ⟨w, u⟩; simp only [Finset.mem_image, Finset.mem_product, Finset.mem_univ, true_and,
      RestGood, Finset.mem_filter, mem_rndLevelSet]
    constructor
    · rintro ⟨v, hvP, hEq⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
      exact ⟨v, fun _ => rfl, hvP⟩
    · rintro ⟨v₀, hv₀u, hv₀P⟩
      obtain ⟨v, hvEq⟩ := hSplitSurj (w, u)
      refine ⟨v, (hPullIndep v₀ v fun j hj => by
        have h2 := congrFun (Prod.mk.inj hvEq).2 ⟨j, hj⟩
        exact (hv₀u ⟨j, hj⟩).trans h2.symm).mp hv₀P, hvEq⟩
  have hImgInter : (rndLevelSet (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) L).image split =
      Pat ×ˢ RestGood := by
    ext ⟨w, u⟩; simp only [Finset.mem_image, Finset.mem_product, RestGood, Finset.mem_filter,
      Finset.mem_univ, true_and, mem_rndLevelSet, ZFSet.mem_inter, hCylIff]
    constructor
    · rintro ⟨v, ⟨hvP, hvPat⟩, hEq⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
      exact ⟨hvPat, v, fun _ => rfl, hvP⟩
    · rintro ⟨hwPat, v₀, hv₀u, hv₀P⟩
      obtain ⟨v, hvEq⟩ := hSplitSurj (w, u)
      have h1 := (Prod.mk.inj hvEq).1
      have h2 := (Prod.mk.inj hvEq).2
      refine ⟨v, ⟨(hPullIndep v₀ v fun j hj => (hv₀u ⟨j, hj⟩).trans (congrFun h2 ⟨j, hj⟩).symm).mp
        hv₀P, h1.symm ▸ hwPat⟩, hvEq⟩
  have hCardPull : (rndLevelSet (rndPullbackTree e_I e R) L).card = 2 ^ m * RestGood.card := by
    rw [← Finset.card_image_of_injective _ hSplitInj, hImgPull, Finset.card_product,
      Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin]
  have hCardInter : (rndLevelSet (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) L).card =
      Pat.card * RestGood.card := by
    rw [← Finset.card_image_of_injective _ hSplitInj, hImgInter, Finset.card_product]
  unfold rndDensity
  rw [hCardPull, hCardInter]
  push_cast
  have h2m : (2 : ℝ) ^ m ≠ 0 := by positivity
  have h2L : (2 : ℝ) ^ L ≠ 0 := by positivity
  field_simp

private theorem rndMeas_pullback_inter_cyl {κ e_I e R : ZFSet.{u}} {m : ℕ}
    (he_I : IsInjection ZFSet.omega.{u} κ e_I) (he : IsInjection ZFSet.omega.{u} κ e)
    (hRanSub : ran e_I ⊆ ran e) (hR : rndIsPrunedTree R)
    (idx : Fin m → ℕ) (hIdxInj : Function.Injective idx)
    (hDisj : ∀ r : Fin m, apply e (zfNat.{u} (idx r)) ∉ ran e_I)
    (Pat : Finset (Fin m → Bool)) :
    rndMeas (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) =
      rndMeas R * ((Pat.card : ℝ) / (2 : ℝ) ^ m) := by
  let S := rndPullbackTree e_I e R
  have hSTree : rndIsTree S := (rndPullbackTree_isPrunedTree he_I he hR).1
  have hCTree : rndIsTree (rndCylTree idx Pat) := rndCylTree_isTree idx Pat
  have hSMeas : rndMeas S = rndMeas R := rndMeas_rndPullbackTree he_I he hRanSub hR
  let L₀ := Finset.univ.sup (fun r : Fin m => idx r + 1)
  have hL₀ : ∀ L ≥ L₀, ∀ r : Fin m, idx r < L := fun L hL r => by
    have : idx r + 1 ≤ L₀ := Finset.le_sup (f := fun r : Fin m => idx r + 1) (Finset.mem_univ r)
    omega
  rw [← hSMeas]
  apply le_antisymm
  · by_contra hGt; push Not at hGt
    by_cases hP0 : Pat.card = 0
    · have hD : rndDensity (S ∩ rndCylTree idx Pat) L₀ = 0 := by
        rw [rnd_pullback_inter_cyl_density he_I he hRanSub hR.1.1 idx hIdxInj hDisj
          (hL₀ L₀ le_rfl) Pat, hP0]; simp
      rw [hP0] at hGt; simp only [Nat.cast_zero, zero_div, mul_zero] at hGt
      linarith [rndMeas_le_density (S ∩ rndCylTree idx Pat) L₀]
    · have hcPos : (0 : ℝ) < (Pat.card : ℝ) / (2 : ℝ) ^ m := by
        have : 0 < Pat.card := Nat.pos_of_ne_zero hP0; positivity
      set δ := (rndMeas (S ∩ rndCylTree idx Pat) - rndMeas S * ((Pat.card : ℝ) / (2 : ℝ) ^ m)) /
        ((Pat.card : ℝ) / (2 : ℝ) ^ m)
      have hδ : 0 < δ := div_pos (by linarith) hcPos
      obtain ⟨n, hn⟩ := exists_rndDensity_lt (T := S) (by linarith : rndMeas S < rndMeas S + δ)
      let L := max n L₀
      have hDn : rndDensity S L < rndMeas S + δ :=
        lt_of_le_of_lt (rndDensity_antitone hSTree (le_max_left _ _)) hn
      have hEq := rnd_pullback_inter_cyl_density he_I he hRanSub hR.1.1 idx hIdxInj hDisj
        (hL₀ L (le_max_right _ _)) Pat
      have hMul : rndDensity S L * ((Pat.card : ℝ) / (2 : ℝ) ^ m) <
          (rndMeas S + δ) * ((Pat.card : ℝ) / (2 : ℝ) ^ m) :=
        mul_lt_mul_of_pos_right hDn hcPos
      have hCancel : (rndMeas S + δ) * ((Pat.card : ℝ) / (2 : ℝ) ^ m) =
          rndMeas (S ∩ rndCylTree idx Pat) := by
        rw [add_mul]; dsimp only [δ]; rw [div_mul_cancel₀ _ (ne_of_gt hcPos)]; ring
      linarith [rndMeas_le_density (S ∩ rndCylTree idx Pat) L]
  · refine le_rndMeas_iff.mpr fun n => ?_
    let L := max n L₀
    have hLe := rndDensity_antitone (rndIsTree_inter hSTree hCTree) (le_max_left n L₀)
    rw [rnd_pullback_inter_cyl_density he_I he hRanSub hR.1.1 idx hIdxInj hDisj
      (hL₀ L (le_max_right _ _)) Pat] at hLe
    exact le_trans (mul_le_mul_of_nonneg_right (rndMeas_le_density S L) (by positivity)) hLe

end MeasureAlgebra

/-! ### Finite Pairwise-Incompatible Exhaustion on a Fixed Support `e_I` -/

/-- **Exhaustion on a fixed support `e_I`**: if `e_I : ω ↪ κ` (`ω ⊆ ran e_I`) and `S ∈ M` is a
subset of `{ (e_I, R) ∈ (randomPoset M κ).P }` that is dense among all conditions on `e_I` (every
positive-measure pruned tree `R₀ ∈ M` has a positive-measure pruned subtree `R ⊆ R₀` with
`(e_I, R) ∈ S`), then for every `δ > 0` there is a finite pairwise-incompatible family
`R : Fin j → ZFSet` of pruned trees in `M` with `(e_I, R i) ∈ S` and
`1 - δ < rndMeas (rndFinUnion R)`. -/
private theorem rnd_exhaustion_on_eI {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ e_I S : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (_hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hSM : S ∈ M) (hSSub : S ⊆ (randomPoset M κ hκM hωκ).P)
    (hSOnE : ∀ p ∈ S, ∃ R, p = ZFSet.pair e_I R)
    (hSDense : ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
      ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧ ZFSet.pair e_I R ∈ S)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (j : ℕ) (R : Fin j → ZFSet.{u}),
      (∀ i, R i ∈ M) ∧ (∀ i, rndIsPrunedTree (R i)) ∧
      (∀ i, ZFSet.pair e_I (R i) ∈ S) ∧
      (∀ a b, a ≠ b → rndMeas (R a ∩ R b) = 0) ∧
      1 - δ < rndMeas (rndFinUnion R) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  -- Take a maximal antichain `A ⊆ S` in `poset`; `A` is countable in `M`.
  obtain ⟨A, hAAnti, hASub, hAMax⟩ := exists_max_antichain_in_subset poset hSM hSSub
  obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAAnti
  have hACnt : IsCountableIn M A := randomPoset_hasCCC hκM hωκ A hAM hAnti
  -- `A` is nonempty (since `rndBinSeqs` has measure 1).
  obtain ⟨R₀, hR₀M, _, _, _, hp₀S⟩ :=
    hSDense rndBinSeqs hB rndBinSeqs_isPrunedTree (by rw [rndMeas_rndBinSeqs]; norm_num)
  obtain ⟨q₀, hq₀A, _⟩ := hAMax _ hp₀S
  obtain ⟨enum, hEnumM, hEnumFunc, hEnumSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hAM hW hq₀A hACnt
  -- Build the increasing union sequence `U : ω → 𝒫(rndBinSeqs)` with
  -- `U(j) = ⋃_{i < j} snd(enum(i))`.
  let U := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u},
      ∃ V ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair j V ∧
      (∀ s ∈ V, ∃ i ∈ j, ∃ p ∈ A, ZFSet.pair i p ∈ enum ∧
        ∃ R ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, p = ZFSet.pair e_I R ∧ s ∈ R) ∧
      (∀ i ∈ j, ∀ p ∈ A, ZFSet.pair i p ∈ enum →
        ∀ R ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, p = ZFSet.pair e_I R → ∀ s ∈ R, s ∈ V))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ V ∈ ρ 2, ρ 0 = ZFSet.pair j V ∧
          (∀ s ∈ V, ∃ i ∈ j, ∃ p ∈ ρ 3, ZFSet.pair i p ∈ ρ 4 ∧ ∃ R ∈ ρ 2,
            p = ZFSet.pair (ρ 5) R ∧ s ∈ R) ∧
          (∀ i ∈ j, ∀ p ∈ ρ 3, ZFSet.pair i p ∈ ρ 4 → ∀ R ∈ ρ 2,
            p = ZFSet.pair (ρ 5) R → ∀ s ∈ R, s ∈ V)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
          (PureDelta0.bex 7 ((PureDelta0.isPair 11 0 1).and (PureDelta0.mem 3 0))))))).and
         (PureDelta0.ball 1 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp
           (PureDelta0.ball 6 ((PureDelta0.isPair 10 0 1).imp
             (PureDelta0.ball 0 (PureDelta0.mem 0 4))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u}, A, enum, e_I]
      (by simp [hW, hPowBM, hAM, hEnumM, he_IM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hPowBM)
  -- Define the concrete `R_i` for each `i : ℕ`.
  have hRSpec : ∀ i : ℕ, ∃ R ∈ M, rndIsPrunedTree R ∧ 0 < rndMeas R ∧
      apply enum (zfNat.{u} i) = ZFSet.pair e_I R ∧ ZFSet.pair e_I R ∈ A := fun i => by
    have hpA : apply enum (zfNat.{u} i) ∈ A := apply_mem_codomain hEnumFunc (zfNat_mem_omega i)
    obtain ⟨R, hEq⟩ := hSOnE _ (hASub hpA)
    obtain ⟨_, _, _, hRPow, hEq', _, _, hRPr, hRPos⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hSSub (hASub hpA))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq')
    exact ⟨R, ((TransitiveModel.mem_powersetIn hB).mp hRPow).1, hRPr, hRPos, hEq, hEq ▸ hpA⟩
  let Rseq (i : ℕ) : ZFSet.{u} := Classical.choose (hRSpec i)
  have hRseqM : ∀ i, Rseq i ∈ M := fun i => (Classical.choose_spec (hRSpec i)).1
  have hRseqPr : ∀ i, rndIsPrunedTree (Rseq i) := fun i => (Classical.choose_spec (hRSpec i)).2.1
  have hRseqApp : ∀ i, apply enum (zfNat.{u} i) = ZFSet.pair e_I (Rseq i) :=
    fun i => (Classical.choose_spec (hRSpec i)).2.2.2.1
  have hRseqA : ∀ i, ZFSet.pair e_I (Rseq i) ∈ A :=
    fun i => (Classical.choose_spec (hRSpec i)).2.2.2.2
  have hUFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) U ∧
      ∀ j : ℕ, apply U (zfNat.{u} j) = rndFinUnion (fun i : Fin j => Rseq i.val) := by
    have hPairMem : ∀ j : ℕ,
        ZFSet.pair (zfNat.{u} j) (rndFinUnion (fun i : Fin j => Rseq i.val)) ∈ U := by
      intro j
      have hVM : rndFinUnion (fun i : Fin j => Rseq i.val) ∈ M :=
        rndFinUnion_mem fun i => hRseqM i.val
      have hVSub : rndFinUnion (fun i : Fin j => Rseq i.val) ⊆ rndBinSeqs.{u} :=
        (rndFinUnion_isTree fun i => (hRseqPr i.val).1).1
      have hVPow := (TransitiveModel.mem_powersetIn hB).mpr ⟨hVM, hVSub⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, hVPow⟩,
        zfNat j, zfNat_mem_omega j, _, hVPow, rfl, fun s hs => ?_,
        fun i hi p hpA hip R _ hpEq s hs => ?_⟩
      · obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hs
        have hpEq := hRseqApp i.val
        have hip := hpEq ▸ pair_apply_mem (isFunction_of_isFunc hEnumFunc)
          ((dom_eq_of_isFunc hEnumFunc).symm ▸ zfNat_mem_omega i.val)
        exact ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt, ZFSet.pair e_I (Rseq i.val), hRseqA i.val,
          hip, Rseq i.val,
          (TransitiveModel.mem_powersetIn hB).mpr ⟨hRseqM i.val, (hRseqPr i.val).1.1⟩, rfl, hi⟩
      · obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hi)
        have hiv : iv < j := zfNat_mem_iff.mp hi
        have hEqp := (apply_eq_of_mem (isFunction_of_isFunc hEnumFunc) hip).symm.trans (hRseqApp iv)
        have hREq : R = Rseq iv := (ZFSet.pair_inj.mp (hpEq.symm.trans hEqp)).2
        exact mem_rndFinUnion.mpr ⟨⟨iv, hiv⟩, hREq ▸ hs⟩
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) U := by
      refine ⟨ZFSet.sep_subset, fun jW hjW => ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
      refine ⟨rndFinUnion (fun i : Fin j => Rseq i.val), hPairMem j, fun V' hV' => ?_⟩
      obtain ⟨_, _, _, _, hV'P, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hV'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext s; constructor
      · intro hsV'
        obtain ⟨i, hi, p, _, hip, R, _, hpEq, hsR⟩ := h1 s hsV'
        obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hi)
        have hEqp := (apply_eq_of_mem (isFunction_of_isFunc hEnumFunc) hip).symm.trans (hRseqApp iv)
        have hREq : R = Rseq iv := (ZFSet.pair_inj.mp (hpEq.symm.trans hEqp)).2
        exact mem_rndFinUnion.mpr ⟨⟨iv, zfNat_mem_iff.mp hi⟩, hREq ▸ hsR⟩
      · intro hsU
        obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hsU
        have hpEq := hRseqApp i.val
        have hip := hpEq ▸ pair_apply_mem (isFunction_of_isFunc hEnumFunc)
          ((dom_eq_of_isFunc hEnumFunc).symm ▸ zfNat_mem_omega i.val)
        exact h2 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt) _ (hRseqA i.val) hip (Rseq i.val)
          ((TransitiveModel.mem_powersetIn hB).mpr ⟨hRseqM i.val, (hRseqPr i.val).1.1⟩) rfl s hi
    exact ⟨hFunc, fun j => apply_eq_of_mem (isFunction_of_isFunc hFunc) (hPairMem j)⟩
  -- Apply `rnd_tree_exhaustion_approx` to `S₀ = rndBinSeqs` and `U`!
  obtain ⟨j, hjGt⟩ := rnd_tree_exhaustion_approx hB rndBinSeqs_isPrunedTree
    ((TransitiveModel.mem_funsIn hW hPowBM).mpr ⟨hUM, hUFunc.1⟩)
    (fun j => hUFunc.2 j ▸ rndFinUnion_isTree fun i => (hRseqPr i.val).1)
    (fun j s hs => by
      rw [hUFunc.2 j] at hs; rw [hUFunc.2 (j + 1)]
      obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hs
      exact mem_rndFinUnion.mpr ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, hi⟩)
    (fun R₀ hR₀M hR₀Pr _ hR₀Pos => by
      obtain ⟨R, hRM, hRPr, hRSub, hRPos, hpS⟩ := hSDense R₀ hR₀M hR₀Pr hR₀Pos
      obtain ⟨q, hqA, hComp⟩ := hAMax _ hpS
      obtain ⟨iW, hiW, hiq⟩ := hEnumSurj q hqA
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiW
      have hqEq : q = ZFSet.pair e_I (Rseq i) :=
        (apply_eq_of_mem (isFunction_of_isFunc hEnumFunc) hiq).symm.trans (hRseqApp i)
      have hPosInter : 0 < rndMeas (R ∩ Rseq i) := by
        have hc := (randomPoset_compat_iff hκM hωκ (hSSub hpS) (hSSub (hASub (hqEq ▸ hqA)))
          he_IF he_IInj (fun _ h => h) (fun _ h => h)).mp (hqEq ▸ hComp)
        rwa [rndPullbackTree_self he_IInj hRPr, rndPullbackTree_self he_IInj (hRseqPr i)] at hc
      refine ⟨i + 1, lt_of_lt_of_le hPosInter (rndMeas_mono fun s hs => ?_)⟩
      rw [hUFunc.2 (i + 1)]
      exact ZFSet.mem_inter.mpr ⟨hRSub (ZFSet.mem_inter.mp hs).1,
        mem_rndFinUnion.mpr ⟨⟨i, Nat.lt_succ_self i⟩, (ZFSet.mem_inter.mp hs).2⟩⟩)
    hδ
  rw [rndMeas_rndBinSeqs, hUFunc.2 j] at hjGt
  -- Deduplicate `Rseq 0, ..., Rseq (j - 1)` so distinct indices map to distinct elements of `A`.
  let distinct : {k : ℕ} → (Fin k → ZFSet.{u}) →
      ∃ (j' : ℕ) (R' : Fin j' → ZFSet.{u}),
        (∀ i, ∃ a, R' i = Rseq a ∧ a < k) ∧
        (∀ a b, a ≠ b → R' a ≠ R' b) ∧
        (∀ a : Fin k, ∃ i : Fin j', R' i = Rseq a.val) := by
    intro k; induction k with
    | zero =>
      intro _
      exact ⟨0, Fin.elim0, fun i => Fin.elim0 i, fun a => Fin.elim0 a, fun a => Fin.elim0 a⟩
    | succ k ih =>
      intro _
      obtain ⟨j', R', hSub, hInj, hCov⟩ := ih (fun a => Rseq a.val)
      by_cases hIn : ∃ i : Fin j', R' i = Rseq k
      · refine ⟨j', R', fun i => let ⟨a, ha, hlt⟩ := hSub i; ⟨a, ha, Nat.lt_succ_of_lt hlt⟩, hInj,
          fun a => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp a.isLt with hlt | heq
        · exact hCov ⟨a.val, hlt⟩
        · rw [heq]; exact hIn
      · let R'' : Fin (j' + 1) → ZFSet.{u} := fun i =>
          if h : i.val < j' then R' ⟨i.val, h⟩ else Rseq k
        refine ⟨j' + 1, R'', fun i => ?_, fun a b hab => ?_, fun a => ?_⟩
        · dsimp only [R'']; split_ifs with h
          · obtain ⟨a, ha, hlt⟩ := hSub ⟨i.val, h⟩; exact ⟨a, ha, Nat.lt_succ_of_lt hlt⟩
          · exact ⟨k, rfl, Nat.lt_succ_self k⟩
        · dsimp only [R'']
          by_cases ha : a.val < j' <;> by_cases hb : b.val < j' <;> simp only [ha, hb, ↓reduceDIte]
          · exact hInj _ _ fun h => hab (Fin.ext (Fin.mk.inj h))
          · exact fun h => hIn ⟨⟨a.val, ha⟩, h⟩
          · exact fun h => hIn ⟨⟨b.val, hb⟩, h.symm⟩
          · exfalso; exact hab (Fin.ext (by omega))
        · rcases Nat.lt_succ_iff_lt_or_eq.mp a.isLt with hlt | heq
          · obtain ⟨i, hi⟩ := hCov ⟨a.val, hlt⟩
            exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, by simp only [R'', i.isLt, ↓reduceDIte, hi]⟩
          · exact ⟨⟨j', Nat.lt_succ_self j'⟩, by
              simp only [R'', lt_irrefl, ↓reduceDIte, heq]⟩
  obtain ⟨j', R', hR'Sub, hR'Inj, hR'Cov⟩ := distinct (fun i : Fin j => Rseq i.val)
  have hSubU : rndFinUnion (fun i : Fin j => Rseq i.val) ⊆ rndFinUnion R' := fun s hs => by
    obtain ⟨a, ha⟩ := mem_rndFinUnion.mp hs
    obtain ⟨i, hi⟩ := hR'Cov a
    exact mem_rndFinUnion.mpr ⟨i, hi.symm ▸ ha⟩
  refine ⟨j', R', fun i => let ⟨a, ha, _⟩ := hR'Sub i; ha ▸ hRseqM a,
    fun i => let ⟨a, ha, _⟩ := hR'Sub i; ha ▸ hRseqPr a,
    fun i => let ⟨a, ha, _⟩ := hR'Sub i; ha ▸ hASub (hRseqA a),
    fun a b hab => ?_, lt_of_lt_of_le hjGt (rndMeas_mono hSubU)⟩
  obtain ⟨ia, hia, _⟩ := hR'Sub a
  obtain ⟨ib, hib, _⟩ := hR'Sub b
  have hpNe : ZFSet.pair e_I (R' a) ≠ ZFSet.pair e_I (R' b) :=
    fun h => hR'Inj a b hab (ZFSet.pair_inj.mp h).2
  have hIncomp := hAnti.2 _ (hia ▸ hRseqA ia) _ (hib ▸ hRseqA ib) hpNe
  apply le_antisymm _ (rndMeas_nonneg _)
  by_contra hPos; push Not at hPos
  refine hIncomp ((randomPoset_compat_iff hκM hωκ (hSSub (hASub (hia ▸ hRseqA ia)))
    (hSSub (hASub (hib ▸ hRseqA ib))) he_IF he_IInj (fun _ h => h) (fun _ h => h)).mpr ?_)
  rwa [rndPullbackTree_self he_IInj (hia ▸ hRseqPr ia),
    rndPullbackTree_self he_IInj (hib ▸ hRseqPr ib)]

end RandomRealAndMeasure

end TopologyByExample.Forcing
