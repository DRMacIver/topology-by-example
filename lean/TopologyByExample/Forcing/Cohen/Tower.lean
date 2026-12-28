/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Cohen forcing preserves towers of length `ω₁`

Every tower of length `ω₁` in a countable transitive model remains a tower after adding any number
of Cohen reals: a pseudo-intersection in the extension has a name which depends on countably many
coordinates, and one condition and one natural number serve uncountably many members of the tower,
which gives a pseudo-intersection in the ground model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: pigeonhole inside `M` over the countable set `posI.P × ω` for `Good`. -/
private theorem cohenPoset_tower_pigeonhole {κ I r₀ F T : ZFSet.{u}}
    (hκM : κ ∈ M) (hIM : I ∈ M) (hr₀M : r₀ ∈ M) (hFM : F ∈ M) (hTM : T ∈ M)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (antichainsIn M (cohenPoset M κ hκM)) F)
    (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega.{u}) T)
    (hPICnt : IsCountableIn M (cohenPoset M I hIM).P)
    (hExGood : ∀ α ∈ aleph1In M, ∃ r ∈ (cohenPoset M I hIM).P, ∃ N ∈ ZFSet.omega.{u},
      r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ u ∈ apply F n, (cohenPoset M κ hκM).Compat r u) → n ∈ apply T α) :
    ∃ r ∈ (cohenPoset M I hIM).P, ∃ N ∈ ZFSet.omega.{u}, r₀ ⊆ r ∧
      (ZFSet.sep (fun α =>
        r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
          (∃ u ∈ apply F n, (cohenPoset M κ hκM).Compat r u) → n ∈ apply T α) (aleph1In M)) ∈ M ∧
      ¬ IsCountableIn M (ZFSet.sep (fun α =>
        r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
          (∃ u ∈ apply F n, (cohenPoset M κ hκM).Compat r u) → n ∈ apply T α) (aleph1In M)) := by
  have hTransM := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  let Good (α r N : ZFSet.{u}) : Prop :=
    r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n → (∃ u ∈ apply F n, poset.Compat r u) → n ∈ apply T α
  by_contra hAllCnt; push Not at hAllCnt
  have hProdM : ZFSet.prod posI.P ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem posI.P_mem hW
  have hProdCnt : IsCountableIn M (ZFSet.prod posI.P ZFSet.omega.{u}) :=
    hasInjectionIn_trans hProdM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map posI.P_mem hW hW hW hPICnt (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ⊆ ρ 1 ∧ ∀ n ∈ ρ 4, ρ 2 ∈ n →
        (∃ A ∈ ran (ρ 5), ZFSet.pair n A ∈ ρ 5 ∧ ∃ u ∈ A,
          ∃ w ∈ ρ 6, ZFSet.pair w (ρ 1) ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7) →
        ∃ B ∈ ran (ρ 8), ZFSet.pair (ρ 0) B ∈ ρ 8 ∧ n ∈ B) :=
    (PureDelta0.subset 3 1).and (PureDelta0.ball 4 ((PureDelta0.mem 3 0).imp
      ((PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.bex 0
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11)))))).imp
       (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.mem 1 0))))))
  have hGoodIff : ∀ r N, ∀ α ∈ aleph1In M, Good α r N ↔
      (r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A,
          ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le) →
        ∃ B ∈ ran T, ZFSet.pair α B ∈ T ∧ n ∈ B) := fun r N α hα => by
    refine and_congr_right fun _ => forall_congr' fun n => imp_congr_right fun hnW =>
      imp_congr_right fun _ => ?_
    have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
    have hαT := pair_apply_mem (isFunction_of_isFunc hTFunc) ((dom_eq_of_isFunc hTFunc).symm ▸ hα)
    refine imp_congr ?_ ?_
    · exact ⟨fun ⟨u, hu, hC⟩ => ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hnF, u, hu, hC⟩,
        fun ⟨A, _, hnA, u, hu, hC⟩ =>
          ⟨u, ((isFunction_of_isFunc hFFunc).2 n A _ hnA hnF) ▸ hu, hC⟩⟩
    · exact ⟨fun hnT => ⟨apply T α, mem_ran.mpr ⟨α, hαT⟩, hαT, hnT⟩,
        fun ⟨B, _, hαB, hnB⟩ => ((isFunction_of_isFunc hTFunc).2 α B _ hαB hαT) ▸ hnB⟩
  let Fib (r N : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun α => Good α r N) (aleph1In M)
  have hFibMem : ∀ r ∈ posI.P, ∀ N ∈ ZFSet.omega.{u}, Fib r N ∈ M := by
    intro r hrP N hNW
    have hD1 := hGoodRaw.toDefinable1 (M := M)
      [r, N, r₀, ZFSet.omega.{u}, F, poset.P, poset.le, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hTransM posI.P_mem hrP
        · exact hTransM hW hNW
        · exact hr₀M
        · exact hW
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hTM)
    have hEq : Fib r N = ZFSet.sep (fun α => r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A,
          ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le) →
        ∃ B ∈ ran T, ZFSet.pair α B ∈ T ∧ n ∈ B) (aleph1In M) := by
      ext α; simp only [Fib, ZFSet.mem_sep]
      exact and_congr_right fun hα => hGoodIff r N α hα
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hω1M
  let Φ := ZFSet.sep (fun z => ∃ pr S, z = ZFSet.pair pr S ∧
      pr ∈ ZFSet.prod posI.P ZFSet.omega.{u} ∧
      S ∈ TransitiveModel.powersetIn M (aleph1In M) ∧
      ∃ r N, pr = ZFSet.pair r N ∧ (∀ α ∈ S, Good α r N) ∧
        (∀ α ∈ aleph1In M, Good α r N → α ∈ S))
    (ZFSet.prod (ZFSet.prod posI.P ZFSet.omega.{u}) (TransitiveModel.powersetIn M (aleph1In M)))
  have hΦM : Φ ∈ M := by
    let sh1 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 1 | k => k + 6
    let sh2 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 1 | k => k + 6
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr S, ρ 0 = ZFSet.pair pr S ∧ pr ∈ ρ 1 ∧ S ∈ ρ 2 ∧
          ∃ r N, pr = ZFSet.pair r N ∧
            (∀ α ∈ S, ρ 4 ⊆ r ∧ ∀ n ∈ ρ 5, N ∈ n →
              (∃ A ∈ ran (ρ 6), ZFSet.pair n A ∈ ρ 6 ∧ ∃ u ∈ A,
                ∃ w ∈ ρ 7, ZFSet.pair w r ∈ ρ 8 ∧ ZFSet.pair w u ∈ ρ 8) →
              ∃ B ∈ ran (ρ 9), ZFSet.pair α B ∈ ρ 9 ∧ n ∈ B) ∧
            (∀ α ∈ ρ 3, (ρ 4 ⊆ r ∧ ∀ n ∈ ρ 5, N ∈ n →
              (∃ A ∈ ran (ρ 6), ZFSet.pair n A ∈ ρ 6 ∧ ∃ u ∈ A,
                ∃ w ∈ ρ 7, ZFSet.pair w r ∈ ρ 8 ∧ ZFSet.pair w u ∈ ρ 8) →
              ∃ B ∈ ran (ρ 9), ZFSet.pair α B ∈ ρ 9 ∧ n ∈ B) → α ∈ S)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex_pair 1 ((PureDelta0.ball 2 (hGoodRaw.reindex sh1)).and
          (PureDelta0.ball 7 ((hGoodRaw.reindex sh2).imp (PureDelta0.mem 0 3)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod posI.P ZFSet.omega.{u}, TransitiveModel.powersetIn M (aleph1In M),
       aleph1In M, r₀, ZFSet.omega.{u}, F, poset.P, poset.le, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hProdM
        · exact TransitiveModel.powersetIn_mem hω1M
        · exact hω1M
        · exact hr₀M
        · exact hW
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun pr => exists_congr fun S => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun hSP =>
        exists_congr fun r => exists_congr fun N => and_congr_right fun _ => ?_
      have hS1 := ((TransitiveModel.mem_powersetIn hω1M).mp hSP).2
      exact and_congr
        (forall_congr' fun α => imp_congr_right fun hαS => (hGoodIff r N α (hS1 hαS)).symm)
        (forall_congr' fun α => imp_congr_right fun hα =>
          imp_congr (hGoodIff r N α hα).symm Iff.rfl))
      (TransitiveModel.prod_mem hProdM (TransitiveModel.powersetIn_mem hω1M))
  have hΦFunc : ZFSet.IsFunc (ZFSet.prod posI.P ZFSet.omega.{u}) (ran Φ) Φ := by
    refine ⟨fun z hz => ?_, fun pr hpr => ?_⟩
    · obtain ⟨pr, hpr, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hpr, mem_ran.mpr ⟨pr, hz⟩⟩
    · obtain ⟨r, hrP, N, hNW, rfl⟩ := ZFSet.mem_prod.mp hpr
      have hFP : Fib r N ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hFibMem r hrP N hNW, ZFSet.sep_subset⟩
      refine ⟨Fib r N, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hFP⟩,
        ZFSet.pair r N, Fib r N, rfl, hpr, hFP, r, N, rfl,
        fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα hG => ZFSet.mem_sep.mpr ⟨hα, hG⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, hp', _, hS'P, r', N', hp'', h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
      ext α; rw [ZFSet.mem_sep]
      exact ⟨fun hα => ⟨((TransitiveModel.mem_powersetIn hω1M).mp hS'P).2 hα, h1 α hα⟩,
        fun ⟨hα, hG⟩ => h2 α hα hG⟩
  have hRanCnt : IsCountableIn M (ran Φ) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hΦM) hProdM ⟨Φ, hΦM, hΦFunc, fun S hS =>
      let ⟨pr, hprS⟩ := mem_ran.mp hS
      ⟨pr, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hprS)).1, hprS⟩⟩ hProdCnt
  have hω1Eq : aleph1In M = ZFSet.sUnion (ran Φ) := by
    ext α; rw [ZFSet.mem_sUnion]; constructor
    · intro hα
      obtain ⟨r, hrP, N, hNW, hGα⟩ := hExGood α hα
      have hpr : ZFSet.pair r N ∈ ZFSet.prod posI.P ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hrP, hNW⟩
      have hFP : Fib r N ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hFibMem r hrP N hNW, ZFSet.sep_subset⟩
      have hInΦ : ZFSet.pair (ZFSet.pair r N) (Fib r N) ∈ Φ := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hFP⟩, ZFSet.pair r N, Fib r N, rfl, hpr, hFP, r, N, rfl,
          fun β hβ => (ZFSet.mem_sep.mp hβ).2, fun β hβ hG => ZFSet.mem_sep.mpr ⟨hβ, hG⟩⟩
      exact ⟨Fib r N, mem_ran.mpr ⟨ZFSet.pair r N, hInΦ⟩, ZFSet.mem_sep.mpr ⟨hα, hGα⟩⟩
    · rintro ⟨S, hSran, hαS⟩
      obtain ⟨pr, hprS⟩ := mem_ran.mp hSran
      have hSP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hprS).1).2
      exact ((TransitiveModel.mem_powersetIn hω1M).mp hSP).2 hαS
  have hω1Cnt : IsCountableIn M (aleph1In M) := by
    rw [hω1Eq]
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hΦM) hRanCnt fun S hS => ?_
    obtain ⟨pr, hprS⟩ := mem_ran.mp hS
    obtain ⟨_, _, _, hp', hpr, hSP, r, N, rfl, h1, h2⟩ := ZFSet.mem_sep.mp hprS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    obtain ⟨hrP, hNW⟩ := ZFSet.pair_mem_prod.mp hpr
    have hSEq : S = Fib r N := by
      ext α; rw [ZFSet.mem_sep]
      exact ⟨fun hα => ⟨((TransitiveModel.mem_powersetIn hω1M).mp hSP).2 hα, h1 α hα⟩,
        fun ⟨hα, hG⟩ => h2 α hα hG⟩
    rw [hSEq]
    by_cases hr₀r : r₀ ⊆ r
    · exact hAllCnt r hrP N hNW hr₀r (hFibMem r hrP N hNW)
    · have hEmpty : Fib r N = ∅ := by
        ext α; simp only [Fib, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
        rintro ⟨_, hr₀r', _⟩; exact hr₀r hr₀r'
      rw [hEmpty]; exact isCountableIn_empty
  exact not_isCountableIn_aleph1In hω1Cnt

/-- Helper: build the ground-model witness `(r, N)` for a given `α ∈ ω₁^M` in `cohenPoset`. -/
private theorem cohenPoset_tower_good_exists (M : CTM.{u}) {κ I F T τ p₀ α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hIM : I ∈ M.carrier) (hTM : T ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hτM : τ ∈ M.carrier) (hτName : IsName (cohenPoset M.carrier κ hκM).P τ)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (antichainsIn M.carrier (cohenPoset M.carrier κ hκM)) F)
    (hFIff : ∀ x ∈ ZFSet.omega.{u}, ∀ H : Set ZFSet.{u}, IsGeneric (cohenPoset M.carrier κ hκM) H →
      (x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H))
    (hISupp : ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ apply F n, ∀ z ∈ u,
      ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b)
    (hp₀G : p₀ ∈ G) (hα : α ∈ aleph1In M.carrier)
    (hAS : AlmostSubset (val G τ) (apply T α)) :
    let restrictI (q : ZFSet.{u}) := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b) q
    ∃ r ∈ (cohenPoset M.carrier I hIM).P, ∃ N ∈ ZFSet.omega.{u},
      restrictI p₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ u ∈ apply F n, (cohenPoset M.carrier κ hκM).Compat r u) → n ∈ apply T α := by
  have : TransitiveModel M.carrier := M.model
  have hTransM := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := hTransM hW (zfNat_mem_omega 2)
  let poset := cohenPoset M.carrier κ hκM
  let posI := cohenPoset M.carrier I hIM
  let restrictI (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
  obtain ⟨N, hNW, hNAS⟩ := hAS
  have hNM : N ∈ M.carrier := hTransM hW hNW
  have hTαM : apply T α ∈ M.carrier := apply_mem hTM (hTransM aleph1In_mem hα)
  let φAS : ZFFormula :=
    ZFFormula.ball 0 ((ZFFormula.mem 2 0).imp ((ZFFormula.mem 0 3).imp (ZFFormula.mem 0 4)))
  let ρAS : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u})
    (envCons (check poset.one N) (envCons τ (envCons (check poset.one (apply T α)) (fun _ => ∅))))
  have hρASM : ∀ i, ρAS i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => check_mem poset.one_mem hNM
    | 2 => hτM | 3 => check_mem poset.one_mem hTαM | _ + 4 => TransitiveModel.empty_mem M.carrier
  have hρASN : ∀ i, IsName poset.P (ρAS i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => hτName | 3 => isName_check poset.one_mem_P _ | _ + 4 => isName_empty poset.P
  have hRealAS : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φAS (val H ∘ ρAS) ↔
        ∀ n ∈ ZFSet.omega.{u}, N ∈ n → n ∈ val H τ → n ∈ apply T α) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension hTransM poset.P H
    have hWH : (val H ∘ ρAS) 0 ∈ genericExtension M.carrier poset.P H := by
      simp only [Function.comp_apply, ρAS, envCons_zero, val_check hH.one_mem]
      exact subset_genericExtension poset hH.one_mem hW
    dsimp only [φAS]
    rw [realize_ball_of_transitive hTransH hWH]
    simp only [realize_imp, realize_mem, Function.comp_apply, ρAS, envCons_zero, envCons_succ,
      val_check hH.one_mem]
  obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_lemma hG φAS hρASM hρASN).mp
    ((hRealAS G hG).mpr fun n _ hNn hnS => hNAS n hnS hNn)
  obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
  have hqP : q ∈ poset.P := hG.subset hqG
  have hqF := hq₁F.mono hqq₁
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
  let r := restrictI q
  have hrM : r ∈ M.carrier := by
    have hIsPairPair (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hIsPairPair 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [I, ZFSet.omega.{u}, zfNat.{u} 2]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hqM
  have hrP : r ∈ posI.P := (mem_cohenPoset_P hIM).mpr
    ⟨hrM, fun z hz => by
      obtain ⟨_, α', hα', m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα', hm⟩, hb⟩,
     ⟨fun z hz => hqFn.1 z (ZFSet.sep_subset hz),
      fun x y₁ y₂ h1 h2 => hqFn.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩,
     isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM)
       (fun x hx => let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩) hqFin⟩
  have hr₀Subr : restrictI p₀ ⊆ r := fun z hz => by
    obtain ⟨hzp₀, hpred⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.mem_sep.mpr ⟨((cohenPoset_le_iff hκM).mp hqp₀).2.2 hzp₀, hpred⟩
  refine ⟨r, hrP, N, hNW, hr₀Subr, fun n hnW hNn ⟨u, huFn, w, hwP, hwr, hwu⟩ => ?_⟩
  have huP : u ∈ poset.P :=
    ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huFn
  obtain ⟨huM, huSub, huFunc, huFin⟩ := (mem_cohenPoset_P hκM).mp huP
  have hwFn := ((mem_cohenPoset_P hκM).mp hwP).2.2.1
  have hquFn : IsFunction (q ∪ u) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hqFn.1 z) (huFunc.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hqFn.2 x y₁ y₂ h1 h2
    · obtain ⟨α', hα'I, m, hmW, b₂, _, h2eq⟩ := hISupp n hnW u huFn _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2eq
      have hb₁ := (ZFSet.pair_mem_prod.mp (hqSub h1)).2
      have h1r : ZFSet.pair (ZFSet.pair α' m) y₁ ∈ r :=
        ZFSet.mem_sep.mpr ⟨h1, α', hα'I, m, hmW, y₁, hb₁, rfl⟩
      exact hwFn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hwr).2.2 h1r)
        (((cohenPoset_le_iff hκM).mp hwu).2.2 h2)
    · obtain ⟨α', hα'I, m, hmW, b₁, _, h1eq⟩ := hISupp n hnW u huFn _ h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1eq
      have hb₂ := (ZFSet.pair_mem_prod.mp (hqSub h2)).2
      have h2r : ZFSet.pair (ZFSet.pair α' m) y₂ ∈ r :=
        ZFSet.mem_sep.mpr ⟨h2, α', hα'I, m, hmW, y₂, hb₂, rfl⟩
      exact hwFn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hwu).2.2 h1)
        (((cohenPoset_le_iff hκM).mp hwr).2.2 h2r)
    · exact huFunc.2 x y₁ y₂ h1 h2
  have hDomU : dom (q ∪ u) = dom q ∪ dom u := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hquP : q ∪ u ∈ poset.P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hqM huM,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hqSub h) (fun h => huSub h),
     hquFn, hDomU ▸ isFiniteIn_union (dom_mem hqM) (dom_mem huM) hqFin huFin⟩
  obtain ⟨H, hH, hquH⟩ := exists_generic M poset hquP
  have hqH : q ∈ H := hH.upward hquH hqP
    ((cohenPoset_le_iff hκM).mpr ⟨hquP, hqP, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩)
  have huH : u ∈ H := hH.upward hquH huP
    ((cohenPoset_le_iff hκM).mpr ⟨hquP, huP, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩)
  have hnValH : n ∈ val H τ := (hFIff n hnW H hH).mpr ⟨u, huFn, huH⟩
  exact (hRealAS H hH).mp ((truth_lemma hH φAS hρASM hρASN).mpr ⟨q, hqH, hqF⟩) n hnW hNn hnValH

/-- **Tower Preservation under Cohen Forcing**: any ground-model `ω₁`-tower `T ∈ M` remains an
`ω₁`-tower in `M[G]` for `Add(ω, κ)` (`κ ∈ M`). -/
theorem cohenPoset_preserves_omega1_tower (M : CTM.{u}) {κ T : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hTM : T ∈ M.carrier) (hTower : IsTowerIn M.carrier (aleph1In M.carrier) T) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    IsTowerIn MG (aleph1In MG) T := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransM := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  have h2M : zfNat.{u} 2 ∈ M.carrier := hTransM hW (zfNat_mem_omega 2)
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨_, hTFunc, hTInf, hTDec, hTNoPI⟩ := hTower
  have hTFuncMG : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) T := by
    rw [h1Eq]
    refine ⟨fun p hp => ?_, fun α hα => hTFunc.2 α hα⟩
    obtain ⟨α, hα, a, haP, rfl⟩ := ZFSet.mem_prod.mp (hTFunc.1 hp)
    obtain ⟨haM, haW⟩ := (TransitiveModel.mem_powersetIn hW).mp haP
    exact ZFSet.pair_mem_prod.mpr
      ⟨hα, (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
        ⟨subset_genericExtension poset hG.one_mem haM, haW⟩⟩
  refine ⟨isOrdinal_aleph1In, hTFuncMG, h1Eq.symm ▸ hTInf, h1Eq.symm ▸ hTDec, fun S hSP hSInf => ?_⟩
  by_contra hAllAS; push Not at hAllAS; rw [h1Eq] at hAllAS
  obtain ⟨⟨τ, hτM, hτName, rfl⟩, _⟩ :=
    (TransitiveModel.mem_powersetIn (M := MG) TransitiveModel.omega_mem).mp hSP
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hW hτM hτName
  have hFFunc := ((TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns).2
  have hFM := ((TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns).1
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply F n,
    ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  obtain ⟨hIM, hICnt⟩ := cohenPoset_support_countable (M := M.carrier) hκM hW
    isCountableIn_omega hFFuns
  let posI := cohenPoset M.carrier I hIM
  have hPICnt := isCountableIn_cohenPoset_of_isCountableIn (M := M.carrier) hIM hICnt
  -- Find `p₀ ∈ G` forcing that `τ` is cofinal in `ω`.
  let φInf : ZFFormula :=
    ZFFormula.ball 0 (ZFFormula.bex 1 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 3)))
  let ρInf : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u}) (envCons τ (fun _ => ∅))
  have hρInfM : ∀ i, ρInf i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => hτM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρInfN : ∀ i, IsName poset.P (ρInf i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealInf : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInf (val H ∘ ρInf) ↔
        ∀ K ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, K ∈ n ∧ n ∈ val H τ) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension hTransM poset.P H
    have hWH : (val H ∘ ρInf) 0 ∈ genericExtension M.carrier poset.P H := by
      simp only [Function.comp_apply, ρInf, envCons_zero, val_check hH.one_mem]
      exact subset_genericExtension poset hH.one_mem hW
    dsimp only [φInf]
    rw [realize_ball_of_transitive hTransH hWH]
    simp only [Function.comp_apply, ρInf, envCons_zero, val_check hH.one_mem]
    refine forall_congr' fun K => imp_congr_right fun _ => ?_
    have hWH1 : envCons K (val H ∘ ρInf) 1 ∈ genericExtension M.carrier poset.P H := by
      simp only [envCons_succ, Function.comp_apply, ρInf, envCons_zero, val_check hH.one_mem]
      exact subset_genericExtension poset hH.one_mem hW
    rw [realize_bex_of_transitive hTransH hWH1]
    simp only [Realize, Function.comp_apply, ρInf, envCons_zero, envCons_succ, val_check hH.one_mem]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInf hρInfM hρInfN).mp
    ((hRealInf G hG).mpr fun K hKW =>
      let ⟨n, hnS, hKn⟩ := hSInf.2 K hKW; ⟨n, hSInf.1 hnS, hKn, hnS⟩)
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  obtain ⟨hp₀M, hp₀Sub, hp₀Fn, hp₀Fin⟩ := (mem_cohenPoset_P hκM).mp hp₀P
  let r₀ := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    z = ZFSet.pair (ZFSet.pair α' m) b) p₀
  have hr₀M : r₀ ∈ M.carrier := by
    have hIsPairPair (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hIsPairPair 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [I, ZFSet.omega.{u}, zfNat.{u} 2]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hp₀M
  have hISupp : ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ apply F n, ∀ z ∈ u,
      ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b := by
    intro n hnW u huFn z hz
    have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huFn
    obtain ⟨pr, hpr, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (((mem_cohenPoset_P hκM).mp huP).2.1 hz)
    obtain ⟨α', hα'κ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hpr
    exact ⟨α', ZFSet.mem_sep.mpr ⟨hα'κ, n, hnW, u, huFn, m, hmW, b, hb2, hz⟩, m, hmW, b, hb2, rfl⟩
  -- Apply pigeonhole to get `(r, N)` with uncountable fiber `U`.
  obtain ⟨r, hrP, N, hNW, hr₀Subr, hUM, hUUnc⟩ := cohenPoset_tower_pigeonhole (M := M.carrier)
    hκM hIM hr₀M hFM hTM hFFunc hTFunc hPICnt (fun α hα =>
      cohenPoset_tower_good_exists M hκM hIM hTM hG hτM hτName hFFunc hFIff hISupp hp₀G hα
        (hAllAS α hα))
  have hrM : r ∈ M.carrier := hTransM posI.P_mem hrP
  have hNM : N ∈ M.carrier := hTransM hW hNW
  let U := ZFSet.sep (fun α => r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
    (∃ u ∈ apply F n, poset.Compat r u) → n ∈ apply T α) (aleph1In M.carrier)
  let X := ZFSet.sep (fun n => N ∈ n ∧ ∃ u ∈ apply F n, poset.Compat r u) ZFSet.omega.{u}
  have hXM : X ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 1 ∈ ρ 0 ∧ ∃ A ∈ ran (ρ 2), ZFSet.pair (ρ 0) A ∈ ρ 2 ∧ ∃ u ∈ A,
          ∃ w ∈ ρ 3, ZFSet.pair w (ρ 5) ∈ ρ 4 ∧ ZFSet.pair w u ∈ ρ 4) :=
      (PureDelta0.mem 1 0).and (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 8 7).and
          (PureDelta0.pair_mem 0 1 7))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [N, F, poset.P, poset.le, r] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hNM
      · exact hFM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hrM)
    have hEqX : X = ZFSet.sep (fun n => N ∈ n ∧ ∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A,
        ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le) ZFSet.omega.{u} := by
      ext n; simp only [X, ZFSet.mem_sep]
      refine and_congr_right fun hnW => and_congr_right fun _ => ?_
      have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
      exact ⟨fun ⟨u, hu, hC⟩ => ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hnF, u, hu, hC⟩,
        fun ⟨A, _, hnA, u, hu, hC⟩ =>
          ⟨u, ((isFunction_of_isFunc hFFunc).2 n A _ hnA hnF) ▸ hu, hC⟩⟩
    rw [hEqX]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hW
  -- Show `p₀ ∪ r ∈ poset.P` and `r ∈ poset.P`.
  obtain ⟨_, hrSub, hrFn, hrFin⟩ := (mem_cohenPoset_P hIM).mp hrP
  have hrSubκ : r ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2) := fun z hz => by
    obtain ⟨u, hu, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz)
    obtain ⟨α, hαI, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hαI, hm⟩, hb⟩
  have hrPκ : r ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hrM, hrSubκ, hrFn, hrFin⟩
  have hp₀rP : p₀ ∪ r ∈ poset.P := by
    have hFn : IsFunction (p₀ ∪ r) := by
      refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₀Fn.1 z) (hrFn.1 z),
        fun x y₁ y₂ h1 h2 => ?_⟩
      rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
      · exact hp₀Fn.2 x y₁ y₂ h1 h2
      · obtain ⟨u, hu, b₂, _, heq⟩ := ZFSet.mem_prod.mp (hrSub h2)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        have hb₁ := (ZFSet.pair_mem_prod.mp (hp₀Sub h1)).2
        have h1r : ZFSet.pair (ZFSet.pair α m) y₁ ∈ r :=
          hr₀Subr (ZFSet.mem_sep.mpr ⟨h1, α, hαI, m, hmW, y₁, hb₁, rfl⟩)
        exact hrFn.2 _ y₁ y₂ h1r h2
      · obtain ⟨u, hu, b₁, _, heq⟩ := ZFSet.mem_prod.mp (hrSub h1)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        have hb₂ := (ZFSet.pair_mem_prod.mp (hp₀Sub h2)).2
        have h2r : ZFSet.pair (ZFSet.pair α m) y₂ ∈ r :=
          hr₀Subr (ZFSet.mem_sep.mpr ⟨h2, α, hαI, m, hmW, y₂, hb₂, rfl⟩)
        exact hrFn.2 _ y₁ y₂ h1 h2r
      · exact hrFn.2 x y₁ y₂ h1 h2
    have hDomU : dom (p₀ ∪ r) = dom p₀ ∪ dom r := by
      ext x; simp only [mem_dom, ZFSet.mem_union]
      exact ⟨fun ⟨y, h⟩ => h.imp (fun h1 => ⟨y, h1⟩) (fun h2 => ⟨y, h2⟩),
        fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
    exact (mem_cohenPoset_P hκM).mpr ⟨TransitiveModel.union_mem hp₀M hrM,
      fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₀Sub h) (fun h => hrSubκ h),
      hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₀M) (dom_mem hrM) hp₀Fin hrFin⟩
  have hXInf : IsInfiniteSubOmega X := by
    refine ⟨ZFSet.sep_subset, fun K hKW => ?_⟩
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW; obtain ⟨kK, rfl⟩ := mem_omega_iff.mp hKW
    obtain ⟨H, hH, hp₀rH⟩ := exists_generic M poset hp₀rP
    have hp₀H : p₀ ∈ H := hH.upward hp₀rH hp₀P
      ((cohenPoset_le_iff hκM).mpr ⟨hp₀rP, hp₀P, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩)
    have hrH : r ∈ H := hH.upward hp₀rH hrPκ
      ((cohenPoset_le_iff hκM).mpr ⟨hp₀rP, hrPκ, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩)
    have hInfH := (hRealInf H hH).mp ((truth_lemma hH φInf hρInfM hρInfN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨n, hnW, hMaxn, hnValH⟩ := hInfH (zfNat.{u} (max kN kK)) (zfNat_mem_omega _)
    obtain ⟨u, huFn, huH⟩ := (hFIff n hnW H hH).mp hnValH
    obtain ⟨w, hwH, hwr, hwu⟩ := hH.directed hrH huH
    obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hnW; have hltMax : max kN kK < kn := zfNat_mem_iff.mp hMaxn
    exact ⟨zfNat kn, ZFSet.mem_sep.mpr ⟨hnW, zfNat_mem_iff.mpr (by omega),
      u, huFn, w, hH.subset hwH, hwr, hwu⟩, zfNat_mem_iff.mpr (by omega)⟩
  obtain ⟨α, hαω1, hNotAS⟩ :=
    hTNoPI X ((TransitiveModel.mem_powersetIn hW).mpr ⟨hXM, ZFSet.sep_subset⟩) hXInf
  have hExβ : ∃ β ∈ U, α ∈ β := by
    by_contra hNo; push Not at hNo
    have hSub : U ⊆ insert α α := fun β hβ => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem (ZFSet.mem_sep.mp hβ).1)
          (hω1Ord.mem hαω1) with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact heq ▸ ZFSet.mem_insert _ _
      · exact (hNo β hβ hgt).elim
    have hαM := hTransM hω1M hαω1
    exact hUUnc (isCountableIn_of_hasInjectionIn hUM (TransitiveModel.insert_mem hαM hαM)
      (hasInjectionIn_of_subset hUM hSub)
      (isCountableIn_insert hαM hαM (isCountableIn_of_mem_aleph1In hαω1)))
  obtain ⟨β, hβU, hαβ⟩ := hExβ; obtain ⟨hβω1, _, hGoodβ⟩ := ZFSet.mem_sep.mp hβU
  have hXSubTβ : X ⊆ apply T β := fun n hnX =>
    let ⟨hnW, hNn, hEx⟩ := ZFSet.mem_sep.mp hnX; hGoodβ n hnW hNn hEx
  obtain ⟨M₀, hM₀W, hTβSubTα⟩ := (hTDec α hαω1 β hβω1 hαβ).1
  exact hNotAS ⟨M₀, hM₀W, fun n hnX hM₀n => hTβSubTα n (hXSubTβ hnX) hM₀n⟩

end TopologyByExample.Forcing
