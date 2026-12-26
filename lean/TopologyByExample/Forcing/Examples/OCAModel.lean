/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.Forcing.Examples.OCAInternalNSV

/-!
# Model 8 (`OCA(ℵ₁) + MA(ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ¬ ExistsNSVTower`) and ZFC Independence

Pure-`CH` ccc forcing poset for `OCA(ℵ₁)` and Model 8 built on `OCADefs` and `OCAInternalNSV`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- `ZFC ⊬ OCA(ℵ₁)`: Model 6 (`MA(ℵ₁) + ExistsNSVTowerIn`) refutes `OCAAleph1In`. -/
theorem not_provable_zfc_ocaAleph1 : ¬ Provable zfcTheory ocaAleph1Sentence := by
  apply not_provable_zfc_of_ctm
  obtain ⟨M₆, hMA, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
  exact ⟨M₆, fun hSat =>
    ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
      (satisfies_ocaAleph1Sentence.mp hSat) hMA hNSV⟩

/-! ## Part 3: Pure-`CH` CCC Forcing Poset for `OCA(ℵ₁)` -/

section Part3CHOCAPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CHIn M`, `funsIn M ω (aleph1In M)` injects into `aleph1In M`. -/
theorem oca_ch_funs_omega_aleph1_inj (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFW1 := TransitiveModel.funsIn_mem (M := M) hW h1M
  have hP1 := hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In
  have hProdInj : HasInjectionIn M (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hW h1M) (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hW h1M h1M h1M (hasInjectionIn_of_subset hW omega_subset_aleph1In)
        (hasInjectionIn_refl h1M)) hP1
  -- Every `f ∈ funsIn M ω ω₁^M` is a countable subset of `ω × ω₁^M`!
  have hSub : TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M) ⊆
      cntSubsetsIn M (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf
    have hSurj : HasSurjectionIn M ZFSet.omega.{u} f := by
      let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ f, pr = ZFSet.pair n p ∧
          ∃ y ∈ aleph1In M, p = ZFSet.pair n y) (ZFSet.prod ZFSet.omega.{u} f)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair n p ∧
              ∃ y ∈ ρ 3, p = ZFSet.pair n y) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1))))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, f, aleph1In M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hW hfM)
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun p hp => ?_⟩
      · obtain ⟨y, hny, hu⟩ := hfFunc.2 n hn
        have hy1 := (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).2
        refine ⟨ZFSet.pair n y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hny⟩,
          n, hn, ZFSet.pair n y, hny, rfl, y, hy1, rfl⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, _, hp'f, hEq, y', _, hp'Eq⟩ := ZFSet.mem_sep.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [hp'Eq] at hp'f ⊢
        rw [hu y' hp'f]
      · obtain ⟨n, hn, y, hy1, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
        exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hp⟩,
          n, hn, ZFSet.pair n y, hp, rfl, y, hy1, rfl⟩⟩
    exact (mem_cntSubsetsIn (TransitiveModel.prod_mem hW h1M)).mpr
      ⟨hfM, hfFunc.1, isCountableIn_of_hasSurjectionIn hfM hW hSurj isCountableIn_omega⟩
  exact hasInjectionIn_trans hFW1 (cntSubsetsIn_mem (TransitiveModel.prod_mem hW h1M)) h1M
    (hasInjectionIn_of_subset hFW1 hSub)
    (oca_ch_cntSubsets_inj hCH (TransitiveModel.prod_mem hW h1M) hProdInj)

/-- Every countable subset `Y ⊆ X` in `M` is `σ`-`K₁`-homogeneous for any `B`. -/
theorem oca_sigmaK1HomIn_of_isCountableIn {Y B : ZFSet.{u}} (hYM : Y ∈ M)
    (hYCnt : IsCountableIn M Y) : OCASigmaK1HomIn M Y B := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPY := TransitiveModel.powersetIn_mem (M := M) hYM
  obtain ⟨e, heM, heInj⟩ := hYCnt
  let C := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ D ∈ TransitiveModel.powersetIn M Y,
      pr = ZFSet.pair n D ∧ (∀ x ∈ D, x ∈ Y ∧ ZFSet.pair x n ∈ e) ∧
        ∀ x ∈ Y, ZFSet.pair x n ∈ e → x ∈ D)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M Y))
  have hCM : C ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
          (∀ x ∈ D, x ∈ ρ 3 ∧ ZFSet.pair x n ∈ ρ 4) ∧
          ∀ x ∈ ρ 3, ZFSet.pair x n ∈ ρ 4 → x ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 2 7))).and
         (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, TransitiveModel.powersetIn M Y, Y, e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hPY)
  have hCFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M Y) C := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    let D := ZFSet.sep (fun x => ZFSet.pair x n ∈ e) Y
    have hDM : D ∈ M := by
      have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [n, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hT hW hn
        · exact heM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hYM
    have hDP : D ∈ TransitiveModel.powersetIn M Y :=
      (TransitiveModel.mem_powersetIn hYM).mpr ⟨hDM, ZFSet.sep_subset⟩
    refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hDP⟩, n, hn, D, hDP, rfl,
      fun x hx => ZFSet.mem_sep.mp hx, fun x hx hxn => ZFSet.mem_sep.mpr ⟨hx, hxn⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    ext x; rw [ZFSet.mem_sep]; exact ⟨h1 x, fun ⟨hxY, hxn⟩ => h2 x hxY hxn⟩
  have hMemC : ∀ n ∈ ZFSet.omega.{u}, ∀ x, x ∈ apply C n ↔ x ∈ Y ∧ ZFSet.pair x n ∈ e := by
    intro n hn x
    have hPr := pair_apply_mem (isFunction_of_isFunc hCFunc) ((dom_eq_of_isFunc hCFunc).symm ▸ hn)
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hPr
    obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨fun hx => h1 x (hDEq.symm ▸ hx), fun ⟨hxY, hxn⟩ => hDEq ▸ h2 x hxY hxn⟩
  refine ⟨C, hCM, hCFunc, fun x hxY => ?_, fun n hn x hx y hy hxy _ => ?_⟩
  · obtain ⟨n, hxn, _⟩ := heInj.1.2 x hxY
    have hnW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxn)).2
    exact ⟨n, hnW, (hMemC n hnW x).mpr ⟨hxY, hxn⟩⟩
  · obtain ⟨hxY, hxn⟩ := (hMemC n hn x).mp hx
    obtain ⟨hyY, hyn⟩ := (hMemC n hn y).mp hy
    exact hxy (heInj.2 x hxY y hyY n hn hxn hyn)

/-- Auxiliary minimal-cover predicate for `oca_sigmaK1HomIn_sUnion`. -/
private def oca_sUnion_isBest (B Covs eC A γ C : ZFSet.{u}) : Prop :=
  ZFSet.pair γ C ∈ eC ∧
  (∀ x ∈ A, ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C m) ∧
  (∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C m, ∀ y ∈ apply C m, x ≠ y → ¬ OCAOpenPair B x y) ∧
  ∀ γ' ∈ γ, ∀ C' ∈ Covs, ZFSet.pair γ' C' ∈ eC →
    ¬ ((∀ x ∈ A, ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C' m) ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C' m, ∀ y ∈ apply C' m, x ≠ y → ¬ OCAOpenPair B x y)

private theorem oca_sigmaK1HomIn_sUnion_cover_mem {X ℱ B θ eC eF eW2 : ZFSet.{u}}
    (hXM : X ∈ M) (hℱM : ℱ ∈ M) (hBM : B ∈ M) (hθM : θ ∈ M)
    (heCM : eC ∈ M) (heFM : eF ∈ M) (heW2M : eW2 ∈ M) :
    let Covs := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M X)
    let InPiece (k x : ZFSet.{u}) : Prop :=
      ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) k ∈ eW2 ∧
        ∃ A ∈ ℱ, ZFSet.pair A n ∈ eF ∧ x ∈ A ∧
        ∃ γ ∈ θ, ∃ C ∈ Covs, oca_sUnion_isBest B Covs eC A γ C ∧ x ∈ apply C m
    (∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (InPiece k) (ZFSet.sUnion ℱ) ∈ M) ∧
    ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u},
        ∃ E ∈ TransitiveModel.powersetIn M (ZFSet.sUnion ℱ), pr = ZFSet.pair k E ∧
        (∀ x ∈ E, x ∈ ZFSet.sUnion ℱ ∧ InPiece k x) ∧
        ∀ x ∈ ZFSet.sUnion ℱ, InPiece k x → x ∈ E)
      (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M (ZFSet.sUnion ℱ))) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM := TransitiveModel.sUnion_mem hℱM
  have hPU := TransitiveModel.powersetIn_mem (M := M) hUM
  let Covs := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M X)
  have hCovsM : Covs ∈ M := TransitiveModel.funsIn_mem hW (TransitiveModel.powersetIn_mem hXM)
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hGoodPD (AI CI wI fsI BI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ x ∈ ρ AI, ∃ m ∈ ρ wI, ∃ D ∈ ran (ρ CI), ZFSet.pair m D ∈ ρ CI ∧ x ∈ D) ∧
      ∀ m ∈ ρ wI, ∀ D ∈ ran (ρ CI), ZFSet.pair m D ∈ ρ CI →
        ∀ x ∈ D, ∀ y ∈ D, x ≠ y →
          ¬ (∃ s ∈ ρ fsI, ∃ t ∈ ρ fsI, ZFSet.pair s t ∈ ρ BI ∧ s ⊆ x ∧ t ⊆ y)) :=
    (PureDelta0.ball AI (PureDelta0.bex (wI + 1) (PureDelta0.bex_ran (CI + 2)
      ((PureDelta0.pair_mem 1 0 (CI + 3)).and (PureDelta0.mem 2 0))))).and
    (PureDelta0.ball wI (PureDelta0.ball_ran (CI + 1) ((PureDelta0.pair_mem 1 0 (CI + 2)).imp
      (PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex (fsI + 4) (PureDelta0.bex (fsI + 5)
          ((PureDelta0.pair_mem 1 0 (BI + 6)).and
           ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not))))))
  have hGoodIff : ∀ A ∈ ℱ, ∀ C ∈ Covs,
      ((∀ x ∈ A, ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ ran C, ZFSet.pair m D ∈ C ∧ x ∈ D) ∧
       ∀ m ∈ ZFSet.omega.{u}, ∀ D ∈ ran C, ZFSet.pair m D ∈ C →
         ∀ x ∈ D, ∀ y ∈ D, x ≠ y →
           ¬ (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
             ZFSet.pair s t ∈ B ∧ s ⊆ x ∧ t ⊆ y)) ↔
      ((∀ x ∈ A, ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C m) ∧
       ∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C m, ∀ y ∈ apply C m, x ≠ y → ¬ OCAOpenPair B x y) := by
    intro A _ C hC
    have hCF := ((TransitiveModel.mem_funsIn hW (TransitiveModel.powersetIn_mem hXM)).mp hC).2
    refine and_congr
      (forall_congr' fun x => imp_congr_right fun _ => exists_congr fun m =>
        and_congr_right fun _ => oca_nsv_appIff C m x)
      ⟨fun h m hm x hx y hy hxy => by
        have hPr := pair_apply_mem (isFunction_of_isFunc hCF) ((dom_eq_of_isFunc hCF).symm ▸ hm)
        exact h m hm _ (mem_ran.mpr ⟨m, hPr⟩) hPr x hx y hy hxy,
       fun h m hm D _ hmD x hx y hy hxy => by
        have hEq := apply_eq_of_mem (isFunction_of_isFunc hCF) hmD
        exact h m hm x (hEq.symm ▸ hx) y (hEq.symm ▸ hy) hxy⟩
  let InPiece (k x : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) k ∈ eW2 ∧
      ∃ A ∈ ℱ, ZFSet.pair A n ∈ eF ∧ x ∈ A ∧
      ∃ γ ∈ θ, ∃ C ∈ Covs, oca_sUnion_isBest B Covs eC A γ C ∧ x ∈ apply C m
  have hInPiecePD (kI xI wI eW2I FI eFI θI covsI eCI fsI BI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex wI (PureDelta0.bex (wI + 1)
      ((PureDelta0.bex_dom (eW2I + 2)
        ((PureDelta0.pair_mem 0 (kI + 3) (eW2I + 3)).and (PureDelta0.isPair 2 1 0))).and
       (PureDelta0.bex (FI + 2) ((PureDelta0.pair_mem 0 2 (eFI + 3)).and
         ((PureDelta0.mem (xI + 3) 0).and
          (PureDelta0.bex (θI + 3) (PureDelta0.bex (covsI + 4)
            ((PureDelta0.pair_mem 1 0 (eCI + 5)).and
             ((hGoodPD 2 0 (wI + 5) (fsI + 5) (BI + 5)).and
              ((PureDelta0.ball 1 (PureDelta0.ball (covsI + 6)
                ((PureDelta0.pair_mem 1 0 (eCI + 7)).imp
                  (hGoodPD 4 0 (wI + 7) (fsI + 7) (BI + 7)).not))).and
               (PureDelta0.bex_ran 0
                 ((PureDelta0.pair_mem 4 0 1).and (PureDelta0.mem (xI + 6) 0)))))))))))))
  have hInPieceIff : ∀ k ∈ ZFSet.omega.{u}, ∀ x,
      (∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        (∃ q ∈ dom eW2, ZFSet.pair q k ∈ eW2 ∧ q = ZFSet.pair n m) ∧
        ∃ A ∈ ℱ, ZFSet.pair A n ∈ eF ∧ x ∈ A ∧
        ∃ γ ∈ θ, ∃ C ∈ Covs, ZFSet.pair γ C ∈ eC ∧
          ((∀ z ∈ A, ∃ m' ∈ ZFSet.omega.{u}, ∃ D ∈ ran C, ZFSet.pair m' D ∈ C ∧ z ∈ D) ∧
           ∀ m' ∈ ZFSet.omega.{u}, ∀ D ∈ ran C, ZFSet.pair m' D ∈ C → ∀ a ∈ D, ∀ b ∈ D, a ≠ b →
             ¬ (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
               ZFSet.pair s t ∈ B ∧ s ⊆ a ∧ t ⊆ b)) ∧
          (∀ γ' ∈ γ, ∀ C' ∈ Covs, ZFSet.pair γ' C' ∈ eC →
            ¬ ((∀ z ∈ A, ∃ m' ∈ ZFSet.omega.{u}, ∃ D ∈ ran C', ZFSet.pair m' D ∈ C' ∧ z ∈ D) ∧
               ∀ m' ∈ ZFSet.omega.{u}, ∀ D ∈ ran C', ZFSet.pair m' D ∈ C' → ∀ a ∈ D, ∀ b ∈ D,
                 a ≠ b → ¬ (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
                   ZFSet.pair s t ∈ B ∧ s ⊆ a ∧ t ⊆ b))) ∧
          ∃ D ∈ ran C, ZFSet.pair m D ∈ C ∧ x ∈ D) ↔ InPiece k x := by
    intro k _ x
    refine exists_congr fun n => and_congr_right fun _ =>
      exists_congr fun m => and_congr_right fun _ => and_congr
      ⟨fun ⟨_, _, hqk, rfl⟩ => hqk, fun h => ⟨ZFSet.pair n m, mem_dom.mpr ⟨k, h⟩, h, rfl⟩⟩ ?_
    refine exists_congr fun A => and_congr_right fun hA =>
      and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun γ => and_congr_right fun _ =>
      exists_congr fun C => and_congr_right fun hC => ?_
    rw [hGoodIff A hA C hC, oca_nsv_appIff C m x]
    simp only [oca_sUnion_isBest, and_assoc]
    refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_left fun _ =>
      forall_congr' fun γ' => imp_congr_right fun _ =>
      forall_congr' fun C' => imp_congr_right fun hC' => imp_congr_right fun _ =>
      not_congr (hGoodIff A hA C' hC')
  refine ⟨fun k hk => ?_, ?_⟩
  · have hD1 := (hInPiecePD 1 0 2 3 4 5 6 7 8 9 10).toDefinable1 (M := M)
      [k, ZFSet.omega.{u}, eW2, ℱ, eF, θ, Covs, eC, finSeqs ZFSet.omega.{u}, B] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hT hW hk
        all_goals assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact hInPieceIff k hk _) hUM
  · have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (hInPiecePD 2 0 4 7 8 9 10 11 12 13 14))).and
         (PureDelta0.ball 5 ((hInPiecePD 2 0 4 7 8 9 10 11 12 13 14).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M (ZFSet.sUnion ℱ), ZFSet.sUnion ℱ,
       eW2, ℱ, eF, θ, Covs, eC, finSeqs ZFSet.omega.{u}, B] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        all_goals assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hW hPU)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hk =>
      exists_congr fun E => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr (forall_congr' fun x => imp_congr_right fun _ => and_congr_right fun _ =>
        hInPieceIff k hk x)
        (forall_congr' fun x => imp_congr_right fun _ =>
          imp_congr (hInPieceIff k hk x) Iff.rfl)

/-- A countable union of `σ`-`K₁`-homogeneous subsets of `X` in `M` is `σ`-`K₁`-homogeneous in `M`.
-/
private theorem oca_sigmaK1HomIn_sUnion {X ℱ B : ZFSet.{u}} (hXM : X ∈ M) (hℱM : ℱ ∈ M)
    (hBM : B ∈ M) (hℱCnt : IsCountableIn M ℱ) (hℱSub : ∀ A ∈ ℱ, A ⊆ X)
    (hℱHom : ∀ A ∈ ℱ, OCASigmaK1HomIn M A B) :
    OCASigmaK1HomIn M (ZFSet.sUnion ℱ) B := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM := TransitiveModel.sUnion_mem hℱM
  let Covs := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M X)
  have hCovsM : Covs ∈ M := TransitiveModel.funsIn_mem hW (TransitiveModel.powersetIn_mem hXM)
  obtain ⟨θ, hθM, hθOrd, eC, heCM, heCFunc, heCSurj⟩ := TransitiveModel.choice hCovsM
  obtain ⟨eF, heFM, heFInj⟩ := hℱCnt
  obtain ⟨eW2, heW2M, heW2Inj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  have hGoodCov : ∀ A ∈ ℱ, ∃ C ∈ Covs,
      (∀ x ∈ A, ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C m) ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C m, ∀ y ∈ apply C m, x ≠ y → ¬ OCAOpenPair B x y := by
    intro A hA
    obtain ⟨C, hCM, hCFunc, hCov, hHom⟩ := hℱHom A hA
    have hCIn : C ∈ Covs := (TransitiveModel.mem_funsIn hW (TransitiveModel.powersetIn_mem hXM)).mpr
      ⟨hCM, fun pr hpr => by
        obtain ⟨m, hm, D, hDP, rfl⟩ := ZFSet.mem_prod.mp (hCFunc.1 hpr)
        obtain ⟨hDM, hDSub⟩ := (TransitiveModel.mem_powersetIn (hT hℱM hA)).mp hDP
        exact ZFSet.pair_mem_prod.mpr ⟨hm, (TransitiveModel.mem_powersetIn hXM).mpr
          ⟨hDM, fun x hx => hℱSub A hA (hDSub hx)⟩⟩, hCFunc.2⟩
    exact ⟨C, hCIn, hCov, hHom⟩
  have hExBest : ∀ A ∈ ℱ, ∃ γ ∈ θ, ∃ C ∈ Covs, oca_sUnion_isBest B Covs eC A γ C := by
    intro A hA
    obtain ⟨C₀, hC₀, hCov₀, hHom₀⟩ := hGoodCov A hA
    obtain ⟨γ₀, hγ₀, hγ₀C₀⟩ := heCSurj C₀ hC₀
    let S : Set Ordinal.{u} := { rk | ∃ γ ∈ θ, rk = γ.rank ∧ ∃ C ∈ Covs, ZFSet.pair γ C ∈ eC ∧
      (∀ x ∈ A, ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C m) ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C m, ∀ y ∈ apply C m, x ≠ y → ¬ OCAOpenPair B x y }
    obtain ⟨γ, hγ, hγr, C, hC, hγC, hCov, hHom⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ₀.rank, γ₀, hγ₀, rfl, C₀, hC₀, hγ₀C₀, hCov₀, hHom₀⟩
    exact ⟨γ, hγ, C, hC, hγC, hCov, hHom, fun γ' hγ' C' hC' hγ'C' ⟨h1, h2⟩ =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', hθOrd.isTransitive _ hγ hγ', rfl, C', hC', hγ'C', h1, h2⟩
        (hγr ▸ ZFSet.rank_lt_of_mem hγ')⟩
  have hBestUniq : ∀ A ∈ ℱ, ∀ γ₁ ∈ θ, ∀ C₁ ∈ Covs, oca_sUnion_isBest B Covs eC A γ₁ C₁ →
      ∀ γ₂ ∈ θ, ∀ C₂ ∈ Covs, oca_sUnion_isBest B Covs eC A γ₂ C₂ → C₁ = C₂ := by
    intro A _ γ₁ hγ₁ C₁ hC₁ ⟨h1a, h1b, h1c, h1d⟩ γ₂ hγ₂ C₂ hC₂ ⟨h2a, h2b, h2c, h2d⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hγ₁) (hθOrd.mem hγ₂) with hlt | rfl | hgt
    · exact (h2d γ₁ hlt C₁ hC₁ h1a ⟨h1b, h1c⟩).elim
    · exact (isFunction_of_isFunc heCFunc).2 γ₁ C₁ C₂ h1a h2a
    · exact (h1d γ₂ hgt C₂ hC₂ h2a ⟨h2b, h2c⟩).elim
  let InPiece (k x : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) k ∈ eW2 ∧
      ∃ A ∈ ℱ, ZFSet.pair A n ∈ eF ∧ x ∈ A ∧
      ∃ γ ∈ θ, ∃ C ∈ Covs, oca_sUnion_isBest B Covs eC A γ C ∧ x ∈ apply C m
  obtain ⟨hPieceMem, hCoverM⟩ :=
    oca_sigmaK1HomIn_sUnion_cover_mem hXM hℱM hBM hθM heCM heFM heW2M
  let Cover := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u},
      ∃ E ∈ TransitiveModel.powersetIn M (ZFSet.sUnion ℱ), pr = ZFSet.pair k E ∧
      (∀ x ∈ E, x ∈ ZFSet.sUnion ℱ ∧ InPiece k x) ∧
      ∀ x ∈ ZFSet.sUnion ℱ, InPiece k x → x ∈ E)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M (ZFSet.sUnion ℱ)))
  have hCovFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn M (ZFSet.sUnion ℱ)) Cover := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    let E := ZFSet.sep (InPiece k) (ZFSet.sUnion ℱ)
    have hEP : E ∈ TransitiveModel.powersetIn M (ZFSet.sUnion ℱ) :=
      (TransitiveModel.mem_powersetIn hUM).mpr ⟨hPieceMem k hk, ZFSet.sep_subset⟩
    refine ⟨E, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hEP⟩, k, hk, E, hEP, rfl,
      fun x hx => ZFSet.mem_sep.mp hx, fun x hx hP => ZFSet.mem_sep.mpr ⟨hx, hP⟩⟩,
      fun E' hE' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hE'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    ext x; rw [ZFSet.mem_sep]; exact ⟨h1 x, fun ⟨hxU, hP⟩ => h2 x hxU hP⟩
  have hMemCov : ∀ k ∈ ZFSet.omega.{u}, ∀ x, x ∈ apply Cover k ↔ x ∈ ZFSet.sUnion ℱ ∧
      InPiece k x := by
    intro k hk x
    have hPr := pair_apply_mem (isFunction_of_isFunc hCovFunc)
      ((dom_eq_of_isFunc hCovFunc).symm ▸ hk)
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hPr
    obtain ⟨rfl, hEEq⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨fun hx => h1 x (hEEq.symm ▸ hx), fun ⟨hxU, hP⟩ => hEEq ▸ h2 x hxU hP⟩
  refine ⟨Cover, hCoverM, hCovFunc, fun x hxU => ?_, fun k hk x hx y hy hxy => ?_⟩
  · obtain ⟨A, hA, hxA⟩ := ZFSet.mem_sUnion.mp hxU
    obtain ⟨γ, hγ, C, hC, hBest⟩ := hExBest A hA
    obtain ⟨m, hmW, hxCm⟩ := hBest.2.1 x hxA
    obtain ⟨n, hAn, _⟩ := heFInj.1.2 A hA
    have hnW := (ZFSet.pair_mem_prod.mp (heFInj.1.1 hAn)).2
    obtain ⟨k, hnmk, _⟩ := heW2Inj.1.2 (ZFSet.pair n m) (ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩)
    have hkW := (ZFSet.pair_mem_prod.mp (heW2Inj.1.1 hnmk)).2
    exact ⟨k, hkW, (hMemCov k hkW x).mpr ⟨hxU, n, hnW, m, hmW, hnmk, A, hA, hAn, hxA,
      γ, hγ, C, hC, hBest, hxCm⟩⟩
  · obtain ⟨_, n₁, hn₁, m₁, hm₁, h1k, A₁, hA₁, hA₁n₁, _, γ₁, hγ₁, C₁, hC₁, hB₁, hxC₁⟩ :=
      (hMemCov k hk x).mp hx
    obtain ⟨_, n₂, hn₂, m₂, hm₂, h2k, A₂, hA₂, hA₂n₂, _, γ₂, hγ₂, C₂, hC₂, hB₂, hyC₂⟩ :=
      (hMemCov k hk y).mp hy
    have hEqNM := heW2Inj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn₁, hm₁⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hn₂, hm₂⟩) k hk h1k h2k
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqNM
    have hAEq : A₁ = A₂ := heFInj.2 A₁ hA₁ A₂ hA₂ n₁ hn₁ hA₁n₁ hA₂n₂
    subst hAEq
    have hCEq : C₁ = C₂ := hBestUniq A₁ hA₁ γ₁ hγ₁ C₁ hC₁ hB₁ γ₂ hγ₂ C₂ hC₂ hB₂
    subst hCEq
    exact hB₁.2.2.1 m₁ hm₁ x hxC₁ y hyC₂ hxy

/-- The union of two `σ`-`K₁`-homogeneous subsets in `M` is `σ`-`K₁`-homogeneous in `M`. -/
private theorem oca_sigmaK1HomIn_union {A₁ A₂ B : ZFSet.{u}} (hA₁M : A₁ ∈ M) (hA₂M : A₂ ∈ M)
    (hBM : B ∈ M) (h1 : OCASigmaK1HomIn M A₁ B) (h2 : OCASigmaK1HomIn M A₂ B) :
    OCASigmaK1HomIn M (A₁ ∪ A₂) B := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM : A₁ ∪ A₂ ∈ M := TransitiveModel.union_mem hA₁M hA₂M
  let ℱ := ({A₁} : ZFSet.{u}) ∪ {A₂}
  have hℱM : ℱ ∈ M := TransitiveModel.union_mem
    (TransitiveModel.singleton_mem hA₁M) (TransitiveModel.singleton_mem hA₂M)
  have hℱCnt : IsCountableIn M ℱ := by
    by_cases hEq : A₁ = A₂
    · subst hEq
      let e1 : ZFSet.{u} := {ZFSet.pair A₁ (zfNat 0)}
      refine ⟨e1, TransitiveModel.singleton_mem (TransitiveModel.pair_mem hA₁M
        (TransitiveModel.trans hW (zfNat_mem_omega 0))), ⟨fun pr hpr => ?_, fun x hx => ?_⟩,
        fun x hx y hy _ _ _ _ => ?_⟩
      · rw [ZFSet.mem_singleton] at hpr; subst hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl)),
          zfNat_mem_omega 0⟩
      · rcases ZFSet.mem_union.mp hx with hx1 | hx2 <;>
        · rw [ZFSet.mem_singleton] at *; subst ‹_›
          exact ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl, fun z hz =>
            (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hz)).2⟩
      · rcases ZFSet.mem_union.mp hx with hx1 | hx2 <;>
        rcases ZFSet.mem_union.mp hy with hy1 | hy2 <;>
        · simp only [ZFSet.mem_singleton] at *; subst_vars; rfl
    · let e : ZFSet.{u} := {ZFSet.pair A₁ (zfNat 0)} ∪ {ZFSet.pair A₂ (zfNat 1)}
      refine ⟨e, TransitiveModel.union_mem
        (TransitiveModel.singleton_mem (TransitiveModel.pair_mem hA₁M
          (TransitiveModel.trans hW (zfNat_mem_omega 0))))
        (TransitiveModel.singleton_mem (TransitiveModel.pair_mem hA₂M
          (TransitiveModel.trans hW (zfNat_mem_omega 1)))),
        ⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun x _ y _ z _ hxz hyz => ?_⟩
      · rcases ZFSet.mem_union.mp hpr with h | h <;> rw [ZFSet.mem_singleton] at h <;> subst h
        · exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl)), zfNat_mem_omega 0⟩
        · exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)), zfNat_mem_omega 1⟩
      · rcases ZFSet.mem_union.mp hx with h | h <;> rw [ZFSet.mem_singleton] at h <;> subst h
        · refine ⟨zfNat 0, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl)), fun z hz =>
            ?_⟩
          rcases ZFSet.mem_union.mp hz with h | h <;> rw [ZFSet.mem_singleton] at h
          · exact (ZFSet.pair_inj.mp h).2
          · exact (hEq (ZFSet.pair_inj.mp h).1).elim
        · refine ⟨zfNat 1, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)), fun z hz =>
            ?_⟩
          rcases ZFSet.mem_union.mp hz with h | h <;> rw [ZFSet.mem_singleton] at h
          · exact (hEq (ZFSet.pair_inj.mp h).1.symm).elim
          · exact (ZFSet.pair_inj.mp h).2
      · rcases ZFSet.mem_union.mp hxz with h1' | h1' <;>
        rcases ZFSet.mem_union.mp hyz with h2' | h2' <;>
        rw [ZFSet.mem_singleton] at h1' h2'
        · exact (ZFSet.pair_inj.mp h1').1.trans (ZFSet.pair_inj.mp h2').1.symm
        · exact ((Nat.zero_ne_one (zfNat_injective
            ((ZFSet.pair_inj.mp h1').2.symm.trans (ZFSet.pair_inj.mp h2').2)))).elim
        · exact ((Nat.one_ne_zero (zfNat_injective
            ((ZFSet.pair_inj.mp h1').2.symm.trans (ZFSet.pair_inj.mp h2').2)))).elim
        · exact (ZFSet.pair_inj.mp h1').1.trans (ZFSet.pair_inj.mp h2').1.symm
  have hEqU : ZFSet.sUnion ℱ = A₁ ∪ A₂ := by
    ext x; simp only [ZFSet.mem_sUnion, ZFSet.mem_union, ZFSet.mem_singleton, exists_eq_or_imp,
        ↓existsAndEq, true_and, ℱ]
  rw [← hEqU]
  exact oca_sigmaK1HomIn_sUnion hUM hℱM hBM hℱCnt (fun A hA => by
    rcases ZFSet.mem_union.mp hA with h | h <;> rw [ZFSet.mem_singleton] at h <;> subst h
    · exact fun _ h => ZFSet.mem_union.mpr (Or.inl h)
    · exact fun _ h => ZFSet.mem_union.mpr (Or.inr h)) (fun A hA => by
    rcases ZFSet.mem_union.mp hA with h | h <;> rw [ZFSet.mem_singleton] at h <;> subst h
    · exact h1
    · exact h2)

/-- Helper: `s ↦ X ∩ [s]` is `σ`-`K₁`-homogeneous iff there is a cover in `ω → 𝒫^M(X)`. -/
private theorem oca_isBadSeq_iff {X B s : ZFSet.{u}} (hXM : X ∈ M) (_hBM : B ∈ M)
    (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    (∃ C ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M X),
      (∀ x ∈ X, s ⊆ x → ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C m) ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C m, ∀ y ∈ apply C m, x ≠ y → ¬ OCAOpenPair B x y) ↔
    OCASigmaK1HomIn M (ZFSet.sep (fun z => s ⊆ z) X) B := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hXsM : ZFSet.sep (fun z => s ⊆ z) X ∈ M := by
    have hD1 := (PureDelta0.subset 1 0).toDefinable1 (M := M) [s] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hT hFS hs)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hXM
  constructor
  · rintro ⟨C, hC, hCov, hHom⟩
    have hCM := ((TransitiveModel.mem_funsIn hW (TransitiveModel.powersetIn_mem hXM)).mp hC).1
    let PXs := TransitiveModel.powersetIn M (ZFSet.sep (fun z => s ⊆ z) X)
    have hPXsM := TransitiveModel.powersetIn_mem (M := M) hXsM
    let C' := ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ PXs,
        pr = ZFSet.pair m D ∧ (∀ x ∈ D, x ∈ X ∧ s ⊆ x ∧ x ∈ apply C m) ∧
        ∀ x ∈ X, s ⊆ x → x ∈ apply C m → x ∈ D) (ZFSet.prod ZFSet.omega.{u} PXs)
    have hC'M : C' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ m ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair m D ∧
            (∀ x ∈ D, x ∈ ρ 3 ∧ ρ 4 ⊆ x ∧
              ∃ E ∈ ran (ρ 5), ZFSet.pair m E ∈ ρ 5 ∧ x ∈ E) ∧
            ∀ x ∈ ρ 3, ρ 4 ⊆ x →
              (∃ E ∈ ran (ρ 5), ZFSet.pair m E ∈ ρ 5 ∧ x ∈ E) → x ∈ D) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and ((PureDelta0.subset 7 0).and
            (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 3 0 9).and
              (PureDelta0.mem 1 0)))))).and
           (PureDelta0.ball 5 ((PureDelta0.subset 7 0).imp
            ((PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 3 0 9).and
              (PureDelta0.mem 1 0))).imp (PureDelta0.mem 0 1)))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, PXs, X, s, C] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hPXsM
        · exact hXM
        · exact hT hFS hs
        · exact hCM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
        refine exists_congr fun m => and_congr_right fun _ =>
          exists_congr fun D => and_congr_right fun _ => and_congr_right fun _ =>
          and_congr (forall_congr' fun x => imp_congr_right fun _ =>
            and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨E, hE, hmE, hxE⟩ => ⟨E, ⟨hE, hmE⟩, hxE⟩,
             fun ⟨E, ⟨hE, hmE⟩, hxE⟩ => ⟨E, hE, hmE, hxE⟩⟩)
            (forall_congr' fun x => imp_congr_right fun _ => imp_congr_right fun _ =>
              imp_congr
                ⟨fun ⟨E, hE, hmE, hxE⟩ => ⟨E, ⟨hE, hmE⟩, hxE⟩,
                 fun ⟨E, ⟨hE, hmE⟩, hxE⟩ => ⟨E, hE, hmE, hxE⟩⟩ Iff.rfl))
        (TransitiveModel.prod_mem hW hPXsM)
    have hC'Func : ZFSet.IsFunc ZFSet.omega.{u} PXs C' := by
      refine ⟨ZFSet.sep_subset, fun m hm => ?_⟩
      let D := ZFSet.sep (fun z => s ⊆ z) X ∩ apply C m
      have hDM : D ∈ M := TransitiveModel.inter_mem hXsM (apply_mem hCM (hT hW hm))
      have hDP : D ∈ PXs := (TransitiveModel.mem_powersetIn hXsM).mpr
        ⟨hDM, fun _ hz => (ZFSet.mem_inter.mp hz).1⟩
      refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hDP⟩, m, hm, D, hDP, rfl,
        fun x hx => let ⟨h1, h2⟩ := ZFSet.mem_inter.mp hx
          ⟨(ZFSet.mem_sep.mp h1).1, (ZFSet.mem_sep.mp h1).2, h2⟩,
        fun x hxX hsx hxC => ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hxX, hsx⟩, hxC⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext x; rw [ZFSet.mem_inter, ZFSet.mem_sep]
      exact ⟨fun hx => let ⟨a, b, c⟩ := h1 x hx; ⟨⟨a, b⟩, c⟩,
        fun ⟨⟨a, b⟩, c⟩ => h2 x a b c⟩
    have hApp' : ∀ m ∈ ZFSet.omega.{u}, ∀ x, x ∈ apply C' m ↔ x ∈ X ∧ s ⊆ x ∧ x ∈ apply C m := by
      intro m hm x
      have hPr := pair_apply_mem (isFunction_of_isFunc hC'Func)
        ((dom_eq_of_isFunc hC'Func).symm ▸ hm)
      obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hPr
      obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨fun hx => h1 x (hDEq.symm ▸ hx), fun ⟨a, b, c⟩ => hDEq ▸ h2 x a b c⟩
    refine ⟨C', hC'M, hC'Func, fun x hx => ?_, fun m hm x hx y hy hxy => ?_⟩
    · obtain ⟨hxX, hsx⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨m, hm, hxC⟩ := hCov x hxX hsx
      exact ⟨m, hm, (hApp' m hm x).mpr ⟨hxX, hsx, hxC⟩⟩
    · exact hHom m hm x ((hApp' m hm x).mp hx).2.2 y ((hApp' m hm y).mp hy).2.2 hxy
  · rintro ⟨C, hCM, hCFunc, hCov, hHom⟩
    have hCIn : C ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M X) :=
      (TransitiveModel.mem_funsIn hW (TransitiveModel.powersetIn_mem hXM)).mpr ⟨hCM,
        fun pr hpr => by
        obtain ⟨m, hm, D, hDP, rfl⟩ := ZFSet.mem_prod.mp (hCFunc.1 hpr)
        obtain ⟨hDM, hDSub⟩ := (TransitiveModel.mem_powersetIn hXsM).mp hDP
        exact ZFSet.pair_mem_prod.mpr ⟨hm, (TransitiveModel.mem_powersetIn hXM).mpr
          ⟨hDM, fun x hx => (ZFSet.mem_sep.mp (hDSub hx)).1⟩⟩, hCFunc.2⟩
    exact ⟨C, hCIn, fun x hxX hsx => hCov x (ZFSet.mem_sep.mpr ⟨hxX, hsx⟩), hHom⟩

/-- Trimming lemma: given `X ⊆ ω^ω` and `B` in `M` with `¬ OCASigmaK1HomIn M X B`, remove all
basic clopen pieces `X ∩ [s]` that are `σ`-`K₁`-homogeneous to obtain `X' ⊆ X` (`X' ∈ M`) which
is not `σ`-`K₁`-homogeneous and has no nonempty `σ`-`K₁`-homogeneous basic clopen piece. -/
private theorem oca_trim_non_sigmaK1 {X B : ZFSet.{u}} (hXM : X ∈ M) (hBM : B ∈ M)
    (hNotSig : ¬ OCASigmaK1HomIn M X B) :
    ∃ X' ∈ M, X' ⊆ X ∧ ¬ OCASigmaK1HomIn M X' B ∧
      ∀ x ∈ X', ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x →
        ¬ OCASigmaK1HomIn M (ZFSet.sep (fun z => s ⊆ z) X') B := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hPXM := TransitiveModel.powersetIn_mem (M := M) hXM
  let Covs := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M X)
  have hCovsM : Covs ∈ M := TransitiveModel.funsIn_mem hW hPXM
  let IsBadSeq (s : ZFSet.{u}) : Prop :=
    ∃ C ∈ Covs, (∀ x ∈ X, s ⊆ x → ∃ m ∈ ZFSet.omega.{u}, x ∈ apply C m) ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ x ∈ apply C m, ∀ y ∈ apply C m, x ≠ y → ¬ OCAOpenPair B x y
  let Sbad := ZFSet.sep IsBadSeq (finSeqs ZFSet.omega.{u})
  have hSbadM : Sbad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ C ∈ ρ 1, (∀ x ∈ ρ 2, ρ 0 ⊆ x →
            ∃ m ∈ ρ 3, ∃ D ∈ ran C, ZFSet.pair m D ∈ C ∧ x ∈ D) ∧
          ∀ m ∈ ρ 3, ∀ D ∈ ran C, ZFSet.pair m D ∈ C →
            ∀ x ∈ D, ∀ y ∈ D, x ≠ y →
              ¬ (∃ s ∈ ρ 4, ∃ t ∈ ρ 4, ZFSet.pair s t ∈ ρ 5 ∧ s ⊆ x ∧ t ⊆ y)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
          (PureDelta0.bex 5 (PureDelta0.bex_ran 2
            ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 2 0)))))).and
         (PureDelta0.ball 4 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
          (PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
            (PureDelta0.bex 9 (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 12).and
              ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Covs, X, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, B]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hCovsM
        · exact hXM
        · exact hW
        · exact hFS
        · exact hBM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun s _ => ?_) hFS
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun C => and_congr_right fun hC => ?_
    have hCF := ((TransitiveModel.mem_funsIn hW hPXM).mp hC).2
    have hAp : ∀ m x, (∃ D ∈ ran C, ZFSet.pair m D ∈ C ∧ x ∈ D) ↔ x ∈ apply C m := fun m x => by
      simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
      exact ⟨fun ⟨D, hD, hmD, hxD⟩ => ⟨D, ⟨hD, hmD⟩, hxD⟩,
        fun ⟨D, ⟨hD, hmD⟩, hxD⟩ => ⟨D, hD, hmD, hxD⟩⟩
    exact and_congr
      (forall_congr' fun x => imp_congr_right fun _ => imp_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun _ => hAp m x)
      ⟨fun h m hm x hx y hy hxy => by
        have hPr := pair_apply_mem (isFunction_of_isFunc hCF) ((dom_eq_of_isFunc hCF).symm ▸ hm)
        exact h m hm _ (mem_ran.mpr ⟨m, hPr⟩) hPr x hx y hy hxy,
       fun h m hm D _ hmD x hx y hy hxy => by
        have hEq := apply_eq_of_mem (isFunction_of_isFunc hCF) hmD
        exact h m hm x (hEq.symm ▸ hx) y (hEq.symm ▸ hy) hxy⟩
  let ℱ := ZFSet.sep (fun A => ∃ s ∈ Sbad, (∀ x ∈ A, x ∈ X ∧ s ⊆ x) ∧
      ∀ x ∈ X, s ⊆ x → x ∈ A) (TransitiveModel.powersetIn M X)
  have hℱM : ℱ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, (∀ x ∈ ρ 0, x ∈ ρ 2 ∧ s ⊆ x) ∧ ∀ x ∈ ρ 2, s ⊆ x → x ∈ ρ 0) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and (PureDelta0.subset 1 0))).and
         (PureDelta0.ball 3 ((PureDelta0.subset 1 0).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [Sbad, X] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPXM
  have hSbadCnt : IsCountableIn M Sbad :=
    hasInjectionIn_trans hSbadM hFS hW (hasInjectionIn_of_subset hSbadM ZFSet.sep_subset)
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS)
  have hℱCnt : IsCountableIn M ℱ := by
    let φ := ZFSet.sep (fun pr => ∃ s ∈ Sbad, ∃ A ∈ ℱ, pr = ZFSet.pair s A ∧
        (∀ x ∈ A, x ∈ X ∧ s ⊆ x) ∧ ∀ x ∈ X, s ⊆ x → x ∈ A) (ZFSet.prod Sbad ℱ)
    have hφM : φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧
            (∀ x ∈ A, x ∈ ρ 3 ∧ s ⊆ x) ∧ ∀ x ∈ ρ 3, s ⊆ x → x ∈ A) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.subset 2 0))).and
           (PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Sbad, ℱ, X] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hSbadM hℱM)
    have hSurj : HasSurjectionIn M Sbad ℱ := by
      refine ⟨φ, hφM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun A hA => ?_⟩
      · have hXsM : ZFSet.sep (fun z => s ⊆ z) X ∈ M := by
          have hD1 := (PureDelta0.subset 1 0).toDefinable1 (M := M) [s] (fun z hz => by
            simp only [List.mem_singleton] at hz; exact hz ▸ hT hSbadM hs)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hXM
        have hXsF : ZFSet.sep (fun z => s ⊆ z) X ∈ ℱ := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn hXM).mpr ⟨hXsM, ZFSet.sep_subset⟩,
           s, hs, fun x hx => ZFSet.mem_sep.mp hx, fun x hx h => ZFSet.mem_sep.mpr ⟨hx, h⟩⟩
        refine ⟨ZFSet.sep (fun z => s ⊆ z) X, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hXsF⟩, s, hs, _, hXsF, rfl,
           fun x hx => ZFSet.mem_sep.mp hx, fun x hx h => ZFSet.mem_sep.mpr ⟨hx, h⟩⟩,
          fun A' hA' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hA'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        ext x; rw [ZFSet.mem_sep]; exact ⟨h1 x, fun ⟨a, b⟩ => h2 x a b⟩
      · obtain ⟨_, s, hs, h1, h2⟩ := ZFSet.mem_sep.mp hA
        exact ⟨s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, rfl, h1,
            h2⟩⟩
    exact hasInjectionIn_trans hℱM hSbadM hW (hasInjectionIn_of_hasSurjectionIn hℱM hSbadM hSurj)
      hSbadCnt
  have hUHom : OCASigmaK1HomIn M (ZFSet.sUnion ℱ) B :=
    oca_sigmaK1HomIn_sUnion hXM hℱM hBM hℱCnt
      (fun A hA => ((TransitiveModel.mem_powersetIn hXM).mp (ZFSet.mem_sep.mp hA).1).2)
      (fun A hA => by
        obtain ⟨_, s, hs, h1, h2⟩ := ZFSet.mem_sep.mp hA
        have hEq : A = ZFSet.sep (fun z => s ⊆ z) X := by
          ext x; rw [ZFSet.mem_sep]; exact ⟨h1 x, fun ⟨a, b⟩ => h2 x a b⟩
        rw [hEq]
        exact (oca_isBadSeq_iff hXM hBM (ZFSet.mem_sep.mp hs).1).mp (ZFSet.mem_sep.mp hs).2)
  let X' := X \ ZFSet.sUnion ℱ
  have hX'M : X' ∈ M := TransitiveModel.sdiff_mem hXM (TransitiveModel.sUnion_mem hℱM)
  have hX'Sub : X' ⊆ X := fun _ hx => (ZFSet.mem_sdiff.mp hx).1
  refine ⟨X', hX'M, hX'Sub, fun hX'Hom => hNotSig ?_, fun x hxX' s hs hsx hPieceHom => ?_⟩
  · have hEq : X ⊆ X' ∪ ZFSet.sUnion ℱ := fun z hz => by
      by_cases h : z ∈ ZFSet.sUnion ℱ
      · exact ZFSet.mem_union.mpr (Or.inr h)
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sdiff.mpr ⟨hz, h⟩))
    exact oca_sigmaK1HomIn_subset (TransitiveModel.union_mem hX'M
      (TransitiveModel.sUnion_mem hℱM)) hXM hEq
      (oca_sigmaK1HomIn_union hX'M (TransitiveModel.sUnion_mem hℱM) hBM hX'Hom hUHom)
  · have hXsM : ZFSet.sep (fun z => s ⊆ z) X ∈ M := by
      have hD1 := (PureDelta0.subset 1 0).toDefinable1 (M := M) [s] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ hT hFS hs)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hXM
    have hX'sM : ZFSet.sep (fun z => s ⊆ z) X' ∈ M := by
      have hD1 := (PureDelta0.subset 1 0).toDefinable1 (M := M) [s] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ hT hFS hs)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hX'M
    have hSub : ZFSet.sep (fun z => s ⊆ z) X ⊆ ZFSet.sep (fun z => s ⊆ z) X' ∪ ZFSet.sUnion ℱ :=
      fun z hz => by
        obtain ⟨hzX, hsz⟩ := ZFSet.mem_sep.mp hz
        by_cases hU : z ∈ ZFSet.sUnion ℱ
        · exact ZFSet.mem_union.mpr (Or.inr hU)
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨ZFSet.mem_sdiff.mpr ⟨hzX, hU⟩,
            hsz⟩))
    have hXsHom : OCASigmaK1HomIn M (ZFSet.sep (fun z => s ⊆ z) X) B :=
      oca_sigmaK1HomIn_subset (TransitiveModel.union_mem hX'sM
        (TransitiveModel.sUnion_mem hℱM)) hXsM hSub
        (oca_sigmaK1HomIn_union hX'sM (TransitiveModel.sUnion_mem hℱM) hBM hPieceHom hUHom)
    have hsBad : s ∈ Sbad := ZFSet.mem_sep.mpr ⟨hs, (oca_isBadSeq_iff hXM hBM hs).mpr hXsHom⟩
    have hXsF : ZFSet.sep (fun z => s ⊆ z) X ∈ ℱ := ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hXM).mpr ⟨hXsM, ZFSet.sep_subset⟩,
       s, hsBad, fun z hz => ZFSet.mem_sep.mp hz, fun z hz h => ZFSet.mem_sep.mpr ⟨hz, h⟩⟩
    exact (ZFSet.mem_sdiff.mp hxX').2 (ZFSet.mem_sUnion.mpr
      ⟨ZFSet.sep (fun z => s ⊆ z) X, hXsF, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hxX').1, hsx⟩⟩)

/-- Two finite initial segments of the same `x ∈ ω^ω` are comparable under `⊆`. -/
theorem oca_finSeq_comparable {x s₁ s₂ : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x)
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (h1 : s₁ ⊆ x) (h2 : s₂ ⊆ x) : s₁ ⊆ s₂ ∨ s₂ ⊆ s₁ := by
  obtain ⟨n₁, hn₁, hs₁F⟩ := mem_finSeqs.mp hs₁
  obtain ⟨n₂, hn₂, hs₂F⟩ := mem_finSeqs.mp hs₂
  have hSub : ∀ a b n m, ZFSet.IsFunc n ZFSet.omega.{u} a → ZFSet.IsFunc m ZFSet.omega.{u} b →
      a ⊆ x → b ⊆ x → n ⊆ m → a ⊆ b := by
    intro a b n m haF hbF hax hbx hnm p hp
    obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp (haF.1 hp)
    obtain ⟨v', hiv', _⟩ := hbF.2 i (hnm hi)
    have hvEq : v = v' := (isFunction_of_isFunc hx).2 i v v' (hax hp) (hbx hiv')
    exact hvEq ▸ hiv'
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) with
    hlt | rfl | hgt
  · exact Or.inl (hSub s₁ s₂ n₁ n₂ hs₁F hs₂F h1 h2
      (fun _ h => (isOrdinal_omega.mem hn₂).isTransitive _ hlt h))
  · exact Or.inl (hSub s₁ s₂ n₁ n₁ hs₁F hs₂F h1 h2 fun _ h => h)
  · exact Or.inr (hSub s₂ s₁ n₂ n₁ hs₂F hs₁F h2 h1
      (fun _ h => (isOrdinal_omega.mem hn₁).isTransitive _ hgt h))

/-- Restriction of `x ∈ ω^ω` to `L ∈ ω` belongs to `finSeqs ω`, has domain `L`, and contains
every finite initial segment of `x` of length `⊆ L`. -/
theorem oca_restrict_omega {x L : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x) (hL : L ∈ ZFSet.omega.{u}) :
    restrict x L ∈ finSeqs ZFSet.omega.{u} ∧ ZFSet.IsFunc L ZFSet.omega.{u} (restrict x L) ∧
      restrict x L ⊆ x ∧
      ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → dom s ⊆ L → s ⊆ restrict x L := by
  have hLSub : L ⊆ ZFSet.omega.{u} := fun _ h => isOrdinal_omega.isTransitive _ hL h
  have hRF : ZFSet.IsFunc L ZFSet.omega.{u} (restrict x L) := by
    refine ⟨fun p hp => ?_, fun i hi => ?_⟩
    · obtain ⟨hpx, _⟩ := mem_restrict.mp hp
      obtain ⟨i, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hpx)
      exact ZFSet.pair_mem_prod.mpr ⟨(pair_mem_restrict.mp hp).2, hv⟩
    · obtain ⟨v, hiv, hu⟩ := hx.2 i (hLSub hi)
      exact ⟨v, pair_mem_restrict.mpr ⟨hiv, hi⟩, fun w hw => hu w (pair_mem_restrict.mp hw).1⟩
  refine ⟨mem_finSeqs.mpr ⟨L, hL, hRF⟩, hRF, fun _ hp => (mem_restrict.mp hp).1,
    fun s hs hsx hdom p hp => ?_⟩
  obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
  exact pair_mem_restrict.mpr ⟨hsx hp, hdom (mem_dom.mpr ⟨v, hp⟩)⟩

/-- Todorčević's bad slice predicate: `x ∈ cl(π_k[W']) \ { x' | ∃ u ∈ W', (u k, x') ∈ K₀ }`,
where `W' = { u ∈ W | IsFunc n X u ∧ (∀ i ∈ n, V i ⊆ u i) ∧ ∀ j ∈ k, (u j, z j) ∈ K₀ }`. -/
def oca_inW' (X B W n k z V u : ZFSet.{u}) : Prop :=
  u ∈ W ∧ ZFSet.IsFunc n X u ∧ (∀ i ∈ n, apply V i ⊆ apply u i) ∧
    ∀ j ∈ k, OCAOpenPair B (apply u j) (apply z j)

/-- All finite parts of `x` are contained in reals `u k` of good sequences `u ∈ W`, but no such real
forms an open pair with `x`. -/
def oca_badSlicePred (X B W n k z V x : ZFSet.{u}) : Prop :=
  (∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ∃ u ∈ W, oca_inW' X B W n k z V u ∧ s ⊆ apply u k) ∧
    ¬ ∃ u ∈ W, oca_inW' X B W n k z V u ∧ OCAOpenPair B (apply u k) x

/-- Every Todorčević bad slice `F ⊆ X` (`F ∈ M`) is `K₁`-homogeneous (hence `σ`-`K₁`-homogeneous).
-/
private theorem oca_badSlice_sigmaK1 {X B W n k z V F : ZFSet.{u}}
    (hFM : F ∈ M) (hSub : ∀ x ∈ F, oca_badSlicePred X B W n k z V x) :
    OCASigmaK1HomIn M F B := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPFM : TransitiveModel.powersetIn M F ∈ M := TransitiveModel.powersetIn_mem hFM
  have hFIn : F ∈ TransitiveModel.powersetIn M F :=
    (TransitiveModel.mem_powersetIn hFM).mpr ⟨hFM, fun _ h => h⟩
  let C := ZFSet.prod ZFSet.omega.{u} ({F} : ZFSet.{u})
  have hCM : C ∈ M := TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem hFM)
  have hCFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M F) C :=
    ⟨fun p hp => by
      obtain ⟨m, hm, D, hD, rfl⟩ := ZFSet.mem_prod.mp hp
      rw [ZFSet.mem_singleton] at hD; subst hD
      exact ZFSet.pair_mem_prod.mpr ⟨hm, hFIn⟩,
     fun m hm => ⟨F, ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_singleton.mpr rfl⟩,
       fun D hD => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hD).2⟩⟩
  have hApp : ∀ m ∈ ZFSet.omega.{u}, apply C m = F := fun m hm =>
    apply_eq_of_mem (isFunction_of_isFunc hCFunc)
      (ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_singleton.mpr rfl⟩)
  refine ⟨C, hCM, hCFunc,
    fun x hx => ⟨zfNat 0, zfNat_mem_omega 0, (hApp _ (zfNat_mem_omega 0)).symm ▸ hx⟩,
    fun m hm x hx y hy _ hEdge => ?_⟩
  rw [hApp m hm] at hx hy
  obtain ⟨s, hs, t, ht, hst, hsx, hty⟩ := hEdge
  obtain ⟨u, huW, huIn, hsu⟩ := (hSub x hx).1 s hs hsx
  exact (hSub y hy).2 ⟨u, huW, huIn, s, hs, t, ht, hst, hsu, hty⟩

/-- Under `CHIn M` and `HasInjectionIn M X ω₁^M`, there is a surjection
`eW : ω₁^M → cntSubsetsIn M (finSeqs X)` in `M`. -/
theorem oca_ch_enum_cntFinSeqs {X : ZFSet.{u}} (hCH : CHIn M) (hXM : X ∈ M)
    (hXInj : HasInjectionIn M X (aleph1In M)) :
    ∃ eW ∈ M, ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) eW ∧
      ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply eW δ = W := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hFS1 : finSeqs (aleph1In M) ∈ M := finSeqs_mem_of_mem h1M
  have hFSXInj : HasInjectionIn M (finSeqs X) (aleph1In M) :=
    hasInjectionIn_trans hFSX hFS1 h1M (hasInjectionIn_finSeqs_map hXM h1M hXInj)
      (hasInjectionIn_finSeqs_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hFS1)
  have hCntM : cntSubsetsIn M (finSeqs X) ∈ M := cntSubsetsIn_mem hFSX
  obtain ⟨f, hfM, hfInj⟩ := oca_ch_cntSubsets_inj hCH hFSX hFSXInj
  have hEmptyIn : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (finSeqs X) :=
    (mem_cntSubsetsIn hFSX).mpr ⟨TransitiveModel.empty_mem M, fun _ h =>
      (ZFSet.notMem_empty _ h).elim,
      ⟨∅, TransitiveModel.empty_mem M,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  let eW := ZFSet.sep (fun pr => ∃ δ ∈ aleph1In M, ∃ W ∈ cntSubsetsIn M (finSeqs X),
      pr = ZFSet.pair δ W ∧
      (ZFSet.pair W δ ∈ f ∨ (W = ∅ ∧ ∀ W' ∈ cntSubsetsIn M (finSeqs X), ZFSet.pair W' δ ∉ f)))
    (ZFSet.prod (aleph1In M) (cntSubsetsIn M (finSeqs X)))
  have heWM : eW ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ δ ∈ ρ 1, ∃ W ∈ ρ 2, ρ 0 = ZFSet.pair δ W ∧
          (ZFSet.pair W δ ∈ ρ 3 ∨ (W = ∅ ∧ ∀ W' ∈ ρ 2, ZFSet.pair W' δ ∉ ρ 3))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.isEmpty 0).and (PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, cntSubsetsIn M (finSeqs X), f]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hCntM)
  have heWFunc : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) eW := by
    refine ⟨ZFSet.sep_subset, fun δ hδ => ?_⟩
    by_cases hHit : ∃ W ∈ cntSubsetsIn M (finSeqs X), ZFSet.pair W δ ∈ f
    · obtain ⟨W, hWIn, hWf⟩ := hHit
      refine ⟨W, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hWIn⟩,
        δ, hδ, W, hWIn, rfl, Or.inl hWf⟩, fun W' hW' => ?_⟩
      obtain ⟨_, _, _, _, hW'In, hEq, hC⟩ := ZFSet.mem_sep.mp hW'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with hW'f | ⟨_, hNone⟩
      · exact (hfInj.2 W hWIn W' hW'In δ hδ hWf hW'f).symm
      · exact (hNone W hWIn hWf).elim
    · push Not at hHit
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hEmptyIn⟩,
        δ, hδ, ∅, hEmptyIn, rfl, Or.inr ⟨rfl, hHit⟩⟩, fun W' hW' => ?_⟩
      obtain ⟨_, _, _, _, hW'In, hEq, hC⟩ := ZFSet.mem_sep.mp hW'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with hW'f | ⟨hE, _⟩
      · exact (hHit W' hW'In hW'f).elim
      · exact hE
  refine ⟨eW, heWM, heWFunc, fun W hWIn => ?_⟩
  obtain ⟨δ, hWδ, _⟩ := hfInj.1.2 W hWIn
  have hδ := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hWδ)).2
  exact ⟨δ, hδ, apply_eq_of_mem (isFunction_of_isFunc heWFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hWIn⟩, δ, hδ, W, hWIn, rfl, Or.inl hWδ⟩)⟩

/-- `PureDelta0` formula equivalent to `oca_inW' X B W n k z V u` when `u ∈ W`, `n ∈ ω`, `k ∈ n`,
`IsFunc n (finSeqs ω) V`, and `IsFunc k X z`. -/
def oca_inW'Raw (X B n k z V u : ZFSet.{u}) : Prop :=
  (∀ p ∈ u, ∃ i ∈ n, ∃ y ∈ X, p = ZFSet.pair i y) ∧
  (∀ i ∈ n, ∃ y ∈ X, ZFSet.pair i y ∈ u ∧ ∀ y' ∈ X, ZFSet.pair i y' ∈ u → y' = y) ∧
  (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ y ∈ ran u, ZFSet.pair i y ∈ u → s ⊆ y) ∧
  (∀ j ∈ k, ∀ y ∈ ran u, ZFSet.pair j y ∈ u → ∀ w ∈ ran z, ZFSet.pair j w ∈ z →
    ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      ZFSet.pair s t ∈ B ∧ s ⊆ y ∧ t ⊆ w)

theorem oca_inW'Raw_pureDelta0 (uI nI kI zI VI XI fsI BI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ p ∈ ρ uI, ∃ i ∈ ρ nI, ∃ y ∈ ρ XI, p = ZFSet.pair i y) ∧
      (∀ i ∈ ρ nI, ∃ y ∈ ρ XI, ZFSet.pair i y ∈ ρ uI ∧
        ∀ y' ∈ ρ XI, ZFSet.pair i y' ∈ ρ uI → y' = y) ∧
      (∀ i ∈ ρ nI, ∀ s ∈ ran (ρ VI), ZFSet.pair i s ∈ ρ VI →
        ∀ y ∈ ran (ρ uI), ZFSet.pair i y ∈ ρ uI → s ⊆ y) ∧
      (∀ j ∈ ρ kI, ∀ y ∈ ran (ρ uI), ZFSet.pair j y ∈ ρ uI →
        ∀ w ∈ ran (ρ zI), ZFSet.pair j w ∈ ρ zI →
          ∃ s ∈ ρ fsI, ∃ t ∈ ρ fsI, ZFSet.pair s t ∈ ρ BI ∧ s ⊆ y ∧ t ⊆ w)) :=
  (PureDelta0.ball uI (PureDelta0.bex (nI + 1) (PureDelta0.bex (XI + 2)
      (PureDelta0.isPair 1 0 2)))).and
  ((PureDelta0.ball nI (PureDelta0.bex (XI + 1) ((PureDelta0.pair_mem 1 0 (uI + 2)).and
      (PureDelta0.ball (XI + 2) ((PureDelta0.pair_mem 2 0 (uI + 3)).imp
        (PureDelta0.eq 0 1)))))).and
  ((PureDelta0.ball nI (PureDelta0.ball_ran (VI + 1) ((PureDelta0.pair_mem 1 0 (VI + 2)).imp
      (PureDelta0.ball_ran (uI + 2) ((PureDelta0.pair_mem 2 0 (uI + 3)).imp
        (PureDelta0.subset 1 0)))))).and
   (PureDelta0.ball kI (PureDelta0.ball_ran (uI + 1) ((PureDelta0.pair_mem 1 0 (uI + 2)).imp
      (PureDelta0.ball_ran (zI + 2) ((PureDelta0.pair_mem 2 0 (zI + 3)).imp
        (PureDelta0.bex (fsI + 3) (PureDelta0.bex (fsI + 4)
          ((PureDelta0.pair_mem 1 0 (BI + 5)).and
            ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))))))))))

theorem oca_inW'Raw_iff {X B W n k z V u : ZFSet.{u}}
    (huW : u ∈ W) (hn : n ∈ ZFSet.omega.{u}) (hk : k ∈ n)
    (hVF : ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V) (hzF : ZFSet.IsFunc k X z) :
    oca_inW'Raw X B n k z V u ↔ oca_inW' X B W n k z V u := by
  have hkSub : k ⊆ n := fun _ hj => (isOrdinal_omega.mem hn).isTransitive _ hk hj
  have hFuncIff : ((∀ p ∈ u, ∃ i ∈ n, ∃ y ∈ X, p = ZFSet.pair i y) ∧
      (∀ i ∈ n, ∃ y ∈ X, ZFSet.pair i y ∈ u ∧ ∀ y' ∈ X, ZFSet.pair i y' ∈ u → y' = y)) ↔
      ZFSet.IsFunc n X u := by
    constructor
    · rintro ⟨hSub, hUniq⟩
      refine ⟨fun p hp => let ⟨i, hi, y, hy, hEq⟩ := hSub p hp
        hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩, fun i hi => ?_⟩
      obtain ⟨y, _, hiy, hu⟩ := hUniq i hi
      exact ⟨y, hiy, fun y' hiy' =>
        hu y' (let ⟨_, _, _, hy'', hEq⟩ := hSub _ hiy'
          (ZFSet.pair_inj.mp hEq).2 ▸ hy'') hiy'⟩
    · intro huF
      refine ⟨fun p hp => let ⟨i, hi, y, hy, hEq⟩ := ZFSet.mem_prod.mp (huF.1 hp)
        ⟨i, hi, y, hy, hEq⟩, fun i hi => ?_⟩
      obtain ⟨y, hiy, hu⟩ := huF.2 i hi
      exact ⟨y, (ZFSet.pair_mem_prod.mp (huF.1 hiy)).2, hiy, fun y' _ hiy' => hu y' hiy'⟩
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    have huF := hFuncIff.mp ⟨h1, h2⟩
    refine ⟨huW, huF, fun i hi => ?_, fun j hj => ?_⟩
    · have hVp := pair_apply_mem (isFunction_of_isFunc hVF) ((dom_eq_of_isFunc hVF).symm ▸ hi)
      have hup := pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ hi)
      exact h3 i hi _ (mem_ran.mpr ⟨i, hVp⟩) hVp _ (mem_ran.mpr ⟨i, hup⟩) hup
    · have hup := pair_apply_mem (isFunction_of_isFunc huF)
        ((dom_eq_of_isFunc huF).symm ▸ hkSub hj)
      have hzp := pair_apply_mem (isFunction_of_isFunc hzF) ((dom_eq_of_isFunc hzF).symm ▸ hj)
      exact h4 j hj _ (mem_ran.mpr ⟨j, hup⟩) hup _ (mem_ran.mpr ⟨j, hzp⟩) hzp
  · rintro ⟨_, huF, h3, h4⟩
    obtain ⟨h1, h2⟩ := hFuncIff.mpr huF
    refine ⟨h1, h2, fun i hi s _ his y _ hiy => ?_, fun j hj y _ hjy w _ hjw => ?_⟩
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hVF) his,
        ← apply_eq_of_mem (isFunction_of_isFunc huF) hiy]
      exact h3 i hi
    · rw [← apply_eq_of_mem (isFunction_of_isFunc huF) hjy,
        ← apply_eq_of_mem (isFunction_of_isFunc hzF) hjw]
      exact h4 j hj

/-- `PureDelta0` formula equivalent to `oca_badSlicePred X B W n k z V x`. -/
private theorem oca_badSlice_pureDelta0 (xI WI nI kI zI VI XI fsI BI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ s ∈ ρ fsI, s ⊆ ρ xI → ∃ u ∈ ρ WI,
        ((∀ p ∈ u, ∃ i ∈ ρ nI, ∃ y ∈ ρ XI, p = ZFSet.pair i y) ∧
         (∀ i ∈ ρ nI, ∃ y ∈ ρ XI, ZFSet.pair i y ∈ u ∧
           ∀ y' ∈ ρ XI, ZFSet.pair i y' ∈ u → y' = y) ∧
         (∀ i ∈ ρ nI, ∀ s' ∈ ran (ρ VI), ZFSet.pair i s' ∈ ρ VI →
           ∀ y ∈ ran u, ZFSet.pair i y ∈ u → s' ⊆ y) ∧
         (∀ j ∈ ρ kI, ∀ y ∈ ran u, ZFSet.pair j y ∈ u →
           ∀ w ∈ ran (ρ zI), ZFSet.pair j w ∈ ρ zI →
             ∃ s' ∈ ρ fsI, ∃ t' ∈ ρ fsI, ZFSet.pair s' t' ∈ ρ BI ∧ s' ⊆ y ∧ t' ⊆ w)) ∧
        ∃ y ∈ ran u, ZFSet.pair (ρ kI) y ∈ u ∧ s ⊆ y) ∧
      ¬ ∃ u ∈ ρ WI,
        ((∀ p ∈ u, ∃ i ∈ ρ nI, ∃ y ∈ ρ XI, p = ZFSet.pair i y) ∧
         (∀ i ∈ ρ nI, ∃ y ∈ ρ XI, ZFSet.pair i y ∈ u ∧
           ∀ y' ∈ ρ XI, ZFSet.pair i y' ∈ u → y' = y) ∧
         (∀ i ∈ ρ nI, ∀ s' ∈ ran (ρ VI), ZFSet.pair i s' ∈ ρ VI →
           ∀ y ∈ ran u, ZFSet.pair i y ∈ u → s' ⊆ y) ∧
         (∀ j ∈ ρ kI, ∀ y ∈ ran u, ZFSet.pair j y ∈ u →
           ∀ w ∈ ran (ρ zI), ZFSet.pair j w ∈ ρ zI →
             ∃ s' ∈ ρ fsI, ∃ t' ∈ ρ fsI, ZFSet.pair s' t' ∈ ρ BI ∧ s' ⊆ y ∧ t' ⊆ w)) ∧
        ∃ y ∈ ran u, ZFSet.pair (ρ kI) y ∈ u ∧
          ∃ s ∈ ρ fsI, ∃ t ∈ ρ fsI, ZFSet.pair s t ∈ ρ BI ∧ s ⊆ y ∧ t ⊆ ρ xI) :=
  (PureDelta0.ball fsI ((PureDelta0.subset 0 (xI + 1)).imp
    (PureDelta0.bex (WI + 1)
      ((oca_inW'Raw_pureDelta0 0 (nI + 2) (kI + 2) (zI + 2) (VI + 2) (XI + 2) (fsI + 2)
        (BI + 2)).and
       (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem (kI + 3) 0 1).and
         (PureDelta0.subset 2 0))))))).and
  (PureDelta0.bex WI
    ((oca_inW'Raw_pureDelta0 0 (nI + 1) (kI + 1) (zI + 1) (VI + 1) (XI + 1) (fsI + 1) (BI + 1)).and
     (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem (kI + 2) 0 1).and
       (PureDelta0.bex (fsI + 2) (PureDelta0.bex (fsI + 3)
         ((PureDelta0.pair_mem 1 0 (BI + 4)).and
          ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 (xI + 4)))))))))).not

private theorem oca_badSliceRaw_iff {X B W n k z V x : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega.{u}) (hk : k ∈ n)
    (hVF : ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V) (hzF : ZFSet.IsFunc k X z) :
    ((∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ∃ u ∈ W, oca_inW'Raw X B n k z V u ∧
        ∃ y ∈ ran u, ZFSet.pair k y ∈ u ∧ s ⊆ y) ∧
     ¬ ∃ u ∈ W, oca_inW'Raw X B n k z V u ∧
        ∃ y ∈ ran u, ZFSet.pair k y ∈ u ∧ OCAOpenPair B y x) ↔
    oca_badSlicePred X B W n k z V x := by
  have hAtK : ∀ u, oca_inW' X B W n k z V u → ∀ P : ZFSet.{u} → Prop,
      (∃ y ∈ ran u, ZFSet.pair k y ∈ u ∧ P y) ↔ P (apply u k) := by
    intro u ⟨_, huF, _, _⟩ P
    constructor
    · rintro ⟨y, _, hky, hPy⟩
      exact apply_eq_of_mem (isFunction_of_isFunc huF) hky ▸ hPy
    · intro hP
      have hkp := pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ hk)
      exact ⟨apply u k, mem_ran.mpr ⟨k, hkp⟩, hkp, hP⟩
  refine and_congr
    (forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun u => and_congr_right fun huW => by
        rw [oca_inW'Raw_iff huW hn hk hVF hzF]
        exact and_congr_right fun huIn => hAtK u huIn (fun y => s ⊆ y))
    (not_congr (exists_congr fun u => and_congr_right fun huW => by
      rw [oca_inW'Raw_iff huW hn hk hVF hzF]
      exact and_congr_right fun huIn => hAtK u huIn (fun y => OCAOpenPair B y x)))

private theorem oca_stage_avoid_phi_mem {X B eW α r : ZFSet.{u}}
    (hXM : X ∈ M) (hBM : B ∈ M) (heWM : eW ∈ M)
    (heWFunc : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) eW)
    (hα : α ∈ aleph1In M) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α X r) :
    let PDom := ZFSet.sep (fun q => ∃ δ ∈ α, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ n,
      ∃ z ∈ finSeqs (ran r), ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      q = ZFSet.pair (ZFSet.pair (ZFSet.pair (ZFSet.pair δ n) k) z) V ∧
      ZFSet.IsFunc k (ran r) z ∧ ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V)
      (ZFSet.prod (ZFSet.prod (ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u})
        (finSeqs (ran r))) (finSeqs (finSeqs ZFSet.omega.{u})))
    let PXM := TransitiveModel.powersetIn M X
    let IsSlicePair (q F : ZFSet.{u}) : Prop :=
      ∃ δ ∈ α, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ n, ∃ z ∈ finSeqs (ran r),
      ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
        q = ZFSet.pair (ZFSet.pair (ZFSet.pair (ZFSet.pair δ n) k) z) V ∧
        ZFSet.IsFunc k (ran r) z ∧ ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V ∧
        ∀ x, x ∈ F ↔ x ∈ X ∧ oca_badSlicePred X B (apply eW δ) n k z V x
    PDom ∈ M ∧ IsCountableIn M PDom ∧
    ZFSet.sep (fun pr => ∃ q ∈ PDom, ∃ F ∈ PXM, pr = ZFSet.pair q F ∧ IsSlicePair q F)
      (ZFSet.prod PDom PXM) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFSFS := finSeqs_mem_of_mem (M := M) hFS
  have hRM : ran r ∈ M := ran_mem hrM
  have hRSub : ran r ⊆ X := fun _ hy =>
    let ⟨_, hβy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hrFunc.1 hβy)).2
  have hαM : α ∈ M := hT aleph1In_mem hα
  have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα
  have hRCnt : IsCountableIn M (ran r) :=
    isCountableIn_of_hasSurjectionIn hRM hαM
      ⟨r, hrM, ⟨fun p hp => let ⟨β, hβ, _, _, hE⟩ := ZFSet.mem_prod.mp (hrFunc.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hE ▸ hp⟩⟩, hrFunc.2⟩,
       fun _ hy => let ⟨β, hβy⟩ := mem_ran.mp hy
        ⟨β, (ZFSet.pair_mem_prod.mp (hrFunc.1 hβy)).1, hβy⟩⟩ hαCnt
  have hFSRM := finSeqs_mem_of_mem (M := M) hRM
  have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
  have hFSRCnt : IsCountableIn M (finSeqs (ran r)) :=
    hasInjectionIn_trans hFSRM hFS hW (hasInjectionIn_finSeqs_map hRM hW hRCnt) hFSCnt
  have hFSFSCnt : IsCountableIn M (finSeqs (finSeqs ZFSet.omega.{u})) :=
    hasInjectionIn_trans hFSFS hFS hW (hasInjectionIn_finSeqs_map hFS hW hFSCnt) hFSCnt
  let PDom := ZFSet.sep (fun q => ∃ δ ∈ α, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ n,
      ∃ z ∈ finSeqs (ran r), ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      q = ZFSet.pair (ZFSet.pair (ZFSet.pair (ZFSet.pair δ n) k) z) V ∧
      ZFSet.IsFunc k (ran r) z ∧ ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V)
    (ZFSet.prod (ZFSet.prod (ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u})
      (finSeqs (ran r))) (finSeqs (finSeqs ZFSet.omega.{u})))
  have hP1M := TransitiveModel.prod_mem hαM hW
  have hP2M := TransitiveModel.prod_mem hP1M hW
  have hP3M := TransitiveModel.prod_mem hP2M hFSRM
  have hProdM := TransitiveModel.prod_mem hP3M hFSFS
  have hPDomM : PDom ∈ M := by
    have hIsF (dI cI fI : ℕ) : PureDelta0 _ :=
      (PureDelta0.ball fI (PureDelta0.bex (dI + 1) (PureDelta0.bex (cI + 2)
        (PureDelta0.isPair 1 0 2)))).and
      (PureDelta0.ball dI (PureDelta0.bex (cI + 1) ((PureDelta0.pair_mem 1 0 (fI + 2)).and
        (PureDelta0.ball (cI + 2) ((PureDelta0.pair_mem 2 0 (fI + 3)).imp (PureDelta0.eq 0 1))))))
    have hRaw2 : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 3).and
            (PureDelta0.bex 13 (PureDelta0.bex 13 ((PureDelta0.isPair 1 0 3).and
              ((PureDelta0.mem 2 0).and ((hIsF 2 16 4).and (hIsF 0 17 6))))))))))))))
    have hD1 := hRaw2.toDefinable1 (M := M)
      [ZFSet.prod (ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqs (ran r)),
       finSeqs (finSeqs ZFSet.omega.{u}),
       ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u},
       finSeqs (ran r), ZFSet.prod α ZFSet.omega.{u}, ZFSet.omega.{u}, α, ran r,
       finSeqs ZFSet.omega.{u}] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hProdM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hIsFIff : ∀ d c f, ((∀ p ∈ f, ∃ i ∈ d, ∃ y ∈ c, p = ZFSet.pair i y) ∧
        ∀ i ∈ d, ∃ y ∈ c, ZFSet.pair i y ∈ f ∧ ∀ y' ∈ c, ZFSet.pair i y' ∈ f → y' = y) ↔
        ZFSet.IsFunc d c f := fun d c f =>
      ⟨fun ⟨h1, h2⟩ => ⟨fun p hp => let ⟨i, hi, y, hy, hEq⟩ := h1 p hp
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩, fun i hi => let ⟨y, _, hiy, hu⟩ := h2 i hi
          ⟨y, hiy, fun y' hiy' =>
            hu y' (let ⟨_, _, _, hy'', hEq⟩ := h1 _ hiy'
              (ZFSet.pair_inj.mp hEq).2 ▸ hy'') hiy'⟩⟩,
       fun hF => ⟨fun p hp => ZFSet.mem_prod.mp (hF.1 hp), fun i hi =>
         let ⟨y, hiy, hu⟩ := hF.2 i hi
         ⟨y, (ZFSet.pair_mem_prod.mp (hF.1 hiy)).2, hiy, fun y' _ hiy' => hu y' hiy'⟩⟩⟩
    constructor
    · rintro ⟨_, _, V, hV, hq1, _, _, z, hz, hp3, _, _, k, _, hp2, δ, hδ, n, hn, hp1, hkn, h1, h2⟩
      exact ⟨δ, hδ, n, hn, k, hkn, z, hz, V, hV, by rw [hq1, hp3, hp2, hp1],
        (hIsFIff ..).mp h1, (hIsFIff ..).mp h2⟩
    · rintro ⟨δ, hδ, n, hn, k, hkn, z, hz, V, hV, hqEq, hzF, hVF⟩
      have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hn hkn
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, hkW⟩, hz⟩, V, hV, hqEq,
        _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, hkW⟩, z, hz, rfl,
        _, ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, k, hkW, rfl,
        δ, hδ, n, hn, rfl, hkn, (hIsFIff ..).mpr hzF, (hIsFIff ..).mpr hVF⟩
  have hPDomCnt : IsCountableIn M PDom :=
    hasInjectionIn_trans hPDomM hProdM hW (hasInjectionIn_of_subset hPDomM ZFSet.sep_subset)
      (isCountableIn_prod hP3M hFSFS
        (isCountableIn_prod hP2M hFSRM
          (isCountableIn_prod hP1M hW
            (isCountableIn_prod hαM hW hαCnt isCountableIn_omega) isCountableIn_omega) hFSRCnt)
        hFSFSCnt)
  refine ⟨hPDomM, hPDomCnt, ?_⟩
  let PXM := TransitiveModel.powersetIn M X
  have hPXM : PXM ∈ M := TransitiveModel.powersetIn_mem hXM
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 13 (PureDelta0.bex 15 ((PureDelta0.isPair 1 0 3).and
            (PureDelta0.bex 17 (PureDelta0.bex 17 ((PureDelta0.isPair 1 0 3).and
              ((PureDelta0.mem 2 0).and
                (PureDelta0.bex_ran 20 ((PureDelta0.pair_mem 2 0 21).and
                  ((PureDelta0.ball 9 ((PureDelta0.mem 0 23).and
                    (oca_badSlice_pureDelta0 0 1 2 4 6 8 23 24 25))).and
                   (PureDelta0.ball 22 ((oca_badSlice_pureDelta0 0 1 2 4 6 8 23 24 25).imp
                     (PureDelta0.mem 0 10)))))))))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [PDom, PXM,
     ZFSet.prod (ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqs (ran r)),
     finSeqs (finSeqs ZFSet.omega.{u}),
     ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u},
     finSeqs (ran r), ZFSet.prod α ZFSet.omega.{u}, ZFSet.omega.{u}, α, eW, X,
     finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      all_goals assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem hPDomM hPXM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun q => and_congr_right fun hq =>
    exists_congr fun F => and_congr_right fun _ => and_congr_right fun _ => ?_
  obtain ⟨_, δ0, hδ0, n0, hn0, k0, hk0, z0, hz0, V0, hV0, hqEq, hz0F, hV0F⟩ := ZFSet.mem_sep.mp hq
  have hz0FX : ZFSet.IsFunc k0 X z0 :=
    ⟨fun p hp => let ⟨i, hi, y, hy, hE⟩ := ZFSet.mem_prod.mp (hz0F.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hRSub hy⟩, hz0F.2⟩
  have hWpr := pair_apply_mem (isFunction_of_isFunc heWFunc)
    ((dom_eq_of_isFunc heWFunc).symm ▸ isOrdinal_aleph1In.isTransitive _ hα hδ0)
  constructor
  · rintro ⟨_, _, V, hV, hq1, _, _, z, hz, hp3, _, _, k, _, hp2, δ, hδ, n, hn, hp1, hkn,
      W, _, hδW, hF1, hF2⟩
    subst hp1; subst hp2; subst hp3
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hqEq)
    obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    have hWEq : W = apply eW δ := (apply_eq_of_mem (isFunction_of_isFunc heWFunc) hδW).symm
    subst hWEq
    refine ⟨δ, hδ, n, hn, k, hkn, z, hz, V, hV, hqEq, hz0F, hV0F, fun x => ⟨fun hxF =>
        ?_, fun ⟨hxX, hP⟩ => ?_⟩⟩
    · obtain ⟨hxX, hRawP⟩ := hF1 x hxF
      exact ⟨hxX, (oca_badSliceRaw_iff hn hkn hV0F hz0FX).mp hRawP⟩
    · exact hF2 x hxX ((oca_badSliceRaw_iff hn hkn hV0F hz0FX).mpr hP)
  · rintro ⟨δ, hδ, n, hn, k, hkn, z, hz, V, hV, hq1, _, _, hFIff⟩
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hqEq)
    obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hn hkn
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, hkW⟩, hz⟩, V, hV, hqEq,
      _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, hkW⟩, z, hz, rfl,
      _, ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, k, hkW, rfl, δ, hδ, n, hn, rfl, hkn,
      apply eW δ, mem_ran.mpr ⟨δ, hWpr⟩, hWpr,
      fun x hxF => let ⟨hxX, hP⟩ := (hFIff x).mp hxF
        ⟨hxX, (oca_badSliceRaw_iff hn hkn hV0F hz0FX).mpr hP⟩,
      fun x hxX hRawP => (hFIff x).mpr ⟨hxX, (oca_badSliceRaw_iff hn hkn hV0F hz0FX).mp hRawP⟩⟩

/-- Helper for `oca_build_y_seq`: the bad set avoided at stage `α ∈ ω₁^M` is
`σ`-`K₁`-homogeneous in `M`, so `X \ BadSet` is nonempty. -/
private theorem oca_stage_avoid_nonempty {X B eW α r : ZFSet.{u}}
    (hXM : X ∈ M) (hBM : B ∈ M) (heWM : eW ∈ M)
    (heWFunc : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) eW)
    (hNotSig : ¬ OCASigmaK1HomIn M X B)
    (hα : α ∈ aleph1In M) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α X r) :
    ∃ x ∈ X, x ∉ ran r ∧
      ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
        ∀ z ∈ finSeqs (ran r), ZFSet.IsFunc k (ran r) z →
        ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
          ¬ oca_badSlicePred X B (apply eW δ) n k z V x := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFSFS := finSeqs_mem_of_mem (M := M) hFS
  have hRM : ran r ∈ M := ran_mem hrM
  have hRSub : ran r ⊆ X := fun _ hy =>
    let ⟨_, hβy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hrFunc.1 hβy)).2
  have hαM : α ∈ M := hT aleph1In_mem hα
  have hRCnt : IsCountableIn M (ran r) :=
    isCountableIn_of_hasSurjectionIn hRM hαM
      ⟨r, hrM, ⟨fun p hp => let ⟨β, hβ, _, _, hE⟩ := ZFSet.mem_prod.mp (hrFunc.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hE ▸ hp⟩⟩, hrFunc.2⟩,
       fun _ hy => let ⟨β, hβy⟩ := mem_ran.mp hy
        ⟨β, (ZFSet.pair_mem_prod.mp (hrFunc.1 hβy)).1, hβy⟩⟩ (isCountableIn_of_mem_aleph1In hα)
  have hFSRM := finSeqs_mem_of_mem (M := M) hRM
  let PDom := ZFSet.sep (fun q => ∃ δ ∈ α, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ n,
      ∃ z ∈ finSeqs (ran r), ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      q = ZFSet.pair (ZFSet.pair (ZFSet.pair (ZFSet.pair δ n) k) z) V ∧
      ZFSet.IsFunc k (ran r) z ∧ ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V)
    (ZFSet.prod (ZFSet.prod (ZFSet.prod (ZFSet.prod α ZFSet.omega.{u}) ZFSet.omega.{u})
      (finSeqs (ran r))) (finSeqs (finSeqs ZFSet.omega.{u})))
  let PXM := TransitiveModel.powersetIn M X
  let IsSlicePair (q F : ZFSet.{u}) : Prop :=
    ∃ δ ∈ α, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ n, ∃ z ∈ finSeqs (ran r),
    ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      q = ZFSet.pair (ZFSet.pair (ZFSet.pair (ZFSet.pair δ n) k) z) V ∧
      ZFSet.IsFunc k (ran r) z ∧ ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V ∧
      ∀ x, x ∈ F ↔ x ∈ X ∧ oca_badSlicePred X B (apply eW δ) n k z V x
  let φ := ZFSet.sep (fun pr => ∃ q ∈ PDom, ∃ F ∈ PXM, pr = ZFSet.pair q F ∧ IsSlicePair q F)
    (ZFSet.prod PDom PXM)
  obtain ⟨hPDomM, hPDomCnt, hφM⟩ :=
    oca_stage_avoid_phi_mem hXM hBM heWM heWFunc hα hrM hrFunc
  let ℱ := ran φ
  have hℱM : ℱ ∈ M := ran_mem hφM
  have hφFunc : ZFSet.IsFunc PDom ℱ φ := by
    refine ⟨fun pr hpr => by
      obtain ⟨q, hq, F, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hq, mem_ran.mpr ⟨q, hpr⟩⟩, fun q hq => ?_⟩
    obtain ⟨_, δ, hδ, n, hn, k, hkn, z, hz, V, hV, hqEq, hzF, hVF⟩ := ZFSet.mem_sep.mp hq
    have hzFX : ZFSet.IsFunc k X z :=
      ⟨fun p hp => let ⟨i, hi, y, hy, hE⟩ := ZFSet.mem_prod.mp (hzF.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hRSub hy⟩, hzF.2⟩
    let F := ZFSet.sep (oca_badSlicePred X B (apply eW δ) n k z V) X
    have hFM : F ∈ M := by
      have hD1 := (oca_badSlice_pureDelta0 0 1 2 3 4 5 6 7 8).toDefinable1 (M := M)
        [apply eW δ, n, k, z, V, X, finSeqs ZFSet.omega.{u}, B] (fun w hw => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
          rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact apply_mem heWM (hT aleph1In_mem (isOrdinal_aleph1In.isTransitive _ hα hδ))
          · exact hT hW hn
          · exact hT hW (isOrdinal_omega.isTransitive _ hn hkn)
          · exact hT hFSRM hz
          · exact hT hFSFS hV
          · exact hXM
          · exact hFS
          · exact hBM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun x _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        exact oca_badSliceRaw_iff hn hkn hVF hzFX) hXM
    have hFP : F ∈ PXM := (TransitiveModel.mem_powersetIn hXM).mpr ⟨hFM, ZFSet.sep_subset⟩
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hFP⟩, q, hq, F, hFP, rfl,
      δ, hδ, n, hn, k, hkn, z, hz, V, hV, hqEq, hzF, hVF, fun x => ZFSet.mem_sep⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, δ', _, n', _, k', _, z', _, V', _, hqEq', _, _, hF'Iff⟩ :=
      ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hAll := hqEq'.symm.trans hqEq
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp hAll
    obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    ext x; rw [hF'Iff x, ZFSet.mem_sep]
  have hℱCnt : IsCountableIn M ℱ :=
    isCountableIn_of_hasSurjectionIn hℱM hPDomM
      ⟨φ, hφM, hφFunc, fun F hF => let ⟨q, hqF⟩ := mem_ran.mp hF
        ⟨q, (ZFSet.pair_mem_prod.mp (hφFunc.1 hqF)).1, hqF⟩⟩ hPDomCnt
  have hUHom : OCASigmaK1HomIn M (ZFSet.sUnion ℱ) B :=
    oca_sigmaK1HomIn_sUnion hXM hℱM hBM hℱCnt
      (fun F hF => by
        obtain ⟨q, hqF⟩ := mem_ran.mp hF
        exact ((TransitiveModel.mem_powersetIn hXM).mp (ZFSet.pair_mem_prod.mp
          (ZFSet.sep_subset hqF)).2).2)
      (fun F hF => by
        obtain ⟨q, hqF⟩ := mem_ran.mp hF
        obtain ⟨_, _, _, _, _, hEq, δ, _, n, _, k, _, z, _, V, _, _, _, _, hFIff⟩ :=
          ZFSet.mem_sep.mp hqF
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact oca_badSlice_sigmaK1 (hT hℱM hF) fun x hx => ((hFIff x).mp hx).2)
  have hBadHom : OCASigmaK1HomIn M (ran r ∪ ZFSet.sUnion ℱ) B :=
    oca_sigmaK1HomIn_union hRM (TransitiveModel.sUnion_mem hℱM) hBM
      (oca_sigmaK1HomIn_of_isCountableIn hRM hRCnt) hUHom
  have hNotSub : ¬ (X ⊆ ran r ∪ ZFSet.sUnion ℱ) := fun hSub =>
    hNotSig (oca_sigmaK1HomIn_subset (TransitiveModel.union_mem hRM
      (TransitiveModel.sUnion_mem hℱM)) hXM hSub hBadHom)
  have hEx : ∃ x ∈ X, x ∉ ran r ∪ ZFSet.sUnion ℱ := by
    by_contra hAll; push Not at hAll; exact hNotSub hAll
  obtain ⟨x, hxX, hxNot⟩ := hEx
  refine ⟨x, hxX, fun hxr => hxNot (ZFSet.mem_union.mpr (Or.inl hxr)),
    fun δ hδ n hn k hkn z hz hzF V hV hVF hBad => ?_⟩
  have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hn hkn
  let q := ZFSet.pair (ZFSet.pair (ZFSet.pair (ZFSet.pair δ n) k) z) V
  have hqIn : q ∈ PDom := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, hkW⟩, hz⟩, hV⟩,
    δ, hδ, n, hn, k, hkn, z, hz, V, hV, rfl, hzF, hVF⟩
  obtain ⟨F, hqF, _⟩ := hφFunc.2 q hqIn
  have hFIn : F ∈ ℱ := mem_ran.mpr ⟨q, hqF⟩
  obtain ⟨_, _, _, _, _, hEq, δ', _, n', _, k', _, z', _, V', _, hqEq', _, _, hFIff⟩ :=
    ZFSet.mem_sep.mp hqF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp hqEq'
  obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp h3
  obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  exact hxNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨F, hFIn, (hFIff x).mpr ⟨hxX,
      hBad⟩⟩)))

/-- Auxiliary stage-avoidance predicate for `oca_build_y_seq`. -/
private def oca_ySeq_good (X B eW α r x : ZFSet.{u}) : Prop :=
  (∀ β ∈ α, ZFSet.pair β x ∉ r) ∧
  ∀ δ ∈ α, ∀ W ∈ ran eW, ZFSet.pair δ W ∈ eW →
    ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n, ∀ z ∈ finSeqs X, ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      ((∀ p ∈ z, ∃ i ∈ k, ∃ v ∈ X, p = ZFSet.pair i v ∧ ∃ β ∈ α, ZFSet.pair β v ∈ r) ∧
       ∀ i ∈ k, ∃ v ∈ X, ZFSet.pair i v ∈ z ∧ ∀ v' ∈ X, ZFSet.pair i v' ∈ z → v' = v) →
      ((∀ p ∈ V, ∃ i ∈ n, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair i s) ∧
       ∀ i ∈ n, ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair i s ∈ V ∧
         ∀ s' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair i s' ∈ V → s' = s) →
      ¬ ((∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ∃ u ∈ W, oca_inW'Raw X B n k z V u ∧
            ∃ v ∈ ran u, ZFSet.pair k v ∈ u ∧ s ⊆ v) ∧
         ¬ ∃ u ∈ W, oca_inW'Raw X B n k z V u ∧
            ∃ v ∈ ran u, ZFSet.pair k v ∈ u ∧ OCAOpenPair B v x)

/-- Auxiliary minimal-index choice predicate for `oca_build_y_seq`. -/
private def oca_ySeq_isBest (M : Set ZFSet.{u}) [TransitiveModel M]
    (X B eW idx α r x : ZFSet.{u}) : Prop :=
  α ∈ aleph1In M ∧ x ∈ X ∧ oca_ySeq_good X B eW α r x ∧
  ∀ x' ∈ X, oca_ySeq_good X B eW α r x' → ∀ γ ∈ aleph1In M, ZFSet.pair x γ ∈ idx →
    ∀ γ' ∈ aleph1In M, ZFSet.pair x' γ' ∈ idx → γ' ∉ γ

private theorem oca_build_y_step_def {X B eW idx : ZFSet.{u}}
    (hXM : X ∈ M) (hBM : B ∈ M) (heWM : eW ∈ M) (hIdxM : idx ∈ M)
    (hIdxInj : IsInjection X (aleph1In M) idx) :
    let G (α r : ZFSet.{u}) : ZFSet.{u} := open Classical in
      if h : ∃ x, oca_ySeq_isBest M X B eW idx α r x then Classical.choose h else ∅
    (∀ α r, α ∈ aleph1In M → (∃ x ∈ X, oca_ySeq_good X B eW α r x) →
      ∃! x, oca_ySeq_isBest M X B eW idx α r x) ∧
    (∀ α ∈ M, ∀ r ∈ M, G α r ∈ M) ∧
    Definable3 M (fun α r y => y = G α r) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFSFS := finSeqs_mem_of_mem (M := M) hFS
  have hFSX := finSeqs_mem_of_mem (M := M) hXM
  have hGoodPD (αI rI xI wI eWI fsXI fsfsI XI fsI BI : ℕ) : PureDelta0 _ :=
    (PureDelta0.ball αI (PureDelta0.pair_mem 0 (xI + 1) (rI + 1)).not).and
    (PureDelta0.ball αI (PureDelta0.ball_ran (eWI + 1) ((PureDelta0.pair_mem 1 0 (eWI + 2)).imp
      (PureDelta0.ball (wI + 2) (PureDelta0.ball 0 (PureDelta0.ball (fsXI + 4)
        (PureDelta0.ball (fsfsI + 5)
          (((PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.bex (XI + 8)
              ((PureDelta0.isPair 1 0 2).and
                (PureDelta0.bex (αI + 9) (PureDelta0.pair_mem 0 1 (rI + 10))))))).and
            (PureDelta0.ball 2 (PureDelta0.bex (XI + 7) ((PureDelta0.pair_mem 1 0 3).and
              (PureDelta0.ball (XI + 8) ((PureDelta0.pair_mem 2 0 4).imp
                (PureDelta0.eq 0 1))))))).imp
           (((PureDelta0.ball 0 (PureDelta0.bex 4 (PureDelta0.bex (fsI + 8)
              (PureDelta0.isPair 1 0 2)))).and
            (PureDelta0.ball 3 (PureDelta0.bex (fsI + 7) ((PureDelta0.pair_mem 1 0 2).and
              (PureDelta0.ball (fsI + 8) ((PureDelta0.pair_mem 2 0 3).imp
                (PureDelta0.eq 0 1))))))).imp
            (oca_badSlice_pureDelta0 (xI + 6) 4 3 2 1 0 (XI + 6) (fsI + 6) (BI + 6)).not)))))))))
  have hExBest : ∀ α r, α ∈ aleph1In M → (∃ x ∈ X, oca_ySeq_good X B eW α r x) →
      ∃! x, oca_ySeq_isBest M X B eW idx α r x := by
    intro α r hα ⟨x₀, hx₀X, hx₀G⟩
    let S : Set Ordinal.{u} := { rk | ∃ x ∈ X, oca_ySeq_good X B eW α r x ∧ ∃ γ ∈ aleph1In M,
      ZFSet.pair x γ ∈ idx ∧ rk = γ.rank }
    obtain ⟨γ₀, hx₀γ₀, _⟩ := hIdxInj.1.2 x₀ hx₀X
    have hγ₀1 := (ZFSet.pair_mem_prod.mp (hIdxInj.1.1 hx₀γ₀)).2
    obtain ⟨x, hxX, hxG, γ, hγ1, hxγ, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ₀.rank, x₀, hx₀X, hx₀G, γ₀, hγ₀1, hx₀γ₀, rfl⟩
    refine ⟨x, ⟨hα, hxX, hxG, fun x' hx'X hx'G γ₁ _ hxγ₁ γ' hγ'1 hx'γ' hlt => ?_⟩,
      fun y ⟨_, hyX, hyG, hyMin⟩ => ?_⟩
    · have hγEq : γ₁ = γ := (isFunction_of_isFunc hIdxInj.1).2 x γ₁ γ hxγ₁ hxγ
      subst hγEq
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨x', hx'X, hx'G, γ', hγ'1, hx'γ', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hlt)
    · obtain ⟨γy, hyγy, _⟩ := hIdxInj.1.2 y hyX
      have hγy1 := (ZFSet.pair_mem_prod.mp (hIdxInj.1.1 hyγy)).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγy1)
          (isOrdinal_aleph1In.mem hγ1) with hlt | hEq | hgt
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨y, hyX, hyG, γy, hγy1, hyγy, rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hlt)).elim
      · exact hIdxInj.2 y hyX x hxX γ hγ1 (hEq ▸ hyγy) hxγ
      · exact (hyMin x hxX hxG γy hγy1 hyγy γ hγ1 hxγ hgt).elim
  classical
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    if h : ∃ x, oca_ySeq_isBest M X B eW idx α r x then Classical.choose h else ∅
  refine ⟨hExBest, fun α _ r _ => by
    by_cases h : ∃ x, oca_ySeq_isBest M X B eW idx α r x
    · dsimp only [G]; rw [dite_eq_left h]; exact hT hXM (Classical.choose_spec h).2.1
    · dsimp only [G]; rw [dite_eq_right h]; exact TransitiveModel.empty_mem M, ?_⟩
  have hIsBestPD (yI : ℕ) : PureDelta0 _ :=
    (PureDelta0.mem 0 3).and ((PureDelta0.mem yI 4).and
      ((hGoodPD 0 1 yI 5 6 7 8 4 9 10).and
       (PureDelta0.ball 4 ((hGoodPD 1 2 0 6 7 8 9 5 10 11).imp
         (PureDelta0.ball 4 ((PureDelta0.pair_mem (yI + 2) 0 13).imp
           (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 14).imp
             (PureDelta0.mem 0 1).not))))))))
  have hRaw : PureDelta0 _ :=
    (hIsBestPD 2).or
    ((PureDelta0.isEmpty 2).and
      ((PureDelta0.mem 0 3).and (PureDelta0.bex 4 (hGoodPD 1 2 0 6 7 8 9 5 10 11))).not)
  have hD3 := hRaw.toDefinable3 (M := M)
    [aleph1In M, X, ZFSet.omega.{u}, eW, finSeqs X, finSeqs (finSeqs ZFSet.omega.{u}),
     finSeqs ZFSet.omega.{u}, B, idx] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine hD3.of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  change (oca_ySeq_isBest M X B eW idx (ρ 0) (ρ 1) (ρ 2) ∨
    (ρ 2 = ∅ ∧ ¬ (ρ 0 ∈ aleph1In M ∧ ∃ x ∈ X, oca_ySeq_good X B eW (ρ 0) (ρ 1) x))) ↔
    ρ 2 = G (ρ 0) (ρ 1)
  by_cases hEx : ρ 0 ∈ aleph1In M ∧ ∃ x ∈ X, oca_ySeq_good X B eW (ρ 0) (ρ 1) x
  · obtain ⟨x, hxBest, hxUniq⟩ := hExBest (ρ 0) (ρ 1) hEx.1 hEx.2
    have hBEx : ∃ z, oca_ySeq_isBest M X B eW idx (ρ 0) (ρ 1) z := ⟨x, hxBest⟩
    have hGeq : G (ρ 0) (ρ 1) = x := by
      dsimp only [G]; rw [dite_eq_left hBEx]; exact hxUniq _ (Classical.choose_spec hBEx)
    rw [hGeq]
    exact ⟨fun h => h.elim (hxUniq (ρ 2)) (fun ⟨_, hN⟩ => (hN hEx).elim),
      fun h => Or.inl (h ▸ hxBest)⟩
  · have hNoB : ¬ ∃ z, oca_ySeq_isBest M X B eW idx (ρ 0) (ρ 1) z :=
      fun ⟨z, hz⟩ => hEx ⟨hz.1, z, hz.2.1, hz.2.2.1⟩
    have hGeq : G (ρ 0) (ρ 1) = ∅ := by dsimp only [G]; rw [dite_eq_right hNoB]
    rw [hGeq]
    exact ⟨fun h => h.elim (fun hB => (hNoB ⟨ρ 2, hB⟩).elim) And.left,
      fun h => Or.inr ⟨h, hEx⟩⟩

/-- Pure-`CH` transfinite construction of `y : ω₁^M → X` avoiding every earlier value and every
Todorčević bad slice `oca_badSlicePred` from earlier countable sets `eW δ` (`δ < α`). -/
theorem oca_build_y_seq {X B eW : ZFSet.{u}}
    (hXM : X ∈ M) (hBM : B ∈ M) (hXInj : HasInjectionIn M X (aleph1In M))
    (heWM : eW ∈ M) (heWFunc : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) eW)
    (hNotSig : ¬ OCASigmaK1HomIn M X B) :
    ∃ y ∈ M, IsInjection (aleph1In M) X y ∧
      ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
        ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
        ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
          ¬ oca_badSlicePred X B (apply eW δ) n k z V (apply y α) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨idx, hIdxM, hIdxInj⟩ := hXInj
  classical
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    if h : ∃ x, oca_ySeq_isBest M X B eW idx α r x then Classical.choose h else ∅
  obtain ⟨hExBest, hGM, hGDef⟩ := oca_build_y_step_def hXM hBM heWM hIdxM hIdxInj
  let y := wfRecGraph G (aleph1In M)
  have hyM : y ∈ M := wfRecGraph_mem hGM hGDef h1M
  have hRec : ∀ α ∈ aleph1In M, oca_ySeq_isBest M X B eW idx α (wfRecGraph G α) (wfRec G α) := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hSub1 : α ⊆ aleph1In M := fun β hβ => isOrdinal_aleph1In.isTransitive _ hα hβ
      have hrM : wfRecGraph G α ∈ M := wfRecGraph_mem hGM hGDef (hT h1M hα)
      have hrFunc : ZFSet.IsFunc α X (wfRecGraph G α) := by
        refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
        · obtain ⟨β, hβ, rfl⟩ := mem_wfRecGraph.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, (ih β hβ (hSub1 hβ)).2.1⟩
        · exact ⟨wfRec G β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, fun v hv => by
            obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hv
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩
      obtain ⟨x₀, hx₀X, hx₀NotR, hx₀NoBad⟩ :=
        oca_stage_avoid_nonempty hXM hBM heWM heWFunc hNotSig hα hrM hrFunc
      have hx₀Good : oca_ySeq_good X B eW α (wfRecGraph G α) x₀ := by
        refine ⟨fun β hβ hmem => hx₀NotR (mem_ran.mpr ⟨β, hmem⟩),
          fun δ hδ W _ hδW n hn k hkn z _ V hV hzRaw hVRaw hBadRaw => ?_⟩
        have hWEq : W = apply eW δ := (apply_eq_of_mem (isFunction_of_isFunc heWFunc) hδW).symm
        subst hWEq
        have hzFR : ZFSet.IsFunc k (ran (wfRecGraph G α)) z :=
          ⟨fun p hp => let ⟨i, hi, v, _, hEq, β, _, hβv⟩ := hzRaw.1 p hp
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨β, hβv⟩⟩,
           fun i hi => let ⟨v, _, hiv, hu⟩ := hzRaw.2 i hi
            ⟨v, hiv, fun v' hiv' =>
              hu v' (let ⟨_, _, _, hv'', hEq, _⟩ := hzRaw.1 _ hiv'
                (ZFSet.pair_inj.mp hEq).2 ▸ hv'') hiv'⟩⟩
        have hzFX : ZFSet.IsFunc k X z :=
          ⟨fun p hp => let ⟨i, hi, v, hvX, hEq, _⟩ := hzRaw.1 p hp
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hvX⟩, hzFR.2⟩
        have hVF : ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V :=
          ⟨fun p hp => let ⟨i, hi, s, hs, hEq⟩ := hVRaw.1 p hp
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hs⟩,
           fun i hi => let ⟨s, _, his, hu⟩ := hVRaw.2 i hi
            ⟨s, his, fun s' his' =>
              hu s' (let ⟨_, _, _, hs'', hEq⟩ := hVRaw.1 _ his'
                (ZFSet.pair_inj.mp hEq).2 ▸ hs'') his'⟩⟩
        exact hx₀NoBad δ hδ n hn k hkn z
          (mem_finSeqs.mpr ⟨k, isOrdinal_omega.isTransitive _ hn hkn, hzFR⟩) hzFR V hV hVF
          ((oca_badSliceRaw_iff hn hkn hVF hzFX).mp hBadRaw)
      obtain ⟨x, hxBest, hxUniq⟩ := hExBest α (wfRecGraph G α) hα ⟨x₀, hx₀X, hx₀Good⟩
      have hBEx : ∃ z, oca_ySeq_isBest M X B eW idx α (wfRecGraph G α) z := ⟨x, hxBest⟩
      rw [wfRec_eq]
      have hEq : G α (wfRecGraph G α) = x := by
        dsimp only [G]; rw [dite_eq_left hBEx]; exact hxUniq _ (Classical.choose_spec hBEx)
      exact hEq ▸ hxBest
  have hyFunc : ZFSet.IsFunc (aleph1In M) X y := by
    refine ⟨fun p hp => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hα, (hRec α hα).2.1⟩
    · exact ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun v hv => by
        obtain ⟨α', _, hEq⟩ := mem_wfRecGraph.mp hv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩
  have hyApp : ∀ α ∈ aleph1In M, apply y α = wfRec G α := fun α hα =>
    apply_eq_of_mem (isFunction_of_isFunc hyFunc) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hRestr : ∀ α ∈ aleph1In M, restrict y α = wfRecGraph G α := by
    intro α hα; ext p; constructor
    · intro hp
      obtain ⟨hpy, β, hβα, v, rfl⟩ := mem_restrict.mp hp
      obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hpy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
    · intro hp
      obtain ⟨β, hβα, rfl⟩ := mem_wfRecGraph.mp hp
      exact pair_mem_restrict.mpr
        ⟨mem_wfRecGraph.mpr ⟨β, isOrdinal_aleph1In.isTransitive _ hα hβα, rfl⟩, hβα⟩
  refine ⟨y, hyM, ⟨hyFunc, fun α hα β hβ v _ hαv hβv => ?_⟩,
    fun α hα δ hδ n hn k hkn z hz hzF V hV hVF hBad => ?_⟩
  · have hEqα : v = wfRec G α := by
      have := apply_eq_of_mem (isFunction_of_isFunc hyFunc) hαv; rw [hyApp α
          hα] at this; exact this.symm
    have hEqβ : v = wfRec G β := by
      have := apply_eq_of_mem (isFunction_of_isFunc hyFunc) hβv; rw [hyApp β
          hβ] at this; exact this.symm
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · exact ((hRec β hβ).2.2.1.1 α hlt (hEqβ ▸ hEqα.symm ▸ mem_wfRecGraph.mpr ⟨α, hlt, rfl⟩)).elim
    · rfl
    · exact ((hRec α hα).2.2.1.1 β hgt (hEqα ▸ hEqβ.symm ▸ mem_wfRecGraph.mpr ⟨β, hgt, rfl⟩)).elim
  · rw [hyApp α hα] at hBad
    rw [hRestr α hα] at hz hzF
    have hδ1 : δ ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα hδ
    have hWpr := pair_apply_mem (isFunction_of_isFunc heWFunc)
      ((dom_eq_of_isFunc heWFunc).symm ▸ hδ1)
    have hRSub : ran (wfRecGraph G α) ⊆ X := fun v hv => by
      obtain ⟨β, hβv⟩ := mem_ran.mp hv
      obtain ⟨β', hβ', hEq⟩ := mem_wfRecGraph.mp hβv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hRec β (isOrdinal_aleph1In.isTransitive _ hα hβ')).2.1
    have hzFX : ZFSet.IsFunc k X z :=
      ⟨fun p hp => let ⟨i, hi, v, hv, hEq⟩ := ZFSet.mem_prod.mp (hzF.1 hp)
        hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hRSub hv⟩, hzF.2⟩
    have hzIn : z ∈ finSeqs X := mem_finSeqs.mpr ⟨k, isOrdinal_omega.isTransitive _ hn hkn, hzFX⟩
    refine (hRec α hα).2.2.1.2 δ hδ (apply eW δ) (mem_ran.mpr ⟨δ, hWpr⟩) hWpr n hn k hkn
      z hzIn V hV ⟨fun p hp => ?_, fun i hi => ?_⟩ ⟨fun p hp => ?_, fun i hi => ?_⟩
      ((oca_badSliceRaw_iff hn hkn hVF hzFX).mpr hBad)
    · obtain ⟨i, hi, v, hvR, rfl⟩ := ZFSet.mem_prod.mp (hzF.1 hp)
      obtain ⟨β, hβv⟩ := mem_ran.mp hvR
      obtain ⟨β', hβ', hEq⟩ := mem_wfRecGraph.mp hβv
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨i, hi, v, hRSub hvR, rfl, β, hβ', hβv⟩
    · obtain ⟨v, hiv, hu⟩ := hzFX.2 i hi
      exact ⟨v, (ZFSet.pair_mem_prod.mp (hzFX.1 hiv)).2, hiv, fun v' _ hiv' => hu v' hiv'⟩
    · exact ZFSet.mem_prod.mp (hVF.1 hp)
    · obtain ⟨s, his, hu⟩ := hVF.2 i hi
      exact ⟨s, (ZFSet.pair_mem_prod.mp (hVF.1 his)).2, his, fun s' _ his' => hu s' his'⟩

/-- Elements of `zfNat k` are precisely `zfNat t` with `t < k`. -/
private theorem oca_mem_zfNat_iff {k : ℕ} {x : ZFSet.{u}} :
    x ∈ zfNat.{u} k ↔ ∃ t < k, x = zfNat.{u} t := by
  constructor
  · intro hx
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
    exact ⟨t, zfNat_mem_iff.mp hx, rfl⟩
  · rintro ⟨t, ht, rfl⟩; exact zfNat_mem_iff.mpr ht

private theorem oca_fin_ord_remove_max {k : ℕ} {A f : ZFSet.{u}}
    (hASub : A ⊆ aleph1In M) (hf : IsBijection (zfNat k.succ) A f) :
    ∃ m ∈ A, (∀ x ∈ A, x = m ∨ x ∈ m) ∧
      ∃ f', IsBijection (zfNat k) (A \ ({m} : ZFSet.{u})) f' := by
  have hMax : ∃ m ∈ A, ∀ x ∈ A, x = m ∨ x ∈ m := by
    have hAux : ∀ j ≤ k, ∃ m ∈ A, ∀ t ≤ j, apply f (zfNat t) = m ∨ apply f (zfNat t) ∈ m := by
      intro j
      induction j with
      | zero =>
        intro _
        have h0 : zfNat.{u} 0 ∈ zfNat.{u} (k + 1) :=
          zfNat_mem_iff.mpr (Nat.zero_lt_succ k)
        have hpr := pair_apply_mem (isFunction_of_isFunc hf.1.1)
          ((dom_eq_of_isFunc hf.1.1).symm ▸ h0)
        exact ⟨apply f (zfNat 0), (ZFSet.pair_mem_prod.mp (hf.1.1.1 hpr)).2,
          fun t ht => Or.inl (by rw [Nat.le_zero.mp ht])⟩
      | succ j ihj =>
        intro hjk
        obtain ⟨m, hmA, hmGe⟩ := ihj (Nat.le_of_succ_le hjk)
        have hj1 : zfNat.{u} (j + 1) ∈ zfNat.{u} (k + 1) :=
          zfNat_mem_iff.mpr (Nat.lt_succ_of_le hjk)
        have hpr := pair_apply_mem (isFunction_of_isFunc hf.1.1)
          ((dom_eq_of_isFunc hf.1.1).symm ▸ hj1)
        set a := apply f (zfNat (j + 1))
        have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hf.1.1.1 hpr)).2
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hASub hmA))
            (isOrdinal_aleph1In.mem (hASub haA)) with hlt | hEq | hgt
        · refine ⟨a, haA, fun t ht => ?_⟩
          rcases Nat.eq_or_lt_of_le ht with rfl | hlt'
          · exact Or.inl rfl
          · rcases hmGe t (Nat.le_of_lt_succ hlt') with h | h
            · exact Or.inr (h ▸ hlt)
            · exact Or.inr ((isOrdinal_aleph1In.mem (hASub haA)).isTransitive _ hlt h)
        · refine ⟨m, hmA, fun t ht => ?_⟩
          rcases Nat.eq_or_lt_of_le ht with rfl | hlt'
          · exact Or.inl hEq.symm
          · exact hmGe t (Nat.le_of_lt_succ hlt')
        · refine ⟨m, hmA, fun t ht => ?_⟩
          rcases Nat.eq_or_lt_of_le ht with rfl | hlt'
          · exact Or.inr hgt
          · exact hmGe t (Nat.le_of_lt_succ hlt')
    obtain ⟨m, hmA, hmGe⟩ := hAux k le_rfl
    refine ⟨m, hmA, fun x hxA => ?_⟩
    obtain ⟨i, hi, hix⟩ := hf.2.2 x hxA
    obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi
    have hxEq : x = apply f (zfNat t) := (apply_eq_of_mem (isFunction_of_isFunc hf.1.1) hix).symm
    rw [hxEq]; exact hmGe t (Nat.lt_succ_iff.mp ht)
  obtain ⟨m, hmA, hmMax⟩ := hMax
  obtain ⟨i₀, hi₀, hi₀m⟩ := hf.2.2 m hmA
  have hkIn : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
  let A' := A \ ({m} : ZFSet.{u})
  let f' := ZFSet.sep (fun p => ∃ i ∈ zfNat.{u} k, ∃ x ∈ A', p = ZFSet.pair i x ∧
      ((i ≠ i₀ ∧ ZFSet.pair i x ∈ f) ∨ (i = i₀ ∧ ZFSet.pair (zfNat k) x ∈ f)))
    (ZFSet.prod (zfNat.{u} k) A')
  refine ⟨m, hmA, hmMax, f', ?_⟩
  have hFunc : ZFSet.IsFunc (zfNat.{u} k) A' f' := by
    refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
    have hi1 : i ∈ zfNat.{u} (k + 1) :=
      let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hi
      hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht)
    by_cases hEq0 : i = i₀
    · subst hEq0
      have hne : i ≠ zfNat.{u} k := fun h => by
        rw [h] at hi; exact Nat.lt_irrefl k (zfNat_mem_iff.mp hi)
      obtain ⟨x, hkx, _⟩ := hf.1.1.2 (zfNat k) hkIn
      have hxA := (ZFSet.pair_mem_prod.mp (hf.1.1.1 hkx)).2
      have hxNe : x ≠ m := fun h => hne (hf.1.2 i hi1 (zfNat k) hkIn m hmA hi₀m (h ▸ hkx))
      have hxA' : x ∈ A' := ZFSet.mem_sdiff.mpr ⟨hxA, fun h => hxNe (ZFSet.mem_singleton.mp h)⟩
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hxA'⟩,
        i, hi, x, hxA', rfl, Or.inr ⟨rfl, hkx⟩⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hNe, _⟩ | ⟨_, hkx'⟩
      · exact (hNe rfl).elim
      · exact (isFunction_of_isFunc hf.1.1).2 (zfNat k) x' x hkx' hkx
    · obtain ⟨x, hix, _⟩ := hf.1.1.2 i hi1
      have hxA := (ZFSet.pair_mem_prod.mp (hf.1.1.1 hix)).2
      have hxNe : x ≠ m := fun h => hEq0 (hf.1.2 i hi1 i₀ hi₀ m hmA (h ▸ hix) hi₀m)
      have hxA' : x ∈ A' := ZFSet.mem_sdiff.mpr ⟨hxA, fun h => hxNe (ZFSet.mem_singleton.mp h)⟩
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hxA'⟩,
        i, hi, x, hxA', rfl, Or.inl ⟨hEq0, hix⟩⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨_, hix'⟩ | ⟨hEq', _⟩
      · exact (isFunction_of_isFunc hf.1.1).2 i x' x hix' hix
      · exact (hEq0 hEq').elim
  refine ⟨⟨hFunc, fun i₁ hi₁ i₂ hi₂ x hxA' h1 h2 => ?_⟩, ⟨hFunc, fun x hxA' => ?_⟩⟩
  · obtain ⟨_, _, _, _, _, hE1, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hi₁1 : i₁ ∈ zfNat.{u} (k + 1) :=
      let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hi₁
      hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht)
    have hi₂1 : i₂ ∈ zfNat.{u} (k + 1) :=
      let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hi₂
      hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht)
    have hxA := (ZFSet.mem_sdiff.mp hxA').1
    rcases hC1 with ⟨_, hf1⟩ | ⟨rfl, hf1⟩ <;> rcases hC2 with ⟨_, hf2⟩ | ⟨rfl, hf2⟩
    · exact hf.1.2 i₁ hi₁1 i₂ hi₂1 x hxA hf1 hf2
    · have hEq := hf.1.2 i₁ hi₁1 (zfNat k) hkIn x hxA hf1 hf2
      exact (Nat.lt_irrefl k (zfNat_mem_iff.mp (hEq ▸ hi₁))).elim
    · have hEq := hf.1.2 (zfNat k) hkIn i₂ hi₂1 x hxA hf1 hf2
      exact (Nat.lt_irrefl k (zfNat_mem_iff.mp (hEq.symm ▸ hi₂))).elim
    · rfl
  · obtain ⟨hxA, hxNe⟩ := ZFSet.mem_sdiff.mp hxA'
    obtain ⟨i, hi1, hix⟩ := hf.2.2 x hxA
    have hiNe0 : i ≠ i₀ := fun h => hxNe (ZFSet.mem_singleton.mpr
      ((isFunction_of_isFunc hf.1.1).2 i₀ x m (h ▸ hix) hi₀m))
    obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi1
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp ht) with htEq | htk
    · rw [htEq] at hix hiNe0
      have hi₀k : i₀ ∈ zfNat.{u} k := by
        obtain ⟨t0, ht0, hE0⟩ := oca_mem_zfNat_iff.mp hi₀
        rw [hE0] at hiNe0 ⊢
        exact zfNat_mem_iff.mpr (Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp ht0)
          fun h => hiNe0 (congrArg zfNat h.symm))
      exact ⟨i₀, hi₀k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi₀k, hxA'⟩,
        i₀, hi₀k, x, hxA', rfl, Or.inr ⟨rfl, hix⟩⟩⟩
    · have htk' : zfNat.{u} t ∈ zfNat.{u} k := zfNat_mem_iff.mpr htk
      exact ⟨zfNat t, htk', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htk', hxA'⟩,
        zfNat t, htk', x, hxA', rfl, Or.inl ⟨hiNe0, hix⟩⟩⟩

private theorem oca_fin_ord_enum_exists : ∀ (k : ℕ) (A : ZFSet.{u}), A ⊆ aleph1In M →
    (∃ f, IsBijection (zfNat k) A f) →
    ∃ e, ZFSet.IsFunc (zfNat k) A e ∧ ran e = A ∧
      ∀ i ∈ zfNat k, ∀ j ∈ zfNat k, i ∈ j → apply e i ∈ apply e j := by
  intro k
  induction k with
  | zero =>
    intro A _ ⟨f, hf⟩
    have hAE : A = ∅ := by
      ext x; simp only [ZFSet.notMem_empty, iff_false]
      intro hx; obtain ⟨i, hi, _⟩ := hf.2.2 x hx
      exact ZFSet.notMem_empty i hi
    subst hAE
    exact ⟨∅, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      by ext x; simp [mem_ran], fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | succ k ih =>
    intro A hASub ⟨f, hf⟩
    obtain ⟨m, hmA, hmMax, f', hf'Bij⟩ := oca_fin_ord_remove_max hASub hf
    have hkIn : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
    let A' := A \ ({m} : ZFSet.{u})
    obtain ⟨e', he'F, he'Ran, he'Mono⟩ := ih A' (fun _ hx => hASub (ZFSet.mem_sdiff.mp hx).1)
      ⟨f', hf'Bij⟩
    let e := e' ∪ ({ZFSet.pair (zfNat k) m} : ZFSet.{u})
    have heF : ZFSet.IsFunc (zfNat.{u} (k + 1)) A e := by
      refine ⟨fun p hp => ?_, fun i hi => ?_⟩
      · rcases ZFSet.mem_union.mp hp with hp' | hp'
        · obtain ⟨i, hi, x, hxA', rfl⟩ := ZFSet.mem_prod.mp (he'F.1 hp')
          obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi
          exact ZFSet.pair_mem_prod.mpr
            ⟨zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht), (ZFSet.mem_sdiff.mp hxA').1⟩
        · rw [ZFSet.mem_singleton] at hp'; subst hp'
          exact ZFSet.pair_mem_prod.mpr ⟨hkIn, hmA⟩
      · obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi
        rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp ht) with htEq | htk
        · rw [htEq]
          refine ⟨m, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)), fun y hy => ?_⟩
          rcases ZFSet.mem_union.mp hy with hy' | hy'
          · exact (Nat.lt_irrefl k (zfNat_mem_iff.mp
              (ZFSet.pair_mem_prod.mp (he'F.1 hy')).1)).elim
          · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy')).2
        · have htk' : zfNat.{u} t ∈ zfNat.{u} k := zfNat_mem_iff.mpr htk
          obtain ⟨y, hty, hu⟩ := he'F.2 (zfNat t) htk'
          refine ⟨y, ZFSet.mem_union.mpr (Or.inl hty), fun y' hy' => ?_⟩
          rcases ZFSet.mem_union.mp hy' with h1 | h1
          · exact hu y' h1
          · exact (Nat.ne_of_lt htk (zfNat_injective (ZFSet.pair_inj.mp
              (ZFSet.mem_singleton.mp h1)).1)).elim
    refine ⟨e, heF, ?_, fun i hi j hj hij => ?_⟩
    · ext x; rw [mem_ran]; constructor
      · rintro ⟨i, hix⟩; exact (ZFSet.pair_mem_prod.mp (heF.1 hix)).2
      · intro hxA
        by_cases hxm : x = m
        · subst hxm; exact ⟨zfNat k, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl))⟩
        · have hxA' : x ∈ A' := ZFSet.mem_sdiff.mpr ⟨hxA, fun h => hxm (ZFSet.mem_singleton.mp h)⟩
          obtain ⟨i, hix⟩ := mem_ran.mp (he'Ran.symm ▸ hxA')
          exact ⟨i, ZFSet.mem_union.mpr (Or.inl hix)⟩
    · obtain ⟨ti, hti, rfl⟩ := oca_mem_zfNat_iff.mp hi
      obtain ⟨tj, htj, rfl⟩ := oca_mem_zfNat_iff.mp hj
      have hlt : ti < tj := zfNat_mem_iff.mp hij
      have htik : zfNat.{u} ti ∈ zfNat.{u} k := zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hlt
        (Nat.lt_succ_iff.mp htj))
      have hAppI : apply e (zfNat ti) = apply e' (zfNat ti) := apply_eq_of_mem
        (isFunction_of_isFunc heF) (ZFSet.mem_union.mpr (Or.inl
          (pair_apply_mem (isFunction_of_isFunc he'F) ((dom_eq_of_isFunc he'F).symm ▸ htik))))
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp htj) with htjEq | htjk
      · rw [htjEq]
        have hAppK : apply e (zfNat k) = m := apply_eq_of_mem (isFunction_of_isFunc heF)
          (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)))
        rw [hAppI, hAppK]
        have hInA' : apply e' (zfNat ti) ∈ A' := (ZFSet.pair_mem_prod.mp (he'F.1
          (pair_apply_mem (isFunction_of_isFunc he'F) ((dom_eq_of_isFunc he'F).symm ▸ htik)))).2
        rcases hmMax _ (ZFSet.mem_sdiff.mp hInA').1 with hEq | hMem
        · exact ((ZFSet.mem_sdiff.mp hInA').2 (ZFSet.mem_singleton.mpr hEq)).elim
        · exact hMem
      · have htjk' : zfNat.{u} tj ∈ zfNat.{u} k := zfNat_mem_iff.mpr htjk
        have hAppJ : apply e (zfNat tj) = apply e' (zfNat tj) := apply_eq_of_mem
          (isFunction_of_isFunc heF) (ZFSet.mem_union.mpr (Or.inl
            (pair_apply_mem (isFunction_of_isFunc he'F) ((dom_eq_of_isFunc he'F).symm ▸ htjk'))))
        rw [hAppI, hAppJ]
        exact he'Mono _ htik _ htjk' hij

/-- Every finite subset `S ⊆ ω₁^M` in `M` has a unique strictly increasing enumeration
`e : n → S` with `n ∈ ω` and `ran e = S`. -/
private theorem oca_fin_ord_enum {S : ZFSet.{u}} (_hSM : S ∈ M)
    (hSFin : IsFiniteIn M S) (hSSub : S ⊆ aleph1In M) :
    ∃! p : ZFSet.{u} × ZFSet.{u}, p.1 ∈ ZFSet.omega.{u} ∧ ZFSet.IsFunc p.1 S p.2 ∧
      ran p.2 = S ∧ ∀ i ∈ p.1, ∀ j ∈ p.1, i ∈ j → apply p.2 i ∈ apply p.2 j := by
  obtain ⟨k, f₀, _, hf₀Bij⟩ := hSFin
  obtain ⟨e₀, he₀F, he₀Ran, he₀Mono⟩ := oca_fin_ord_enum_exists (M := M) k S hSSub ⟨f₀, hf₀Bij⟩
  refine ⟨(zfNat k, e₀), ⟨zfNat_mem_omega k, he₀F, he₀Ran, he₀Mono⟩, ?_⟩
  rintro ⟨n₁, e₁⟩ ⟨hn₁, he₁F, he₁Ran, he₁Mono⟩
  have hAgree : ∀ t, zfNat.{u} t ∈ zfNat.{u} k → zfNat.{u} t ∈ n₁ →
      apply e₁ (zfNat t) = apply e₀ (zfNat t) := by
    intro t
    induction t using Nat.strong_induction_on with
    | ind t ih =>
      intro htk htn₁
      have h0InS : apply e₀ (zfNat t) ∈ S := (ZFSet.pair_mem_prod.mp (he₀F.1
        (pair_apply_mem (isFunction_of_isFunc he₀F) ((dom_eq_of_isFunc he₀F).symm ▸ htk)))).2
      have h1InS : apply e₁ (zfNat t) ∈ S := (ZFSet.pair_mem_prod.mp (he₁F.1
        (pair_apply_mem (isFunction_of_isFunc he₁F) ((dom_eq_of_isFunc he₁F).symm ▸ htn₁)))).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hSSub h1InS))
          (isOrdinal_aleph1In.mem (hSSub h0InS)) with hlt | hEq | hgt
      · obtain ⟨j, hj⟩ := mem_ran.mp (he₀Ran.symm ▸ h1InS)
        have hjk := (ZFSet.pair_mem_prod.mp (he₀F.1 hj)).1
        have hAppJ : apply e₀ j = apply e₁ (zfNat t) :=
          apply_eq_of_mem (isFunction_of_isFunc he₀F) hj
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
            (zfNat_mem_omega k) hjk)) (isOrdinal_omega.mem
              (zfNat_mem_omega t)) with hlt' | rfl | hgt'
        · obtain ⟨s, hst, rfl⟩ := oca_mem_zfNat_iff.mp hlt'
          have hsn₁ : zfNat.{u} s ∈ n₁ := (isOrdinal_omega.mem hn₁).isTransitive _ htn₁ hlt'
          have hEqS := ih s hst hjk hsn₁
          have hlt1 := he₁Mono _ hsn₁ _ htn₁ hlt'
          rw [hEqS, hAppJ] at hlt1
          exact (ZFSet.mem_irrefl _ hlt1).elim
        · exact (ZFSet.mem_irrefl _ (hAppJ ▸ hlt)).elim
        · exact (ZFSet.mem_irrefl _ ((isOrdinal_aleph1In.mem (hSSub h0InS)).isTransitive _ hlt
            (hAppJ ▸ he₀Mono _ htk _ hjk hgt'))).elim
      · exact hEq
      · obtain ⟨j, hj⟩ := mem_ran.mp (he₁Ran.symm ▸ h0InS)
        have hjn₁ := (ZFSet.pair_mem_prod.mp (he₁F.1 hj)).1
        have hAppJ : apply e₁ j = apply e₀ (zfNat t) :=
          apply_eq_of_mem (isFunction_of_isFunc he₁F) hj
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
            hn₁ hjn₁)) (isOrdinal_omega.mem (zfNat_mem_omega t)) with hlt' | rfl | hgt'
        · obtain ⟨s, hst, rfl⟩ := oca_mem_zfNat_iff.mp hlt'
          have hsk : zfNat.{u} s ∈ zfNat.{u} k :=
            (isOrdinal_omega.mem (zfNat_mem_omega k)).isTransitive _ htk hlt'
          have hEqS := ih s hst hsk hjn₁
          have hlt0 := he₀Mono _ hsk _ htk hlt'
          rw [← hEqS, hAppJ] at hlt0
          exact (ZFSet.mem_irrefl _ hlt0).elim
        · exact (ZFSet.mem_irrefl _ (hAppJ ▸ hgt)).elim
        · exact (ZFSet.mem_irrefl _ ((isOrdinal_aleph1In.mem (hSSub h1InS)).isTransitive _ hgt
            (hAppJ ▸ he₁Mono _ htn₁ _ hjn₁ hgt'))).elim
  have hnEq : n₁ = zfNat.{u} k := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁)
        (isOrdinal_omega.mem (zfNat_mem_omega k)) with hlt | hEq | hgt
    · have hInS : apply e₀ n₁ ∈ S := (ZFSet.pair_mem_prod.mp (he₀F.1
        (pair_apply_mem (isFunction_of_isFunc he₀F) ((dom_eq_of_isFunc he₀F).symm ▸ hlt)))).2
      obtain ⟨j, hj⟩ := mem_ran.mp (he₁Ran.symm ▸ hInS)
      have hjn₁ := (ZFSet.pair_mem_prod.mp (he₁F.1 hj)).1
      obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn₁ hjn₁)
      have htk : zfNat.{u} t ∈ zfNat.{u} k :=
        (isOrdinal_omega.mem (zfNat_mem_omega k)).isTransitive _ hlt hjn₁
      have hEqT := hAgree t htk hjn₁
      rw [apply_eq_of_mem (isFunction_of_isFunc he₁F) hj] at hEqT
      exact (ZFSet.mem_irrefl _ (hEqT ▸ he₀Mono _ htk _ hlt hjn₁)).elim
    · exact hEq
    · have hInS : apply e₁ (zfNat k) ∈ S := (ZFSet.pair_mem_prod.mp (he₁F.1
        (pair_apply_mem (isFunction_of_isFunc he₁F) ((dom_eq_of_isFunc he₁F).symm ▸ hgt)))).2
      obtain ⟨j, hj⟩ := mem_ran.mp (he₀Ran.symm ▸ hInS)
      have hjk := (ZFSet.pair_mem_prod.mp (he₀F.1 hj)).1
      obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjk)
      have htn₁ : zfNat.{u} t ∈ n₁ := (isOrdinal_omega.mem hn₁).isTransitive _ hgt hjk
      have hEqT := hAgree t hjk htn₁
      rw [apply_eq_of_mem (isFunction_of_isFunc he₀F) hj] at hEqT
      exact (ZFSet.mem_irrefl _ (hEqT.symm ▸ he₁Mono _ htn₁ _ hgt hjk)).elim
  subst hnEq
  have heEq : e₁ = e₀ := by
    ext p; constructor <;> intro hp
    · obtain ⟨i, hi, x, _, rfl⟩ := ZFSet.mem_prod.mp (he₁F.1 hp)
      obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
      have hEq := (apply_eq_of_mem (isFunction_of_isFunc he₁F) hp).symm.trans (hAgree t hi hi)
      rw [hEq]; exact pair_apply_mem (isFunction_of_isFunc he₀F) ((dom_eq_of_isFunc he₀F).symm ▸ hi)
    · obtain ⟨i, hi, x, _, rfl⟩ := ZFSet.mem_prod.mp (he₀F.1 hp)
      obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
      have hEq := (apply_eq_of_mem (isFunction_of_isFunc he₀F) hp).symm.trans (hAgree t hi hi).symm
      rw [hEq]; exact pair_apply_mem (isFunction_of_isFunc he₁F) ((dom_eq_of_isFunc he₁F).symm ▸ hi)
  exact Prod.ext rfl heEq

private theorem oca_sdiff_singleton_uncountable {A R : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hAUnc : ¬ IsCountableIn M A) :
    ¬ IsCountableIn M (A \ ({R} : ZFSet.{u})) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let A' := A \ ({R} : ZFSet.{u})
  have hA'M : A' ∈ M := TransitiveModel.sdiff_mem hAM (TransitiveModel.singleton_mem hRM)
  intro ⟨f, hfM, hfInj⟩
  let g := ZFSet.sep (fun p => (p = ZFSet.pair R (zfNat 0) ∧ R ∈ A) ∨
      ∃ F ∈ A', ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair F k ∈ f ∧ p = ZFSet.pair F (insert k k))
    (ZFSet.prod A ZFSet.omega.{u})
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 _ :=
      ((PureDelta0.isPair 1 2 0).and (PureDelta0.mem 1 3)).or
      (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 7 ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).and
          ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and ((PureDelta0.mem 1 0).and
            (PureDelta0.isPair 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [R, zfNat.{u} 0, A, A', ZFSet.omega.{u}, f]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hRM
        · exact hT hW (zfNat_mem_omega 0)
        all_goals assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hAM hW)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine or_congr Iff.rfl (exists_congr fun F => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun hk => and_congr_right fun _ => ⟨?_, ?_⟩)
    · rintro ⟨k', _, h1, h2, h3, hEq⟩
      have hk'Eq : k' = insert k k := by
        ext z; rw [ZFSet.mem_insert_iff]
        exact ⟨fun hz => (h1 z hz).symm, fun h => h.elim (fun he => he ▸ h3) (h2 z)⟩
      exact hk'Eq ▸ hEq
    · intro hEq; obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨insert (zfNat m) (zfNat m), zfNat_mem_omega (m + 1),
        fun z hz => (ZFSet.mem_insert_iff.mp hz).symm,
        fun z hz =>
          ZFSet.mem_insert_iff.mpr (Or.inr hz), ZFSet.mem_insert_iff.mpr (Or.inl rfl), hEq⟩
  apply hAUnc
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun F hFA => ?_⟩, fun F₁ _ F₂ _ m _ h1 h2 => ?_⟩
  · by_cases hFR : F = R
    · subst hFR
      refine ⟨zfNat 0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFA, zfNat_mem_omega 0⟩,
        Or.inl ⟨rfl, hFA⟩⟩, fun m hm => ?_⟩
      rcases (ZFSet.mem_sep.mp hm).2 with ⟨hEq, _⟩ | ⟨F', hF'A', _, _, _, hEq⟩
      · exact (ZFSet.pair_inj.mp hEq).2
      · exact ((ZFSet.mem_sdiff.mp hF'A').2
          (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hEq).1.symm)).elim
    · have hFA' : F ∈ A' := ZFSet.mem_sdiff.mpr ⟨hFA, fun h => hFR (ZFSet.mem_singleton.mp h)⟩
      obtain ⟨k, hFk, _⟩ := hfInj.1.2 F hFA'
      have hkW := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hFk)).2
      obtain ⟨t, rfl⟩ := mem_omega_iff.mp hkW
      refine ⟨insert (zfNat t) (zfNat t), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hFA, zfNat_mem_omega (t + 1)⟩,
         Or.inr ⟨F, hFA', zfNat t, hkW, hFk, rfl⟩⟩, fun m hm => ?_⟩
      rcases (ZFSet.mem_sep.mp hm).2 with ⟨hEq, _⟩ | ⟨_, _, k', _, hF'k', hEq⟩
      · exact (hFR (ZFSet.pair_inj.mp hEq).1).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [(isFunction_of_isFunc hfInj.1).2 F k' (zfNat t) hF'k' hFk]
  · rcases (ZFSet.mem_sep.mp h1).2 with ⟨hE1, _⟩ | ⟨_, hF₁', k₁, hk₁, hf1, hE1⟩ <;>
    rcases (ZFSet.mem_sep.mp h2).2 with ⟨hE2, _⟩ | ⟨_, hF₂', k₂, hk₂, hf2, hE2⟩
    · exact (ZFSet.pair_inj.mp hE1).1.trans (ZFSet.pair_inj.mp hE2).1.symm
    · obtain ⟨rfl, hm0⟩ := ZFSet.pair_inj.mp hE1; obtain ⟨rfl, hms⟩ := ZFSet.pair_inj.mp hE2
      exact (ZFSet.notMem_empty k₂ (show k₂ ∈ zfNat 0 by
        rw [hm0.symm.trans hms]; exact ZFSet.mem_insert _ _)).elim
    · obtain ⟨rfl, hms⟩ := ZFSet.pair_inj.mp hE1; obtain ⟨rfl, hm0⟩ := ZFSet.pair_inj.mp hE2
      exact (ZFSet.notMem_empty k₁ (show k₁ ∈ zfNat 0 by
        rw [hm0.symm.trans hms]; exact ZFSet.mem_insert _ _)).elim
    · obtain ⟨rfl, hms1⟩ := ZFSet.pair_inj.mp hE1; obtain ⟨rfl, hms2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨t₁, rfl⟩ := mem_omega_iff.mp hk₁; obtain ⟨t₂, rfl⟩ := mem_omega_iff.mp hk₂
      have htEq : t₁ = t₂ := Nat.succ.inj (zfNat_injective (hms1.symm.trans hms2))
      subst htEq; exact hfInj.2 F₁ hF₁' F₂ hF₂' (zfNat t₁) hk₁ hf1 hf2

/-- Auxiliary predicate for `oca_finPoset_pigeonhole_box`. -/
private def oca_goodBox (M : Set ZFSet.{u}) [TransitiveModel M] (B y R F U : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, n ≠ ∅ ∧ ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) U ∧
  (∀ i ∈ n, ∀ j ∈ n, i ≠ j → ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
    ZFSet.pair s t ∈ B ∧ s ⊆ apply U i ∧ t ⊆ apply U j) ∧
  ∃ e ∈ finSeqs (aleph1In M), ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
    (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j) ∧
    ∀ i ∈ n, apply U i ⊆ apply y (apply e i)

private theorem oca_finPoset_exists_goodBox {X B y R F : ZFSet.{u}}
    (hRM : R ∈ M) (hXSub : X ⊆ omegaFunsIn M) (hyInj : IsInjection (aleph1In M) X y)
    (hFFin : F ∈ nsvFinSubsetsIn M (aleph1In M)) (hRF : R ⊆ F) (hFRNe : F ≠ R)
    (hClique : ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b)) :
    ∃ U ∈ finSeqs (finSeqs ZFSet.omega.{u}), oca_goodBox M B y R F U := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFF := (mem_nsvFinSubsetsIn h1M).mp hFFin
  have hFRSub : F \ R ⊆ aleph1In M := fun _ h => hFF.2.1 (ZFSet.mem_sdiff.mp h).1
  have hFRM : F \ R ∈ M := TransitiveModel.sdiff_mem hFF.1 hRM
  have hFRFin : IsFiniteIn M (F \ R) :=
    isFiniteIn_of_subset hFRM hFF.1 (fun _ h => (ZFSet.mem_sdiff.mp h).1) hFF.2.2
  obtain ⟨⟨n, e⟩, ⟨hnW, heF, heRan, heMono⟩, _⟩ := oca_fin_ord_enum hFRM hFRFin hFRSub
  have hnNe : n ≠ ∅ := by
    intro hE; subst hE
    have hFRE : F \ R = ∅ := by
      rw [← heRan]; ext x; simp only [mem_ran, ZFSet.notMem_empty, iff_false, not_exists]
      intro i hi; exact ZFSet.notMem_empty i (ZFSet.pair_mem_prod.mp (heF.1 hi)).1
    exact hFRNe (ZFSet.ext fun z => ⟨fun hzF => by
      by_contra hzR; exact ZFSet.notMem_empty z (hFRE ▸ ZFSet.mem_sdiff.mpr ⟨hzF, hzR⟩),
      fun hzR => hRF hzR⟩)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
  have hPair : ∀ (p : Fin m × Fin m), ∃ L : ℕ, p.1 ≠ p.2 →
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ZFSet.pair s t ∈ B ∧ s ⊆ apply y (apply e (zfNat p.1.val)) ∧
        t ⊆ apply y (apply e (zfNat p.2.val)) ∧ dom s ⊆ zfNat L ∧ dom t ⊆ zfNat L := by
    intro ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
    by_cases hij : i = j
    · exact ⟨0, fun h => (h (Fin.ext hij)).elim⟩
    · have hi' : zfNat.{u} i ∈ zfNat.{u} m := zfNat_mem_iff.mpr hi
      have hj' : zfNat.{u} j ∈ zfNat.{u} m := zfNat_mem_iff.mpr hj
      have haIn : apply e (zfNat i) ∈ F \ R := (ZFSet.pair_mem_prod.mp (heF.1
        (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi')))).2
      have hbIn : apply e (zfNat j) ∈ F \ R := (ZFSet.pair_mem_prod.mp (heF.1
        (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hj')))).2
      have habNe : apply e (zfNat i) ≠ apply e (zfNat j) := fun hEq => by
        rcases Nat.lt_or_gt_of_ne hij with hlt | hgt
        · exact ZFSet.mem_irrefl _ (hEq ▸ heMono _ hi' _ hj' (zfNat_mem_iff.mpr hlt))
        · exact ZFSet.mem_irrefl _ (hEq ▸ heMono _ hj' _ hi' (zfNat_mem_iff.mpr hgt))
      obtain ⟨s, hs, t, ht, hst, hsx, hty⟩ :=
        hClique _ (ZFSet.mem_sdiff.mp haIn).1 _ (ZFSet.mem_sdiff.mp hbIn).1 habNe
      obtain ⟨ns, hns, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨nt, hnt, htF⟩ := mem_finSeqs.mp ht
      obtain ⟨ks, rfl⟩ := mem_omega_iff.mp hns
      obtain ⟨kt, rfl⟩ := mem_omega_iff.mp hnt
      refine ⟨max ks kt, fun _ => ⟨s, hs, t, ht, hst, hsx, hty, ?_, ?_⟩⟩
      · rw [dom_eq_of_isFunc hsF]; intro z hz
        obtain ⟨r, hr, rfl⟩ := oca_mem_zfNat_iff.mp hz
        exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hr (Nat.le_max_left ks kt))
      · rw [dom_eq_of_isFunc htF]; intro z hz
        obtain ⟨r, hr, rfl⟩ := oca_mem_zfNat_iff.mp hz
        exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hr (Nat.le_max_right ks kt))
  classical
  let L : ℕ := Finset.univ.sup (fun p : Fin m × Fin m => Classical.choose (hPair p))
  have hL : ∀ i < m, ∀ j < m, i ≠ j →
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ZFSet.pair s t ∈ B ∧ s ⊆ apply y (apply e (zfNat i)) ∧
        t ⊆ apply y (apply e (zfNat j)) ∧ dom s ⊆ zfNat L ∧ dom t ⊆ zfNat L :=
          fun i hi j hj hij => by
    let p : Fin m × Fin m := (⟨i, hi⟩, ⟨j, hj⟩)
    have hLe : Classical.choose (hPair p) ≤ L :=
      Finset.le_sup (f := fun q : Fin m × Fin m => Classical.choose (hPair q)) (Finset.mem_univ p)
    obtain ⟨s, hs, t, ht, hst, hsx, hty, hds, hdt⟩ :=
      Classical.choose_spec (hPair p) (fun h => hij (congrArg Fin.val h))
    refine ⟨s, hs, t, ht, hst, hsx, hty, fun z hz => ?_, fun z hz => ?_⟩
    · obtain ⟨r, hr, rfl⟩ := oca_mem_zfNat_iff.mp (hds hz)
      exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hr hLe)
    · obtain ⟨r, hr, rfl⟩ := oca_mem_zfNat_iff.mp (hdt hz)
      exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le hr hLe)
  let U := ZFSet.sep (fun p => ∃ i ∈ zfNat.{u} m,
      p = ZFSet.pair i (restrict (apply y (apply e i)) (zfNat L)))
    (ZFSet.prod (zfNat.{u} m) (finSeqs ZFSet.omega.{u}))
  have hyAt : ∀ i ∈ zfNat.{u} m,
      ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (apply y (apply e i)) :=
    fun i hi =>
      let heIn := (ZFSet.pair_mem_prod.mp (heF.1
        (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi)))).2
      (mem_omegaFunsIn.mp (hXSub (ZFSet.pair_mem_prod.mp (hyInj.1.1
        (pair_apply_mem (isFunction_of_isFunc hyInj.1)
          ((dom_eq_of_isFunc hyInj.1).symm ▸ hFRSub heIn)))).2)).2
  have hUF : ZFSet.IsFunc (zfNat.{u} m) (finSeqs ZFSet.omega.{u}) U := by
    refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
    have hR := oca_restrict_omega (hyAt i hi) (zfNat_mem_omega L)
    refine ⟨restrict (apply y (apply e i)) (zfNat L),
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hR.1⟩, i, hi, rfl⟩, fun _ hw => ?_⟩
    obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hw; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hUApp : ∀ i ∈ zfNat.{u} m, apply U i = restrict (apply y (apply e i)) (zfNat L) :=
      fun i hi =>
    apply_eq_of_mem (isFunction_of_isFunc hUF) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, (oca_restrict_omega (hyAt i hi) (zfNat_mem_omega L)).1⟩, i, hi,
        rfl⟩)
  refine ⟨U, mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hUF⟩, zfNat m, zfNat_mem_omega m,
    hnNe, hUF, fun i hi j hj hij => ?_, e, mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m,
      ⟨fun p hp => let ⟨k, hk, a, ha, hE⟩ := ZFSet.mem_prod.mp (heF.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, hFRSub ha⟩, heF.2⟩⟩, heF, heRan, heMono, fun i hi => ?_⟩
  · obtain ⟨ti, hti, rfl⟩ := oca_mem_zfNat_iff.mp hi
    obtain ⟨tj, htj, rfl⟩ := oca_mem_zfNat_iff.mp hj
    obtain ⟨s, hs, t, ht, hst, hsx, hty, hds, hdt⟩ :=
      hL ti hti tj htj (fun h => hij (congrArg zfNat h))
    rw [hUApp _ hi, hUApp _ hj]
    exact ⟨s, hs, t, ht, hst,
        (oca_restrict_omega (hyAt _ hi) (zfNat_mem_omega L)).2.2.2 s hs hsx hds,
      (oca_restrict_omega (hyAt _ hj) (zfNat_mem_omega L)).2.2.2 t ht hty hdt⟩
  · rw [hUApp i hi]; exact (oca_restrict_omega (hyAt i hi) (zfNat_mem_omega L)).2.2.1

private theorem oca_finPoset_mapF_mem {X B y R A₁' eU : ZFSet.{u}}
    (hBM : B ∈ M) (hyM : y ∈ M) (hRM : R ∈ M) (hA₁'M : A₁' ∈ M) (heUM : eU ∈ M)
    (hyInj : IsInjection (aleph1In M) X y) (hA₁'Sub : ∀ F ∈ A₁', F ⊆ aleph1In M) :
    ZFSet.sep (fun p => ∃ F ∈ A₁', ∃ U ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      p = ZFSet.pair F U ∧ oca_goodBox M B y R F U ∧
      ∀ U' ∈ finSeqs (finSeqs ZFSet.omega.{u}), oca_goodBox M B y R F U' →
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair U k ∈ eU →
        ∀ k' ∈ ZFSet.omega.{u}, ZFSet.pair U' k' ∈ eU → k' ∉ k)
      (ZFSet.prod A₁' (finSeqs (finSeqs ZFSet.omega.{u}))) ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFSFS := finSeqs_mem_of_mem (M := M) hFS
  have hFS1 := finSeqs_mem_of_mem (M := M) aleph1In_mem
  have hGBPD (FI UI wI fsI BI fs1I RI yI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex wI
      ((PureDelta0.bex 0 (PureDelta0.eq 0 0)).and
      (((PureDelta0.ball (UI + 1) (PureDelta0.bex 1 (PureDelta0.bex (fsI + 3)
          (PureDelta0.isPair 1 0 2)))).and
        (PureDelta0.ball 0 (PureDelta0.bex (fsI + 2) ((PureDelta0.pair_mem 1 0 (UI + 3)).and
          (PureDelta0.ball (fsI + 3) ((PureDelta0.pair_mem 2 0 (UI + 4)).imp
            (PureDelta0.eq 0 1))))))).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.ball_ran (UI + 3) ((PureDelta0.pair_mem 2 0 (UI + 4)).imp
          (PureDelta0.ball_ran (UI + 4) ((PureDelta0.pair_mem 2 0 (UI + 5)).imp
            (PureDelta0.bex (fsI + 5) (PureDelta0.bex (fsI + 6)
              ((PureDelta0.pair_mem 1 0 (BI + 7)).and
                ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))))))))).and
       (PureDelta0.bex (fs1I + 1)
         (((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex (FI + 4)
             ((PureDelta0.mem 0 (RI + 5)).not.and (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 1 (PureDelta0.bex (FI + 3) ((PureDelta0.mem 0 (RI + 4)).not.and
             ((PureDelta0.pair_mem 1 0 2).and
               (PureDelta0.ball (FI + 4) ((PureDelta0.mem 0 (RI + 5)).not.imp
                 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1))))))))).and
          ((PureDelta0.ball (FI + 2) ((PureDelta0.mem 0 (RI + 3)).not.imp
             (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).and
           ((PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
              (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp
                (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp
                  (PureDelta0.mem 1 0)))))))).and
            (PureDelta0.ball 1 (PureDelta0.ball_ran (UI + 3)
              ((PureDelta0.pair_mem 1 0 (UI + 4)).imp
                (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp
                  (PureDelta0.ball_ran (yI + 5) ((PureDelta0.pair_mem 1 0 (yI + 6)).imp
                    (PureDelta0.subset 2 0)))))))))))))))
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((hGBPD 1 0 5 6 7 8 9 10).and
       (PureDelta0.ball 4 ((hGBPD 2 0 6 7 8 9 10 11).imp
         (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 13).imp
           (PureDelta0.ball 7 ((PureDelta0.pair_mem 2 0 14).imp (PureDelta0.mem 0 1).not)))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [A₁', finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, B,
     finSeqs (aleph1In M), R, y, eU] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem hA₁'M hFSFS)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hGBIff : ∀ F ∈ A₁', ∀ U,
      (∃ n ∈ ZFSet.omega.{u}, (∃ z ∈ n, True) ∧
        ((∀ p ∈ U, ∃ i ∈ n, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair i s) ∧
         ∀ i ∈ n, ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair i s ∈ U ∧
           ∀ s' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair i s' ∈ U → s' = s) ∧
        (∀ i ∈ n, ∀ j ∈ n, i ≠ j →
          ∀ s₁ ∈ ran U, ZFSet.pair i s₁ ∈ U → ∀ s₂ ∈ ran U, ZFSet.pair j s₂ ∈ U →
            ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
              ZFSet.pair s t ∈ B ∧ s ⊆ s₁ ∧ t ⊆ s₂) ∧
        ∃ e ∈ finSeqs (aleph1In M),
          ((∀ p ∈ e, ∃ i ∈ n, ∃ a ∈ F, a ∉ R ∧ p = ZFSet.pair i a) ∧
           ∀ i ∈ n, ∃ a ∈ F, a ∉ R ∧ ZFSet.pair i a ∈ e ∧
             ∀ a' ∈ F, a' ∉ R → ZFSet.pair i a' ∈ e → a' = a) ∧
          (∀ a ∈ F, a ∉ R → ∃ i ∈ n, ZFSet.pair i a ∈ e) ∧
          (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ a ∈ ran e, ZFSet.pair i a ∈ e →
            ∀ b ∈ ran e, ZFSet.pair j b ∈ e → a ∈ b) ∧
          ∀ i ∈ n, ∀ s ∈ ran U, ZFSet.pair i s ∈ U → ∀ a ∈ ran e, ZFSet.pair i a ∈ e →
            ∀ x ∈ ran y, ZFSet.pair a x ∈ y → s ⊆ x) ↔ oca_goodBox M B y R F U := by
    intro F hFA₁' U
    have hFSub := hA₁'Sub F hFA₁'
    refine exists_congr fun n => and_congr_right fun _ => and_congr
      ⟨fun ⟨z, hz, _⟩ hE => ZFSet.notMem_empty z (hE ▸ hz), fun hNe => by
        by_contra hAll; push Not at hAll
        exact hNe (ZFSet.ext fun z =>
          ⟨fun hz => (hAll z hz).elim, fun hz => (ZFSet.notMem_empty z hz).elim⟩)⟩ ?_
    have hUFIff : ((∀ p ∈ U, ∃ i ∈ n, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair i s) ∧
        ∀ i ∈ n, ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair i s ∈ U ∧
          ∀ s' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair i s' ∈ U → s' = s) ↔
        ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) U :=
      ⟨fun ⟨h1, h2⟩ => ⟨fun p hp => let ⟨i, hi, s, hs, hE⟩ := h1 p hp
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hs⟩, fun i hi => let ⟨s, _, his, hu⟩ := h2 i hi
          ⟨s, his, fun s' his' => hu s' (let ⟨_, _, _, hs'', hE⟩ := h1 _ his'
            (ZFSet.pair_inj.mp hE).2 ▸ hs'') his'⟩⟩,
       fun hF => ⟨fun p hp => ZFSet.mem_prod.mp (hF.1 hp), fun i hi =>
         let ⟨s, his, hu⟩ := hF.2 i hi
         ⟨s, (ZFSet.pair_mem_prod.mp (hF.1 his)).2, his, fun s' _ his' => hu s' his'⟩⟩⟩
    rw [hUFIff]; refine and_congr_right fun hUF => and_congr
      ⟨fun h i hi j hj hij => by
        have hp1 := pair_apply_mem (isFunction_of_isFunc hUF) ((dom_eq_of_isFunc hUF).symm ▸ hi)
        have hp2 := pair_apply_mem (isFunction_of_isFunc hUF) ((dom_eq_of_isFunc hUF).symm ▸ hj)
        exact h i hi j hj hij _ (mem_ran.mpr ⟨i, hp1⟩) hp1 _ (mem_ran.mpr ⟨j, hp2⟩) hp2,
       fun h i hi j hj hij s₁ _ h1 s₂ _ h2 => by
        rw [← apply_eq_of_mem (isFunction_of_isFunc hUF) h1,
          ← apply_eq_of_mem (isFunction_of_isFunc hUF) h2]; exact h i hi j hj hij⟩
      (exists_congr fun e => and_congr_right fun _ => ?_)
    have heFIff : ((∀ p ∈ e, ∃ i ∈ n, ∃ a ∈ F, a ∉ R ∧ p = ZFSet.pair i a) ∧
        ∀ i ∈ n, ∃ a ∈ F, a ∉ R ∧ ZFSet.pair i a ∈ e ∧
          ∀ a' ∈ F, a' ∉ R → ZFSet.pair i a' ∈ e → a' = a) ↔ ZFSet.IsFunc n (F \ R) e :=
      ⟨fun ⟨h1, h2⟩ => ⟨fun p hp => let ⟨i, hi, a, haF, haR, hE⟩ := h1 p hp
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨haF, haR⟩⟩,
         fun i hi => let ⟨a, _, _, hia, hu⟩ := h2 i hi
          ⟨a, hia, fun a' hia' =>
            let ⟨_, _, a'', haF'', haR'', hE⟩ := h1 _ hia'
            hu a' ((ZFSet.pair_inj.mp hE).2 ▸ haF'') ((ZFSet.pair_inj.mp hE).2 ▸ haR'') hia'⟩⟩,
       fun heF => ⟨fun p hp => let ⟨i, hi, a, ha, hE⟩ := ZFSet.mem_prod.mp (heF.1 hp)
          ⟨i, hi, a, (ZFSet.mem_sdiff.mp ha).1, (ZFSet.mem_sdiff.mp ha).2, hE⟩,
         fun i hi => let ⟨a, hia, hu⟩ := heF.2 i hi
          let ha := (ZFSet.pair_mem_prod.mp (heF.1 hia)).2
          ⟨a, (ZFSet.mem_sdiff.mp ha).1, (ZFSet.mem_sdiff.mp ha).2, hia, fun a' _ _ hia' =>
            hu a' hia'⟩⟩⟩
    rw [heFIff]; refine and_congr_right fun heF => and_congr
      ⟨fun h => ZFSet.ext fun a => by
        rw [mem_ran, ZFSet.mem_sdiff]
        exact ⟨fun ⟨i, hia⟩ => ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1 hia)).2,
          fun ⟨haF, haR⟩ => let ⟨i, _, hia⟩ := h a haF haR; ⟨i, hia⟩⟩,
       fun hRan a haF haR =>
        let ⟨i, hia⟩ := mem_ran.mp (hRan.symm ▸ ZFSet.mem_sdiff.mpr ⟨haF, haR⟩)
        ⟨i, (ZFSet.pair_mem_prod.mp (heF.1 hia)).1, hia⟩⟩
      (and_congr
        ⟨fun h i hi j hj hij => by
          have hp1 := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi)
          have hp2 := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hj)
          exact h i hi j hj hij _ (mem_ran.mpr ⟨i, hp1⟩) hp1 _ (mem_ran.mpr ⟨j, hp2⟩) hp2,
         fun h i hi j hj hij a _ hia b _ hjb => by
          rw [← apply_eq_of_mem (isFunction_of_isFunc heF) hia,
            ← apply_eq_of_mem (isFunction_of_isFunc heF) hjb]; exact h i hi j hj hij⟩
        ⟨fun h i hi => by
          have hUp := pair_apply_mem (isFunction_of_isFunc hUF) ((dom_eq_of_isFunc hUF).symm ▸ hi)
          have hep := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi)
          have ha1 := hFSub (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1 hep)).2).1
          have hyp :=
              pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ ha1)
          exact h i hi _ (mem_ran.mpr ⟨i, hUp⟩) hUp _ (mem_ran.mpr ⟨i, hep⟩) hep _ (mem_ran.mpr ⟨_,
              hyp⟩) hyp,
         fun h i hi s _ his a _ hia x _ hax => by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hUF) his,
            ← apply_eq_of_mem (isFunction_of_isFunc hyInj.1) hax,
            ← apply_eq_of_mem (isFunction_of_isFunc heF) hia]; exact h i hi⟩)
  refine exists_congr fun F => and_congr_right fun hFA₁' =>
    exists_congr fun U => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr (hGBIff F hFA₁' U) (forall_congr' fun U' => imp_congr_right fun _ =>
      imp_congr (hGBIff F hFA₁' U') Iff.rfl)

/-- Delta-system + pigeonhole step for the pure-`CH` OCA ccc proof: from an uncountable family `A`
of finite `K₀`-cliques in `ω₁^M`, extract a root `R`, a nonempty `n ∈ ω`, a fixed box
`U : n → finSeqs ω` witnessing all off-diagonal `i ≠ j` edges, and an uncountable `A₂ ⊆ A` of
cliques whose petals `F \ R` all have length `n` and lie in `[U]`. -/
private theorem oca_finPoset_pigeonhole_box {X B y A : ZFSet.{u}}
    (_hXM : X ∈ M) (hBM : B ∈ M) (hyM : y ∈ M) (hAM : A ∈ M)
    (hXSub : X ⊆ omegaFunsIn M) (hyInj : IsInjection (aleph1In M) X y)
    (hASub : A ⊆ nsvFinSubsetsIn M (aleph1In M))
    (hAClique : ∀ F ∈ A, ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
    (hAUnc : ¬ IsCountableIn M A) :
    ∃ R ∈ M, IsFiniteIn M R ∧ R ⊆ aleph1In M ∧
      ∃ n ∈ ZFSet.omega.{u}, n ≠ ∅ ∧
      ∃ U ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) U ∧
      (∀ i ∈ n, ∀ j ∈ n, i ≠ j → ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ZFSet.pair s t ∈ B ∧ s ⊆ apply U i ∧ t ⊆ apply U j) ∧
      ∃ A₂ ∈ M, A₂ ⊆ A ∧ ¬ IsCountableIn M A₂ ∧
      (∀ F₁ ∈ A₂, ∀ F₂ ∈ A₂, F₁ ≠ F₂ → F₁ ∩ F₂ = R) ∧
      ∀ F ∈ A₂, ∃ e, ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
        (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j) ∧
        ∀ i ∈ n, apply U i ⊆ apply y (apply e i) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFSFS := finSeqs_mem_of_mem (M := M) hFS
  let idA := ZFSet.sep (fun p => ∃ F ∈ A, p = ZFSet.pair F F) (ZFSet.prod A A)
  have hidAM : idA ∈ M := by
    have hD1 := (PureDelta0.bex 1 (PureDelta0.isPair 0 0 1)).toDefinable1 (M :=
        M) [A] (by simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq, hAM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hAM hAM)
  have hidAFunc : ZFSet.IsFunc A (nsvFinSubsetsIn M (aleph1In M)) idA :=
    ⟨fun p hp => let ⟨_, F, hFA, hEq⟩ := ZFSet.mem_sep.mp hp
      hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hFA, hASub hFA⟩,
     fun F hFA => ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFA, hFA⟩, F, hFA, rfl⟩,
       fun F' hF' => by
         obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hF'; obtain ⟨rfl, rfl⟩ :=
             ZFSet.pair_inj.mp hEq; rfl⟩⟩
  have hidAApp : ∀ F ∈ A, apply idA F = F := fun F hFA =>
    apply_eq_of_mem (isFunction_of_isFunc hidAFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFA, hFA⟩, F, hFA, rfl⟩)
  obtain ⟨A₁, hA₁M, hA₁Sub, hA₁Unc, R, hRM, hRFin, hRSub, hDelta⟩ :=
    exists_uncountable_delta_subset hAM h1M hidAM hAUnc hidAFunc
  let A₁' := A₁ \ ({R} : ZFSet.{u})
  have hA₁'M : A₁' ∈ M := TransitiveModel.sdiff_mem hA₁M (TransitiveModel.singleton_mem hRM)
  have hA₁'Unc : ¬ IsCountableIn M A₁' := oca_sdiff_singleton_uncountable hA₁M hRM hA₁Unc
  have hExBox : ∀ F ∈ A₁', ∃ U ∈ finSeqs (finSeqs ZFSet.omega.{u}), oca_goodBox M B y R F U := by
    intro F hFA₁'
    have hFA₁ := (ZFSet.mem_sdiff.mp hFA₁').1
    have hA₁Ne : ∃ F' ∈ A₁, F' ≠ F := by
      by_contra hAll; push Not at hAll
      exact hA₁Unc (isCountableIn_of_subset hA₁M (TransitiveModel.singleton_mem (hT hA₁M hFA₁))
        (fun z hz => ZFSet.mem_singleton.mpr (hAll z hz))
        (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hT hA₁M hFA₁))
          (isFiniteIn_insert (hT hA₁M hFA₁) (TransitiveModel.empty_mem M) isFiniteIn_empty)))
    obtain ⟨F', hF'A₁, hNe⟩ := hA₁Ne
    have hRF : R ⊆ F := fun z hz => by
      have hInt := hDelta F hFA₁ F' hF'A₁ hNe.symm
      rw [hidAApp F (hA₁Sub hFA₁), hidAApp F' (hA₁Sub hF'A₁)] at hInt
      exact (ZFSet.mem_inter.mp (hInt.symm ▸ hz)).1
    exact oca_finPoset_exists_goodBox hRM hXSub hyInj (hASub (hA₁Sub hFA₁)) hRF
      (fun h => (ZFSet.mem_sdiff.mp hFA₁').2 (ZFSet.mem_singleton.mpr h)) (hAClique F (hA₁Sub hFA₁))
  have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
  obtain ⟨eU, heUM, heUInj⟩ :=
    hasInjectionIn_trans hFSFS hFS hW (hasInjectionIn_finSeqs_map hFS hW hFSCnt) hFSCnt
  let mapF := ZFSet.sep (fun p => ∃ F ∈ A₁', ∃ U ∈ finSeqs (finSeqs ZFSet.omega.{u}),
      p = ZFSet.pair F U ∧ oca_goodBox M B y R F U ∧
      ∀ U' ∈ finSeqs (finSeqs ZFSet.omega.{u}), oca_goodBox M B y R F U' →
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair U k ∈ eU →
        ∀ k' ∈ ZFSet.omega.{u}, ZFSet.pair U' k' ∈ eU → k' ∉ k)
    (ZFSet.prod A₁' (finSeqs (finSeqs ZFSet.omega.{u})))
  have hMapFM : mapF ∈ M := oca_finPoset_mapF_mem hBM hyM hRM hA₁'M heUM hyInj
    (fun F hF => ((mem_nsvFinSubsetsIn h1M).mp (hASub (hA₁Sub (ZFSet.mem_sdiff.mp hF).1))).2.1)
  have hMapFFunc : ZFSet.IsFunc A₁' (finSeqs (finSeqs ZFSet.omega.{u})) mapF := by
    refine ⟨ZFSet.sep_subset, fun F hFA₁' => ?_⟩
    obtain ⟨U₀, hU₀In, hU₀GB⟩ := hExBox F hFA₁'
    obtain ⟨k₀, hU₀k₀, _⟩ := heUInj.1.2 U₀ hU₀In
    have hk₀W := (ZFSet.pair_mem_prod.mp (heUInj.1.1 hU₀k₀)).2
    let S : Set Ordinal.{u} :=
        { rk | ∃ U ∈ finSeqs (finSeqs ZFSet.omega.{u}), oca_goodBox M B y R F U ∧
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair U k ∈ eU ∧ rk = k.rank }
    obtain ⟨U, hUIn, hUGB, k, hkW, hUk, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨k₀.rank, U₀, hU₀In, hU₀GB, k₀, hk₀W, hU₀k₀, rfl⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFA₁', hUIn⟩, F, hFA₁', U, hUIn, rfl,
      hUGB, fun U' hU'In hU'GB k₁ _ hUk₁ k' hk'W hU'k' hlt => ?_⟩, fun U' hU' => ?_⟩
    · have hkEq : k₁ = k := (isFunction_of_isFunc heUInj.1).2 U k₁ k hUk₁ hUk
      subst hkEq
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨U', hU'In, hU'GB, k', hk'W, hU'k', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hlt)
    · obtain ⟨_, _, _, _, hU'In, hEq, hU'GB, hMin⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨k', hU'k', _⟩ := heUInj.1.2 U' hU'In
      have hk'W := (ZFSet.pair_mem_prod.mp (heUInj.1.1 hU'k')).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
          (isOrdinal_omega.mem hkW) with hlt | hEq | hgt
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨U', hU'In, hU'GB, k', hk'W, hU'k', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hlt)).elim
      · exact heUInj.2 U' hU'In U hUIn k hkW (hEq ▸ hU'k') hUk
      · exact (hMin U hUIn hUGB k' hk'W hU'k' k hkW hUk hgt).elim
  obtain ⟨U, hUIn, hA₂Unc⟩ :=
    pigeonhole_uncountable_to_countable hA₁'M hFSFS hMapFM hA₁'Unc ⟨eU, heUM, heUInj⟩ hMapFFunc
  let A₂ := ZFSet.sep (fun F => ZFSet.pair F U ∈ mapF) A₁'
  have hA₂M : A₂ ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [U, mapF] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hT hFSFS hUIn
      · exact hMapFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hA₁'M
  have hA₂Ne : ∃ F₀ ∈ A₂, True := by
    by_contra hE; push Not at hE; apply hA₂Unc
    have hAE : A₂ = ∅ := by
      ext x; simp only [ZFSet.notMem_empty, iff_false]; exact fun hx => hE x hx
    change IsCountableIn M A₂; rw [hAE]; exact isCountableIn_empty
  obtain ⟨F₀, hF₀A₂, _⟩ := hA₂Ne
  have hGB0 : oca_goodBox M B y R F₀ U := by
    obtain ⟨_, _, _, _, _, hEq, hGB, _⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hF₀A₂).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hGB
  obtain ⟨n, hnW, hnNe, hUF, hOff, _⟩ := hGB0
  refine ⟨R, hRM, hRFin, hRSub, n, hnW, hnNe, U, hUIn, hUF, hOff, A₂, hA₂M,
    fun F hF => hA₁Sub (ZFSet.mem_sdiff.mp (ZFSet.mem_sep.mp hF).1).1, hA₂Unc,
    fun F₁ hF₁ F₂ hF₂ hNe => ?_, fun F hF => ?_⟩
  · have h1 := (ZFSet.mem_sdiff.mp (ZFSet.mem_sep.mp hF₁).1).1
    have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_sep.mp hF₂).1).1
    have hInt := hDelta F₁ h1 F₂ h2 hNe
    rwa [hidAApp F₁ (hA₁Sub h1), hidAApp F₂ (hA₁Sub h2)] at hInt
  · obtain ⟨_, _, _, _, _, hEq, ⟨n', _, _, hUF', _, e, _, heF, heRan, heMono, hSubY⟩, _⟩ :=
      ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hF).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hnEq : n' = n := (dom_eq_of_isFunc hUF').symm.trans (dom_eq_of_isFunc hUF)
    subst hnEq; exact ⟨e, heF, heRan, heMono, hSubY⟩

/-- Auxiliary tuple-coding predicate for `oca_finPoset_dense_sub`. -/
private def oca_denseSub_codes (y R n F e u : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
  (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j) ∧
  ∀ i ∈ n, apply u i = apply y (apply e i)

private theorem oca_finPoset_Z_mem {X y R n A₂ : ZFSet.{u}}
    (hXM : X ∈ M) (hyM : y ∈ M) (hRM : R ∈ M) (hA₂M : A₂ ∈ M)
    (hyInj : IsInjection (aleph1In M) X y) (hnW : n ∈ ZFSet.omega.{u})
    (hA₂Sub : ∀ F ∈ A₂, F ⊆ aleph1In M) :
    ZFSet.sep (fun u => ∃ F ∈ A₂, ∃ e ∈ finSeqs (aleph1In M), oca_denseSub_codes y R n F e u)
      (TransitiveModel.funsIn M n X) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS1 := finSeqs_mem_of_mem (M := M) h1M
  have hnM : n ∈ M := hT hW hnW
  have hFnX : TransitiveModel.funsIn M n X ∈ M := TransitiveModel.funsIn_mem hnM hXM
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      (((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
          ((PureDelta0.mem 0 9).not.and (PureDelta0.isPair 1 0 2))))).and
        (PureDelta0.ball 5 (PureDelta0.bex 2 ((PureDelta0.mem 0 8).not.and
          ((PureDelta0.pair_mem 1 0 2).and
            (PureDelta0.ball 3 ((PureDelta0.mem 0 9).not.imp
              ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1))))))))).and
       ((PureDelta0.ball 1 ((PureDelta0.mem 0 7).not.imp
          (PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 2)))).and
        ((PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.mem 1 0).imp
           (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp
             (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.mem 1 0)))))))).and
         (PureDelta0.ball 5 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
           (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp
             (PureDelta0.pair_mem 0 1 10))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [A₂, finSeqs (aleph1In M), n, R, y] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hRawM := TransitiveModel.sep_mem_of_definable hD1 hFnX
  have hZEq : ZFSet.sep (fun u =>
      ∃ F ∈ A₂, ∃ e ∈ finSeqs (aleph1In M), oca_denseSub_codes y R n F e u)
      (TransitiveModel.funsIn M n X) = ZFSet.sep (fun u => (fun ρ : ℕ → ZFSet.{u} =>
      ∃ F ∈ ρ 1, ∃ e ∈ ρ 2,
        ((∀ p ∈ e, ∃ i ∈ ρ 3, ∃ a ∈ F, a ∉ ρ 4 ∧ p = ZFSet.pair i a) ∧
         ∀ i ∈ ρ 3, ∃ a ∈ F, a ∉ ρ 4 ∧ ZFSet.pair i a ∈ e ∧
           ∀ a' ∈ F, a' ∉ ρ 4 → ZFSet.pair i a' ∈ e → a' = a) ∧
        (∀ a ∈ F, a ∉ ρ 4 → ∃ i ∈ ρ 3, ZFSet.pair i a ∈ e) ∧
        (∀ i ∈ ρ 3, ∀ j ∈ ρ 3, i ∈ j → ∀ a ∈ ran e, ZFSet.pair i a ∈ e →
          ∀ b ∈ ran e, ZFSet.pair j b ∈ e → a ∈ b) ∧
        ∀ i ∈ ρ 3, ∀ x ∈ ran (ρ 0), ZFSet.pair i x ∈ ρ 0 →
          ∀ a ∈ ran e, ZFSet.pair i a ∈ e → ZFSet.pair a x ∈ ρ 5)
      (envCons u (envOfList [A₂, finSeqs (aleph1In M), n, R, y])))
      (TransitiveModel.funsIn M n X) := by
    ext u; rw [ZFSet.mem_sep, ZFSet.mem_sep]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine and_congr_right fun huIn => exists_congr fun F => and_congr_right fun hFA₂ =>
      exists_congr fun e => and_congr_right fun _ => ?_
    have huF := ((TransitiveModel.mem_funsIn hnM hXM).mp huIn).2
    have heFIff : ((∀ p ∈ e, ∃ i ∈ n, ∃ a ∈ F, a ∉ R ∧ p = ZFSet.pair i a) ∧
        ∀ i ∈ n, ∃ a ∈ F, a ∉ R ∧ ZFSet.pair i a ∈ e ∧
          ∀ a' ∈ F, a' ∉ R → ZFSet.pair i a' ∈ e → a' = a) ↔ ZFSet.IsFunc n (F \ R) e :=
      ⟨fun ⟨h1, h2⟩ => ⟨fun p hp => let ⟨i, hi, a, haF, haR, hE⟩ := h1 p hp
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨haF, haR⟩⟩,
         fun i hi => let ⟨a, _, _, hia, hu⟩ := h2 i hi
          ⟨a, hia, fun a' hia' =>
            let ⟨_, _, a'', haF'', haR'', hE⟩ := h1 _ hia'
            hu a' ((ZFSet.pair_inj.mp hE).2 ▸ haF'') ((ZFSet.pair_inj.mp hE).2 ▸ haR'') hia'⟩⟩,
       fun heF => ⟨fun p hp => let ⟨i, hi, a, ha, hE⟩ := ZFSet.mem_prod.mp (heF.1 hp)
          ⟨i, hi, a, (ZFSet.mem_sdiff.mp ha).1, (ZFSet.mem_sdiff.mp ha).2, hE⟩,
         fun i hi => let ⟨a, hia, hu⟩ := heF.2 i hi
          let ha := (ZFSet.pair_mem_prod.mp (heF.1 hia)).2
          ⟨a, (ZFSet.mem_sdiff.mp ha).1, (ZFSet.mem_sdiff.mp ha).2, hia, fun a' _ _ hia' =>
            hu a' hia'⟩⟩⟩
    rw [heFIff]; refine (and_congr_right fun heF => and_congr
      ⟨fun h => ZFSet.ext fun a => by
        rw [mem_ran, ZFSet.mem_sdiff]
        exact ⟨fun ⟨i, hia⟩ => ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1 hia)).2,
          fun ⟨haF, haR⟩ => let ⟨i, _, hia⟩ := h a haF haR; ⟨i, hia⟩⟩,
       fun hRan a haF haR =>
        let ⟨i, hia⟩ := mem_ran.mp (hRan.symm ▸ ZFSet.mem_sdiff.mpr ⟨haF, haR⟩)
        ⟨i, (ZFSet.pair_mem_prod.mp (heF.1 hia)).1, hia⟩⟩
      (and_congr
        ⟨fun h i hi j hj hij => by
          have hp1 := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi)
          have hp2 := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hj)
          exact h i hi j hj hij _ (mem_ran.mpr ⟨i, hp1⟩) hp1 _ (mem_ran.mpr ⟨j, hp2⟩) hp2,
         fun h i hi j hj hij a _ hia b _ hjb => by
          rw [← apply_eq_of_mem (isFunction_of_isFunc heF) hia,
            ← apply_eq_of_mem (isFunction_of_isFunc heF) hjb]; exact h i hi j hj hij⟩
        ⟨fun h i hi => by
          have hup := pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ hi)
          have hep := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi)
          exact (apply_eq_of_mem (isFunction_of_isFunc hyInj.1)
            (h i hi _ (mem_ran.mpr ⟨i, hup⟩) hup _ (mem_ran.mpr ⟨i, hep⟩) hep)).symm,
         fun h i hi x _ hix a _ hia => by
          have hax : x = apply y a := (apply_eq_of_mem (isFunction_of_isFunc huF) hix).symm.trans
            ((h i hi).trans (congrArg (apply y) (apply_eq_of_mem (isFunction_of_isFunc heF) hia)))
          have ha1 := hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1 hia)).2).1
          exact hax ▸ pair_apply_mem (isFunction_of_isFunc hyInj.1)
            ((dom_eq_of_isFunc hyInj.1).symm ▸ ha1)⟩)).symm
  exact hZEq.symm ▸ hRawM

private theorem oca_finPoset_Z_uncountable {X y R n A₂ Z eZ : ZFSet.{u}}
    (hXM : X ∈ M) (hyM : y ∈ M) (hRM : R ∈ M) (hA₂M : A₂ ∈ M) (hZM : Z ∈ M) (heZM : eZ ∈ M)
    (hyInj : IsInjection (aleph1In M) X y) (hnW : n ∈ ZFSet.omega.{u}) (h0n : zfNat.{u} 0 ∈ n)
    (hA₂Unc : ¬ IsCountableIn M A₂)
    (hA₂Sub : ∀ F ∈ A₂, F ⊆ aleph1In M)
    (hA₂Delta : ∀ F₁ ∈ A₂, ∀ F₂ ∈ A₂, F₁ ≠ F₂ → F₁ ∩ F₂ = R)
    (hA₂Enum : ∀ F ∈ A₂, ∃ e, ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
      (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j))
    (hZDef : Z = ZFSet.sep (fun u =>
      ∃ F ∈ A₂, ∃ e ∈ finSeqs (aleph1In M), oca_denseSub_codes y R n F e u)
      (TransitiveModel.funsIn M n X))
    (heZInj : IsInjection Z (aleph1In M) eZ)
    (heZApp : ∀ u ∈ Z, ∀ F ∈ A₂, ∀ e, oca_denseSub_codes y R n F e u →
      apply eZ u = apply e (zfNat 0)) :
    ¬ IsCountableIn M Z := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS1 := finSeqs_mem_of_mem (M := M) h1M
  have hnM : n ∈ M := hT hW hnW
  intro hZCnt
  let proj := ZFSet.sep (fun p => ∃ u ∈ Z, ∃ F ∈ A₂, p = ZFSet.pair u F ∧
      ∃ a ∈ aleph1In M, ZFSet.pair u a ∈ eZ ∧ a ∈ F ∧ a ∉ R) (ZFSet.prod Z A₂)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 _ := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and ((PureDelta0.mem 0 1).and
        (PureDelta0.mem 0 8).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [Z, A₂, aleph1In M, eZ, R] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hZM hA₂M)
  refine hA₂Unc (isCountableIn_of_hasSurjectionIn hA₂M hZM
    ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun u huZ => ?_⟩, fun F hFA₂ => ?_⟩ hZCnt)
  · obtain ⟨_, F, hFA₂, e, _, hC⟩ := ZFSet.mem_sep.mp (hZDef ▸ huZ)
    have haIn : apply e (zfNat 0) ∈ F \ R := (ZFSet.pair_mem_prod.mp (hC.1.1
      (pair_apply_mem (isFunction_of_isFunc hC.1) ((dom_eq_of_isFunc hC.1).symm ▸ h0n)))).2
    have ha1 := hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp haIn).1
    have hua : ZFSet.pair u (apply e (zfNat 0)) ∈ eZ :=
      (heZApp u huZ F hFA₂ e hC) ▸ pair_apply_mem (isFunction_of_isFunc heZInj.1)
        ((dom_eq_of_isFunc heZInj.1).symm ▸ huZ)
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huZ, hFA₂⟩, u, huZ, F, hFA₂, rfl,
      apply e (zfNat 0), ha1, hua, (ZFSet.mem_sdiff.mp haIn).1, (ZFSet.mem_sdiff.mp haIn).2⟩,
        fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, hF'A₂, hEq, a', _, hua', ha'F', ha'R⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have haEq : a' = apply e (zfNat 0) := (isFunction_of_isFunc heZInj.1).2 u a' _ hua' hua
    subst haEq; by_contra hNe
    exact ha'R ((hA₂Delta F' hF'A₂ F hFA₂ hNe) ▸ ZFSet.mem_inter.mpr ⟨ha'F',
        (ZFSet.mem_sdiff.mp haIn).1⟩)
  · obtain ⟨e, heF, heRan, heMono⟩ := hA₂Enum F hFA₂
    have heIn : e ∈ finSeqs (aleph1In M) := mem_finSeqs.mpr ⟨n, hnW,
      ⟨fun p hp => let ⟨i, hi, a, ha, hE⟩ := ZFSet.mem_prod.mp (heF.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp ha).1⟩, heF.2⟩⟩
    let u := compFunc n (aleph1In M) X e y
    have huF : ZFSet.IsFunc n X u := isFunc_compFunc
      ⟨fun p hp => let ⟨i, hi, a, ha, hE⟩ := ZFSet.mem_prod.mp (heF.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp ha).1⟩, heF.2⟩ hyInj.1
    have hC : oca_denseSub_codes y R n F e u := ⟨heF, heRan, heMono, fun i hi => by
      have hei := pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hi)
      have ha1' := hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1 hei)).2).1
      have hyi :=
          pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ ha1')
      exact apply_eq_of_mem (isFunction_of_isFunc huF)
        (pair_mem_compFunc.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hyInj.1.1 hyi)).2, apply e i, ha1',
          hei, hyi⟩)⟩
    have huZ : u ∈ Z := hZDef.symm ▸ ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_funsIn hnM hXM).mpr ⟨compFunc_mem hnM h1M hXM (hT hFS1 heIn) hyM, huF⟩,
        F, hFA₂, e, heIn, hC⟩
    have haIn : apply e (zfNat 0) ∈ F \ R := (ZFSet.pair_mem_prod.mp (heF.1
      (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ h0n)))).2
    have ha1 := hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp haIn).1
    have hua : ZFSet.pair u (apply e (zfNat 0)) ∈ eZ :=
      (heZApp u huZ F hFA₂ e hC) ▸ pair_apply_mem (isFunction_of_isFunc heZInj.1)
        ((dom_eq_of_isFunc heZInj.1).symm ▸ huZ)
    exact ⟨u, huZ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huZ, hFA₂⟩, u, huZ, F, hFA₂, rfl,
      apply e (zfNat 0), ha1, hua, (ZFSet.mem_sdiff.mp haIn).1, (ZFSet.mem_sdiff.mp haIn).2⟩⟩

private theorem oca_finPoset_Z_and_eZ {X y R n A₂ : ZFSet.{u}}
    (hXM : X ∈ M) (hyM : y ∈ M) (hRM : R ∈ M) (hA₂M : A₂ ∈ M)
    (hyInj : IsInjection (aleph1In M) X y) (hnW : n ∈ ZFSet.omega.{u}) (h0n : zfNat.{u} 0 ∈ n)
    (hA₂Unc : ¬ IsCountableIn M A₂)
    (hA₂Sub : ∀ F ∈ A₂, F ⊆ aleph1In M)
    (hA₂Delta : ∀ F₁ ∈ A₂, ∀ F₂ ∈ A₂, F₁ ≠ F₂ → F₁ ∩ F₂ = R)
    (hA₂Enum : ∀ F ∈ A₂, ∃ e, ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
      (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j)) :
    let Z := ZFSet.sep (fun u =>
        ∃ F ∈ A₂, ∃ e ∈ finSeqs (aleph1In M), oca_denseSub_codes y R n F e u)
      (TransitiveModel.funsIn M n X)
    let eZ := ZFSet.sep (fun p => ∃ u ∈ Z, ∃ a ∈ aleph1In M, p = ZFSet.pair u a ∧
      ZFSet.pair a (apply u (zfNat 0)) ∈ y) (ZFSet.prod Z (aleph1In M))
    Z ∈ M ∧ eZ ∈ M ∧ IsInjection Z (aleph1In M) eZ ∧ ¬ IsCountableIn M Z ∧
    ∀ u ∈ Z, ∀ F ∈ A₂, ∀ e, oca_denseSub_codes y R n F e u → apply eZ u = apply e (zfNat 0) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS1 := finSeqs_mem_of_mem (M := M) h1M
  have hnM : n ∈ M := hT hW hnW
  let Z := ZFSet.sep (fun u => ∃ F ∈ A₂, ∃ e ∈ finSeqs (aleph1In M), oca_denseSub_codes y R n F e u)
    (TransitiveModel.funsIn M n X)
  have hZM : Z ∈ M := oca_finPoset_Z_mem hXM hyM hRM hA₂M hyInj hnW hA₂Sub
  let eZ := ZFSet.sep (fun p => ∃ u ∈ Z, ∃ a ∈ aleph1In M, p = ZFSet.pair u a ∧
      ZFSet.pair a (apply u (zfNat 0)) ∈ y) (ZFSet.prod Z (aleph1In M))
  have heZM : eZ ∈ M := by
    have hRaw : PureDelta0 _ := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 6 0 2).and (PureDelta0.pair_mem 1 0 7)))))
    have hD1 := hRaw.toDefinable1 (M := M) [Z, aleph1In M, zfNat.{u} 0, y] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hZM
      · exact h1M
      · exact hT hW (zfNat_mem_omega 0)
      · exact hyM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ?_) (TransitiveModel.prod_mem hZM h1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun u => and_congr_right fun huZ =>
      exists_congr fun a => and_congr_right fun _ => and_congr_right fun _ => ?_
    have huF := ((TransitiveModel.mem_funsIn hnM hXM).mp (ZFSet.mem_sep.mp huZ).1).2
    have hup := pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ h0n)
    exact ⟨fun ⟨_, _, h0x, hax⟩ => (apply_eq_of_mem (isFunction_of_isFunc huF) h0x) ▸ hax,
      fun h => ⟨apply u (zfNat 0), mem_ran.mpr ⟨zfNat 0, hup⟩, hup, h⟩⟩
  have heZInj : IsInjection Z (aleph1In M) eZ := by
    have hFunc : ZFSet.IsFunc Z (aleph1In M) eZ := by
      refine ⟨ZFSet.sep_subset, fun u huZ => ?_⟩
      obtain ⟨_, F, hFA₂, e, _, heF, _, _, huEq⟩ := ZFSet.mem_sep.mp huZ
      have ha1 := hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1
        (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ h0n)))).2).1
      have hpr : ZFSet.pair (apply e (zfNat 0)) (apply u (zfNat 0)) ∈ y :=
        (huEq _ h0n) ▸
          pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ ha1)
      refine ⟨apply e (zfNat 0), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huZ, ha1⟩,
        u, huZ, apply e (zfNat 0), ha1, rfl, hpr⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, ha''1, hEq, hpr'⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hyInj.2 a' ha''1 (apply e (zfNat 0)) ha1 _ (ZFSet.pair_mem_prod.mp
          (hyInj.1.1 hpr)).2 hpr' hpr
    refine ⟨hFunc, fun u₁ hu₁ u₂ hu₂ a ha1 h1 h2 => ?_⟩
    obtain ⟨_, _, _, _, _, hE1, hy1⟩ := ZFSet.mem_sep.mp h1; obtain ⟨rfl, rfl⟩ :=
        ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hy2⟩ := ZFSet.mem_sep.mp h2; obtain ⟨rfl, rfl⟩ :=
        ZFSet.pair_inj.mp hE2
    obtain ⟨hu₁In, F₁, hF₁, e₁, _, he₁F, he₁Ran, he₁Mono, hu₁Eq⟩ := ZFSet.mem_sep.mp hu₁
    obtain ⟨hu₂In, F₂, hF₂, e₂, _, he₂F, he₂Ran, he₂Mono, hu₂Eq⟩ := ZFSet.mem_sep.mp hu₂
    have haEq1 : a = apply e₁ (zfNat 0) := by
      have ha₁ := hA₂Sub F₁ hF₁ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (he₁F.1
        (pair_apply_mem (isFunction_of_isFunc he₁F) ((dom_eq_of_isFunc he₁F).symm ▸ h0n)))).2).1
      have hpr :=
          pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ ha₁)
      exact hyInj.2 a ha1 _ ha₁ _ (ZFSet.pair_mem_prod.mp (hyInj.1.1 hpr)).2 ((hu₁Eq _ h0n) ▸
          hy1) hpr
    have haEq2 : a = apply e₂ (zfNat 0) := by
      have ha₂ := hA₂Sub F₂ hF₂ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (he₂F.1
        (pair_apply_mem (isFunction_of_isFunc he₂F) ((dom_eq_of_isFunc he₂F).symm ▸ h0n)))).2).1
      have hpr :=
          pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ ha₂)
      exact hyInj.2 a ha1 _ ha₂ _ (ZFSet.pair_mem_prod.mp (hyInj.1.1 hpr)).2 ((hu₂Eq _ h0n) ▸
          hy2) hpr
    have hFEq : F₁ = F₂ := by
      by_contra hNe
      have h1In : a ∈ F₁ \ R := haEq1 ▸ (ZFSet.pair_mem_prod.mp (he₁F.1
        (pair_apply_mem (isFunction_of_isFunc he₁F) ((dom_eq_of_isFunc he₁F).symm ▸ h0n)))).2
      have h2In : a ∈ F₂ \ R := haEq2 ▸ (ZFSet.pair_mem_prod.mp (he₂F.1
        (pair_apply_mem (isFunction_of_isFunc he₂F) ((dom_eq_of_isFunc he₂F).symm ▸ h0n)))).2
      exact (ZFSet.mem_sdiff.mp h1In).2 ((hA₂Delta F₁ hF₁ F₂ hF₂ hNe) ▸
        ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sdiff.mp h1In).1, (ZFSet.mem_sdiff.mp h2In).1⟩)
    subst hFEq
    have hSFin : IsFiniteIn M (F₁ \ R) := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      have he₁M : e₁ ∈ M := hT hFS1 (mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m,
        ⟨fun p hp => let ⟨i, hi, x, hx, hE⟩ := ZFSet.mem_prod.mp (he₁F.1 hp)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hA₂Sub F₁ hF₁ (ZFSet.mem_sdiff.mp hx).1⟩, he₁F.2⟩⟩)
      refine ⟨m, e₁, he₁M, ⟨he₁F, fun i₁ hi₁ i₂ hi₂ x _ hx1 hx2 => ?_⟩,
        ⟨he₁F, fun x hx => let ⟨i, hix⟩ := mem_ran.mp (he₁Ran.symm ▸ hx)
          ⟨i, (ZFSet.pair_mem_prod.mp (he₁F.1 hix)).1, hix⟩⟩⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
          (zfNat_mem_omega m) hi₁)) (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
          (zfNat_mem_omega m) hi₂)) with hlt | rfl | hgt
      · have hlt' := he₁Mono i₁ hi₁ i₂ hi₂ hlt
        rw [apply_eq_of_mem (isFunction_of_isFunc he₁F) hx1,
          apply_eq_of_mem (isFunction_of_isFunc he₁F) hx2] at hlt'; exact (ZFSet.mem_irrefl x
            hlt').elim
      · rfl
      · have hlt' := he₁Mono i₂ hi₂ i₁ hi₁ hgt
        rw [apply_eq_of_mem (isFunction_of_isFunc he₁F) hx1,
          apply_eq_of_mem (isFunction_of_isFunc he₁F) hx2] at hlt'; exact (ZFSet.mem_irrefl x
            hlt').elim
    have heEq : e₁ = e₂ := congrArg Prod.snd
      ((oca_fin_ord_enum (TransitiveModel.sdiff_mem (hT hA₂M hF₁) hRM) hSFin
        (fun _ hx => hA₂Sub F₁ hF₁ (ZFSet.mem_sdiff.mp hx).1)).unique
        (y₁ := (n, e₁)) (y₂ := (n, e₂)) ⟨hnW, he₁F, he₁Ran, he₁Mono⟩ ⟨hnW, he₂F, he₂Ran, he₂Mono⟩)
    subst heEq
    have hu₁F := ((TransitiveModel.mem_funsIn hnM hXM).mp hu₁In).2
    have hu₂F := ((TransitiveModel.mem_funsIn hnM hXM).mp hu₂In).2
    ext p; constructor <;> intro hp
    · obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hu₁F.1 hp)
      have hE := (apply_eq_of_mem (isFunction_of_isFunc hu₁F) hp).symm.trans ((hu₁Eq i hi).trans
          (hu₂Eq i hi).symm)
      exact hE ▸ pair_apply_mem (isFunction_of_isFunc hu₂F) ((dom_eq_of_isFunc hu₂F).symm ▸ hi)
    · obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hu₂F.1 hp)
      have hE := (apply_eq_of_mem (isFunction_of_isFunc hu₂F) hp).symm.trans ((hu₂Eq i hi).trans
          (hu₁Eq i hi).symm)
      exact hE ▸ pair_apply_mem (isFunction_of_isFunc hu₁F) ((dom_eq_of_isFunc hu₁F).symm ▸ hi)
  have heZApp : ∀ u ∈ Z, ∀ F ∈ A₂, ∀ e, oca_denseSub_codes y R n F e u →
      apply eZ u = apply e (zfNat 0) :=
    fun u huZ F hFA₂ e ⟨heF, _, _, huEq⟩ => by
      have ha1 := hA₂Sub F hFA₂ (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heF.1
        (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ h0n)))).2).1
      have hpr : ZFSet.pair (apply e (zfNat 0)) (apply u (zfNat 0)) ∈ y :=
        (huEq _ h0n) ▸
          pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ ha1)
      exact apply_eq_of_mem (isFunction_of_isFunc heZInj.1) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨huZ, ha1⟩, u, huZ, apply e (zfNat 0), ha1, rfl, hpr⟩)
  exact ⟨hZM, heZM, heZInj,
    oca_finPoset_Z_uncountable hXM hyM hRM hA₂M hZM heZM hyInj hnW h0n hA₂Unc hA₂Sub hA₂Delta
      hA₂Enum
      rfl heZInj heZApp, heZApp⟩

private theorem oca_finPoset_trim_Z' {X n Z eZ : ZFSet.{u}}
    (hXM : X ∈ M) (hnW : n ∈ ZFSet.omega.{u}) (hZM : Z ∈ M) (heZM : eZ ∈ M)
    (hZSub : Z ⊆ TransitiveModel.funsIn M n X) (heZInj : IsInjection Z (aleph1In M) eZ) :
    let BadBoxes := ZFSet.sep (fun V => ∃ γ ∈ aleph1In M,
      ∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ)
      (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}))
    let Z' := ZFSet.sep (fun u => ∀ V ∈ BadBoxes, ¬ ∀ i ∈ n, apply V i ⊆ apply u i) Z
    Z' ∈ M ∧ ∃ γ₀ ∈ aleph1In M, ∀ u ∈ Z, apply eZ u ∉ γ₀ → u ∈ Z' := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hnM : n ∈ M := hT hW hnW
  have hFnFS : TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}) ∈ M :=
      TransitiveModel.funsIn_mem hnM hFS
  have hInBoxPD (VI uI nI : ℕ) : PureDelta0 _ :=
    PureDelta0.ball nI (PureDelta0.ball_ran (VI + 1) ((PureDelta0.pair_mem 1 0 (VI + 2)).imp
      (PureDelta0.ball_ran (uI + 2) ((PureDelta0.pair_mem 2 0 (uI + 3)).imp
        (PureDelta0.subset 1 0)))))
  have hBndPD (VI γI ZI nI eZI : ℕ) : PureDelta0 _ :=
    PureDelta0.ball ZI ((hInBoxPD (VI + 1) 0 (nI + 1)).imp
      (PureDelta0.ball_ran (eZI + 1) ((PureDelta0.pair_mem 1 0 (eZI + 2)).imp (PureDelta0.mem 0
        (γI + 2)))))
  have hBoxEq : ∀ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}), ∀ u ∈ Z,
      (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran u, ZFSet.pair i x ∈ u → s ⊆ x) ↔
      (∀ i ∈ n, apply V i ⊆ apply u i) := fun V hV u huZ => by
    have hVF := ((TransitiveModel.mem_funsIn hnM hFS).mp hV).2
    have huF := ((TransitiveModel.mem_funsIn hnM hXM).mp (hZSub huZ)).2
    exact ⟨fun h i hi => by
      have hVp := pair_apply_mem (isFunction_of_isFunc hVF) ((dom_eq_of_isFunc hVF).symm ▸ hi)
      have hup := pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ hi)
      exact h i hi _ (mem_ran.mpr ⟨i, hVp⟩) hVp _ (mem_ran.mpr ⟨i, hup⟩) hup,
     fun h i hi s _ his x _ hix => by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hVF) his,
        ← apply_eq_of_mem (isFunction_of_isFunc huF) hix]; exact h i hi⟩
  have hBndEq : ∀ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}), ∀ (γ : ZFSet.{u}),
      (∀ u ∈ Z, (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran u, ZFSet.pair i x ∈ u →
        s ⊆ x) →
        ∀ a ∈ ran eZ, ZFSet.pair u a ∈ eZ → a ∈ γ) ↔
      (∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ) := fun V hV γ =>
    forall_congr' fun u => imp_congr_right fun huZ => by
      have heZp :=
          pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸ huZ)
      exact imp_congr (hBoxEq V hV u huZ)
        ⟨fun h => h _ (mem_ran.mpr ⟨u, heZp⟩) heZp,
         fun h a _ hua => (apply_eq_of_mem (isFunction_of_isFunc heZInj.1) hua) ▸ h⟩
  let BadBoxes := ZFSet.sep (fun V => ∃ γ ∈ aleph1In M,
      ∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ)
    (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}))
  have hBadBoxesM : BadBoxes ∈ M := by
    have hD1 := (PureDelta0.bex 1 (hBndPD 1 0 3 4 5)).toDefinable1 (M := M) [aleph1In M, Z, n, eZ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    have hRawM := TransitiveModel.sep_mem_of_definable hD1 hFnFS
    have hEq : BadBoxes = ZFSet.sep (fun V => ∃ γ ∈ aleph1In M, ∀ u ∈ Z,
        (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran u, ZFSet.pair i x ∈ u → s ⊆ x) →
        ∀ a ∈ ran eZ, ZFSet.pair u a ∈ eZ → a ∈ γ)
        (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u})) := by
      ext V; rw [ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun hV => exists_congr fun γ => and_congr_right fun _ =>
          (hBndEq V hV γ).symm
    rw [hEq]; convert hRawM using 2
    ext ρ; simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
  have hFnFSCnt : IsCountableIn M (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u})) := by
    have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
      hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
    have hFSFS := finSeqs_mem_of_mem (M := M) hFS
    exact hasInjectionIn_trans hFnFS hFSFS hW
      (hasInjectionIn_of_subset hFnFS fun _ hV =>
        mem_finSeqs.mpr ⟨n, hnW, ((TransitiveModel.mem_funsIn hnM hFS).mp hV).2⟩)
      (hasInjectionIn_trans hFSFS hFS hW (hasInjectionIn_finSeqs_map hFS hW hFSCnt) hFSCnt)
  have hBadBoxesCnt : IsCountableIn M BadBoxes :=
    hasInjectionIn_trans hBadBoxesM hFnFS hW (hasInjectionIn_of_subset hBadBoxesM
      ZFSet.sep_subset) hFnFSCnt
  let BadBounds := ZFSet.sep (fun γ => ∃ V ∈ BadBoxes,
      (∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ) ∧
      ∀ γ' ∈ γ, ¬ ∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ') (aleph1In M)
  have hBadBoundsM : BadBounds ∈ M := by
    have hRaw : PureDelta0 _ :=
        PureDelta0.bex 1 ((hBndPD 0 1 3 4 5).and (PureDelta0.ball 1 (hBndPD 1 0 4 5 6).not))
    have hD1 := hRaw.toDefinable1 (M := M) [BadBoxes, Z, n, eZ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun V => and_congr_right fun hV =>
      and_congr (hBndEq V (ZFSet.mem_sep.mp hV).1 (ρ 0))
        (forall_congr' fun γ' => imp_congr_right fun _ =>
          not_congr (hBndEq V (ZFSet.mem_sep.mp hV).1 γ'))
  have hBadBoundsCnt : IsCountableIn M BadBounds := by
    let mapB := ZFSet.sep (fun p => ∃ V ∈ BadBoxes, ∃ γ ∈ BadBounds, p = ZFSet.pair V γ ∧
        (∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ) ∧
        ∀ γ' ∈ γ, ¬ ∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ')
      (ZFSet.prod BadBoxes BadBounds)
    have hMapBM : mapB ∈ M := by
      have hRaw : PureDelta0 _ := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((hBndPD 1 0 5 6 7).and (PureDelta0.ball 0 (hBndPD 2 0 6 7 8).not))))
      have hD1 := hRaw.toDefinable1 (M := M) [BadBoxes, BadBounds, Z, n, eZ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem hBadBoxesM hBadBoundsM)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun V => and_congr_right fun hV =>
        exists_congr fun γ => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr (hBndEq V (ZFSet.mem_sep.mp hV).1 γ)
          (forall_congr' fun γ' => imp_congr_right fun _ =>
            not_congr (hBndEq V (ZFSet.mem_sep.mp hV).1 γ'))
    refine isCountableIn_of_hasSurjectionIn hBadBoundsM hBadBoxesM
      ⟨mapB, hMapBM, ⟨ZFSet.sep_subset, fun V hV => ?_⟩, fun γ hγ => ?_⟩ hBadBoxesCnt
    · obtain ⟨_, γ₀, hγ₀, hBnd₀⟩ := ZFSet.mem_sep.mp hV
      let S : Set Ordinal.{u} := { rk | ∃ γ ∈ aleph1In M,
        (∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ) ∧ rk = γ.rank }
      obtain ⟨γ, hγ1, hBnd, hrk⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₀.rank, γ₀, hγ₀, hBnd₀, rfl⟩
      have hMin : ∀ γ' ∈ γ, ¬ ∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ' :=
        fun γ' hγ' hB' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', hB', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hγ')
      have hγBB : γ ∈ BadBounds := ZFSet.mem_sep.mpr ⟨hγ1, V, hV, hBnd, hMin⟩
      refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hV, hγBB⟩, V, hV, γ, hγBB, rfl, hBnd,
          hMin⟩,
        fun γ' hγ' => ?_⟩
      obtain ⟨_, _, _, _, hγ'BB, hEq, hB', hM'⟩ := ZFSet.mem_sep.mp hγ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph1In.mem
            (ZFSet.mem_sep.mp hγ'BB).1) (isOrdinal_aleph1In.mem hγ1) with hlt | hEq' | hgt
      · exact (hMin γ' hlt hB').elim
      · exact hEq'
      · exact (hM' γ hgt hBnd).elim
    · obtain ⟨_, V, hV, hB, hM⟩ := ZFSet.mem_sep.mp hγ
      exact ⟨V, hV, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hV, hγ⟩, V, hV, γ, hγ, rfl, hB, hM⟩⟩
  obtain ⟨γ₀, hγ₀, hγ₀Bnd⟩ :=
    exists_bound_of_isCountableIn_aleph1 hBadBoundsM ZFSet.sep_subset hBadBoundsCnt
  let Z' := ZFSet.sep (fun u => ∀ V ∈ BadBoxes, ¬ ∀ i ∈ n, apply V i ⊆ apply u i) Z
  have hZ'M : Z' ∈ M := by
    have hD1 := (PureDelta0.ball 1 (hInBoxPD 0 1 3).not).toDefinable1 (M :=
        M) [BadBoxes, n] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    have hRawM := TransitiveModel.sep_mem_of_definable hD1 hZM
    have hEq : Z' = ZFSet.sep (fun u => ∀ V ∈ BadBoxes, ¬ ∀ i ∈ n, ∀ s ∈ ran V,
        ZFSet.pair i s ∈ V → ∀ x ∈ ran u, ZFSet.pair i x ∈ u → s ⊆ x) Z := by
      ext u; dsimp only [Z']; rw [ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun huZ => forall_congr' fun V => imp_congr_right fun hV =>
        not_congr (hBoxEq V (ZFSet.mem_sep.mp hV).1 u huZ).symm
    rw [hEq]; convert hRawM using 2
    ext ρ; simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
  refine ⟨hZ'M, γ₀, hγ₀, fun u huZ huGt => ZFSet.mem_sep.mpr ⟨huZ, fun V hV hSub => ?_⟩⟩
  obtain ⟨_, γ₁, hγ₁, hBnd₁⟩ := ZFSet.mem_sep.mp hV
  let S : Set Ordinal.{u} := { rk | ∃ γ ∈ aleph1In M,
    (∀ w ∈ Z, (∀ i ∈ n, apply V i ⊆ apply w i) → apply eZ w ∈ γ) ∧ rk = γ.rank }
  obtain ⟨γ, hγ1, hBnd, hrk⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₁.rank, γ₁, hγ₁, hBnd₁, rfl⟩
  have hγBB : γ ∈ BadBounds := ZFSet.mem_sep.mpr ⟨hγ1, V, hV, hBnd, fun γ' hγ' hB' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', hB', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hγ')⟩
  exact huGt ((isOrdinal_aleph1In.mem hγ₀).isTransitive _ (hγ₀Bnd γ hγBB) (hBnd u huZ hSub))

private theorem oca_finPoset_W0_mem_and_cnt {X n Z Z' eZ : ZFSet.{u}}
    (hXM : X ∈ M) (hnW : n ∈ ZFSet.omega.{u}) (hZ'M : Z' ∈ M) (heZM : eZ ∈ M)
    (hZSub : Z ⊆ TransitiveModel.funsIn M n X) (hZ'Sub : Z' ⊆ Z)
    (heZInj : IsInjection Z (aleph1In M) eZ) :
    let W₀ := ZFSet.sep (fun u => ∃ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}),
      (∀ i ∈ n, apply V i ⊆ apply u i) ∧
      ∀ w ∈ Z', (∀ i ∈ n, apply V i ⊆ apply w i) → apply eZ w ∉ apply eZ u) Z'
    W₀ ∈ M ∧ IsCountableIn M W₀ := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hnM : n ∈ M := hT hW hnW
  have hFnFS : TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}) ∈ M :=
      TransitiveModel.funsIn_mem hnM hFS
  have hFnFSCnt : IsCountableIn M (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u})) := by
    have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
      hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
    have hFSFS := finSeqs_mem_of_mem (M := M) hFS
    exact hasInjectionIn_trans hFnFS hFSFS hW
      (hasInjectionIn_of_subset hFnFS fun _ hV =>
        mem_finSeqs.mpr ⟨n, hnW, ((TransitiveModel.mem_funsIn hnM hFS).mp hV).2⟩)
      (hasInjectionIn_trans hFSFS hFS hW (hasInjectionIn_finSeqs_map hFS hW hFSCnt) hFSCnt)
  have hMinIff : ∀ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}), ∀ u ∈ Z',
      ((∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran u, ZFSet.pair i x ∈ u → s ⊆ x) ∧
       ∀ w ∈ Z', (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran w, ZFSet.pair i x ∈ w →
         s ⊆ x) →
         ∀ a ∈ ran eZ, ZFSet.pair u a ∈ eZ → ∀ b ∈ ran eZ, ZFSet.pair w b ∈ eZ → b ∉ a) ↔
      ((∀ i ∈ n, apply V i ⊆ apply u i) ∧
       ∀ w ∈ Z', (∀ i ∈ n, apply V i ⊆ apply w i) → apply eZ w ∉ apply eZ u) :=
         fun V hV u huZ' => by
    have hVF := ((TransitiveModel.mem_funsIn hnM hFS).mp hV).2
    have hBox : ∀ w ∈ Z, (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V →
        ∀ x ∈ ran w, ZFSet.pair i x ∈ w → s ⊆ x) ↔ (∀ i ∈ n, apply V i ⊆ apply w i) :=
          fun w hwZ => by
      have hwF := ((TransitiveModel.mem_funsIn hnM hXM).mp (hZSub hwZ)).2
      exact ⟨fun h i hi => by
        have hVp := pair_apply_mem (isFunction_of_isFunc hVF) ((dom_eq_of_isFunc hVF).symm ▸ hi)
        have hwp := pair_apply_mem (isFunction_of_isFunc hwF) ((dom_eq_of_isFunc hwF).symm ▸ hi)
        exact h i hi _ (mem_ran.mpr ⟨i, hVp⟩) hVp _ (mem_ran.mpr ⟨i, hwp⟩) hwp,
       fun h i hi s _ his x _ hix => by
        rw [← apply_eq_of_mem (isFunction_of_isFunc hVF) his,
          ← apply_eq_of_mem (isFunction_of_isFunc hwF) hix]; exact h i hi⟩
    have heZu := pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸
        hZ'Sub huZ')
    refine and_congr (hBox u (hZ'Sub huZ')) (forall_congr' fun w => imp_congr_right fun hwZ' =>
      imp_congr (hBox w (hZ'Sub hwZ')) ?_)
    have heZw := pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸
        hZ'Sub hwZ')
    exact ⟨fun h => h _ (mem_ran.mpr ⟨u, heZu⟩) heZu _ (mem_ran.mpr ⟨w, heZw⟩) heZw,
      fun h a _ hua b _ hwb => by
        rw [← apply_eq_of_mem (isFunction_of_isFunc heZInj.1) hua,
          ← apply_eq_of_mem (isFunction_of_isFunc heZInj.1) hwb]; exact h⟩
  let W₀ := ZFSet.sep (fun u => ∃ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}),
      (∀ i ∈ n, apply V i ⊆ apply u i) ∧
      ∀ w ∈ Z', (∀ i ∈ n, apply V i ⊆ apply w i) → apply eZ w ∉ apply eZ u) Z'
  have hW₀M : W₀ ∈ M := by
    have hRaw : PureDelta0 _ := PureDelta0.bex 1
      ((PureDelta0.ball 3 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.subset 1 0)))))).and
       (PureDelta0.ball 4
         ((PureDelta0.ball 4 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
           (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0)))))).imp
          (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 3 0 7).imp
            (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 2 0 8).imp (PureDelta0.mem 0 1).not)))))))
    have hD1 := hRaw.toDefinable1 (M :=
        M) [TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}), n, Z', eZ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    have hRawM := TransitiveModel.sep_mem_of_definable hD1 hZ'M
    have hEq : W₀ = ZFSet.sep (fun u => ∃ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}),
        (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran u, ZFSet.pair i x ∈ u → s ⊆ x) ∧
        ∀ w ∈ Z', (∀ i ∈ n, ∀ s ∈ ran V, ZFSet.pair i s ∈ V → ∀ x ∈ ran w, ZFSet.pair i x ∈ w →
          s ⊆ x) →
          ∀ a ∈ ran eZ, ZFSet.pair u a ∈ eZ → ∀ b ∈ ran eZ, ZFSet.pair w b ∈ eZ → b ∉ a) Z' := by
      ext u; dsimp only [W₀]; rw [ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun huZ' => exists_congr fun V => and_congr_right fun hV =>
          (hMinIff V hV u huZ').symm
    rw [hEq]; convert hRawM using 2
    ext ρ; simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
  refine ⟨hW₀M, ?_⟩
  let pick := ZFSet.sep (fun p => ∃ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}),
      ∃ u ∈ W₀, p = ZFSet.pair V u ∧ (∀ i ∈ n, apply V i ⊆ apply u i) ∧
      ∀ w ∈ Z', (∀ i ∈ n, apply V i ⊆ apply w i) → apply eZ w ∉ apply eZ u)
    (ZFSet.prod (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u})) W₀)
  have hPickM : pick ∈ M := by
    have hRaw : PureDelta0 _ := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 5 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0)))))).and
       (PureDelta0.ball 6
         ((PureDelta0.ball 6 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
           (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0)))))).imp
          (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 2 0 9).imp
            (PureDelta0.ball_ran 9 ((PureDelta0.pair_mem 2 0 10).imp
              (PureDelta0.mem 0 1).not)))))))))
    have hD1 := hRaw.toDefinable1 (M :=
        M) [TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}), W₀, n, Z', eZ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ?_) (TransitiveModel.prod_mem hFnFS hW₀M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact exists_congr fun V => and_congr_right fun hV => exists_congr fun u =>
      and_congr_right fun huW => and_congr_right fun _ => hMinIff V hV u (ZFSet.mem_sep.mp huW).1
  have hDomM : dom pick ∈ M := dom_mem hPickM
  have hDomCnt : IsCountableIn M (dom pick) :=
    hasInjectionIn_trans hDomM hFnFS hW (hasInjectionIn_of_subset hDomM fun _ hV =>
      let ⟨_, hVu⟩ := mem_dom.mp hV; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hVu)).1) hFnFSCnt
  refine isCountableIn_of_hasSurjectionIn hW₀M hDomM
    ⟨pick, hPickM, ⟨fun p hp => let ⟨V, _, _, huW, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hE ▸ hp⟩, huW⟩, fun V hV => ?_⟩, fun u huW =>
        ?_⟩ hDomCnt
  · obtain ⟨u, hVu⟩ := mem_dom.mp hV
    obtain ⟨_, _, _, _, huW, hEq, hSub, hMin⟩ := ZFSet.mem_sep.mp hVu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨u, hVu, fun u' hVu' => ?_⟩
    obtain ⟨_, _, _, _, hu'W, hEq', hSub', hMin'⟩ := ZFSet.mem_sep.mp hVu'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
    have huZ := hZ'Sub (ZFSet.mem_sep.mp huW).1
    have hu'Z := hZ'Sub (ZFSet.mem_sep.mp hu'W).1
    have ha1 := (ZFSet.pair_mem_prod.mp (heZInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸ huZ)))).2
    have ha'1 := (ZFSet.pair_mem_prod.mp (heZInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸ hu'Z)))).2
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem ha'1) (isOrdinal_aleph1In.mem
      ha1) with hlt | hEq | hgt
    · exact (hMin u' (ZFSet.mem_sep.mp hu'W).1 hSub' hlt).elim
    · exact heZInj.2 u' hu'Z u huZ (apply eZ u) ha1
        (hEq ▸ pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸
          hu'Z))
        (pair_apply_mem (isFunction_of_isFunc heZInj.1) ((dom_eq_of_isFunc heZInj.1).symm ▸ huZ))
    · exact (hMin' u (ZFSet.mem_sep.mp huW).1 hSub hgt).elim
  · obtain ⟨_, V, hV, hSub, hMin⟩ := ZFSet.mem_sep.mp huW
    have hVu : ZFSet.pair V u ∈ pick :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hV, huW⟩, V, hV, u, huW, rfl, hSub, hMin⟩
    exact ⟨V, mem_dom.mpr ⟨u, hVu⟩, hVu⟩

/-- Trimming and countable-dense subset extraction for the pure-`CH` OCA ccc proof:
given the pigeonholed family `A₂` of `n`-tuples, build `Z ⊆ funsIn M n X`, remove countable boxes
to get uncountable `Z' ⊆ Z`, and extract a countable dense `W₀ ⊆ Z'` (`W₀ ∈ cntSubsetsIn M (finSeqs
X)`). -/
private theorem oca_finPoset_dense_sub {X y R n A₂ : ZFSet.{u}}
    (hXM : X ∈ M) (hyM : y ∈ M) (hRM : R ∈ M) (hA₂M : A₂ ∈ M)
    (hyInj : IsInjection (aleph1In M) X y) (hnW : n ∈ ZFSet.omega.{u}) (hnNe : n ≠ ∅)
    (hA₂Unc : ¬ IsCountableIn M A₂)
    (hA₂Sub : ∀ F ∈ A₂, F ⊆ aleph1In M)
    (hA₂Delta : ∀ F₁ ∈ A₂, ∀ F₂ ∈ A₂, F₁ ≠ F₂ → F₁ ∩ F₂ = R)
    (hA₂Enum : ∀ F ∈ A₂, ∃ e, ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
      (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j)) :
    ∃ W₀ ∈ cntSubsetsIn M (finSeqs X),
      (∀ u ∈ W₀, ∃ F ∈ A₂, ∃ e, ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
        (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j) ∧
        ZFSet.IsFunc n X u ∧ ∀ i ∈ n, apply u i = apply y (apply e i)) ∧
      ∀ δ ∈ aleph1In M, ∃ F ∈ A₂, ∃ e, ∃ u ∈ TransitiveModel.funsIn M n X,
        ZFSet.IsFunc n (F \ R) e ∧ ran e = F \ R ∧
        (∀ i ∈ n, ∀ j ∈ n, i ∈ j → apply e i ∈ apply e j) ∧
        (∀ i ∈ n, apply u i = apply y (apply e i)) ∧
        δ ∈ apply e (zfNat 0) ∧ u ∉ W₀ ∧
        ∀ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}),
          (∀ i ∈ n, apply V i ⊆ apply u i) →
          ∃ w ∈ W₀, ∀ i ∈ n, apply V i ⊆ apply w i := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSX := finSeqs_mem_of_mem (M := M) hXM
  have hnM : n ∈ M := hT hW hnW
  have h0n : zfNat.{u} 0 ∈ n := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    cases m with
    | zero => exact (hnNe rfl).elim
    | succ m' => exact zfNat_mem_iff.mpr (Nat.zero_lt_succ m')
  let Z := ZFSet.sep (fun u => ∃ F ∈ A₂, ∃ e ∈ finSeqs (aleph1In M), oca_denseSub_codes y R n F e u)
    (TransitiveModel.funsIn M n X)
  let eZ := ZFSet.sep (fun p => ∃ u ∈ Z, ∃ a ∈ aleph1In M, p = ZFSet.pair u a ∧
      ZFSet.pair a (apply u (zfNat 0)) ∈ y) (ZFSet.prod Z (aleph1In M))
  obtain ⟨hZM, heZM, heZInj, hZUnc, heZApp⟩ :=
    oca_finPoset_Z_and_eZ hXM hyM hRM hA₂M hyInj hnW h0n hA₂Unc hA₂Sub hA₂Delta hA₂Enum
  let BadBoxes := ZFSet.sep (fun V => ∃ γ ∈ aleph1In M,
      ∀ u ∈ Z, (∀ i ∈ n, apply V i ⊆ apply u i) → apply eZ u ∈ γ)
    (TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}))
  let Z' := ZFSet.sep (fun u => ∀ V ∈ BadBoxes, ¬ ∀ i ∈ n, apply V i ⊆ apply u i) Z
  obtain ⟨hZ'M, γ₀, hγ₀, hAboveInZ'⟩ :=
      oca_finPoset_trim_Z' hXM hnW hZM heZM ZFSet.sep_subset heZInj
  let W₀ := ZFSet.sep (fun u => ∃ V ∈ TransitiveModel.funsIn M n (finSeqs ZFSet.omega.{u}),
      (∀ i ∈ n, apply V i ⊆ apply u i) ∧
      ∀ w ∈ Z', (∀ i ∈ n, apply V i ⊆ apply w i) → apply eZ w ∉ apply eZ u) Z'
  obtain ⟨hW₀M, hW₀Cnt⟩ :=
    oca_finPoset_W0_mem_and_cnt hXM hnW hZ'M heZM ZFSet.sep_subset ZFSet.sep_subset heZInj
  have hW₀In : W₀ ∈ cntSubsetsIn M (finSeqs X) := (mem_cntSubsetsIn hFSX).mpr
    ⟨hW₀M, fun u hu => mem_finSeqs.mpr ⟨n, hnW,
      ((TransitiveModel.mem_funsIn hnM hXM).mp (ZFSet.mem_sep.mp
        (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hu).1).1).1).2⟩, hW₀Cnt⟩
  let W₀Img := ran (restrict eZ W₀)
  have hW₀ImgM : W₀Img ∈ M := ran_mem (restrict_mem heZM hW₀M)
  have hW₀ImgSub : W₀Img ⊆ aleph1In M := fun _ ha =>
    let ⟨_, hua⟩ := mem_ran.mp ha; (ZFSet.pair_mem_prod.mp (heZInj.1.1 (mem_restrict.mp hua).1)).2
  have hW₀ImgCnt : IsCountableIn M W₀Img :=
    isCountableIn_of_hasSurjectionIn hW₀ImgM hW₀M
      ⟨restrict eZ W₀, restrict_mem heZM hW₀M,
        ⟨fun p hp => let ⟨_, u, huW, _, hE⟩ := mem_restrict.mp hp
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨huW, mem_ran.mpr ⟨u, hE ▸ hp⟩⟩,
         fun u huW => let ⟨a, hua, hu⟩ := heZInj.1.2 u (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp huW).1).1
          ⟨a, pair_mem_restrict.mpr ⟨hua, huW⟩, fun a' ha' => hu a' (pair_mem_restrict.mp ha').1⟩⟩,
        fun _ ha => let ⟨u, hua⟩ := mem_ran.mp ha; ⟨u, (pair_mem_restrict.mp hua).2, hua⟩⟩ hW₀Cnt
  obtain ⟨γW, hγW, hγWBnd⟩ := exists_bound_of_isCountableIn_aleph1 hW₀ImgM hW₀ImgSub hW₀ImgCnt
  refine ⟨W₀, hW₀In, fun u huW => ?_, fun δ hδ => ?_⟩
  · obtain ⟨huIn, F, hFA₂, e, _, heF, heRan, heMono, huEq⟩ :=
      ZFSet.mem_sep.mp (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp huW).1).1
    exact ⟨F, hFA₂, e, heF, heRan, heMono, ((TransitiveModel.mem_funsIn hnM hXM).mp huIn).2, huEq⟩
  · have hOrdMax : ∀ a ∈ aleph1In M, ∀ b ∈ aleph1In M, a ∪ b ∈ aleph1In M := fun a ha b hb => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem ha) (isOrdinal_aleph1In.mem
        hb) with hlt | hEq | hgt
      · have hU : a ∪ b = b := ZFSet.ext fun z => by
          rw [ZFSet.mem_union]
          exact ⟨fun h => h.elim (fun hz =>
              (isOrdinal_aleph1In.mem hb).isTransitive _ hlt hz) id, Or.inr⟩
        exact hU.symm ▸ hb
      · have hU : a ∪ b = a := ZFSet.ext fun z => by rw [hEq, ZFSet.mem_union]; exact ⟨fun h =>
          h.elim id id, Or.inl⟩
        exact hU.symm ▸ ha
      · have hU : a ∪ b = a := ZFSet.ext fun z => by
          rw [ZFSet.mem_union]
          exact ⟨fun h => h.elim id (fun hz =>
              (isOrdinal_aleph1In.mem ha).isTransitive _ hgt hz), Or.inl⟩
        exact hU.symm ▸ ha
    have hUnionOrd : (γ₀ ∪ γW ∪ δ) ∈ aleph1In M := hOrdMax _ (hOrdMax γ₀ hγ₀ γW hγW) δ hδ
    let γStar := insert (γ₀ ∪ γW ∪ δ) (γ₀ ∪ γW ∪ δ)
    have hγStar : γStar ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 _ hUnionOrd
    have hZImgUnc : ¬ IsCountableIn M (ran eZ) := fun hCnt => hZUnc
      (hasInjectionIn_trans hZM (ran_mem heZM) hW
        ⟨eZ, heZM, ⟨fun p hp => let ⟨u, hu, _, _, hE⟩ := ZFSet.mem_prod.mp (heZInj.1.1 hp)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hE ▸ hp⟩⟩, heZInj.1.2⟩,
         fun u₁ hu₁ u₂ hu₂ a _ h1 h2 =>
           heZInj.2 u₁ hu₁ u₂ hu₂ a (ZFSet.pair_mem_prod.mp (heZInj.1.1 h1)).2 h1 h2⟩ hCnt)
    obtain ⟨a, haRan, haGt⟩ := unbounded_of_uncountable_aleph1 (ran_mem heZM)
      (fun _ hx => let ⟨_, hux⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (heZInj.1.1 hux)).2)
      hZImgUnc γStar hγStar
    obtain ⟨u, hua⟩ := mem_ran.mp haRan
    have huZ : u ∈ Z := (ZFSet.pair_mem_prod.mp (heZInj.1.1 hua)).1
    have haEq : apply eZ u = a := apply_eq_of_mem (isFunction_of_isFunc heZInj.1) hua
    have ha1 : a ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heZInj.1.1 hua)).2
    have huZ' : u ∈ Z' := hAboveInZ' u huZ fun h => ZFSet.mem_irrefl a
      ((isOrdinal_aleph1In.mem ha1).isTransitive _ haGt
        (ZFSet.mem_insert_iff.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl
          (haEq ▸ h))))))))
    have huNotW₀ : u ∉ W₀ := fun huW => ZFSet.mem_irrefl a
      ((isOrdinal_aleph1In.mem ha1).isTransitive _ haGt
        (ZFSet.mem_insert_iff.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
          (hγWBnd a (mem_ran.mpr ⟨u, pair_mem_restrict.mpr ⟨hua, huW⟩⟩)))))))))
    obtain ⟨huIn, F, hFA₂, e, _, heF, heRan, heMono, huEq⟩ := ZFSet.mem_sep.mp huZ
    have hδLt : δ ∈ apply e (zfNat 0) := by
      rw [← heZApp u huZ F hFA₂ e ⟨heF, heRan, heMono, huEq⟩, haEq]
      have hδIn : δ ∈ γStar := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hδ)
            (isOrdinal_aleph1In.mem hUnionOrd) with hlt | hEq | hgt
        · exact ZFSet.mem_insert_iff.mpr (Or.inr hlt)
        · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
        · exact (ZFSet.mem_irrefl (γ₀ ∪ γW ∪ δ) (ZFSet.mem_union.mpr (Or.inr hgt))).elim
      exact (isOrdinal_aleph1In.mem ha1).isTransitive _ haGt hδIn
    refine ⟨F, hFA₂, e, u, huIn, heF, heRan, heMono, huEq, hδLt, huNotW₀, fun V hV hSub => ?_⟩
    let S : Set Ordinal.{u} :=
        { rk | ∃ w ∈ Z', (∀ i ∈ n, apply V i ⊆ apply w i) ∧ rk = (apply eZ w).rank }
    obtain ⟨w, hwZ', hwSub, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α :=
        Ordinal.{u})) S ⟨(apply eZ u).rank, u, huZ', hSub, rfl⟩
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hwZ', V, hV, hwSub, fun w' hw'Z' hw'Sub hlt =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S ⟨w', hw'Z', hw'Sub, rfl⟩
        (hrk ▸ ZFSet.rank_lt_of_mem hlt)⟩, hwSub⟩

/-- **CCC of Todorčević's finite-clique poset `Q(Y, K₀)` under `CH`**: any uncountable family `A`
of finite `K₀`-cliques in `ω₁^M` (along `y` from `oca_build_y_seq`) contains two distinct
cliques whose union is still a `K₀`-clique. -/
private theorem oca_finPoset_ccc_ind {X B eW y R W₀ Fη eη uη δ : ZFSet.{u}} {m : ℕ}
    (hXM : X ∈ M) (hXSub : X ⊆ omegaFunsIn M) (hyInj : IsInjection (aleph1In M) X y)
    (h0m : zfNat.{u} 0 ∈ zfNat.{u} m) (hFηSub : Fη ⊆ aleph1In M)
    (hδEq : apply eW δ = W₀) (hδLt : δ ∈ apply eη (zfNat 0))
    (huηIn : uη ∈ TransitiveModel.funsIn M (zfNat m) X)
    (heηF : ZFSet.IsFunc (zfNat m) (Fη \ R) eη)
    (heηMono : ∀ i ∈ zfNat.{u} m, ∀ j ∈ zfNat.{u} m, i ∈ j → apply eη i ∈ apply eη j)
    (huηEq : ∀ i ∈ zfNat.{u} m, apply uη i = apply y (apply eη i))
    (hW₀Func : ∀ w ∈ W₀, ZFSet.IsFunc (zfNat m) X w)
    (hDense : ∀ V ∈ TransitiveModel.funsIn M (zfNat m) (finSeqs ZFSet.omega.{u}),
      (∀ i ∈ zfNat.{u} m, apply V i ⊆ apply uη i) →
      ∃ w ∈ W₀, ∀ i ∈ zfNat.{u} m, apply V i ⊆ apply w i)
    (hyAvoid : ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ oca_badSlicePred X B (apply eW δ) n k z V (apply y α)) :
    ∀ k ≤ m, ∀ V ∈ TransitiveModel.funsIn M (zfNat m) (finSeqs ZFSet.omega.{u}),
      (∀ i ∈ zfNat.{u} m, apply V i ⊆ apply uη i) →
      ∃ w ∈ W₀, (∀ i ∈ zfNat.{u} m, apply V i ⊆ apply w i) ∧
        ∀ j ∈ zfNat.{u} k, OCAOpenPair B (apply w j) (apply uη j) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hnM : zfNat.{u} m ∈ M := hT hW (zfNat_mem_omega m)
  intro k
  induction k with
  | zero =>
    intro _ V hV hSub
    obtain ⟨w, hwW₀, hwSub⟩ := hDense V hV hSub
    exact ⟨w, hwW₀, hwSub, fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩
  | succ k ih =>
    intro hk1 V hV hSub
    have hkm : k < m := Nat.lt_of_succ_le hk1
    have hkmIn : zfNat.{u} k ∈ zfNat.{u} m := zfNat_mem_iff.mpr hkm
    have hVF := ((TransitiveModel.mem_funsIn hnM hFS).mp hV).2
    have hVM := ((TransitiveModel.mem_funsIn hnM hFS).mp hV).1
    set α := apply eη (zfNat k)
    have hαIn : α ∈ Fη \ R := (ZFSet.pair_mem_prod.mp (heηF.1
      (pair_apply_mem (isFunction_of_isFunc heηF) ((dom_eq_of_isFunc heηF).symm ▸ hkmIn)))).2
    have hα1 : α ∈ aleph1In M := hFηSub (ZFSet.mem_sdiff.mp hαIn).1
    have hδα : δ ∈ α := by
      cases k with
      | zero => exact hδLt
      | succ k' =>
        have h0lt : zfNat.{u} 0 ∈ zfNat.{u} (k' + 1) := zfNat_mem_iff.mpr (Nat.zero_lt_succ k')
        exact (isOrdinal_aleph1In.mem hα1).isTransitive _ (heηMono _ h0m _ hkmIn h0lt) hδLt
    let z := restrict uη (zfNat k)
    have hzF : ZFSet.IsFunc (zfNat k) (ran (restrict y α)) z := by
      have huηF := ((TransitiveModel.mem_funsIn hnM hXM).mp huηIn).2
      refine ⟨fun p hp => ?_, fun j hj => ?_⟩
      · obtain ⟨hpu, j, hj, v, rfl⟩ := mem_restrict.mp hp
        have hjm : j ∈ zfNat.{u} m :=
          let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hj
          hE ▸ zfNat_mem_iff.mpr (Nat.lt_trans ht hkm)
        have hvEq : v = apply y (apply eη j) :=
          (apply_eq_of_mem (isFunction_of_isFunc huηF) hpu).symm.trans (huηEq j hjm)
        have hejLt : apply eη j ∈ α := heηMono j hjm (zfNat k) hkmIn hj
        have hej1 : apply eη j ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα1 hejLt
        have hyp : ZFSet.pair (apply eη j) v ∈ y :=
          hvEq ▸ pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸
            hej1)
        exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨apply eη j, pair_mem_restrict.mpr ⟨hyp,
            hejLt⟩⟩⟩
      · have hjm : j ∈ zfNat.{u} m :=
          let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hj
          hE ▸ zfNat_mem_iff.mpr (Nat.lt_trans ht hkm)
        obtain ⟨v, hjv, hu⟩ := huηF.2 j hjm
        exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hj⟩, fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩
    have hzApp : ∀ j ∈ zfNat.{u} k, apply z j = apply uη j := fun j hj => by
      have hjm : j ∈ zfNat.{u} m :=
        let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hj
        hE ▸ zfNat_mem_iff.mpr (Nat.lt_trans ht hkm)
      have huηF := ((TransitiveModel.mem_funsIn hnM hXM).mp huηIn).2
      exact apply_eq_of_mem (isFunction_of_isFunc hzF) (pair_mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc huηF) ((dom_eq_of_isFunc huηF).symm ▸ hjm), hj⟩)
    have hNotBad : ¬ oca_badSlicePred X B W₀ (zfNat m) (zfNat k) z V (apply uη (zfNat k)) := by
      rw [huηEq _ hkmIn, ← hδEq]
      exact hyAvoid α hα1 δ hδα (zfNat m) (zfNat_mem_omega m) (zfNat k) hkmIn z
        (mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, hzF⟩) hzF V
        (mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hVF⟩) hVF
    have hFirst : ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ apply uη (zfNat k) →
        ∃ w ∈ W₀, oca_inW' X B W₀ (zfNat m) (zfNat k) z V w ∧ s ⊆ apply w (zfNat k) := by
      intro s hs hsu
      have hukX : apply uη (zfNat k) ∈ X := by
        have huηF := ((TransitiveModel.mem_funsIn hnM hXM).mp huηIn).2
        exact (ZFSet.pair_mem_prod.mp (huηF.1 (pair_apply_mem (isFunction_of_isFunc huηF)
          ((dom_eq_of_isFunc huηF).symm ▸ hkmIn)))).2
      have hVkIn : apply V (zfNat k) ∈ finSeqs ZFSet.omega.{u} :=
        (ZFSet.pair_mem_prod.mp (hVF.1 (pair_apply_mem (isFunction_of_isFunc hVF)
          ((dom_eq_of_isFunc hVF).symm ▸ hkmIn)))).2
      have hComp := oca_finSeq_comparable (mem_omegaFunsIn.mp (hXSub hukX)).2 hVkIn hs
        (hSub _ hkmIn) hsu
      classical
      let sStar := if apply V (zfNat k) ⊆ s then s else apply V (zfNat k)
      have hsStarIn : sStar ∈ finSeqs ZFSet.omega.{u} := by
        dsimp only [sStar]; split_ifs <;> assumption
      have hsStarM : sStar ∈ M := hT hFS hsStarIn
      have hsStarSubU : sStar ⊆ apply uη (zfNat k) := by
        dsimp only [sStar]; split_ifs
        · exact hsu
        · exact hSub _ hkmIn
      have hsSubStar : s ⊆ sStar := by
        dsimp only [sStar]; split_ifs with h
        · exact fun _ hx => hx
        · exact hComp.resolve_left h
      have hVkSubStar : apply V (zfNat k) ⊆ sStar := by
        dsimp only [sStar]; split_ifs with h
        · exact h
        · exact fun _ hx => hx
      let V' := (V \ ({ZFSet.pair (zfNat k) (apply V (zfNat k))} : ZFSet.{u})) ∪
        ({ZFSet.pair (zfNat k) sStar} : ZFSet.{u})
      have hV'M : V' ∈ M := TransitiveModel.union_mem
        (TransitiveModel.sdiff_mem hVM (TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem (hT hW (zfNat_mem_omega k)) (hT hFS hVkIn))))
        (TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem (hT hW (zfNat_mem_omega k)) hsStarM))
      have hV'F : ZFSet.IsFunc (zfNat m) (finSeqs ZFSet.omega.{u}) V' := by
        refine ⟨fun p hp => ?_, fun i hi => ?_⟩
        · rcases ZFSet.mem_union.mp hp with hp1 | hp2
          · exact hVF.1 (ZFSet.mem_sdiff.mp hp1).1
          · rw [ZFSet.mem_singleton] at hp2; subst hp2
            exact ZFSet.pair_mem_prod.mpr ⟨hkmIn, hsStarIn⟩
        · by_cases hik : i = zfNat k
          · subst hik
            refine ⟨sStar, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)), fun w hw =>
                ?_⟩
            rcases ZFSet.mem_union.mp hw with hw1 | hw2
            · obtain ⟨hInV, hNot⟩ := ZFSet.mem_sdiff.mp hw1
              have hwEq := apply_eq_of_mem (isFunction_of_isFunc hVF) hInV
              exact (hNot (ZFSet.mem_singleton.mpr (hwEq ▸ rfl))).elim
            · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hw2)).2
          · obtain ⟨w, hiw, hu⟩ := hVF.2 i hi
            refine ⟨w, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sdiff.mpr ⟨hiw, fun h =>
              hik (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1⟩)), fun w' hw' => ?_⟩
            rcases ZFSet.mem_union.mp hw' with hw1 | hw2
            · exact hu w' (ZFSet.mem_sdiff.mp hw1).1
            · exact (hik (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hw2)).1).elim
      have hV'App : ∀ i ∈ zfNat.{u} m, apply V' i = if i = zfNat k then sStar else apply V i := by
        intro i hi; split_ifs with hik
        · subst hik
          exact apply_eq_of_mem (isFunction_of_isFunc hV'F)
            (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl)))
        · exact apply_eq_of_mem (isFunction_of_isFunc hV'F)
            (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sdiff.mpr
              ⟨pair_apply_mem (isFunction_of_isFunc hVF) ((dom_eq_of_isFunc hVF).symm ▸ hi),
               fun h => hik (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1⟩)))
      obtain ⟨w, hwW₀, hwSubV', hwEdges⟩ := ih (Nat.le_of_lt hkm) V'
        ((TransitiveModel.mem_funsIn hnM hFS).mpr ⟨hV'M, hV'F⟩) (fun i hi => by
          rw [hV'App i hi]; split_ifs with hik
          · exact hik ▸ hsStarSubU
          · exact hSub i hi)
      refine ⟨w, hwW₀, ⟨hwW₀, hW₀Func w hwW₀, fun i hi => ?_, fun j hj => ?_⟩, ?_⟩
      · have h1 := hwSubV' i hi; rw [hV'App i hi] at h1
        split_ifs at h1 with hik
        · exact fun _ hx => h1 (hVkSubStar (hik ▸ hx))
        · exact h1
      · rw [hzApp j hj]; exact hwEdges j hj
      · have h1 := hwSubV' (zfNat k) hkmIn; rw [hV'App _ hkmIn, ite_eq_left rfl] at h1
        exact fun _ hx => h1 (hsSubStar hx)
    have hSecond : ∃ w ∈ W₀, oca_inW' X B W₀ (zfNat m) (zfNat k) z V w ∧
        OCAOpenPair B (apply w (zfNat k)) (apply uη (zfNat k)) := by
      by_contra hNo; exact hNotBad ⟨hFirst, hNo⟩
    obtain ⟨w, hwW₀, ⟨_, _, hwSubV, hwEdges⟩, hEdgeK⟩ := hSecond
    refine ⟨w, hwW₀, hwSubV, fun j hj => ?_⟩
    obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hj
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp ht) with rfl | htk
    · exact hEdgeK
    · have htk' : zfNat.{u} t ∈ zfNat.{u} k := zfNat_mem_iff.mpr htk
      rw [← hzApp _ htk']; exact hwEdges _ htk'

private theorem oca_finPoset_hasCCC {X B eW y A : ZFSet.{u}}
    (hXM : X ∈ M) (hBM : B ∈ M) (hyM : y ∈ M) (hAM : A ∈ M)
    (hXSub : X ⊆ omegaFunsIn M) (hSymm : OCABasisSymm B)
    (hyInj : IsInjection (aleph1In M) X y)
    (heWSurj : ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply eW δ = W)
    (hyAvoid : ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ oca_badSlicePred X B (apply eW δ) n k z V (apply y α))
    (hASub : A ⊆ nsvFinSubsetsIn M (aleph1In M))
    (hAClique : ∀ F ∈ A, ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
    (hAUnc : ¬ IsCountableIn M A) :
    ∃ F₁ ∈ A, ∃ F₂ ∈ A, F₁ ≠ F₂ ∧
      ∀ a ∈ F₁ ∪ F₂, ∀ b ∈ F₁ ∪ F₂, a ≠ b → OCAOpenPair B (apply y a) (apply y b) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  obtain ⟨R, hRM, _, _, n, hnW, hnNe, U, hUIn, hUF, hOff, A₂, hA₂M, hA₂SubA, hA₂Unc,
    hDelta, hA₂Enum⟩ :=
    oca_finPoset_pigeonhole_box hXM hBM hyM hAM hXSub hyInj hASub hAClique hAUnc
  have hnM : n ∈ M := hT hW hnW
  obtain ⟨W₀, hW₀In, hW₀Mem, hPick⟩ := oca_finPoset_dense_sub hXM hyM hRM hA₂M hyInj hnW hnNe
    hA₂Unc (fun F hF => ((mem_nsvFinSubsetsIn aleph1In_mem).mp (hASub (hA₂SubA hF))).2.1)
    hDelta (fun F hF => let ⟨e, h1, h2, h3, _⟩ := hA₂Enum F hF; ⟨e, h1, h2, h3⟩)
  obtain ⟨δ, hδ1, hδEq⟩ := heWSurj W₀ hW₀In
  obtain ⟨Fη, hFηA₂, eη, uη, huηIn, heηF, heηRan, heηMono, huηEq, hδLt, huηNotW₀, hDense⟩ :=
    hPick δ hδ1
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
  have h0m : zfNat.{u} 0 ∈ zfNat.{u} m := by
    cases m with
    | zero => exact (hnNe rfl).elim
    | succ m' => exact zfNat_mem_iff.mpr (Nat.zero_lt_succ m')
  have hFηSub : Fη ⊆ aleph1In M :=
    ((mem_nsvFinSubsetsIn aleph1In_mem).mp (hASub (hA₂SubA hFηA₂))).2.1
  have hInd := oca_finPoset_ccc_ind hXM hXSub hyInj h0m hFηSub hδEq hδLt huηIn heηF heηMono huηEq
    (fun w hw => let ⟨_, _, _, _, _, _, hF', _⟩ := hW₀Mem w hw; hF') hDense hyAvoid
  obtain ⟨eη', heη'F, heη'Ran, heη'Mono, hUsubη⟩ := hA₂Enum Fη hFηA₂
  have hUsubUη : ∀ i ∈ zfNat.{u} m, apply U i ⊆ apply uη i := by
    have hFηFin := (mem_nsvFinSubsetsIn aleph1In_mem).mp (hASub (hA₂SubA hFηA₂))
    have heEq : eη' = eη := congrArg Prod.snd
      ((oca_fin_ord_enum (TransitiveModel.sdiff_mem hFηFin.1 hRM)
        (isFiniteIn_of_subset (TransitiveModel.sdiff_mem hFηFin.1 hRM) hFηFin.1
          (fun _ h => (ZFSet.mem_sdiff.mp h).1) hFηFin.2.2)
        (fun _ h => hFηSub (ZFSet.mem_sdiff.mp h).1)).unique
        (y₁ := (zfNat m, eη')) (y₂ := (zfNat m, eη))
        ⟨zfNat_mem_omega m, heη'F, heη'Ran, heη'Mono⟩
        ⟨zfNat_mem_omega m, heηF, heηRan, heηMono⟩)
    intro i hi; rw [huηEq i hi, ← heEq]; exact hUsubη i hi
  have hUInFuns : U ∈ TransitiveModel.funsIn M (zfNat m) (finSeqs ZFSet.omega.{u}) :=
    (TransitiveModel.mem_funsIn hnM hFS).mpr ⟨hT (finSeqs_mem_of_mem hFS) hUIn, hUF⟩
  obtain ⟨w, hwW₀, _, hwDiag⟩ := hInd m le_rfl U hUInFuns hUsubUη
  obtain ⟨Fξ, hFξA₂, eξ, heξF, heξRan, heξMono, _, hwEq⟩ := hW₀Mem w hwW₀
  have hNeF : Fξ ≠ Fη := by
    intro hEq; subst hEq
    have hFηFin := (mem_nsvFinSubsetsIn aleph1In_mem).mp (hASub (hA₂SubA hFηA₂))
    have heEq : eξ = eη := congrArg Prod.snd
      ((oca_fin_ord_enum (TransitiveModel.sdiff_mem hFηFin.1 hRM)
        (isFiniteIn_of_subset (TransitiveModel.sdiff_mem hFηFin.1 hRM) hFηFin.1
          (fun _ h => (ZFSet.mem_sdiff.mp h).1) hFηFin.2.2)
        (fun _ h => hFηSub (ZFSet.mem_sdiff.mp h).1)).unique
        (y₁ := (zfNat m, eξ)) (y₂ := (zfNat m, eη))
        ⟨zfNat_mem_omega m, heξF, heξRan, heξMono⟩
        ⟨zfNat_mem_omega m, heηF, heηRan, heηMono⟩)
    have huηF := ((TransitiveModel.mem_funsIn hnM hXM).mp huηIn).2
    have hwuEq : w = uη := by
      have hEqPt : ∀ i ∈ zfNat.{u} m, apply w i = apply uη i := fun i hi => by
        rw [hwEq i hi, heEq, huηEq i hi]
      have hwFunc : ZFSet.IsFunc (zfNat m) X w := by
        obtain ⟨_, _, _, _, _, _, hF', _⟩ := hW₀Mem w hwW₀; exact hF'
      ext p; constructor <;> intro hp
      · obtain ⟨i, hi, x, _, rfl⟩ := ZFSet.mem_prod.mp (hwFunc.1 hp)
        have hE := (apply_eq_of_mem (isFunction_of_isFunc hwFunc) hp).symm.trans (hEqPt i hi)
        exact hE ▸ pair_apply_mem (isFunction_of_isFunc huηF) ((dom_eq_of_isFunc huηF).symm ▸ hi)
      · obtain ⟨i, hi, x, _, rfl⟩ := ZFSet.mem_prod.mp (huηF.1 hp)
        have hE := (apply_eq_of_mem (isFunction_of_isFunc huηF) hp).symm.trans (hEqPt i hi).symm
        exact hE ▸ pair_apply_mem (isFunction_of_isFunc hwFunc) ((dom_eq_of_isFunc hwFunc).symm ▸
            hi)
    exact huηNotW₀ (hwuEq ▸ hwW₀)
  obtain ⟨eξ', heξ'F, heξ'Ran, heξ'Mono, hUsubξ⟩ := hA₂Enum Fξ hFξA₂
  have hFξFin := (mem_nsvFinSubsetsIn aleph1In_mem).mp (hASub (hA₂SubA hFξA₂))
  have heξEq : eξ' = eξ := congrArg Prod.snd
    ((oca_fin_ord_enum (TransitiveModel.sdiff_mem hFξFin.1 hRM)
      (isFiniteIn_of_subset (TransitiveModel.sdiff_mem hFξFin.1 hRM) hFξFin.1
        (fun _ h => (ZFSet.mem_sdiff.mp h).1) hFξFin.2.2)
      (fun _ h => hFξFin.2.1 (ZFSet.mem_sdiff.mp h).1)).unique
      (y₁ := (zfNat m, eξ')) (y₂ := (zfNat m, eξ))
      ⟨zfNat_mem_omega m, heξ'F, heξ'Ran, heξ'Mono⟩
      ⟨zfNat_mem_omega m, heξF, heξRan, heξMono⟩)
  have hCross : ∀ a ∈ Fξ \ R, ∀ b ∈ Fη \ R, OCAOpenPair B (apply y a) (apply y b) := by
    intro a ha b hb
    obtain ⟨i, hia⟩ := mem_ran.mp (heξRan.symm ▸ ha)
    obtain ⟨j, hjb⟩ := mem_ran.mp (heηRan.symm ▸ hb)
    have hi := (ZFSet.pair_mem_prod.mp (heξF.1 hia)).1
    have hj := (ZFSet.pair_mem_prod.mp (heηF.1 hjb)).1
    have haEq : a = apply eξ i := (apply_eq_of_mem (isFunction_of_isFunc heξF) hia).symm
    have hbEq : b = apply eη j := (apply_eq_of_mem (isFunction_of_isFunc heηF) hjb).symm
    rw [haEq, hbEq]
    by_cases hij : i = j
    · subst hij
      rw [← hwEq i hi, ← huηEq i hi]; exact hwDiag i hi
    · obtain ⟨s, hs, t, ht, hst, hsU, htU⟩ := hOff i hi j hj hij
      have hsY : s ⊆ apply y (apply eξ i) := fun _ hz => (heξEq ▸ hUsubξ i hi) (hsU hz)
      have htY : t ⊆ apply y (apply eη j) := fun _ hz => (huηEq j hj ▸ hUsubUη j hj) (htU hz)
      exact ⟨s, hs, t, ht, hst, hsY, htY⟩
  refine ⟨Fξ, hA₂SubA hFξA₂, Fη, hA₂SubA hFηA₂, hNeF, fun a ha b hb hab => ?_⟩
  rcases ZFSet.mem_union.mp ha with ha1 | ha2 <;> rcases ZFSet.mem_union.mp hb with hb1 | hb2
  · exact hAClique Fξ (hA₂SubA hFξA₂) a ha1 b hb1 hab
  · by_cases haR : a ∈ R
    · have haFη : a ∈ Fη := (ZFSet.mem_inter.mp ((hDelta Fξ hFξA₂ Fη hFηA₂ hNeF).symm ▸ haR)).2
      exact hAClique Fη (hA₂SubA hFηA₂) a haFη b hb2 hab
    · by_cases hbR : b ∈ R
      · have hbFξ : b ∈ Fξ := (ZFSet.mem_inter.mp ((hDelta Fξ hFξA₂ Fη hFηA₂ hNeF).symm ▸ hbR)).1
        exact hAClique Fξ (hA₂SubA hFξA₂) a ha1 b hbFξ hab
      · exact hCross a (ZFSet.mem_sdiff.mpr ⟨ha1, haR⟩) b (ZFSet.mem_sdiff.mpr ⟨hb2, hbR⟩)
  · by_cases haR : a ∈ R
    · have haFξ : a ∈ Fξ := (ZFSet.mem_inter.mp ((hDelta Fξ hFξA₂ Fη hFηA₂ hNeF).symm ▸ haR)).1
      exact hAClique Fξ (hA₂SubA hFξA₂) a haFξ b hb1 hab
    · by_cases hbR : b ∈ R
      · have hbFη : b ∈ Fη := (ZFSet.mem_inter.mp ((hDelta Fξ hFξA₂ Fη hFηA₂ hNeF).symm ▸ hbR)).2
        exact hAClique Fη (hA₂SubA hFηA₂) a ha2 b hbFη hab
      · exact oca_openPair_symm hSymm
          (hCross b (ZFSet.mem_sdiff.mpr ⟨hb1, hbR⟩) a (ZFSet.mem_sdiff.mpr ⟨ha2, haR⟩))
  · exact hAClique Fη (hA₂SubA hFηA₂) a ha2 b hb2 hab

private theorem oca_ch_idxOf {xEnum : ZFSet.{u}} (hxM : xEnum ∈ M)
    (hxFunc : ZFSet.IsFunc (aleph1In M) (omegaFunsIn M) xEnum) :
    ∃ idxOf ∈ M, IsInjection (ran xEnum) (aleph1In M) idxOf ∧
      ∀ x ∈ ran xEnum, apply xEnum (apply idxOf x) = x := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let X := ran xEnum
  have hXM : X ∈ M := ran_mem hxM
  let idxOf := ZFSet.sep (fun p => ∃ x ∈ X, ∃ α ∈ aleph1In M, p = ZFSet.pair x α ∧
      ZFSet.pair α x ∈ xEnum ∧ ∀ β ∈ α, ZFSet.pair β x ∉ xEnum) (ZFSet.prod X (aleph1In M))
  have hIdxM : idxOf ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair x α ∧
          ZFSet.pair α x ∈ ρ 3 ∧ ∀ β ∈ α, ZFSet.pair β x ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [X, aleph1In M, xEnum] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hXM h1M)
  have hIdxInj : IsInjection X (aleph1In M) idxOf := by
    have hFunc : ZFSet.IsFunc X (aleph1In M) idxOf := by
      refine ⟨ZFSet.sep_subset, fun x hxX => ?_⟩
      obtain ⟨α₀, hα₀x⟩ := mem_ran.mp hxX
      have hα₀1 := (ZFSet.pair_mem_prod.mp (hxFunc.1 hα₀x)).1
      let S : Set Ordinal.{u} := { rk | ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ xEnum ∧ rk = α.rank }
      obtain ⟨α, hα1, hαx, hrk⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨α₀.rank, α₀, hα₀1, hα₀x, rfl⟩
      have hMin : ∀ β ∈ α, ZFSet.pair β x ∉ xEnum := fun β hβα hβx =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β, isOrdinal_aleph1In.isTransitive _ hα1 hβα, hβx, rfl⟩
          (hrk ▸ ZFSet.rank_lt_of_mem hβα)
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxX, hα1⟩,
        x, hxX, α, hα1, rfl, hαx, hMin⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'1, hEq, hα'x, hMin'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα'1)
          (isOrdinal_aleph1In.mem hα1) with hlt | hEq' | hgt
      · exact (hMin α' hlt hα'x).elim
      · exact hEq'
      · exact (hMin' α hgt hαx).elim
    refine ⟨hFunc, fun x₁ hx₁ x₂ hx₂ α hα1 h1 h2 => ?_⟩
    obtain ⟨_, _, _, _, _, hE1, hαx1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hαx2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    exact (isFunction_of_isFunc hxFunc).2 α x₁ x₂ hαx1 hαx2
  refine ⟨idxOf, hIdxM, hIdxInj, fun x hxX => ?_⟩
  have hpr := pair_apply_mem (isFunction_of_isFunc hIdxInj.1)
    (show x ∈ dom idxOf by rw [dom_eq_of_isFunc hIdxInj.1]; exact hxX)
  obtain ⟨_, _, _, _, _, hEq, hαx, _⟩ := ZFSet.mem_sep.mp hpr
  obtain ⟨rfl, hαEq⟩ := ZFSet.pair_inj.mp hEq
  exact apply_eq_of_mem (isFunction_of_isFunc hxFunc) (hαEq.symm ▸ hαx)

theorem oca_ch_Qbase_poset {X B eW y : ZFSet.{u}}
    (hXM : X ∈ M) (hBM : B ∈ M) (hyM : y ∈ M)
    (hXSub : X ⊆ omegaFunsIn M) (hSymm : OCABasisSymm B)
    (hyInj : IsInjection (aleph1In M) X y)
    (heWSurj : ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply eW δ = W)
    (hyAvoid : ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ oca_badSlicePred X B (apply eW δ) n k z V (apply y α)) :
    let Qbase := ZFSet.sep (fun F => ∀ a ∈ F, ∀ b ∈ F, a ≠ b →
      OCAOpenPair B (apply y a) (apply y b)) (nsvFinSubsetsIn M (aleph1In M))
    let leQ := ZFSet.sep (fun p => ∃ q ∈ Qbase, ∃ r ∈ Qbase, p = ZFSet.pair q r ∧ r ⊆ q)
      (ZFSet.prod Qbase Qbase)
    ∃ posetQ : ForcingPoset M, posetQ.P = Qbase ∧ posetQ.le = leQ ∧ HasCCC M posetQ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFin1M : nsvFinSubsetsIn M (aleph1In M) ∈ M := nsvFinSubsetsIn_mem h1M
  let Qbase := ZFSet.sep (fun F => ∀ a ∈ F, ∀ b ∈ F, a ≠ b →
      OCAOpenPair B (apply y a) (apply y b)) (nsvFinSubsetsIn M (aleph1In M))
  have hQbaseM : Qbase ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, a ≠ b →
          ∀ x ∈ ran (ρ 1), ZFSet.pair a x ∈ ρ 1 → ∀ z ∈ ran (ρ 1), ZFSet.pair b z ∈ ρ 1 →
            ∃ s ∈ ρ 2, ∃ t ∈ ρ 2, ZFSet.pair s t ∈ ρ 3 ∧ s ⊆ x ∧ t ⊆ z) :=
      PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp
          (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp
            (PureDelta0.bex 6 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
              ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [y, finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hRawM := TransitiveModel.sep_mem_of_definable hD1 hFin1M
    have hEq : Qbase = ZFSet.sep (fun F => ∀ a ∈ F, ∀ b ∈ F, a ≠ b →
        ∀ x ∈ ran y, ZFSet.pair a x ∈ y → ∀ z ∈ ran y, ZFSet.pair b z ∈ y →
          OCAOpenPair B x z) (nsvFinSubsetsIn M (aleph1In M)) := by
      ext F; dsimp only [Qbase]; rw [ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun hFFin => forall_congr' fun a => imp_congr_right fun haF =>
        forall_congr' fun b => imp_congr_right fun hbF => imp_congr_right fun _ => ?_
      have hFSub := ((mem_nsvFinSubsetsIn h1M).mp hFFin).2.1
      have hpa := pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸
          hFSub haF)
      have hpb := pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸
          hFSub hbF)
      exact ⟨fun h x _ hax z _ hbz => by
        rw [← apply_eq_of_mem (isFunction_of_isFunc hyInj.1) hax,
          ← apply_eq_of_mem (isFunction_of_isFunc hyInj.1) hbz]; exact h,
       fun h => h _ (mem_ran.mpr ⟨a, hpa⟩) hpa _ (mem_ran.mpr ⟨b, hpb⟩) hpb⟩
    rw [hEq]; convert hRawM using 2
    ext ρ; simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ,
      OCAOpenPair]
  let leQ := ZFSet.sep (fun p => ∃ q ∈ Qbase, ∃ r ∈ Qbase, p = ZFSet.pair q r ∧ r ⊆ q)
    (ZFSet.prod Qbase Qbase)
  have hLeQM : leQ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1, ∃ r ∈ ρ 1, ρ 0 = ZFSet.pair q r ∧ r ⊆ q) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [Qbase] (by simp [hQbaseM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQbaseM hQbaseM)
  have hEmptyQ : (∅ : ZFSet.{u}) ∈ Qbase := ZFSet.mem_sep.mpr
    ⟨(mem_nsvFinSubsetsIn h1M).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨0, ∅, TransitiveModel.empty_mem M,
        ⟨⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
          fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ⟨⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
          fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩⟩,
     fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  let posetQ : ForcingPoset M :=
    { P := Qbase, le := leQ, one := ∅, P_mem := hQbaseM, le_mem := hLeQM,
      one_mem := TransitiveModel.empty_mem M, one_mem_P := hEmptyQ, le_subset := ZFSet.sep_subset,
      le_refl := fun p hp => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
      le_trans := fun p q r hpq hqr => by
        obtain ⟨hPr1, _, hp, _, hq, h1, hsub1⟩ := ZFSet.mem_sep.mp hpq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨hPr2, _, _, _, hr, h2, hsub2⟩ := ZFSet.mem_sep.mp hqr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
          fun _ hx => hsub1 (hsub2 hx)⟩,
      le_one := fun p hp => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hEmptyQ⟩, p, hp, ∅, hEmptyQ, rfl,
          fun _ h => (ZFSet.notMem_empty _ h).elim⟩ }
  refine ⟨posetQ, rfl, rfl, fun A hAM hAAnt => ?_⟩
  by_contra hUnc
  obtain ⟨F₁, hF₁A, F₂, hF₂A, hNe, hUnionClique⟩ :=
    oca_finPoset_hasCCC hXM hBM hyM hAM hXSub hSymm hyInj heWSurj hyAvoid
      (fun F hF => (ZFSet.mem_sep.mp (show F ∈ Qbase from hAAnt.1 hF)).1)
      (fun F hF => (ZFSet.mem_sep.mp (show F ∈ Qbase from hAAnt.1 hF)).2) hUnc
  have hF₁Q : F₁ ∈ Qbase := hAAnt.1 hF₁A
  have hF₂Q : F₂ ∈ Qbase := hAAnt.1 hF₂A
  have hF₁Fin := (mem_nsvFinSubsetsIn h1M).mp (ZFSet.mem_sep.mp hF₁Q).1
  have hF₂Fin := (mem_nsvFinSubsetsIn h1M).mp (ZFSet.mem_sep.mp hF₂Q).1
  have hUnionQ : F₁ ∪ F₂ ∈ Qbase := ZFSet.mem_sep.mpr
    ⟨(mem_nsvFinSubsetsIn h1M).mpr ⟨TransitiveModel.union_mem hF₁Fin.1 hF₂Fin.1,
      fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hF₁Fin.2.1 h) (fun h => hF₂Fin.2.1 h),
      isFiniteIn_union hF₁Fin.1 hF₂Fin.1 hF₁Fin.2.2 hF₂Fin.2.2⟩, hUnionClique⟩
  exact hAAnt.2 F₁ hF₁A F₂ hF₂A hNe ⟨F₁ ∪ F₂, hUnionQ,
    show ZFSet.pair (F₁ ∪ F₂) F₁ ∈ leQ from
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hUnionQ, hF₁Q⟩, _, hUnionQ, _, hF₁Q, rfl,
        fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
    show ZFSet.pair (F₁ ∪ F₂) F₂ ∈ leQ from
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hUnionQ, hF₂Q⟩, _, hUnionQ, _, hF₂Q, rfl,
        fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

private theorem oca_ch_badWits_cnt {Qbase j Abad : ZFSet.{u}}
    (hQbaseM : Qbase ∈ M) (hjM : j ∈ M) (hAbadM : Abad ∈ M)
    (hQbaseSub : Qbase ⊆ nsvFinSubsetsIn M (aleph1In M))
    (hjInj : IsInjection (aleph1In M) (aleph1In M) j)
    (hAbadCnt : IsCountableIn M Abad)
    (hAbadSub : Abad ⊆ ZFSet.sep (fun F => ∃ γ ∈ aleph1In M, ∀ F' ∈ Qbase, F ⊆ F' →
      ∀ δ ∈ F', γ ∉ apply j δ) Qbase) :
    let BadWits := ZFSet.sep (fun γ => ∃ F ∈ Abad,
      (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply j δ) ∧
      ∀ γ' ∈ γ, ¬ ∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ' ∉ apply j δ) (aleph1In M)
    BadWits ∈ M ∧ IsCountableIn M BadWits := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP (FI γI qI jI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ F' ∈ ρ qI, ρ FI ⊆ F' → ∀ δ ∈ F',
        ∀ a ∈ ran (ρ jI), ZFSet.pair δ a ∈ ρ jI → ρ γI ∉ a) :=
    PureDelta0.ball qI ((PureDelta0.subset (FI + 1) 0).imp
      (PureDelta0.ball 0 (PureDelta0.ball_ran (jI + 2)
        ((PureDelta0.pair_mem 1 0 (jI + 3)).imp (PureDelta0.mem (γI + 3) 0).not))))
  have hEqP : ∀ F γ, (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', ∀ a ∈ ran j, ZFSet.pair δ a ∈ j → γ ∉ a) ↔
      (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply j δ) := fun F γ =>
    forall_congr' fun F' => imp_congr_right fun hF'Q => imp_congr_right fun _ =>
    forall_congr' fun δ => imp_congr_right fun hδF' => by
      have hδ1 := ((mem_nsvFinSubsetsIn h1M).mp (hQbaseSub hF'Q)).2.1 hδF'
      have hjp :=
          pair_apply_mem (isFunction_of_isFunc hjInj.1) ((dom_eq_of_isFunc hjInj.1).symm ▸ hδ1)
      exact ⟨fun h => h _ (mem_ran.mpr ⟨δ, hjp⟩) hjp,
        fun h a _ hδa => (apply_eq_of_mem (isFunction_of_isFunc hjInj.1) hδa) ▸ h⟩
  let BadWits := ZFSet.sep (fun γ => ∃ F ∈ Abad,
      (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply j δ) ∧
      ∀ γ' ∈ γ, ¬ ∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ' ∉ apply j δ) (aleph1In M)
  have hBadWitsM : BadWits ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 ((hP 0 1 3 4).and (PureDelta0.ball 1 (hP 1 0 4 5).not))
    have hD1 := hRaw.toDefinable1 (M := M) [Abad, Qbase, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact exists_congr fun F => and_congr_right fun _ =>
      and_congr (hEqP F (ρ 0)) (forall_congr' fun γ' => imp_congr_right fun _ =>
        not_congr (hEqP F γ'))
  let mapW := ZFSet.sep (fun p => ∃ F ∈ Abad, ∃ γ ∈ BadWits, p = ZFSet.pair F γ ∧
      (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply j δ) ∧
      ∀ γ' ∈ γ, ¬ ∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ' ∉ apply j δ) (ZFSet.prod Abad BadWits)
  have hMapWM : mapW ∈ M := by
    have hRaw : PureDelta0 _ := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((hP 1 0 5 6).and (PureDelta0.ball 0 (hP 2 0 6 7).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [Abad, BadWits, Qbase, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hAbadM hBadWitsM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact exists_congr fun F => and_congr_right fun _ => exists_congr fun γ =>
      and_congr_right fun _ => and_congr_right fun _ =>
      and_congr (hEqP F γ) (forall_congr' fun γ' => imp_congr_right fun _ => not_congr (hEqP F γ'))
  refine ⟨hBadWitsM, isCountableIn_of_hasSurjectionIn hBadWitsM hAbadM
    ⟨mapW, hMapWM, ⟨ZFSet.sep_subset, fun F hFA => ?_⟩, fun γ hγ => ?_⟩ hAbadCnt⟩
  · obtain ⟨_, γ₀, hγ₀, hP₀⟩ := ZFSet.mem_sep.mp (hAbadSub hFA)
    let S : Set Ordinal.{u} := { rk | ∃ γ ∈ aleph1In M,
      (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply j δ) ∧ rk = γ.rank }
    obtain ⟨γ, hγ1, hP', hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₀.rank, γ₀, hγ₀, hP₀, rfl⟩
    have hMin : ∀ γ' ∈ γ, ¬ ∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ' ∉ apply j δ :=
      fun γ' hγ' hP'' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', hP'', rfl⟩
        (hrk ▸ ZFSet.rank_lt_of_mem hγ')
    have hγW : γ ∈ BadWits := ZFSet.mem_sep.mpr ⟨hγ1, F, hFA, hP', hMin⟩
    refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFA, hγW⟩, F, hFA, γ, hγW, rfl,
      hP', hMin⟩, fun γ' hγ' => ?_⟩
    obtain ⟨_, _, _, _, hγ'W, hEq, hP'', hMin'⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hγ'W).1)
        (isOrdinal_aleph1In.mem hγ1) with hlt | hEq' | hgt
    · exact (hMin γ' hlt hP'').elim
    · exact hEq'
    · exact (hMin' γ hgt hP').elim
  · obtain ⟨_, F, hFA, hP', hM⟩ := ZFSet.mem_sep.mp hγ
    exact ⟨F, hFA, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFA, hγ⟩, F, hFA, γ, hγ, rfl, hP',
        hM⟩⟩

theorem oca_ch_find_p0 {B y j : ZFSet.{u}} {posetQ : ForcingPoset M}
    (hjM : j ∈ M) (hjInj : IsInjection (aleph1In M) (aleph1In M) j)
    (hQbaseEq : posetQ.P = ZFSet.sep (fun F => ∀ a ∈ F, ∀ b ∈ F, a ≠ b →
      OCAOpenPair B (apply y a) (apply y b)) (nsvFinSubsetsIn M (aleph1In M)))
    (hLeQEq : posetQ.le = ZFSet.sep (fun p => ∃ q ∈ posetQ.P, ∃ r ∈ posetQ.P,
      p = ZFSet.pair q r ∧ r ⊆ q) (ZFSet.prod posetQ.P posetQ.P))
    (hQCCC : HasCCC M posetQ) :
    ∃ p₀ ∈ posetQ.P, ∀ F ∈ posetQ.P, p₀ ⊆ F →
      ∀ γ ∈ aleph1In M, ∃ F' ∈ posetQ.P, F ⊆ F' ∧ ∃ δ ∈ F', γ ∈ apply j δ := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let Qbase := posetQ.P
  have hQbaseM : Qbase ∈ M := posetQ.P_mem
  have hQbaseSub : Qbase ⊆ nsvFinSubsetsIn M (aleph1In M) := fun F hF =>
    (ZFSet.mem_sep.mp (show F ∈ ZFSet.sep _ _ by rw [← hQbaseEq]; exact hF)).1
  let Bad := ZFSet.sep (fun F => ∃ γ ∈ aleph1In M, ∀ F' ∈ Qbase, F ⊆ F' →
      ∀ δ ∈ F', γ ∉ apply j δ) Qbase
  have hBadM : Bad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ F' ∈ ρ 2, ρ 0 ⊆ F' → ∀ δ ∈ F',
          ∀ a ∈ ran (ρ 3), ZFSet.pair δ a ∈ ρ 3 → γ ∉ a) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
        (PureDelta0.ball 0 (PureDelta0.ball_ran 6
          ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 3 0).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, Qbase, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hQbaseM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun γ => and_congr_right fun _ =>
      forall_congr' fun F' => imp_congr_right fun hF'Q => imp_congr_right fun _ =>
      forall_congr' fun δ => imp_congr_right fun hδF' => ?_
    have hδ1 := ((mem_nsvFinSubsetsIn h1M).mp (hQbaseSub hF'Q)).2.1 hδF'
    have hjp :=
        pair_apply_mem (isFunction_of_isFunc hjInj.1) ((dom_eq_of_isFunc hjInj.1).symm ▸ hδ1)
    exact ⟨fun h => h _ (mem_ran.mpr ⟨δ, hjp⟩) hjp,
      fun h a _ hδa => (apply_eq_of_mem (isFunction_of_isFunc hjInj.1) hδa) ▸ h⟩
  obtain ⟨Abad, hAbadAnt, hAbadSub, hAbadMax⟩ :=
    exists_max_antichain_in_subset posetQ hBadM ZFSet.sep_subset
  have hAbadM : Abad ∈ M := ((mem_antichainsIn posetQ).mp hAbadAnt).1
  have hAbadCnt : IsCountableIn M Abad :=
      hQCCC Abad hAbadM ((mem_antichainsIn posetQ).mp hAbadAnt).2
  obtain ⟨hBadWitsM, hBadWitsCnt⟩ :=
    oca_ch_badWits_cnt hQbaseM hjM hAbadM hQbaseSub hjInj hAbadCnt hAbadSub
  let BadWits := ZFSet.sep (fun γ => ∃ F ∈ Abad,
      (∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply j δ) ∧
      ∀ γ' ∈ γ, ¬ ∀ F' ∈ Qbase, F ⊆ F' → ∀ δ ∈ F', γ' ∉ apply j δ) (aleph1In M)
  obtain ⟨γStar, hγStar, hγStarBnd⟩ :=
    exists_bound_of_isCountableIn_aleph1 hBadWitsM ZFSet.sep_subset hBadWitsCnt
  have hRanJUnc : ¬ IsCountableIn M (ran j) := by
    intro hCnt
    have hInj : HasInjectionIn M (aleph1In M) (ran j) :=
      ⟨j, hjM, ⟨fun p hp => let ⟨α, hα, a, _, hE⟩ := ZFSet.mem_prod.mp (hjInj.1.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hE ▸ hp⟩⟩, hjInj.1.2⟩,
       fun α₁ hα₁ α₂ hα₂ a _ h1 h2 =>
         hjInj.2 α₁ hα₁ α₂ hα₂ a (ZFSet.pair_mem_prod.mp (hjInj.1.1 h1)).2 h1 h2⟩
    exact not_isCountableIn_aleph1In (hasInjectionIn_trans h1M (ran_mem hjM) hW hInj hCnt)
  obtain ⟨aStar, haStarRan, haStarGt⟩ := unbounded_of_uncountable_aleph1 (ran_mem hjM)
    (fun a ha => let ⟨α, hαa⟩ := mem_ran.mp ha; (ZFSet.pair_mem_prod.mp (hjInj.1.1 hαa)).2)
    hRanJUnc γStar hγStar
  obtain ⟨βStar, hβStarA⟩ := mem_ran.mp haStarRan
  have hβStar1 : βStar ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hjInj.1.1 hβStarA)).1
  have haStar1 : aStar ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hjInj.1.1 hβStarA)).2
  have hjβStar : apply j βStar = aStar := apply_eq_of_mem (isFunction_of_isFunc hjInj.1) hβStarA
  let p₀ : ZFSet.{u} := {βStar}
  have hp₀M : p₀ ∈ M := TransitiveModel.singleton_mem (hT h1M hβStar1)
  have hp₀Q : p₀ ∈ Qbase := by
    change p₀ ∈ posetQ.P; rw [hQbaseEq]
    exact ZFSet.mem_sep.mpr
      ⟨(mem_nsvFinSubsetsIn h1M).mpr ⟨hp₀M, fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hβStar1,
        ⟨1, {ZFSet.pair (zfNat 0) βStar}, TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem (hT hW (zfNat_mem_omega 0)) (hT h1M hβStar1)),
          ⟨⟨fun p hp => by
            rw [ZFSet.mem_singleton] at hp; subst hp
            exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr Nat.zero_lt_one,
                ZFSet.mem_singleton.mpr rfl⟩,
            fun i hi => by
              obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi
              have ht0 : t = 0 := Nat.lt_one_iff.mp ht; subst ht0
              exact ⟨βStar, ZFSet.mem_singleton.mpr rfl, fun v hv =>
                (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hv)).2⟩⟩,
           fun i₁ hi₁ i₂ hi₂ _ _ _ _ => by
            obtain ⟨t₁, ht₁, rfl⟩ := oca_mem_zfNat_iff.mp hi₁
            obtain ⟨t₂, ht₂, rfl⟩ := oca_mem_zfNat_iff.mp hi₂
            rw [Nat.lt_one_iff.mp ht₁, Nat.lt_one_iff.mp ht₂]⟩,
          ⟨⟨fun p hp => by
            rw [ZFSet.mem_singleton] at hp; subst hp
            exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr Nat.zero_lt_one,
                ZFSet.mem_singleton.mpr rfl⟩,
            fun i hi => by
              obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi
              have ht0 : t = 0 := Nat.lt_one_iff.mp ht; subst ht0
              exact ⟨βStar, ZFSet.mem_singleton.mpr rfl, fun v hv =>
                (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hv)).2⟩⟩,
           fun x hx => ⟨zfNat 0, zfNat_mem_iff.mpr Nat.zero_lt_one,
             ZFSet.mem_singleton.mpr (congrArg (ZFSet.pair (zfNat 0))
               (ZFSet.mem_singleton.mp hx))⟩⟩⟩⟩,
       fun a ha b hb hab =>
         (hab ((ZFSet.mem_singleton.mp ha).trans (ZFSet.mem_singleton.mp hb).symm)).elim⟩
  refine ⟨p₀, hp₀Q, fun F hFQ hp₀F γ hγ1 => ?_⟩
  by_contra hNo; push Not at hNo
  have hFBad : F ∈ Bad := ZFSet.mem_sep.mpr ⟨hFQ, γ, hγ1, hNo⟩
  obtain ⟨F₀, hF₀A, F', hF'Q, hLe1, hLe2⟩ := hAbadMax F hFBad
  have hSub1 : F ⊆ F' := by
    obtain ⟨_, _, _, _, _, hEq, hS⟩ := ZFSet.mem_sep.mp (show ZFSet.pair F' F ∈ ZFSet.sep _ _ by
      rw [← hLeQEq]; exact hLe1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hS
  have hSub2 : F₀ ⊆ F' := by
    obtain ⟨_, _, _, _, _, hEq, hS⟩ := ZFSet.mem_sep.mp (show ZFSet.pair F' F₀ ∈ ZFSet.sep _ _ by
      rw [← hLeQEq]; exact hLe2)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hS
  obtain ⟨_, γ₀, hγ₀, hP₀⟩ := ZFSet.mem_sep.mp (hAbadSub hF₀A)
  let S : Set Ordinal.{u} := { rk | ∃ γ ∈ aleph1In M,
    (∀ G ∈ Qbase, F₀ ⊆ G → ∀ δ ∈ G, γ ∉ apply j δ) ∧ rk = γ.rank }
  obtain ⟨γ', hγ'1, hP', hrk⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₀.rank, γ₀, hγ₀, hP₀, rfl⟩
  have hγ'W : γ' ∈ BadWits := ZFSet.mem_sep.mpr ⟨hγ'1, F₀, hF₀A, hP', fun γ'' hγ'' hP'' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨γ'', isOrdinal_aleph1In.isTransitive _ hγ'1 hγ'', hP'', rfl⟩
      (hrk ▸ ZFSet.rank_lt_of_mem hγ'')⟩
  have hβInF' : βStar ∈ F' := hSub1 (hp₀F (ZFSet.mem_singleton.mpr rfl))
  have hγ'LtA : γ' ∈ apply j βStar :=
    hjβStar ▸ (isOrdinal_aleph1In.mem haStar1).isTransitive _ haStarGt (hγStarBnd γ' hγ'W)
  exact hP' F' hF'Q hSub2 βStar hβInF' hγ'LtA

private theorem oca_ch_push_ccc {j p₀ U A : ZFSet.{u}} {posetQ : ForcingPoset M}
    (hjM : j ∈ M) (hp₀M : p₀ ∈ M) (hAM : A ∈ M)
    (hjInj : IsInjection (aleph1In M) (aleph1In M) j)
    (hQbaseSub : posetQ.P ⊆ nsvFinSubsetsIn M (aleph1In M))
    (hLeQEq : posetQ.le = ZFSet.sep (fun p => ∃ q ∈ posetQ.P, ∃ r ∈ posetQ.P,
      p = ZFSet.pair q r ∧ r ⊆ q) (ZFSet.prod posetQ.P posetQ.P))
    (hQCCC : HasCCC M posetQ)
    (hUDef : U = ZFSet.sep (fun S => ∃ F ∈ posetQ.P, p₀ ⊆ F ∧
      (∀ a ∈ S, ∃ α ∈ F, ZFSet.pair α a ∈ j) ∧
      ∀ α ∈ F, ∀ a ∈ aleph1In M, ZFSet.pair α a ∈ j → a ∈ S) (nsvFinSubsetsIn M (aleph1In M)))
    (hImgMem : ∀ F ∈ posetQ.P, p₀ ⊆ F → ∃ S ∈ U,
      (∀ a ∈ S, ∃ α ∈ F, ZFSet.pair α a ∈ j) ∧
      ∀ α ∈ F, ∀ a ∈ aleph1In M, ZFSet.pair α a ∈ j → a ∈ S)
    (hAU : A ⊆ U)
    (hAAnt : ∀ S₁ ∈ A, ∀ S₂ ∈ A, S₁ ≠ S₂ → ¬ ∃ S₃ ∈ U, S₁ ⊆ S₃ ∧ S₂ ⊆ S₃) :
    IsCountableIn M A := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let Qbase := posetQ.P
  have hQbaseM : Qbase ∈ M := posetQ.P_mem
  let IsImg (F S : ZFSet.{u}) : Prop :=
    (∀ a ∈ S, ∃ α ∈ F, ZFSet.pair α a ∈ j) ∧ ∀ α ∈ F, ∀ a ∈ aleph1In M, ZFSet.pair α a ∈ j → a ∈ S
  let pull := ZFSet.sep (fun p => ∃ S ∈ A, ∃ F ∈ Qbase, p = ZFSet.pair S F ∧ p₀ ⊆ F ∧ IsImg F S)
    (ZFSet.prod A Qbase)
  have hPullM : pull ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair S F ∧ ρ 3 ⊆ F ∧
          (∀ a ∈ S, ∃ α ∈ F, ZFSet.pair α a ∈ ρ 4) ∧
          ∀ α ∈ F, ∀ a ∈ ρ 5, ZFSet.pair α a ∈ ρ 4 → a ∈ S) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.subset 5 0).and
          ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 8))).and
           (PureDelta0.ball 0 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 8).imp
             (PureDelta0.mem 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, Qbase, p₀, j, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        IsImg])
      (TransitiveModel.prod_mem hAM hQbaseM)
  let A' := ran pull
  have hA'M : A' ∈ M := ran_mem hPullM
  have hPullInj : IsInjection A A' pull := by
    have hFunc : ZFSet.IsFunc A A' pull := by
      refine ⟨fun p hp => let ⟨S, hSA, _, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hSA, mem_ran.mpr ⟨S, hE ▸ hp⟩⟩, fun S hSA => ?_⟩
      obtain ⟨_, F, hFQ, hp₀F, hImg⟩ := ZFSet.mem_sep.mp (hUDef ▸ hAU hSA)
      refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSA, hFQ⟩, S, hSA, F, hFQ, rfl,
        hp₀F, hImg⟩, fun F' hF' => ?_⟩
      obtain ⟨_, _, _, _, hF'Q, hEq, _, hImg'⟩ := ZFSet.mem_sep.mp hF'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hFSub := ((mem_nsvFinSubsetsIn h1M).mp (hQbaseSub hFQ)).2.1
      have hF'Sub := ((mem_nsvFinSubsetsIn h1M).mp (hQbaseSub hF'Q)).2.1
      ext α; constructor <;> intro hα
      · have hp := pair_apply_mem (isFunction_of_isFunc hjInj.1) ((dom_eq_of_isFunc hjInj.1).symm ▸
          hF'Sub hα)
        have ha1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 hp)).2
        obtain ⟨β, hβF, hβa⟩ := hImg.1 _ (hImg'.2 α hα _ ha1 hp)
        exact (hjInj.2 α (hF'Sub hα) β (hFSub hβF) _ ha1 hp hβa).symm ▸ hβF
      · have hp :=
          pair_apply_mem (isFunction_of_isFunc hjInj.1) ((dom_eq_of_isFunc hjInj.1).symm ▸ hFSub hα)
        have ha1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 hp)).2
        obtain ⟨β, hβF', hβa⟩ := hImg'.1 _ (hImg.2 α hα _ ha1 hp)
        exact (hjInj.2 α (hFSub hα) β (hF'Sub hβF') _ ha1 hp hβa).symm ▸ hβF'
    refine ⟨hFunc, fun S₁ hS₁ S₂ hS₂ F _ h1 h2 => ?_⟩
    obtain ⟨_, _, _, _, _, hE1, _, hI1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, _, hI2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    ext a; constructor <;> intro ha
    · obtain ⟨α, hαF, hαa⟩ := hI1.1 a ha
      exact hI2.2 α hαF a (ZFSet.pair_mem_prod.mp (hjInj.1.1 hαa)).2 hαa
    · obtain ⟨α, hαF, hαa⟩ := hI2.1 a ha
      exact hI1.2 α hαF a (ZFSet.pair_mem_prod.mp (hjInj.1.1 hαa)).2 hαa
  have hA'Ant : posetQ.IsAntichain A' := by
    refine ⟨fun F hF => let ⟨S, hSF⟩ := mem_ran.mp hF
        (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hSF)).2,
      fun F₁ hF₁ F₂ hF₂ hNe ⟨F₃, hF₃Q, hLe1, hLe2⟩ => ?_⟩
    obtain ⟨S₁, hSF₁⟩ := mem_ran.mp hF₁
    obtain ⟨S₂, hSF₂⟩ := mem_ran.mp hF₂
    obtain ⟨_, _, hS₁A, _, hF₁Q, hE1, hp₀F₁, hI1⟩ := ZFSet.mem_sep.mp hSF₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, hS₂A, _, hF₂Q, hE2, _, hI2⟩ := ZFSet.mem_sep.mp hSF₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hSub1 : F₁ ⊆ F₃ := by
      obtain ⟨_, _, _, _, _, hEq, hS⟩ := ZFSet.mem_sep.mp (show ZFSet.pair F₃ F₁ ∈ ZFSet.sep _ _ by
        rw [← hLeQEq]; exact hLe1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hS
    have hSub2 : F₂ ⊆ F₃ := by
      obtain ⟨_, _, _, _, _, hEq, hS⟩ := ZFSet.mem_sep.mp (show ZFSet.pair F₃ F₂ ∈ ZFSet.sep _ _ by
        rw [← hLeQEq]; exact hLe2)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hS
    have hSNe : S₁ ≠ S₂ := fun hEq =>
        hNe ((isFunction_of_isFunc hPullInj.1).2 S₁ F₁ F₂ hSF₁ (hEq ▸ hSF₂))
    obtain ⟨S₃, hS₃U, hI3⟩ := hImgMem F₃ hF₃Q (fun _ h => hSub1 (hp₀F₁ h))
    exact hAAnt S₁ hS₁A S₂ hS₂A hSNe ⟨S₃, hS₃U,
      fun a ha => let ⟨α, hαF₁, hαa⟩ := hI1.1 a ha
        hI3.2 α (hSub1 hαF₁) a (ZFSet.pair_mem_prod.mp (hjInj.1.1 hαa)).2 hαa,
      fun a ha => let ⟨α, hαF₂, hαa⟩ := hI2.1 a ha
        hI3.2 α (hSub2 hαF₂) a (ZFSet.pair_mem_prod.mp (hjInj.1.1 hαa)).2 hαa⟩
  exact hasInjectionIn_trans hAM hA'M hW ⟨pull, hPullM, hPullInj⟩ (hQCCC A' hA'M hA'Ant)

/-- **Pure-`CH` CCC Forcing Poset for `OCA(ℵ₁)`** (Todorčević 1989 §8 / Veličković 1992):
under `CHIn M`, given `xEnum : ω₁^M → ω^ω` and symmetric `B ⊆ (ω^{<ω})²` in `M` such that
`ran xEnum` is not `σ`-`K₁`-homogeneous for `B`, there exists a nonempty `U ⊆ [ω₁^M]^{<ω}` in `M`
of `K₀`-homogeneous cliques of distinct values of `xEnum` such that `(U, ⊇)` is ccc and for every
`S ∈ U` and `γ ∈ ω₁^M`, there is `S' ∈ U` extending `S` with some `a ∈ S'` above `γ`. -/
private theorem oca_exists_ccc_hom_subset_of_ch {xEnum B : ZFSet.{u}}
    (hCH : CHIn M) (hxM : xEnum ∈ M) (hBM : B ∈ M)
    (hxFunc : ZFSet.IsFunc (aleph1In M) (omegaFunsIn M) xEnum)
    (hSymm : OCABasisSymm B)
    (hNotSig : ¬ OCASigmaK1HomIn M (ran xEnum) B) :
    ∃ U ∈ M, U ⊆ nsvFinSubsetsIn M (aleph1In M) ∧ (∃ S₀ ∈ U, True) ∧
      (∀ S ∈ U, ∀ a ∈ S, ∀ b ∈ S, a ≠ b →
        apply xEnum a ≠ apply xEnum b ∧ OCAOpenPair B (apply xEnum a) (apply xEnum b)) ∧
      (∀ A ∈ M, A ⊆ U →
        (∀ S₁ ∈ A, ∀ S₂ ∈ A, S₁ ≠ S₂ → ¬ ∃ S₃ ∈ U, S₁ ⊆ S₃ ∧ S₂ ⊆ S₃) →
        IsCountableIn M A) ∧
      ∀ S ∈ U, ∀ γ ∈ aleph1In M, ∃ S' ∈ U, S ⊆ S' ∧ ∃ a ∈ S', γ ∈ a := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFin1M : nsvFinSubsetsIn M (aleph1In M) ∈ M := nsvFinSubsetsIn_mem h1M
  let X := ran xEnum
  have hXM : X ∈ M := ran_mem hxM
  have hXSub : X ⊆ omegaFunsIn M := fun x hx =>
    let ⟨α, hαx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hxFunc.1 hαx)).2
  obtain ⟨idxOf, hIdxM, hIdxInj, hxEnumIdx⟩ := oca_ch_idxOf hxM hxFunc
  obtain ⟨eW, heWM, heWFunc, heWSurj⟩ := oca_ch_enum_cntFinSeqs hCH hXM ⟨idxOf, hIdxM, hIdxInj⟩
  obtain ⟨y, hyM, hyInj, hyAvoid⟩ :=
      oca_build_y_seq hXM hBM ⟨idxOf, hIdxM, hIdxInj⟩ heWM heWFunc hNotSig
  obtain ⟨posetQ, hQbaseEq, hLeQEq, hQCCC⟩ :=
    oca_ch_Qbase_poset hXM hBM hyM hXSub hSymm hyInj heWSurj hyAvoid
  let Qbase := posetQ.P
  have hQbaseM : Qbase ∈ M := posetQ.P_mem
  let j := compFunc (aleph1In M) X (aleph1In M) y idxOf
  have hjM : j ∈ M := compFunc_mem h1M hXM h1M hyM hIdxM
  have hjInj : IsInjection (aleph1In M) (aleph1In M) j :=
    ⟨isFunc_compFunc hyInj.1 hIdxInj.1, fun α₁ hα₁ α₂ hα₂ a ha h1 h2 => by
      obtain ⟨_, _, x₁, hx₁, hα₁x₁, hx₁a⟩ := pair_mem_compFunc.mp h1
      obtain ⟨_, _, x₂, hx₂, hα₂x₂, hx₂a⟩ := pair_mem_compFunc.mp h2
      have hxEq := hIdxInj.2 x₁ hx₁ x₂ hx₂ a ha hx₁a hx₂a
      exact hyInj.2 α₁ hα₁ α₂ hα₂ x₂ hx₂ (hxEq ▸ hα₁x₁) hα₂x₂⟩
  have hjApp : ∀ α ∈ aleph1In M, apply j α = apply idxOf (apply y α) := fun α hα => by
    have h1 := pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ hα)
    have hyX := (ZFSet.pair_mem_prod.mp (hyInj.1.1 h1)).2
    have h2 := pair_apply_mem (isFunction_of_isFunc hIdxInj.1)
      (show apply y α ∈ dom idxOf by rw [dom_eq_of_isFunc hIdxInj.1]; exact hyX)
    have ha1 := (ZFSet.pair_mem_prod.mp (hIdxInj.1.1 h2)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hjInj.1)
      (pair_mem_compFunc.mpr ⟨hα, ha1, apply y α, hyX, h1, h2⟩)
  obtain ⟨p₀, hp₀Q, hp₀Ext⟩ := oca_ch_find_p0 hjM hjInj hQbaseEq (hQbaseEq ▸ hLeQEq) hQCCC
  have hp₀M : p₀ ∈ M := hT hQbaseM hp₀Q
  let IsImg (F S : ZFSet.{u}) : Prop :=
    (∀ a ∈ S, ∃ α ∈ F, ZFSet.pair α a ∈ j) ∧ ∀ α ∈ F, ∀ a ∈ aleph1In M, ZFSet.pair α a ∈ j → a ∈ S
  let U := ZFSet.sep (fun S => ∃ F ∈ Qbase, p₀ ⊆ F ∧ IsImg F S) (nsvFinSubsetsIn M (aleph1In M))
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ F ∈ ρ 1, ρ 2 ⊆ F ∧
          (∀ a ∈ ρ 0, ∃ α ∈ F, ZFSet.pair α a ∈ ρ 3) ∧
          ∀ α ∈ F, ∀ a ∈ ρ 4, ZFSet.pair α a ∈ ρ 3 → a ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and
        ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 6))).and
         (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 6).imp
           (PureDelta0.mem 0 3))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qbase, p₀, j, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        IsImg])
      hFin1M
  have hImgMem : ∀ F ∈ Qbase, p₀ ⊆ F → ∃ S ∈ U, IsImg F S := by
    intro F hFQ hp₀F
    have hFFin := (mem_nsvFinSubsetsIn h1M).mp
      (ZFSet.mem_sep.mp (show F ∈ ZFSet.sep _ _ by rw [← hQbaseEq]; exact hFQ)).1
    let S := ran (restrict j F)
    have hSM : S ∈ M := ran_mem (restrict_mem hjM hFFin.1)
    have hSSub : S ⊆ aleph1In M := fun a ha =>
      let ⟨α, hαa⟩ := mem_ran.mp ha; (ZFSet.pair_mem_prod.mp (hjInj.1.1 (mem_restrict.mp hαa).1)).2
    have hSFin : IsFiniteIn M S := by
      obtain ⟨k, f, hfM, hfBij⟩ := hFFin.2.2
      have hrF : ZFSet.IsFunc F S (restrict j F) :=
        ⟨fun p hp => let ⟨_, α, hαF, a, hE⟩ := mem_restrict.mp hp
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hαF, mem_ran.mpr ⟨α, hE ▸ hp⟩⟩,
          fun α hαF => let ⟨a, hαa, hu⟩ := hjInj.1.2 α (hFFin.2.1 hαF)
            ⟨a, pair_mem_restrict.mpr ⟨hαa, hαF⟩, fun a' ha' => hu a' (pair_mem_restrict.mp ha').1⟩⟩
      have hrInj : IsInjection F S (restrict j F) :=
        ⟨hrF, fun α₁ hα₁ α₂ hα₂ a haS h1 h2 =>
          hjInj.2 α₁ (hFFin.2.1 hα₁) α₂ (hFFin.2.1 hα₂) a (hSSub haS)
            (pair_mem_restrict.mp h1).1 (pair_mem_restrict.mp h2).1⟩
      refine ⟨k, compFunc (zfNat k) F S f (restrict j F),
        compFunc_mem (hT hW (zfNat_mem_omega k)) hFFin.1 hSM hfM (restrict_mem hjM hFFin.1), ?_, ?_⟩
      · refine ⟨isFunc_compFunc hfBij.1.1 hrF, fun i₁ hi₁ i₂ hi₂ a haS h1 h2 => ?_⟩
        obtain ⟨_, _, α₁, hα₁, hi₁α₁, hα₁a⟩ := pair_mem_compFunc.mp h1
        obtain ⟨_, _, α₂, hα₂, hi₂α₂, hα₂a⟩ := pair_mem_compFunc.mp h2
        have hαEq := hrInj.2 α₁ hα₁ α₂ hα₂ a haS hα₁a hα₂a
        exact hfBij.1.2 i₁ hi₁ i₂ hi₂ α₂ hα₂ (hαEq ▸ hi₁α₁) hi₂α₂
      · refine ⟨isFunc_compFunc hfBij.1.1 hrF, fun a haS => ?_⟩
        obtain ⟨α, hαa⟩ := mem_ran.mp haS
        obtain ⟨i, hi, hiα⟩ := hfBij.2.2 α (pair_mem_restrict.mp hαa).2
        exact ⟨i, hi, pair_mem_compFunc.mpr ⟨hi, haS, α, (pair_mem_restrict.mp hαa).2, hiα, hαa⟩⟩
    have hIsImg : IsImg F S :=
      ⟨fun a ha => let ⟨α, hαa⟩ := mem_ran.mp ha
         ⟨α, (pair_mem_restrict.mp hαa).2, (pair_mem_restrict.mp hαa).1⟩,
       fun α hαF a _ hαa => mem_ran.mpr ⟨α, pair_mem_restrict.mpr ⟨hαa, hαF⟩⟩⟩
    exact ⟨S, ZFSet.mem_sep.mpr ⟨(mem_nsvFinSubsetsIn h1M).mpr ⟨hSM, hSSub, hSFin⟩,
      F, hFQ, hp₀F, hIsImg⟩, hIsImg⟩
  obtain ⟨S₀, hS₀U, _⟩ := hImgMem p₀ hp₀Q (fun _ h => h)
  refine ⟨U, hUM, ZFSet.sep_subset, ⟨S₀, hS₀U, trivial⟩,
    fun S hSU a haS b hbS hab => ?_,
    fun A hAM hAU hAAnt => oca_ch_push_ccc hjM hp₀M hAM hjInj
      (fun F hF =>
        (ZFSet.mem_sep.mp (hQbaseEq ▸ hF)).1) (hQbaseEq ▸ hLeQEq) hQCCC rfl hImgMem hAU hAAnt,
    fun S hSU γ hγ1 => ?_⟩
  · obtain ⟨_, F, hFQ, _, hImg1, _⟩ := ZFSet.mem_sep.mp hSU
    obtain ⟨α, hαF, hαa⟩ := hImg1 a haS
    obtain ⟨β, hβF, hβb⟩ := hImg1 b hbS
    have hFQ' := ZFSet.mem_sep.mp (show F ∈ ZFSet.sep _ _ by rw [← hQbaseEq]; exact hFQ)
    have hα1 := ((mem_nsvFinSubsetsIn h1M).mp hFQ'.1).2.1 hαF
    have hβ1 := ((mem_nsvFinSubsetsIn h1M).mp hFQ'.1).2.1 hβF
    have hNe : α ≠ β := fun h => hab ((isFunction_of_isFunc hjInj.1).2 α a b hαa (h ▸ hβb))
    have haEq : a = apply idxOf (apply y α) :=
      (apply_eq_of_mem (isFunction_of_isFunc hjInj.1) hαa).symm.trans (hjApp α hα1)
    have hbEq : b = apply idxOf (apply y β) :=
      (apply_eq_of_mem (isFunction_of_isFunc hjInj.1) hβb).symm.trans (hjApp β hβ1)
    have hyαX : apply y α ∈ X := (ZFSet.pair_mem_prod.mp (hyInj.1.1
      (pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ hα1)))).2
    have hyβX : apply y β ∈ X := (ZFSet.pair_mem_prod.mp (hyInj.1.1
      (pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ hβ1)))).2
    rw [haEq, hbEq, hxEnumIdx _ hyαX, hxEnumIdx _ hyβX]
    refine ⟨fun hEq => hNe (hyInj.2 α hα1 β hβ1 _ hyαX
      (pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸ hα1))
      (hEq ▸ pair_apply_mem (isFunction_of_isFunc hyInj.1) ((dom_eq_of_isFunc hyInj.1).symm ▸
        hβ1))),
      hFQ'.2 α hαF β hβF hNe⟩
  · obtain ⟨_, F, hFQ, hp₀F, hI⟩ := ZFSet.mem_sep.mp hSU
    obtain ⟨F', hF'Q, hFF', δ, hδF', hγLt⟩ := hp₀Ext F hFQ hp₀F γ hγ1
    obtain ⟨S', hS'U, hI'⟩ := hImgMem F' hF'Q (fun _ h => hFF' (hp₀F h))
    have hδ1 := ((mem_nsvFinSubsetsIn h1M).mp
      (ZFSet.mem_sep.mp (show F' ∈ ZFSet.sep _ _ by rw [← hQbaseEq]; exact hF'Q)).1).2.1 hδF'
    have hjp :=
        pair_apply_mem (isFunction_of_isFunc hjInj.1) ((dom_eq_of_isFunc hjInj.1).symm ▸ hδ1)
    exact ⟨S', hS'U, fun a ha => let ⟨α, hαF, hαa⟩ := hI.1 a ha
        hI'.2 α (hFF' hαF) a (ZFSet.pair_mem_prod.mp (hjInj.1.1 hαa)).2 hαa,
      apply j δ, hI'.2 δ hδF' _ (ZFSet.pair_mem_prod.mp (hjInj.1.1 hjp)).2 hjp, hγLt⟩

end Part3CHOCAPoset

/-! ## Part 4: Model 8 (`OCA(ℵ₁) + MA(ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ¬ExistsNSVTower`)
and Full Syntactic ZFC Independence -/

section Part4Model8

/-- For any `α ∈ ω₂^M`, the stage-`α` domain `fsDomain M α` injects into `ω₁^M`. -/
theorem oca_hasInjectionIn_fsDomain_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    HasInjectionIn M (fsDomain M α) (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hαM : α ∈ M := hT h2M hα2
  have hαInj : HasInjectionIn M α (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hα2
  let B := ZFSet.prod α (aleph1In M)
  have hBM : B ∈ M := TransitiveModel.prod_mem hαM h1M
  have hBInj : HasInjectionIn M B (aleph1In M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hαM h1M h1M h1M hαInj (hasInjectionIn_refl h1M))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hFB := finSeqs_mem_of_mem (M := M) hBM
  have hF1 := finSeqs_mem_of_mem (M := M) h1M
  have hDomM := fsDomain_mem (M := M) hαM
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧
      p ∈ fsDomain M α ∧ ((∀ x ∈ p, x ∈ ran s) ∧ ∀ x ∈ ran s, x ∈ p))
    (ZFSet.prod (finSeqs B) (fsDomain M α))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair s p ∧
          (∀ x ∈ p, ∃ k ∈ dom s, ZFSet.pair k x ∈ s) ∧ ∀ x ∈ ran s, x ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_dom 2 (PureDelta0.pair_mem 0 1 3))).and
         (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, fsDomain M α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hFB hDomM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine ⟨fun ⟨s, hs, p, hp, hEq, h1, h2⟩ => ⟨s, p, hEq, hs, hp,
        fun x hx => let ⟨k, _, hkx⟩ := h1 x hx; mem_ran.mpr ⟨k, hkx⟩, h2⟩,
      fun ⟨s, p, hEq, hs, hp, h1, h2⟩ => ⟨s, hs, p, hp, hEq,
        fun x hx => let ⟨k, hkx⟩ := mem_ran.mp (h1 x hx); ⟨k, mem_dom.mpr ⟨x, hkx⟩, hkx⟩, h2⟩⟩
  have hSubSurj : HasSurjectionIn M (dom Φ) (fsDomain M α) := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => by
      obtain ⟨_, s, p, hEq, _, hp, _⟩ := ZFSet.mem_sep.mp hpr
      exact hEq ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨p, hEq ▸ hpr⟩, hp⟩, fun s hs => ?_⟩,
      fun p hp => ?_⟩
    · obtain ⟨p, hsp⟩ := mem_dom.mp hs
      obtain ⟨_, _, _, hEq, _, _, h1, h2⟩ := ZFSet.mem_sep.mp hsp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      refine ⟨p, hsp, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, hEq', _, _, h1', h2'⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      exact ZFSet.ext fun x => ⟨fun hx => h2 x (h1' x hx), fun hx => h2' x (h1 x hx)⟩
    · obtain ⟨hpM, hpSub, hpFunc, hdomFin⟩ := (mem_fsDomain hαM).mp hp
      obtain ⟨k, f, hfM, hfBij⟩ := hdomFin
      let s := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ β ∈ dom p,
          ZFSet.pair i β ∈ f ∧ pr = ZFSet.pair i (ZFSet.pair β (apply p β)))
        (ZFSet.prod (zfNat.{u} k) B)
      have hsF : ZFSet.IsFunc (zfNat.{u} k) B s := by
        refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
        obtain ⟨β, hiβ, _⟩ := hfBij.1.1.2 i hi
        have hβdom := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hiβ)).2
        have hβp := pair_apply_mem hpFunc hβdom
        have hβB : ZFSet.pair β (apply p β) ∈ B := hpSub hβp
        refine ⟨ZFSet.pair β (apply p β), ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hβB⟩, i, hi, β, hβdom, hiβ, rfl⟩, fun v hv => ?_⟩
        obtain ⟨_, _, _, β', _, hiβ', hEq⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [(isFunction_of_isFunc hfBij.1.1).2 i β' β hiβ' hiβ]
      have hsIn : s ∈ finSeqs B := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, hsF⟩
      have hRanEq : ∀ x, x ∈ p ↔ x ∈ ran s := fun x => by
        rw [mem_ran]; constructor
        · intro hxp
          obtain ⟨β, hβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hxp)
          have hβdom : β ∈ dom p := mem_dom.mpr ⟨ξ, hxp⟩
          obtain ⟨i, hi, hiβ⟩ := hfBij.2.2 β hβdom
          have hξEq : ξ = apply p β := (apply_eq_of_mem hpFunc hxp).symm
          exact ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hpSub hxp⟩,
            i, hi, β, hβdom, hiβ, hξEq ▸ rfl⟩⟩
        · rintro ⟨i, his⟩
          obtain ⟨_, _, _, β, hβdom, _, hEq⟩ := ZFSet.mem_sep.mp his
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact pair_apply_mem hpFunc hβdom
      have hsp : ZFSet.pair s p ∈ Φ := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hsIn, hp⟩, s, p, rfl, hsIn, hp,
         fun x hx => (hRanEq x).mp hx, fun x hx => (hRanEq x).mpr hx⟩
      exact ⟨s, mem_dom.mpr ⟨p, hsp⟩, hsp⟩
  have hDomΦM : dom Φ ∈ M := dom_mem hΦM
  have hDomΦSub : dom Φ ⊆ finSeqs B := fun s hs =>
    let ⟨_, hsp⟩ := mem_dom.mp hs; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hsp)).1
  exact hasInjectionIn_trans hDomM hDomΦM h1M
    (hasInjectionIn_of_hasSurjectionIn hDomM hDomΦM hSubSurj)
    (hasInjectionIn_trans hDomΦM hFB h1M (hasInjectionIn_of_subset hDomΦM hDomΦSub)
      (hasInjectionIn_trans hFB hF1 h1M (hasInjectionIn_finSeqs_map hBM h1M hBInj)
        (hasInjectionIn_finSeqs_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hF1)))

/-- **Stage-`α` CH preservation**: over a CTM `M ⊨ GCH`, every proper initial stage `α ∈ ω₂^M`
of `fsIterPoset` forces `CHIn` (since `|fsDomain M α| ≤ ℵ₁` and `fsIterPoset α` is ccc). -/
private theorem oca_fsIter_stage_chIn (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {book α : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) {Gα : Set ZFSet.{u}}
    (hGα : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) Gα) :
    CHIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) hGα).carrier := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  let MGα := (M.extend Pα hGα).carrier
  obtain ⟨fW, hfWM, hfWInj, hFWM⟩ : ∃ fW ∈ M.carrier,
      IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega.{u} (antichainsIn M.carrier Pα))
        (aleph1In M.carrier) fW ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega.{u} (antichainsIn M.carrier Pα) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
    have hPαInj : HasInjectionIn M.carrier Pα.P (aleph1In M.carrier) :=
      oca_hasInjectionIn_fsDomain_aleph1 hα2
    have hAntSub : antichainsIn M.carrier Pα ⊆ cntSubsetsIn M.carrier Pα.P := fun A hA => by
      obtain ⟨hAM, hAAnt⟩ := (mem_antichainsIn Pα).mp hA
      exact (mem_cntSubsetsIn Pα.P_mem).mpr ⟨hAM, hAAnt.1, hCCCα A hAM hAAnt⟩
    have hAntInj : HasInjectionIn M.carrier (antichainsIn M.carrier Pα) (aleph1In M.carrier) :=
      hasInjectionIn_trans (antichainsIn_mem Pα) (cntSubsetsIn_mem Pα.P_mem) aleph1In_mem
        (hasInjectionIn_of_subset (antichainsIn_mem Pα) hAntSub)
        (oca_ch_cntSubsets_inj hCH Pα.P_mem hPαInj)
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem Pα)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph1In_mem) aleph1In_mem
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem Pα)
        aleph1In_mem hAntInj)
      (oca_ch_funs_omega_aleph1_inj hCH)
    exact ⟨fW, hfWM, hfWInj, hFWM⟩
  have h1Eq : aleph1In MGα = aleph1In M.carrier := ccc_aleph1In_eq M Pα hCCCα hGα
  have hPowInj := ccc_powersetIn_injects_funsIn_antichains M Pα hGα
    (TransitiveModel.omega_mem (M := M.carrier))
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  rw [CHIn, h1Eq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (subset_genericExtension Pα hGα.toIsFilter.one_mem hFWM)
    (subset_genericExtension Pα hGα.toIsFilter.one_mem aleph1In_mem)
    hPowInj ⟨fW, subset_genericExtension Pα hGα.toIsFilter.one_mem hfWM, hfWInj⟩

/-- Absoluteness of `[ω₁]^{<ω}` between a ground model `M` and a ccc generic extension `N ⊇ M`
with `aleph1In N = aleph1In M`. -/
theorem oca_nsvFinSubsetsIn_eq {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hMN : ∀ x ∈ M, x ∈ N) (h1Eq : aleph1In N = aleph1In M) :
    nsvFinSubsetsIn N (aleph1In N) = nsvFinSubsetsIn M (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1N : aleph1In N ∈ N := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFinAbs : ∀ (k : ℕ) (S : ZFSet.{u}), S ⊆ aleph1In M →
      (∃ f, IsBijection (zfNat k) S f) → S ∈ M ∧ IsFiniteIn M S := by
    intro k
    induction k with
    | zero =>
      intro S _ ⟨f, hf⟩
      have hSE : S = ∅ := ZFSet.ext fun x =>
        ⟨fun hx => let ⟨i, hi, _⟩ := hf.2.2 x hx; (ZFSet.notMem_empty i hi).elim,
         fun hx => (ZFSet.notMem_empty x hx).elim⟩
      subst hSE; exact ⟨TransitiveModel.empty_mem M, isFiniteIn_empty⟩
    | succ k ih =>
      intro S hSSub ⟨f, hf⟩
      have hkIn : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
      have hkp :=
          pair_apply_mem (isFunction_of_isFunc hf.1.1) ((dom_eq_of_isFunc hf.1.1).symm ▸ hkIn)
      set a := apply f (zfNat k)
      have haS : a ∈ S := (ZFSet.pair_mem_prod.mp (hf.1.1.1 hkp)).2
      have haM : a ∈ M := hT h1M (hSSub haS)
      let S' := S \ ({a} : ZFSet.{u})
      let f' := restrict f (zfNat k)
      have hf'F : ZFSet.IsFunc (zfNat k) S' f' := by
        refine ⟨fun p hp => ?_, fun i hi => ?_⟩
        · obtain ⟨hpf, i, hi, x, rfl⟩ := mem_restrict.mp hp
          have hxS := (ZFSet.pair_mem_prod.mp (hf.1.1.1 hpf)).2
          have hi1 : i ∈ zfNat.{u} (k + 1) :=
            let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hi
            hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht)
          have hxa : x ≠ a := fun hEq => by
            have hiEq := hf.1.2 i hi1 (zfNat k) hkIn a haS (hEq ▸ hpf) hkp
            exact Nat.lt_irrefl k (zfNat_mem_iff.mp (hiEq ▸ hi))
          exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hxS, fun h =>
              hxa (ZFSet.mem_singleton.mp h)⟩⟩
        · have hi1 : i ∈ zfNat.{u} (k + 1) :=
            let ⟨t, ht, hE⟩ := oca_mem_zfNat_iff.mp hi
            hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht)
          obtain ⟨x, hix, hu⟩ := hf.1.1.2 i hi1
          exact ⟨x, pair_mem_restrict.mpr ⟨hix, hi⟩, fun x' hx' =>
              hu x' (pair_mem_restrict.mp hx').1⟩
      have hf'Bij : IsBijection (zfNat k) S' f' :=
        ⟨⟨hf'F, fun i₁ hi₁ i₂ hi₂ x hxS' h1 h2 =>
          hf.1.2 i₁ (let ⟨t, ht, hE⟩ :=
            oca_mem_zfNat_iff.mp hi₁; hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht))
            i₂ (let ⟨t, ht, hE⟩ :=
              oca_mem_zfNat_iff.mp hi₂; hE ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt ht))
            x (ZFSet.mem_sdiff.mp hxS').1 (pair_mem_restrict.mp h1).1 (pair_mem_restrict.mp h2).1⟩,
         ⟨hf'F, fun x hxS' => by
          obtain ⟨hxS, hxa⟩ := ZFSet.mem_sdiff.mp hxS'
          obtain ⟨i, hi1, hix⟩ := hf.2.2 x hxS
          obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hi1
          have htk : t < k := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp ht) fun hEq =>
            hxa (ZFSet.mem_singleton.mpr ((isFunction_of_isFunc hf.1.1).2 (zfNat k) x a (hEq ▸
              hix) hkp))
          exact ⟨zfNat t, zfNat_mem_iff.mpr htk, pair_mem_restrict.mpr ⟨hix,
              zfNat_mem_iff.mpr htk⟩⟩⟩⟩
      obtain ⟨hS'M, hS'Fin⟩ := ih S' (fun _ hx => hSSub (ZFSet.mem_sdiff.mp hx).1) ⟨f', hf'Bij⟩
      have hSEq : S = insert a S' := ZFSet.ext fun x => by
        rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hxS => by
            by_cases h : x = a
            · exact Or.inl h
            · exact Or.inr ⟨hxS, h⟩,
          fun h => h.elim (fun he => he ▸ haS) And.left⟩
      rw [hSEq]
      exact ⟨TransitiveModel.insert_mem haM hS'M, isFiniteIn_insert haM hS'M hS'Fin⟩
  ext S; rw [mem_nsvFinSubsetsIn h1N, mem_nsvFinSubsetsIn h1M, h1Eq]
  constructor
  · rintro ⟨_, hSub, k, f, _, hfBij⟩
    obtain ⟨hSM, hSFin⟩ := hFinAbs k S hSub ⟨f, hfBij⟩
    exact ⟨hSM, hSub, hSFin⟩
  · rintro ⟨hSM, hSub, k, f, hfM, hfBij⟩
    exact ⟨hMN S hSM, hSub, k, f, hMN f hfM, hfBij⟩

/-- Nice `fsIterPoset`-names for sequences `x : ω₁^M → ω^ω` (coded as subsets of `ω₁ × (ω × ω)`). -/
def ocaNiceX (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
    (cntSubsetsIn M (fsDomain M (aleph2In M)))

/-- Nice `fsIterPoset`-names for bases `B ⊆ (ω^{<ω}) × (ω^{<ω})`. -/
def ocaNiceB (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
    (cntSubsetsIn M (fsDomain M (aleph2In M)))

/-- Space of OCA bookkeeping triples `(p₁, (τ_X, τ_B))` over `fsDomain M ω₂^M`. -/
def ocaInstSpace (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (fsDomain M (aleph2In M)) (ZFSet.prod (ocaNiceX M) (ocaNiceB M))

private theorem ocaNiceX_mem {M : Set ZFSet.{u}} [TransitiveModel M] : ocaNiceX M ∈ M :=
  TransitiveModel.funsIn_mem
    (TransitiveModel.prod_mem aleph1In_mem
      (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem))
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))

private theorem ocaNiceB_mem {M : Set ZFSet.{u}} [TransitiveModel M] : ocaNiceB M ∈ M :=
  TransitiveModel.funsIn_mem
    (TransitiveModel.prod_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)
      (finSeqs_mem_of_mem TransitiveModel.omega_mem))
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))

private theorem ocaInstSpace_mem {M : Set ZFSet.{u}} [TransitiveModel M] : ocaInstSpace M ∈ M :=
  TransitiveModel.prod_mem (fsDomain_mem aleph2In_mem)
    (TransitiveModel.prod_mem ocaNiceX_mem ocaNiceB_mem)

/-- Ground-model `GCH` bookkeeping data for Model 8:
1. A surjection `eFin : ω₁^M ↠ [ω₁^M]^{<ω}` with `apply eFin ∅ = ∅`.
2. A surjection `enumPair : ω₂^M ↠ fsCntFuns M × fsNicePreorders M`.
3. A 2-way partition `tag : ω₂^M → {0, 1}`, an MA book `maBook : ω₂^M → fsNicePreorders M`,
   and an OCA book `ocaBook : ω₂^M → ocaInstSpace M`, each hitting every target cofinally in `ω₂^M`
   on its respective half. -/
private theorem oca_surj_of_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {A κ a₀ f : ZFSet.{u}} (hAM : A ∈ M) (hκM : κ ∈ M) (ha₀ : a₀ ∈ A)
    (hfM : f ∈ M) (hfInj : IsInjection A κ f) :
    ∃ s ∈ M, ZFSet.IsFunc κ A s ∧ (∀ a ∈ A, ∀ γ ∈ κ, ZFSet.pair a γ ∈ f → ZFSet.pair γ a ∈ s) ∧
      (∀ a ∈ A, ∃ γ ∈ κ, apply s γ = a) := by
  have hT := TransitiveModel.trans (M := M)
  let s := ZFSet.sep (fun pr => ∃ γ ∈ κ, ∃ a ∈ A, pr = ZFSet.pair γ a ∧
      (ZFSet.pair a γ ∈ f ∨ (a = a₀ ∧ ∀ a' ∈ A, ZFSet.pair a' γ ∉ f))) (ZFSet.prod κ A)
  have hsM : s ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair γ a ∧
          (ZFSet.pair a γ ∈ ρ 3 ∨ (a = ρ 4 ∧ ∀ a' ∈ ρ 2, ZFSet.pair a' γ ∉ ρ 3))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.eq 0 6).and (PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [κ, A, f, a₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hκM
      · exact hAM
      · exact hfM
      · exact hT hAM ha₀)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hκM hAM)
  have hsF : ZFSet.IsFunc κ A s := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    by_cases hHit : ∃ a ∈ A, ZFSet.pair a γ ∈ f
    · obtain ⟨a, haA, haf⟩ := hHit
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, haA⟩,
        γ, hγ, a, haA, rfl, Or.inl haf⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, ha'A, hEq, hC⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ha'f | ⟨_, hN⟩
      · exact hfInj.2 a' ha'A a haA γ hγ ha'f haf
      · exact (hN a haA haf).elim
    · push Not at hHit
      refine ⟨a₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, ha₀⟩,
        γ, hγ, a₀, ha₀, rfl, Or.inr ⟨rfl, hHit⟩⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, ha'A, hEq, hC⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ha'f | ⟨hE, _⟩
      · exact (hHit a' ha'A ha'f).elim
      · exact hE
  refine ⟨s, hsM, hsF,
    fun a haA γ hγ haγ => ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, haA⟩, γ, hγ, a, haA, rfl, Or.inl haγ⟩,
    fun a haA => ?_⟩
  obtain ⟨γ, haγ, _⟩ := hfInj.1.2 a haA
  have hγ := (ZFSet.pair_mem_prod.mp (hfInj.1.1 haγ)).2
  exact ⟨γ, hγ, apply_eq_of_mem (isFunction_of_isFunc hsF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, haA⟩, γ, hγ, a, haA, rfl, Or.inl haγ⟩)⟩

theorem oca_book_eFin {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ eFin ∈ M, ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin ∧
      apply eFin ∅ = ∅ ∧
      ∀ S ∈ nsvFinSubsetsIn M (aleph1In M), ∃ ξ ∈ aleph1In M, apply eFin ξ = S := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFin1M := nsvFinSubsetsIn_mem (M := M) h1M
  have hEmptyFin : (∅ : ZFSet.{u}) ∈ nsvFinSubsetsIn M (aleph1In M) :=
    (mem_nsvFinSubsetsIn h1M).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
  have hFin1Inj : HasInjectionIn M (nsvFinSubsetsIn M (aleph1In M)) (aleph1In M) := by
    have hF1 := finSeqs_mem_of_mem (M := M) h1M
    let Φ := ZFSet.sep (fun pr => ∃ s S, pr = ZFSet.pair s S ∧ s ∈ finSeqs (aleph1In M) ∧
        S ∈ nsvFinSubsetsIn M (aleph1In M) ∧ (∀ x ∈ S, x ∈ ran s) ∧ ∀ x ∈ ran s, x ∈ S)
      (ZFSet.prod (finSeqs (aleph1In M)) (nsvFinSubsetsIn M (aleph1In M)))
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair s S ∧
            (∀ x ∈ S, ∃ k ∈ dom s, ZFSet.pair k x ∈ s) ∧ ∀ x ∈ ran s, x ∈ S) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex_dom 2 (PureDelta0.pair_mem 0 1 3))).and
           (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [finSeqs (aleph1In M), nsvFinSubsetsIn M (aleph1In M)]
        (fun z hz => by simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                        rcases hz with rfl | rfl <;> assumption)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem hF1 hFin1M)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨s, hs, S, hS, hEq, h1, h2⟩ => ⟨s, S, hEq, hs, hS,
          fun x hx => let ⟨k, _, hkx⟩ := h1 x hx; mem_ran.mpr ⟨k, hkx⟩, h2⟩,
        fun ⟨s, S, hEq, hs, hS, h1, h2⟩ => ⟨s, hs, S, hS, hEq,
          fun x hx => let ⟨k, hkx⟩ := mem_ran.mp (h1 x hx); ⟨k, mem_dom.mpr ⟨x, hkx⟩, hkx⟩, h2⟩⟩
    have hSurj : HasSurjectionIn M (finSeqs (aleph1In M)) (nsvFinSubsetsIn M (aleph1In M)) := by
      refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun S hS => ?_⟩
      · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
        have hsM := hT hF1 hs
        have hRanM : ran s ∈ M := ran_mem hsM
        have hRanSub : ran s ⊆ aleph1In M := fun x hx =>
          let ⟨i, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2
        have hRanFin : IsFiniteIn M (ran s) := by
          have hS' : HasSurjectionIn M (zfNat k) (ran s) :=
            ⟨s, hsM, ⟨fun p hp => let ⟨i, hi, x, _, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hp⟩⟩, hsF.2⟩,
             fun x hx => let ⟨i, hix⟩ := mem_ran.mp hx
               ⟨i, (ZFSet.pair_mem_prod.mp (hsF.1 hix)).1, hix⟩⟩
          exact isFiniteIn_of_hasInjectionIn_zfNat hRanM
            (hasInjectionIn_of_hasSurjectionIn hRanM (hT hW (zfNat_mem_omega k)) hS')
        have hRanIn : ran s ∈ nsvFinSubsetsIn M (aleph1In M) :=
          (mem_nsvFinSubsetsIn h1M).mpr ⟨hRanM, hRanSub, hRanFin⟩
        refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩,
          s, ran s, rfl, hs, hRanIn, fun _ h => h, fun _ h => h⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, hEq, _, _, h1, h2⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
      · obtain ⟨_, hSSub, k, f, _, hfBij⟩ := (mem_nsvFinSubsetsIn h1M).mp hS
        have hfIn : f ∈ finSeqs (aleph1In M) := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k,
          ⟨fun p hp => let ⟨i, hi, x, hx, hE⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hp)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hSSub hx⟩, hfBij.1.1.2⟩⟩
        have hRanEq : ∀ x, x ∈ S ↔ x ∈ ran f := fun x =>
          ⟨fun hx => let ⟨i, _, hix⟩ := hfBij.2.2 x hx; mem_ran.mpr ⟨i, hix⟩,
           fun hx => let ⟨i, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hix)).2⟩
        exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hS⟩,
          f, S, rfl, hfIn, hS, fun x hx => (hRanEq x).mp hx, fun x hx => (hRanEq x).mpr hx⟩⟩
    exact hasInjectionIn_trans hFin1M hF1 h1M (hasInjectionIn_of_hasSurjectionIn hFin1M hF1 hSurj)
      (hasInjectionIn_finSeqs_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hF1)
  obtain ⟨fFin1, hfFin1M, hfFin1Inj⟩ := hFin1Inj
  obtain ⟨eFin₀, heFin₀M, heFin₀F, _, heFin₀Surj⟩ :=
    oca_surj_of_inj hFin1M h1M hEmptyFin hfFin1M hfFin1Inj
  obtain ⟨ξ₀, hξ₀1, hξ₀Eq⟩ := heFin₀Surj ∅ hEmptyFin
  let eFin := ZFSet.sep (fun p => ∃ ξ ∈ aleph1In M, ∃ S ∈ nsvFinSubsetsIn M (aleph1In M),
      p = ZFSet.pair ξ S ∧
      ((ξ = ∅ ∧ S = ∅) ∨ (ξ = ξ₀ ∧ ξ ≠ ∅ ∧ ZFSet.pair ∅ S ∈ eFin₀) ∨
        (ξ ≠ ∅ ∧ ξ ≠ ξ₀ ∧ ZFSet.pair ξ S ∈ eFin₀)))
    (ZFSet.prod (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)))
  have heFinM : eFin ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧
          ((ξ = ∅ ∧ S = ∅) ∨ (ξ = ρ 3 ∧ ξ ≠ ∅ ∧ ZFSet.pair (ρ 4) S ∈ ρ 5) ∨
            (ξ ≠ ∅ ∧ ξ ≠ ρ 3 ∧ ZFSet.pair ξ S ∈ ρ 5))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.isEmpty 1).and (PureDelta0.isEmpty 0)).or
         (((PureDelta0.eq 1 5).and ((PureDelta0.isEmpty 1).not.and
             (PureDelta0.pair_mem 6 0 7))).or
          ((PureDelta0.isEmpty 1).not.and ((PureDelta0.eq 1 5).not.and
             (PureDelta0.pair_mem 1 0 7)))))))
    have hD1 := hRaw.toDefinable1 (M :=
        M) [aleph1In M, nsvFinSubsetsIn M (aleph1In M), ξ₀, ∅, eFin₀]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hFin1M
        · exact hT h1M hξ₀1
        · exact TransitiveModel.empty_mem M
        · exact heFin₀M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hFin1M)
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have heFinF : ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases h0 : ξ = ∅
    · subst h0
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, hEmptyFin⟩,
        ∅, h01, ∅, hEmptyFin, rfl, Or.inl ⟨rfl, rfl⟩⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨_, hE⟩ | ⟨_, hNe, _⟩ | ⟨hNe, _, _⟩
      · exact hE
      · exact (hNe rfl).elim
      · exact (hNe rfl).elim
    · by_cases h1 : ξ = ξ₀
      · subst h1
        obtain ⟨S, h0S, hu⟩ := heFin₀F.2 ∅ h01
        have hSIn := (ZFSet.pair_mem_prod.mp (heFin₀F.1 h0S)).2
        refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hSIn⟩,
          ξ, hξ, S, hSIn, rfl, Or.inr (Or.inl ⟨rfl, h0, h0S⟩)⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hC with ⟨hE, _⟩ | ⟨_, _, h0S'⟩ | ⟨_, hNe, _⟩
        · exact (h0 hE).elim
        · exact hu S' h0S'
        · exact (hNe rfl).elim
      · obtain ⟨S, hξS, hu⟩ := heFin₀F.2 ξ hξ
        have hSIn := (ZFSet.pair_mem_prod.mp (heFin₀F.1 hξS)).2
        refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hSIn⟩,
          ξ, hξ, S, hSIn, rfl, Or.inr (Or.inr ⟨h0, h1, hξS⟩)⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hC with ⟨hE, _⟩ | ⟨hE, _, _⟩ | ⟨_, _, hξS'⟩
        · exact (h0 hE).elim
        · exact (h1 hE).elim
        · exact hu S' hξS'
  have heFin0 : apply eFin ∅ = ∅ := apply_eq_of_mem (isFunction_of_isFunc heFinF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, hEmptyFin⟩,
      ∅, h01, ∅, hEmptyFin, rfl, Or.inl ⟨rfl, rfl⟩⟩)
  refine ⟨eFin, heFinM, heFinF, heFin0, fun S hS => ?_⟩
  by_cases hSE : S = ∅
  · exact ⟨∅, h01, hSE.symm ▸ heFin0⟩
  · obtain ⟨ξ, hξ1, hξS⟩ := heFin₀Surj S hS
    have hξNe0 : ξ ≠ ξ₀ := fun h => hSE (hξS.symm.trans ((h ▸ hξ₀Eq)))
    have hpr := hξS ▸ pair_apply_mem (isFunction_of_isFunc heFin₀F)
      ((dom_eq_of_isFunc heFin₀F).symm ▸ hξ1)
    by_cases h0 : ξ = ∅
    · subst h0
      exact ⟨ξ₀, hξ₀1, apply_eq_of_mem (isFunction_of_isFunc heFinF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀1, hS⟩,
          ξ₀, hξ₀1, S, hS, rfl, Or.inr (Or.inl ⟨rfl, hξNe0.symm, hpr⟩)⟩)⟩
    · exact ⟨ξ, hξ1, apply_eq_of_mem (isFunction_of_isFunc heFinF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hS⟩,
          ξ, hξ1, S, hS, rfl, Or.inr (Or.inr ⟨h0, hξNe0, hpr⟩)⟩)⟩

theorem oca_book_surjections {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M) :
    (∃ enumPair ∈ M, ZFSet.IsFunc (aleph2In M)
        (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)) enumPair ∧
      ∀ pr ∈ ZFSet.prod (fsCntFuns M) (fsNicePreorders M),
        ∃ γ ∈ aleph2In M, apply enumPair γ = pr) ∧
    (∃ sMA ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) sMA ∧
      ∀ F ∈ fsNicePreorders M, ∃ β ∈ aleph2In M, apply sMA β = F) ∧
    (∃ sOCA ∈ M, ZFSet.IsFunc (aleph2In M) (ocaInstSpace M) sOCA ∧
      ∀ I ∈ ocaInstSpace M, ∃ β ∈ aleph2In M, apply sOCA β = I) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hCntP2M := cntSubsetsIn_mem (M := M) (fsDomain_mem h2M)
  have hCntP2Inj : HasInjectionIn M (cntSubsetsIn M (fsDomain M (aleph2In M))) (aleph2In M) :=
    hasInjectionIn_cntSubsets_aleph2_of_gch hGCH (fsDomain_mem h2M) (empty_mem_fsDomain h2M)
      hasInjectionIn_fsDomain_aleph2
  have hCntFunsInj : HasInjectionIn M (fsCntFuns M) (aleph2In M) :=
    hasInjectionIn_trans fsCntFuns_mem (TransitiveModel.funsIn_mem h1M h2M) h2M
      (hasInjectionIn_funsIn_of_codomain h1M hCntP2M h2M hCntP2Inj)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
  have hNicePreInj : HasInjectionIn M (fsNicePreorders M) (aleph2In M) :=
    hasInjectionIn_fsNicePreorders_aleph2_of_gch hGCH
  have hPairInj : HasInjectionIn M (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem fsCntFuns_mem fsNicePreorders_mem)
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map fsCntFuns_mem fsNicePreorders_mem h2M h2M hCntFunsInj hNicePreInj)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hEmptyCnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
    (mem_cntSubsetsIn (fsDomain_mem h2M)).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨∅, TransitiveModel.empty_mem M,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  have hConstMem : ∀ {D : ZFSet.{u}}, D ∈ M →
      ZFSet.prod D ({∅} : ZFSet.{u}) ∈ TransitiveModel.funsIn M D
        (cntSubsetsIn M (fsDomain M (aleph2In M))) := fun {D} hDM =>
    (TransitiveModel.mem_funsIn hDM hCntP2M).mpr
      ⟨TransitiveModel.prod_mem hDM (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => let ⟨d, hd, v, hv, hE⟩ := ZFSet.mem_prod.mp hp
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hd, (ZFSet.mem_singleton.mp hv) ▸ hEmptyCnt⟩,
       fun d hd => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.mem_singleton.mpr rfl⟩,
         fun v hv => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hv).2⟩⟩
  have hPair0 : ZFSet.pair (ZFSet.prod (aleph1In M) ({∅} : ZFSet.{u}))
      (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ({∅} : ZFSet.{u})) ∈
      ZFSet.prod (fsCntFuns M) (fsNicePreorders M) :=
    ZFSet.pair_mem_prod.mpr ⟨hConstMem h1M, hConstMem (TransitiveModel.prod_mem h1M h1M)⟩
  obtain ⟨fPair, hfPairM, hfPairInj⟩ := hPairInj
  obtain ⟨enumPair, hEnumPairM, hEnumPairF, _, hEnumPairSurj⟩ :=
    oca_surj_of_inj (TransitiveModel.prod_mem fsCntFuns_mem fsNicePreorders_mem) h2M hPair0
      hfPairM hfPairInj
  have hW2M := TransitiveModel.prod_mem hW hW
  have h1W2M := TransitiveModel.prod_mem h1M hW2M
  have h1W2Inj : HasInjectionIn M (ZFSet.prod (aleph1In M)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (aleph1In M) :=
    hasInjectionIn_trans h1W2M (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hW2M h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_trans hW2M hW h1M hasInjectionIn_omega_prod_omega
          (hasInjectionIn_of_subset hW omega_subset_aleph1In)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hNiceXInj : HasInjectionIn M (ocaNiceX M) (aleph2In M) :=
    hasInjectionIn_trans ocaNiceX_mem (TransitiveModel.funsIn_mem h1M hCntP2M) h2M
      (hasInjectionIn_funsIn_of_domain_inj h1W2M h1M hCntP2M hEmptyCnt h1W2Inj)
      hCntFunsInj
  have hFS2M := TransitiveModel.prod_mem hFS hFS
  have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
  have hFS2Inj : HasInjectionIn M (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
      ZFSet.omega.{u} := isCountableIn_prod hFS hFS hFSCnt hFSCnt
  have hNiceBInj : HasInjectionIn M (ocaNiceB M) (aleph2In M) :=
    hasInjectionIn_trans ocaNiceB_mem (TransitiveModel.funsIn_mem hW hCntP2M) h2M
      (hasInjectionIn_funsIn_of_domain_inj hFS2M hW hCntP2M hEmptyCnt hFS2Inj)
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hCntP2M)
        (TransitiveModel.funsIn_mem hW h2M) h2M
        (hasInjectionIn_funsIn_of_codomain hW hCntP2M h2M hCntP2Inj)
        (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH))
  have hInstInj : HasInjectionIn M (ocaInstSpace M) (aleph2In M) :=
    hasInjectionIn_trans ocaInstSpace_mem (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map (fsDomain_mem h2M)
        (TransitiveModel.prod_mem ocaNiceX_mem ocaNiceB_mem)
        h2M h2M hasInjectionIn_fsDomain_aleph2
        (hasInjectionIn_trans (TransitiveModel.prod_mem ocaNiceX_mem ocaNiceB_mem)
          (TransitiveModel.prod_mem h2M h2M) h2M
          (hasInjectionIn_prod_map ocaNiceX_mem ocaNiceB_mem h2M h2M hNiceXInj hNiceBInj)
          (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hInst0 : ZFSet.pair ∅ (ZFSet.pair (ZFSet.prod (ZFSet.prod (aleph1In M)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) ({∅} : ZFSet.{u}))
      (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
        ({∅} : ZFSet.{u}))) ∈ ocaInstSpace M :=
    ZFSet.pair_mem_prod.mpr ⟨empty_mem_fsDomain h2M,
      ZFSet.pair_mem_prod.mpr ⟨hConstMem h1W2M, hConstMem hFS2M⟩⟩
  obtain ⟨fMA, hfMAM, hfMAInj⟩ := hNicePreInj
  obtain ⟨sMA, hsMAM, hsMAF, _, hsMASurj⟩ :=
    oca_surj_of_inj fsNicePreorders_mem h2M (hConstMem (TransitiveModel.prod_mem h1M h1M))
      hfMAM hfMAInj
  obtain ⟨fOCA, hfOCAM, hfOCAInj⟩ := hInstInj
  obtain ⟨sOCA, hsOCAM, hsOCAF, _, hsOCASurj⟩ :=
    oca_surj_of_inj ocaInstSpace_mem h2M hInst0 hfOCAM hfOCAInj
  exact ⟨⟨enumPair, hEnumPairM, hEnumPairF, hEnumPairSurj⟩,
    ⟨sMA, hsMAM, hsMAF, hsMASurj⟩, ⟨sOCA, hsOCAM, hsOCAF, hsOCASurj⟩⟩

private theorem oca_book_proj_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {dec sMA sOCA : ZFSet.{u}} (hDecM : dec ∈ M) (hsMAM : sMA ∈ M) (hsOCAM : sOCA ∈ M)
    (hDecF : ZFSet.IsFunc (aleph2In M)
      (ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2))) dec)
    (hsMAF : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) sMA)
    (hsOCAF : ZFSet.IsFunc (aleph2In M) (ocaInstSpace M) sOCA) :
    let tag := ZFSet.sep (fun p => ∃ α ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair α b ∧
      ∃ δ ∈ aleph2In M, ∃ β ∈ aleph2In M, ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec)
      (ZFSet.prod (aleph2In M) (zfNat.{u} 2))
    let maBook := ZFSet.sep (fun p =>
        ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M, p = ZFSet.pair α F ∧
      ∃ δ ∈ aleph2In M, ∃ β ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec ∧ ZFSet.pair β F ∈ sMA)
      (ZFSet.prod (aleph2In M) (fsNicePreorders M))
    let ocaBook := ZFSet.sep (fun p => ∃ α ∈ aleph2In M, ∃ I ∈ ocaInstSpace M, p = ZFSet.pair α I ∧
      ∃ δ ∈ aleph2In M, ∃ β ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec ∧ ZFSet.pair β I ∈ sOCA)
      (ZFSet.prod (aleph2In M) (ocaInstSpace M))
    tag ∈ M ∧ ZFSet.IsFunc (aleph2In M) (zfNat.{u} 2) tag ∧
    maBook ∈ M ∧ ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) maBook ∧
    ocaBook ∈ M ∧ ZFSet.IsFunc (aleph2In M) (ocaInstSpace M) ocaBook := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h2M' := hT hW (zfNat_mem_omega 2)
  have hTriM2 := TransitiveModel.prod_mem h2M h2M'
  have hTriM := TransitiveModel.prod_mem h2M hTriM2
  have hProjBook : ∀ {C s : ZFSet.{u}}, C ∈ M → s ∈ M → ZFSet.IsFunc (aleph2In M) C s →
      let B := ZFSet.sep (fun p => ∃ α ∈ aleph2In M, ∃ x ∈ C, p = ZFSet.pair α x ∧
        ∃ δ ∈ aleph2In M, ∃ β ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
          ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec ∧ ZFSet.pair β x ∈ s)
        (ZFSet.prod (aleph2In M) C)
      B ∈ M ∧ ZFSet.IsFunc (aleph2In M) C B := by
    intro C s hCM hsM hsF
    refine ⟨?_, ZFSet.sep_subset, fun α hα => ?_⟩
    · have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair α x ∧
            ∃ δ ∈ ρ 1, ∃ β ∈ ρ 1, ∃ b ∈ ρ 3, ∃ t1 ∈ ρ 4, ∃ t2 ∈ ρ 5,
              t1 = ZFSet.pair β b ∧ t2 = ZFSet.pair δ t1 ∧
              ZFSet.pair α t2 ∈ ρ 6 ∧ ZFSet.pair β x ∈ ρ 7) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 11
            ((PureDelta0.isPair 3 2 1).and ((PureDelta0.isPair 4 1 0).and
              ((PureDelta0.pair_mem 6 0 13).and (PureDelta0.pair_mem 3 5 14)))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, C, zfNat.{u} 2,
        ZFSet.prod (aleph2In M) (zfNat.{u} 2),
        ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2)), dec, s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem h2M hCM)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ => exists_congr fun x =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun δ =>
        and_congr_right fun hδ => exists_congr fun β => and_congr_right fun hβ =>
        exists_congr fun b => and_congr_right fun hb => ?_
      exact ⟨fun ⟨_, _, _, _, h1, h2, h3, h4⟩ => ⟨by rw [h2, h1] at h3; exact h3, h4⟩,
        fun ⟨h3, h4⟩ => ⟨ZFSet.pair β b, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩,
          ZFSet.pair δ (ZFSet.pair β b), ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hβ,
            hb⟩⟩,
          rfl, rfl, h3, h4⟩⟩
    · obtain ⟨t, hαt, _⟩ := hDecF.2 α hα
      obtain ⟨δ, hδ, t1, ht1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hDecF.1 hαt)).2
      obtain ⟨β, hβ, b, hb, rfl⟩ := ZFSet.mem_prod.mp ht1
      obtain ⟨x, hβx, hux⟩ := hsF.2 β hβ
      have hxC := (ZFSet.pair_mem_prod.mp (hsF.1 hβx)).2
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hxC⟩, α, hα, x, hxC, rfl,
        δ, hδ, β, hβ, b, hb, hαt, hβx⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, δ', _, β', _, b', _, hαt', hβ'x'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hβEq := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp
        ((isFunction_of_isFunc hDecF).2 α _ _ hαt' hαt)).2).1
      exact hux x' (hβEq ▸ hβ'x')
  have hTagM : ZFSet.sep (fun p => ∃ α ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair α b ∧
      ∃ δ ∈ aleph2In M, ∃ β ∈ aleph2In M, ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec)
      (ZFSet.prod (aleph2In M) (zfNat.{u} 2)) ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair α b ∧
          ∃ δ ∈ ρ 1, ∃ β ∈ ρ 1, ∃ t1 ∈ ρ 3, ∃ t2 ∈ ρ 4,
            t1 = ZFSet.pair β b ∧ t2 = ZFSet.pair δ t1 ∧ ZFSet.pair α t2 ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.bex 7 (PureDelta0.bex 9
          ((PureDelta0.isPair 2 4 1).and ((PureDelta0.isPair 3 1 0).and
            (PureDelta0.pair_mem 5 0 11)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, zfNat.{u} 2,
      ZFSet.prod (aleph2In M) (zfNat.{u} 2),
      ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2)), dec] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h2M h2M')
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun _ => exists_congr fun b =>
      and_congr_right fun hb => and_congr_right fun _ => exists_congr fun δ =>
      and_congr_right fun hδ => exists_congr fun β => and_congr_right fun hβ => ?_
    exact ⟨fun ⟨_, _, _, _, h1, h2, h3⟩ => by rw [h2, h1] at h3; exact h3,
      fun h => ⟨ZFSet.pair β b, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩,
        ZFSet.pair δ (ZFSet.pair β b), ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hβ,
          hb⟩⟩,
        rfl, rfl, h⟩⟩
  have hTagF : ZFSet.IsFunc (aleph2In M) (zfNat.{u} 2) (ZFSet.sep (fun p => ∃ α ∈ aleph2In M,
      ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair α b ∧
      ∃ δ ∈ aleph2In M, ∃ β ∈ aleph2In M, ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec)
      (ZFSet.prod (aleph2In M) (zfNat.{u} 2))) := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨t, hαt, _⟩ := hDecF.2 α hα
    obtain ⟨δ, hδ, t1, ht1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hDecF.1 hαt)).2
    obtain ⟨β, hβ, b, hb, rfl⟩ := ZFSet.mem_prod.mp ht1
    refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hb⟩, α, hα, b, hb, rfl,
      δ, hδ, β, hβ, hαt⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, δ', _, β', _, hαt'⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp
        ((isFunction_of_isFunc hDecF).2 α _ _ hαt' hαt)).2).2
  obtain ⟨hMaM, hMaF⟩ := hProjBook fsNicePreorders_mem hsMAM hsMAF
  obtain ⟨hOcaM, hOcaF⟩ := hProjBook ocaInstSpace_mem hsOCAM hsOCAF
  exact ⟨hTagM, hTagF, hMaM, hMaF, hOcaM, hOcaF⟩

theorem oca_fsIter_book_data {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M) :
    (∃ eFin ∈ M, ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin ∧
      apply eFin ∅ = ∅ ∧
      ∀ S ∈ nsvFinSubsetsIn M (aleph1In M), ∃ ξ ∈ aleph1In M, apply eFin ξ = S) ∧
    (∃ enumPair ∈ M, ZFSet.IsFunc (aleph2In M)
        (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)) enumPair ∧
      ∀ pr ∈ ZFSet.prod (fsCntFuns M) (fsNicePreorders M),
        ∃ γ ∈ aleph2In M, apply enumPair γ = pr) ∧
    (∃ tag ∈ M, ZFSet.IsFunc (aleph2In M) (zfNat.{u} 2) tag ∧
      ∃ maBook ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) maBook ∧
      ∃ ocaBook ∈ M, ZFSet.IsFunc (aleph2In M) (ocaInstSpace M) ocaBook ∧
      (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply tag α = zfNat 0 ∧ apply maBook α = F) ∧
      ∀ inst ∈ ocaInstSpace M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply tag α = zfNat 1 ∧ apply ocaBook α = inst) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨eFin, heFinM, heFinF, heFin0, heFinSurj⟩ := oca_book_eFin (M := M)
  obtain ⟨⟨enumPair, hEnumPairM, hEnumPairF, hEnumPairSurj⟩,
    ⟨sMA, hsMAM, hsMAF, hsMASurj⟩, ⟨sOCA, hsOCAM, hsOCAF, hsOCASurj⟩⟩ := oca_book_surjections hGCH
  have h2M' := hT hW (zfNat_mem_omega 2)
  have hTriM := TransitiveModel.prod_mem h2M (TransitiveModel.prod_mem h2M h2M')
  have hTriInj : HasInjectionIn M (ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2)))
      (aleph2In M) :=
    hasInjectionIn_trans hTriM (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M (TransitiveModel.prod_mem h2M h2M') h2M h2M
        (hasInjectionIn_refl h2M)
        (hasInjectionIn_trans (TransitiveModel.prod_mem h2M h2M')
          (TransitiveModel.prod_mem h2M h2M) h2M
          (hasInjectionIn_prod_map h2M h2M' h2M h2M (hasInjectionIn_refl h2M)
            (hasInjectionIn_of_subset h2M' (fun z hz => omega_subset_alephNatIn 2
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz))))
          (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  obtain ⟨π, hπM, hπInj⟩ := hTriInj
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have hTri0 : ZFSet.pair ∅ (ZFSet.pair ∅ (zfNat.{u} 0)) ∈
      ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2)) :=
    ZFSet.pair_mem_prod.mpr ⟨h02, ZFSet.pair_mem_prod.mpr ⟨h02, zfNat_mem_iff.mpr (by omega)⟩⟩
  obtain ⟨dec, hDecM, hDecF, hDecInv, _⟩ := oca_surj_of_inj hTriM h2M hTri0 hπM hπInj
  obtain ⟨hTagM, hTagF, hMaBookM, hMaBookF, hOcaBookM, hOcaBookF⟩ :=
    oca_book_proj_mem hDecM hsMAM hsOCAM hDecF hsMAF hsOCAF
  have hCofinal : ∀ β ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2, ∀ α₀ ∈ aleph2In M,
      ∃ α ∈ aleph2In M, α₀ ∈ α ∧
        ∃ δ ∈ aleph2In M, ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec := by
    intro β hβ b hb α₀ hα₀
    by_contra hBnd; push Not at hBnd
    have hα₀1 : insert α₀ α₀ ∈ aleph2In M := isLimitOrdinal_aleph2In.2.2 α₀ hα₀
    have hα₀1M : insert α₀ α₀ ∈ M := hT h2M hα₀1
    let g := ZFSet.sep (fun p => ∃ δ ∈ aleph2In M, ∃ α ∈ insert α₀ α₀, p = ZFSet.pair δ α ∧
        ZFSet.pair (ZFSet.pair δ (ZFSet.pair β b)) α ∈ π)
      (ZFSet.prod (aleph2In M) (insert α₀ α₀))
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ δ ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair δ α ∧
            ∃ t ∈ ρ 3, t = ZFSet.pair δ (ρ 4) ∧ ZFSet.pair t α ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.isPair 2 7 0).and (PureDelta0.pair_mem 0 1 8)))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, insert α₀ α₀,
        ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2)),
        ZFSet.pair β b, π] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact h2M
          · exact hα₀1M
          · exact hTriM
          · exact TransitiveModel.pair_mem (hT h2M hβ) (hT h2M' hb)
          · exact hπM)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem h2M hα₀1M)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun δ => and_congr_right fun hδ => exists_congr fun α =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      exact ⟨fun ⟨t, _, ht, htp⟩ => ht ▸ htp,
        fun h => ⟨ZFSet.pair δ (ZFSet.pair β b),
          ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩⟩, rfl, h⟩⟩
    have hgInj : HasInjectionIn M (aleph2In M) (insert α₀ α₀) := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun δ hδ => ?_⟩, fun δ₁ hδ₁ δ₂ hδ₂ α hα h1 h2 => ?_⟩
      · have hTrIn : ZFSet.pair δ (ZFSet.pair β b) ∈
            ZFSet.prod (aleph2In M) (ZFSet.prod (aleph2In M) (zfNat.{u} 2)) :=
          ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩⟩
        obtain ⟨α, hτα, hu⟩ := hπInj.1.2 _ hTrIn
        have hα2 := (ZFSet.pair_mem_prod.mp (hπInj.1.1 hτα)).2
        have hDecPr : ZFSet.pair α (ZFSet.pair δ (ZFSet.pair β b)) ∈ dec :=
          hDecInv _ hTrIn α hα2 hτα
        have hαIn : α ∈ insert α₀ α₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hα2)
              (isOrdinal_aleph2In.mem hα₀) with hlt | hEq | hgt
          · exact ZFSet.mem_insert_iff.mpr (Or.inr hlt)
          · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
          · exact (hBnd α hα2 hgt δ hδ hDecPr).elim
        refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hαIn⟩,
          δ, hδ, α, hαIn, rfl, hτα⟩, fun α' hα' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hτα'⟩ := ZFSet.mem_sep.mp hα'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hu α' hτα'
      · obtain ⟨_, _, _, _, _, hE1, hπ1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, hπ2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hα2 : α ∈ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα₀1 hα
        have hEq := hπInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ₁, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩⟩)
          _ (ZFSet.pair_mem_prod.mpr ⟨hδ₂, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩⟩) α hα2 hπ1 hπ2
        exact (ZFSet.pair_inj.mp hEq).1
    exact not_hasInjectionIn_aleph2In_aleph1In (hasInjectionIn_trans h2M hα₀1M h1M hgInj
      (hasInjectionIn_of_mem_cardSuccIn h1M hα₀1))
  refine ⟨⟨eFin, heFinM, heFinF, heFin0, heFinSurj⟩,
    ⟨enumPair, hEnumPairM, hEnumPairF, hEnumPairSurj⟩,
    ⟨_, hTagM, hTagF, _, hMaBookM, hMaBookF, _, hOcaBookM, hOcaBookF, ?_, ?_⟩⟩
  · intro F hFN α₀ hα₀
    obtain ⟨β, hβ2, hβF⟩ := hsMASurj F hFN
    obtain ⟨α, hα2, hα₀α, δ, hδ2, hDecPr⟩ :=
        hCofinal β hβ2 (zfNat 0) (zfNat_mem_iff.mpr (by omega)) α₀ hα₀
    have h02' : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
    have hβFp :=
        hβF ▸ pair_apply_mem (isFunction_of_isFunc hsMAF) ((dom_eq_of_isFunc hsMAF).symm ▸ hβ2)
    exact ⟨α, hα2, hα₀α,
      apply_eq_of_mem (isFunction_of_isFunc hTagF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, h02'⟩, α, hα2, zfNat 0, h02', rfl,
          δ, hδ2, β, hβ2, hDecPr⟩),
      apply_eq_of_mem (isFunction_of_isFunc hMaBookF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩, α, hα2, F, hFN, rfl,
          δ, hδ2, β, hβ2, zfNat 0, h02', hDecPr, hβFp⟩)⟩
  · intro I hIIn α₀ hα₀
    obtain ⟨β, hβ2, hβI⟩ := hsOCASurj I hIIn
    obtain ⟨α, hα2, hα₀α, δ, hδ2, hDecPr⟩ :=
        hCofinal β hβ2 (zfNat 1) (zfNat_mem_iff.mpr (by omega)) α₀ hα₀
    have h12' : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
    have hβIp :=
        hβI ▸ pair_apply_mem (isFunction_of_isFunc hsOCAF) ((dom_eq_of_isFunc hsOCAF).symm ▸ hβ2)
    exact ⟨α, hα2, hα₀α,
      apply_eq_of_mem (isFunction_of_isFunc hTagF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, h12'⟩, α, hα2, zfNat 1, h12', rfl,
          δ, hδ2, β, hβ2, hDecPr⟩),
      apply_eq_of_mem (isFunction_of_isFunc hOcaBookF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hIIn⟩, α, hα2, I, hIIn, rfl,
          δ, hδ2, β, hβ2, zfNat 1, h12', hDecPr, hβIp⟩)⟩

/-- Predense membership `p ⊩ check k ∈ nameOf τ` for a general nice name `τ : D → cntSubsets P₂`. -/
def oca_fsNiceMem (Pα leα τ p k : ZFSet.{u}) : Prop :=
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ t ∈ apply τ k, t ∈ Pα ∧ ZFSet.pair r t ∈ leα

/-- Stage-`α` OCA bookkeeping validity predicate for `(gU, F)` relative to `(p₁, τX, τB)` and
`eFin : ω₁^M → [ω₁^M]^{<ω}`:
1. `FSStageGood M α leα F` (forced ccc preorder on `ω₁^M` with top `∅`);
2. Below `p₁`, every `ξ ∈ U_idx` has `eFin(ξ)` forced to be a `K₀`-clique of distinct values of
`τX`;
3. Below `p₁`, `U_idx` is downward-closed under `F` with reverse inclusion on `eFin`;
4. Below `p₁`, for all `γ, η ∈ ω₁^M`, extensions `ξ ∈ U_idx` below `η` with `eFin(ξ)` exceeding `γ`
   are dense. -/
def OCAGoodPair (M : Set ZFSet.{u}) [TransitiveModel M]
    (eFin α leα p₁ τX τB gU F : ZFSet.{u}) : Prop :=
  FSStageGood M α leα F ∧
  (∀ ξ ∈ aleph1In M, ∀ p ∈ fsDomain M α, ZFSet.pair p p₁ ∈ leα →
    FSInA (fsDomain M α) leα gU p ξ →
    ∀ a ∈ apply eFin ξ, ∀ b ∈ apply eFin ξ, a ≠ b →
      (∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
        ∃ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα ∧
          ∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
            oca_fsNiceMem (fsDomain M α) leα τX r (ZFSet.pair a (ZFSet.pair n m₁)) ∧
            oca_fsNiceMem (fsDomain M α) leα τX r (ZFSet.pair b (ZFSet.pair n m₂))) ∧
      (∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
        ∃ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα ∧
          ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            oca_fsNiceMem (fsDomain M α) leα τB r (ZFSet.pair s t) ∧
            (∀ pr ∈ s, oca_fsNiceMem (fsDomain M α) leα τX r (ZFSet.pair a pr)) ∧
            (∀ pr ∈ t, oca_fsNiceMem (fsDomain M α) leα τX r (ZFSet.pair b pr)))) ∧
  (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ p ∈ fsDomain M α, ZFSet.pair p p₁ ∈ leα →
    FSNameMem (fsDomain M α) leα F p ξ η → FSInA (fsDomain M α) leα gU p η →
    FSInA (fsDomain M α) leα gU p ξ ∧ apply eFin η ⊆ apply eFin ξ) ∧
  (∀ γ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ q ∈ fsDomain M α, ZFSet.pair q p₁ ∈ leα →
    ∃ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα ∧
      ∃ ξ ∈ aleph1In M, FSInA (fsDomain M α) leα gU r ξ ∧
        FSNameMem (fsDomain M α) leα F r ξ η ∧ ∃ δ ∈ apply eFin ξ, γ ∈ δ)

/-- Raw `PureDelta0` form of `FSNameMem` / `oca_fsNiceMem` with pair key `(ρ aI, ρ bI)`. -/
def oca_fsNameMemRaw (α le F p a b P₂ : ZFSet.{u}) : Prop :=
  ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ le →
    ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ le ∧
      ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair a b) S ∈ F ∧
        ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ le

private theorem oca_pd_fsNameMemRaw (αI leI FI pI aI bI P2I : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      oca_fsNameMemRaw (ρ αI) (ρ leI) (ρ FI) (ρ pI) (ρ aI) (ρ bI) (ρ P2I)) :=
  pureDelta0_fsNameMem.reindex (fun
    | 0 => αI | 1 => leI | 2 => FI | 3 => pI | 4 => aI | 5 => bI | _ => P2I)

/-- Raw `PureDelta0` form of `FSInA` with single key `ρ ξI`. -/
def oca_fsInARaw (α le g p ξ P₂ : ZFSet.{u}) : Prop :=
  ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ le →
    ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ le ∧
      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
        ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ le

private theorem oca_pd_fsInARaw (αI leI gI pI ξI P2I : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      oca_fsInARaw (ρ αI) (ρ leI) (ρ gI) (ρ pI) (ρ ξI) (ρ P2I)) :=
  pureDelta0_fsInA.reindex (fun | 0 => αI | 1 => leI | 2 => gI | 3 => pI | 4 => ξI | _ => P2I)

/-- Raw `PureDelta0` form of `oca_fsNiceMem` with nested pair key `(ρ aI, (ρ nI, ρ mI))`. -/
def oca_fsNiceMem3Raw (α le τ p a n m P₂ : ZFSet.{u}) : Prop :=
  ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ le →
    ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ le ∧
      ∃ S ∈ ran τ, ZFSet.pair (ZFSet.pair a (ZFSet.pair n m)) S ∈ τ ∧
        ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ le

/-- `PureDelta0` combinators for bounded quantifiers over `ZFSet.sUnion (ρ k)`. -/
theorem oca_pd_bex_sUnion (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ZFSet.sUnion (ρ k), P (envCons x ρ)) :=
  (PureDelta0.bex k (PureDelta0.bex 0
    (hP.reindex (fun | 0 => 0 | n + 1 => n + 2)))).of_iff fun ρ => by
    simp only [ZFSet.mem_sUnion, envCons_zero]
    constructor
    · rintro ⟨u, hu, x, hxu, h⟩
      refine ⟨x, ⟨u, hu, hxu⟩, ?_⟩
      convert h using 1; funext i; cases i <;> rfl
    · rintro ⟨x, ⟨u, hu, hxu⟩, h⟩
      refine ⟨u, hu, x, hxu, ?_⟩
      convert h using 1; funext i; cases i <;> rfl

private theorem oca_pd_ball_sUnion (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ x ∈ ZFSet.sUnion (ρ k), P (envCons x ρ)) :=
  (PureDelta0.ball k (PureDelta0.ball 0
    (hP.reindex (fun | 0 => 0 | n + 1 => n + 2)))).of_iff fun ρ => by
    simp only [ZFSet.mem_sUnion, envCons_zero]
    constructor
    · rintro h x ⟨u, hu, hxu⟩
      convert h u hu x hxu using 1; funext i; cases i <;> rfl
    · intro h u hu x hxu
      convert h x ⟨u, hu, hxu⟩ using 1; funext i; cases i <;> rfl

private theorem oca_pd_fsNiceMem3Raw (αI leI τI pI aI nI mI P2I : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      oca_fsNiceMem3Raw (ρ αI) (ρ leI) (ρ τI) (ρ pI) (ρ aI) (ρ nI) (ρ mI) (ρ P2I)) := by
  have hDomSub (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) ⊆ ρ j) :=
    PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))
  have hKey3 (a n m v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ZFSet.pair (ρ n) (ρ m))) (ρ v) ∈ ρ f) := by
    have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k w, ZFSet.pair k w ∈ ρ f ∧ w = ρ v ∧
          ∃ pr ∈ ZFSet.sUnion k, pr = ZFSet.pair (ρ n) (ρ m) ∧ k = ZFSet.pair (ρ a) pr) :=
      PureDelta0.bex_pair_mem f
        ((PureDelta0.eq 0 (v + 2)).and
          (oca_pd_bex_sUnion 1 ((PureDelta0.isPair (n + 3) (m + 3) 0).and
            (PureDelta0.isPair (a + 3) 0 2))))
    refine hSub.of_iff fun ρ => ⟨fun ⟨k, w, hkw, hw, pr, _, hpr, hk⟩ => ?_, fun h => ?_⟩
    · rw [hw, hk, hpr] at hkw; exact hkw
    · exact ⟨ZFSet.pair (ρ a) (ZFSet.pair (ρ n) (ρ m)), ρ v, h, rfl,
        ZFSet.pair (ρ n) (ρ m), ZFSet.mem_sUnion.mpr ⟨{ρ a, ZFSet.pair (ρ n) (ρ m)},
          ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.mem_pair.mpr (Or.inr rfl)⟩, rfl, rfl⟩
  exact PureDelta0.ball P2I ((hDomSub 0 (αI + 1)).imp ((PureDelta0.pair_mem 0 (pI + 1)
      (leI + 1)).imp
    (PureDelta0.bex (P2I + 1) ((hDomSub 0 (αI + 2)).and ((PureDelta0.pair_mem 0 1 (leI + 2)).and
      (PureDelta0.bex_ran (τI + 2) ((hKey3 (aI + 3) (nI + 3) (mI + 3) 0 (τI + 3)).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 (P2I + 4)).and ((hDomSub 0 (αI + 4)).and
          (PureDelta0.pair_mem 2 0 (leI + 4))))))))))))

/-- Raw `PureDelta0` form of `FSStageGood M α leα F`. -/
def oca_fsStageGoodRaw (α leα F ω₁ P₂ cntFuns emp : ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ ω₁, oca_fsNameMemRaw α leα F emp ξ ξ P₂) ∧
   (∀ ξ ∈ ω₁, oca_fsNameMemRaw α leα F emp ξ emp P₂) ∧
   (∀ p ∈ P₂, dom p ⊆ α → ∀ ξ ∈ ω₁, ∀ η ∈ ω₁, ∀ ζ ∈ ω₁,
     oca_fsNameMemRaw α leα F p ξ η P₂ → oca_fsNameMemRaw α leα F p η ζ P₂ →
     oca_fsNameMemRaw α leα F p ξ ζ P₂)) ∧
  (∀ g ∈ cntFuns, ∀ p ∈ P₂, dom p ⊆ α →
    ¬ ((∀ γ ∈ ω₁, ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ ξ ∈ ω₁, γ ∈ ξ ∧ oca_fsInARaw α leα g r ξ P₂) ∧
       (∀ ξ ∈ ω₁, ∀ η ∈ ω₁, ξ ≠ η →
          ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα →
            oca_fsInARaw α leα g q ξ P₂ → oca_fsInARaw α leα g q η P₂ →
            ∀ r ∈ P₂, dom r ⊆ α → ZFSet.pair r q ∈ leα → ∀ ζ ∈ ω₁,
              ¬ (oca_fsNameMemRaw α leα F r ζ ξ P₂ ∧ oca_fsNameMemRaw α leα F r ζ η P₂))))

private theorem oca_pd_fsStageGoodRaw (αI leI FI w1I P2I cntI empI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      oca_fsStageGoodRaw (ρ αI) (ρ leI) (ρ FI) (ρ w1I) (ρ P2I) (ρ cntI) (ρ empI)) := by
  have hDom (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) ⊆ ρ j) :=
    PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))
  exact
    ((PureDelta0.ball w1I (oca_pd_fsNameMemRaw (αI + 1) (leI + 1) (FI + 1) (empI + 1) 0 0
      (P2I + 1))).and
     ((PureDelta0.ball w1I (oca_pd_fsNameMemRaw (αI + 1) (leI + 1) (FI + 1) (empI + 1) 0 (empI + 1)
       (P2I + 1))).and
      (PureDelta0.ball P2I ((hDom 0 (αI + 1)).imp
        (PureDelta0.ball (w1I + 1) (PureDelta0.ball (w1I + 2) (PureDelta0.ball (w1I + 3)
          ((oca_pd_fsNameMemRaw (αI + 4) (leI + 4) (FI + 4) 3 2 1 (P2I + 4)).imp
           ((oca_pd_fsNameMemRaw (αI + 4) (leI + 4) (FI + 4) 3 1 0 (P2I + 4)).imp
            (oca_pd_fsNameMemRaw (αI + 4) (leI + 4) (FI + 4) 3 2 0 (P2I + 4))))))))))).and
    (PureDelta0.ball cntI (PureDelta0.ball (P2I + 1) ((hDom 0 (αI + 2)).imp
      ((PureDelta0.ball (w1I + 2) (PureDelta0.ball (P2I + 3) ((hDom 0 (αI + 4)).imp
        ((PureDelta0.pair_mem 0 2 (leI + 4)).imp
          (PureDelta0.bex (P2I + 4) ((hDom 0 (αI + 5)).and ((PureDelta0.pair_mem 0 1 (leI + 5)).and
            (PureDelta0.bex (w1I + 5) ((PureDelta0.mem 3 0).and
              (oca_pd_fsInARaw (αI + 6) (leI + 6) 5 1 0 (P2I + 6))))))))))).and
       (PureDelta0.ball (w1I + 2) (PureDelta0.ball (w1I + 3) ((PureDelta0.eq 1 0).not.imp
         (PureDelta0.ball (P2I + 4) ((hDom 0 (αI + 5)).imp ((PureDelta0.pair_mem 0 3 (leI + 5)).imp
           ((oca_pd_fsInARaw (αI + 5) (leI + 5) 4 0 2 (P2I + 5)).imp
            ((oca_pd_fsInARaw (αI + 5) (leI + 5) 4 0 1 (P2I + 5)).imp
              (PureDelta0.ball (P2I + 5) ((hDom 0 (αI + 6)).imp ((PureDelta0.pair_mem 0 1
                (leI + 6)).imp
                (PureDelta0.ball (w1I + 6)
                  ((oca_pd_fsNameMemRaw (αI + 7) (leI + 7) (FI + 7) 1 0 4 (P2I + 7)).and
                   (oca_pd_fsNameMemRaw (αI + 7) (leI + 7) (FI + 7) 1 0 3
                     (P2I + 7))).not))))))))))))).not)))

private theorem oca_fsNameMemRaw_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα D τ p a b : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M) (hDM : D ∈ M)
    (hτIn : τ ∈ TransitiveModel.funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M))))
    (hab : ZFSet.pair a b ∈ D) :
    oca_fsNameMemRaw α leα τ p a b (fsDomain M (aleph2In M)) ↔
      oca_fsNiceMem (fsDomain M α) leα τ p (ZFSet.pair a b) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hDomIff : ∀ q, q ∈ fsDomain M α ↔ q ∈ fsDomain M (aleph2In M) ∧ dom q ⊆ α :=
    fun q => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hτF := ((TransitiveModel.mem_funsIn hDM (cntSubsetsIn_mem (fsDomain_mem h2M))).mp hτIn).2
  have hApp := pair_apply_mem (isFunction_of_isFunc hτF) ((dom_eq_of_isFunc hτF).symm ▸ hab)
  simp only [oca_fsNameMemRaw, oca_fsNiceMem, hDomIff, and_imp]
  refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r =>
    ⟨fun ⟨hrP, hrD, hrq, S, _, hτS, t, ht, htP, htD, hrt⟩ =>
      ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hτF).2 _ S _ hτS hApp) ▸ ht, ⟨htP, htD⟩, hrt⟩,
     fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
      ⟨hrP, hrD, hrq, apply τ (ZFSet.pair a b), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD, hrt⟩⟩

private theorem oca_fsNiceMem3Raw_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα τ p a n m : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M)
    (hτIn : τ ∈ ocaNiceX M) (ha : a ∈ aleph1In M) (hn : n ∈ ZFSet.omega.{u})
    (hm : m ∈ ZFSet.omega.{u}) :
    oca_fsNiceMem3Raw α leα τ p a n m (fsDomain M (aleph2In M)) ↔
      oca_fsNiceMem (fsDomain M α) leα τ p (ZFSet.pair a (ZFSet.pair n m)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hDomIff : ∀ q, q ∈ fsDomain M α ↔ q ∈ fsDomain M (aleph2In M) ∧ dom q ⊆ α :=
    fun q => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hDM := TransitiveModel.prod_mem (aleph1In_mem (M := M))
    (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
  have hτF := ((TransitiveModel.mem_funsIn hDM (cntSubsetsIn_mem (fsDomain_mem h2M))).mp hτIn).2
  have hKey := ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩⟩
  have hApp := pair_apply_mem (isFunction_of_isFunc hτF) ((dom_eq_of_isFunc hτF).symm ▸ hKey)
  simp only [oca_fsNiceMem3Raw, oca_fsNiceMem, hDomIff, and_imp]
  refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r =>
    ⟨fun ⟨hrP, hrD, hrq, S, _, hτS, t, ht, htP, htD, hrt⟩ =>
      ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hτF).2 _ S _ hτS hApp) ▸ ht, ⟨htP, htD⟩, hrt⟩,
     fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
      ⟨hrP, hrD, hrq, apply τ _, mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD, hrt⟩⟩

private theorem oca_fsInARaw_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα g p ξ : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M)
    (hgIn : g ∈ fsCntFuns M) (hξ : ξ ∈ aleph1In M) :
    oca_fsInARaw α leα g p ξ (fsDomain M (aleph2In M)) ↔ FSInA (fsDomain M α) leα g p ξ := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hDomIff : ∀ q, q ∈ fsDomain M α ↔ q ∈ fsDomain M (aleph2In M) ∧ dom q ⊆ α :=
    fun q => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hgF :=
      ((TransitiveModel.mem_funsIn aleph1In_mem (cntSubsetsIn_mem (fsDomain_mem h2M))).mp hgIn).2
  have hApp := pair_apply_mem (isFunction_of_isFunc hgF) ((dom_eq_of_isFunc hgF).symm ▸ hξ)
  simp only [oca_fsInARaw, FSInA, hDomIff, and_imp]
  refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r =>
    ⟨fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
      ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgF).2 _ S _ hgS hApp) ▸ ht, ⟨htP, htD⟩, hrt⟩,
     fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
      ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD, hrt⟩⟩

private theorem oca_fsStageGoodRaw_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα F : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M) (hFN : F ∈ fsNicePreorders M) :
    oca_fsStageGoodRaw α leα F (aleph1In M) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ ↔
      FSStageGood M α leα F := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hDomIff : ∀ q, q ∈ fsDomain M α ↔ q ∈ fsDomain M (aleph2In M) ∧ dom q ⊆ α :=
    fun q => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hMem : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (oca_fsNameMemRaw α leα F p ξ η (fsDomain M (aleph2In M)) ↔
        FSNameMem (fsDomain M α) leα F p ξ η) := fun p ξ η hξ hη =>
    oca_fsNameMemRaw_iff hαM hαSub (TransitiveModel.prod_mem h1M h1M) hFN
      (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
  unfold oca_fsStageGoodRaw FSStageGood FSIsPreorder FSIsCCC
  refine and_congr
    (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMem ∅ ξ ξ hξ hξ)
      (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMem ∅ ξ ∅ hξ h01)
        (forall_congr' fun p => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun ξ => imp_congr_right fun hξ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            forall_congr' fun ζ => imp_congr_right fun hζ =>
            imp_congr (hMem p ξ η hξ hη) (imp_congr (hMem p η ζ hη hζ) (hMem p ξ ζ hξ hζ)))))
    (forall_congr' fun g => imp_congr_right fun hg => forall_congr' fun p => by
      rw [hDomIff, and_imp]
      refine imp_congr_right fun _ => imp_congr_right fun _ => not_congr (and_congr ?_ ?_)
      · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
          rw [hDomIff, and_imp]
          refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            exists_congr fun r => by
            simp only [hDomIff, and_assoc]
            exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
              exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
              oca_fsInARaw_iff hαM hαSub hg hξ
      · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
          forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
          forall_congr' fun q => by
          rw [hDomIff, and_imp]
          refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr (oca_fsInARaw_iff hαM hαSub hg hξ)
              (imp_congr (oca_fsInARaw_iff hαM hαSub hg hη)
                (forall_congr' fun r => by
                  rw [hDomIff, and_imp]
                  exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                    forall_congr' fun ζ => imp_congr_right fun hζ =>
                    not_congr (and_congr (hMem r ζ ξ hζ hξ) (hMem r ζ η hζ hη)))))

/-- Raw `PureDelta0` form of `OCAGoodPair`. -/
def oca_goodPairRaw (eFin α leα p₁ τX τB gU F ω₁ ω fs P₂ cntFuns emp : ZFSet.{u}) : Prop :=
  oca_fsStageGoodRaw α leα F ω₁ P₂ cntFuns emp ∧
  (∀ ξ ∈ ω₁, ∀ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin →
    ∀ p ∈ P₂, dom p ⊆ α → ZFSet.pair p p₁ ∈ leα →
      oca_fsInARaw α leα gU p ξ P₂ →
      ∀ a ∈ S, ∀ b ∈ S, a ≠ b →
        (∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ n ∈ ω, ∃ m₁ ∈ ω, ∃ m₂ ∈ ω, m₁ ≠ m₂ ∧
              oca_fsNiceMem3Raw α leα τX r a n m₁ P₂ ∧
              oca_fsNiceMem3Raw α leα τX r b n m₂ P₂) ∧
        (∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ s ∈ fs, ∃ t ∈ fs, oca_fsNameMemRaw α leα τB r s t P₂ ∧
              (∀ pr ∈ s, oca_fsNameMemRaw α leα τX r a pr P₂) ∧
              (∀ pr ∈ t, oca_fsNameMemRaw α leα τX r b pr P₂))) ∧
  (∀ ξ ∈ ω₁, ∀ η ∈ ω₁, ∀ p ∈ P₂, dom p ⊆ α → ZFSet.pair p p₁ ∈ leα →
    oca_fsNameMemRaw α leα F p ξ η P₂ → oca_fsInARaw α leα gU p η P₂ →
    oca_fsInARaw α leα gU p ξ P₂ ∧
      ∀ Sξ ∈ ran eFin, ZFSet.pair ξ Sξ ∈ eFin →
        ∀ Sη ∈ ran eFin, ZFSet.pair η Sη ∈ eFin → Sη ⊆ Sξ) ∧
  (∀ γ ∈ ω₁, ∀ η ∈ ω₁, ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p₁ ∈ leα →
    ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
      ∃ ξ ∈ ω₁, oca_fsInARaw α leα gU r ξ P₂ ∧ oca_fsNameMemRaw α leα F r ξ η P₂ ∧
        ∃ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin ∧ ∃ δ ∈ S, γ ∈ δ)

private theorem oca_pd_goodPairRaw
    (eFinI αI leI p1I τXI τBI gUI FI w1I wI fsI P2I cntI empI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      oca_goodPairRaw (ρ eFinI) (ρ αI) (ρ leI) (ρ p1I) (ρ τXI) (ρ τBI) (ρ gUI) (ρ FI)
        (ρ w1I) (ρ wI) (ρ fsI) (ρ P2I) (ρ cntI) (ρ empI)) := by
  have hDom (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) ⊆ ρ j) :=
    PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))
  have hC1 : PureDelta0 _ := oca_pd_fsStageGoodRaw αI leI FI w1I P2I cntI empI
  have hC2a : PureDelta0 _ :=
    PureDelta0.ball (P2I + 5) ((hDom 0 (αI + 6)).imp ((PureDelta0.pair_mem 0 3 (leI + 6)).imp
      (PureDelta0.bex (P2I + 6) ((hDom 0 (αI + 7)).and ((PureDelta0.pair_mem 0 1 (leI + 7)).and
        (PureDelta0.bex (wI + 7) (PureDelta0.bex (wI + 8) (PureDelta0.bex (wI + 9)
          ((PureDelta0.eq 1 0).not.and
            ((oca_pd_fsNiceMem3Raw (αI + 10) (leI + 10) (τXI + 10) 3 6 2 1 (P2I + 10)).and
             (oca_pd_fsNiceMem3Raw (αI + 10) (leI + 10) (τXI + 10) 3 5 2 0 (P2I + 10))))))))))))
  have hC2b : PureDelta0 _ :=
    PureDelta0.ball (P2I + 5) ((hDom 0 (αI + 6)).imp ((PureDelta0.pair_mem 0 3 (leI + 6)).imp
      (PureDelta0.bex (P2I + 6) ((hDom 0 (αI + 7)).and ((PureDelta0.pair_mem 0 1 (leI + 7)).and
        (PureDelta0.bex (fsI + 7) (PureDelta0.bex (fsI + 8)
          ((oca_pd_fsNameMemRaw (αI + 9) (leI + 9) (τBI + 9) 2 1 0 (P2I + 9)).and
           ((PureDelta0.ball 1 (oca_pd_fsNameMemRaw (αI + 10) (leI + 10) (τXI + 10) 3 6 0
             (P2I + 10))).and
            (PureDelta0.ball 0 (oca_pd_fsNameMemRaw (αI + 10) (leI + 10) (τXI + 10) 3 5 0
              (P2I + 10))))))))))))
  have hC2 : PureDelta0 _ :=
    PureDelta0.ball w1I (PureDelta0.ball_ran (eFinI + 1) ((PureDelta0.pair_mem 1 0 (eFinI + 2)).imp
      (PureDelta0.ball (P2I + 2) ((hDom 0 (αI + 3)).imp ((PureDelta0.pair_mem 0 (p1I + 3)
        (leI + 3)).imp
        ((oca_pd_fsInARaw (αI + 3) (leI + 3) (gUI + 3) 0 2 (P2I + 3)).imp
          (PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.eq 1 0).not.imp
            (hC2a.and hC2b))))))))))
  have hC3 : PureDelta0 _ :=
    PureDelta0.ball w1I (PureDelta0.ball (w1I + 1) (PureDelta0.ball (P2I + 2)
      ((hDom 0 (αI + 3)).imp ((PureDelta0.pair_mem 0 (p1I + 3) (leI + 3)).imp
        ((oca_pd_fsNameMemRaw (αI + 3) (leI + 3) (FI + 3) 0 2 1 (P2I + 3)).imp
         ((oca_pd_fsInARaw (αI + 3) (leI + 3) (gUI + 3) 0 1 (P2I + 3)).imp
           ((oca_pd_fsInARaw (αI + 3) (leI + 3) (gUI + 3) 0 2 (P2I + 3)).and
            (PureDelta0.ball_ran (eFinI + 3) ((PureDelta0.pair_mem 3 0 (eFinI + 4)).imp
              (PureDelta0.ball_ran (eFinI + 4) ((PureDelta0.pair_mem 3 0 (eFinI + 5)).imp
                (PureDelta0.subset 0 1))))))))))))
  have hC4 : PureDelta0 _ :=
    PureDelta0.ball w1I (PureDelta0.ball (w1I + 1) (PureDelta0.ball (P2I + 2)
      ((hDom 0 (αI + 3)).imp ((PureDelta0.pair_mem 0 (p1I + 3) (leI + 3)).imp
        (PureDelta0.bex (P2I + 3) ((hDom 0 (αI + 4)).and ((PureDelta0.pair_mem 0 1 (leI + 4)).and
          (PureDelta0.bex (w1I + 4)
            ((oca_pd_fsInARaw (αI + 5) (leI + 5) (gUI + 5) 1 0 (P2I + 5)).and
             ((oca_pd_fsNameMemRaw (αI + 5) (leI + 5) (FI + 5) 1 0 3 (P2I + 5)).and
              (PureDelta0.bex_ran (eFinI + 5) ((PureDelta0.pair_mem 1 0 (eFinI + 6)).and
                (PureDelta0.bex 0 (PureDelta0.mem 6 0))))))))))))))
  exact hC1.and (hC2.and (hC3.and hC4))

theorem oca_goodPairRaw_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {eFin α leα p₁ τX τB gU F : ZFSet.{u}}
    (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M)
    (heFinF : ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin)
    (hτX : τX ∈ ocaNiceX M) (hτB : τB ∈ ocaNiceB M)
    (hgU : gU ∈ fsCntFuns M) (hFN : F ∈ fsNicePreorders M) :
    oca_goodPairRaw eFin α leα p₁ τX τB gU F (aleph1In M) ZFSet.omega.{u}
      (finSeqs ZFSet.omega.{u}) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ ↔
    OCAGoodPair M eFin α leα p₁ τX τB gU F := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hDomIff : ∀ q, q ∈ fsDomain M α ↔ q ∈ fsDomain M (aleph2In M) ∧ dom q ⊆ α :=
    fun q => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hXDM := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hBDM := TransitiveModel.prod_mem hFS hFS
  unfold oca_goodPairRaw OCAGoodPair
  refine and_congr (oca_fsStageGoodRaw_iff hαM hαSub hFN) (and_congr ?_ (and_congr ?_ ?_))
  · refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    have hEpr := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ)
    have hESub : apply eFin ξ ⊆ aleph1In M :=
      ((mem_nsvFinSubsetsIn h1M).mp (ZFSet.pair_mem_prod.mp (heFinF.1 hEpr)).2).2.1
    have hForallE : ∀ P : ZFSet.{u} → Prop,
        (∀ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin → P S) ↔ P (apply eFin ξ) := fun P =>
      ⟨fun h => h _ (mem_ran.mpr ⟨ξ, hEpr⟩) hEpr,
       fun h S _ hξS => (apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS).symm ▸ h⟩
    rw [hForallE]
    refine forall_congr' fun p => by
      rw [hDomIff, and_imp]
      refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr (oca_fsInARaw_iff hαM hαSub hgU hξ)
          (forall_congr' fun a => imp_congr_right fun ha =>
           forall_congr' fun b => imp_congr_right fun hb => imp_congr_right fun _ =>
           and_congr ?_ ?_)
      · refine forall_congr' fun q => by
          rw [hDomIff, and_imp]
          refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            exists_congr fun r => by
            simp only [hDomIff, and_assoc]
            refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
              exists_congr fun n => and_congr_right fun hn =>
              exists_congr fun m₁ => and_congr_right fun hm₁ =>
              exists_congr fun m₂ => and_congr_right fun hm₂ => and_congr_right fun _ =>
              and_congr (oca_fsNiceMem3Raw_iff hαM hαSub hτX (hESub ha) hn hm₁)
                (oca_fsNiceMem3Raw_iff hαM hαSub hτX (hESub hb) hn hm₂)
      · refine forall_congr' fun q => by
          rw [hDomIff, and_imp]
          refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            exists_congr fun r => by
            simp only [hDomIff, and_assoc]
            refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
              exists_congr fun s => and_congr_right fun hs =>
              exists_congr fun t => and_congr_right fun ht =>
              and_congr (oca_fsNameMemRaw_iff hαM hαSub hBDM hτB (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩))
                (and_congr
                  (forall_congr' fun pr => imp_congr_right fun hpr => by
                    obtain ⟨_, hnW, hsF⟩ := mem_finSeqs.mp hs
                    have hprW2 : pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := by
                      obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
                      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hnW hi, hv⟩
                    exact oca_fsNameMemRaw_iff hαM hαSub hXDM hτX
                      (ZFSet.pair_mem_prod.mpr ⟨hESub ha, hprW2⟩))
                  (forall_congr' fun pr => imp_congr_right fun hpr => by
                    obtain ⟨_, hnW, htF⟩ := mem_finSeqs.mp ht
                    have hprW2 : pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := by
                      obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
                      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hnW hi, hv⟩
                    exact oca_fsNameMemRaw_iff hαM hαSub hXDM hτX
                      (ZFSet.pair_mem_prod.mpr ⟨hESub hb, hprW2⟩)))
  · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
      forall_congr' fun η => imp_congr_right fun hη => forall_congr' fun p => by
      rw [hDomIff, and_imp]
      have hEξ := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ)
      have hEη := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hη)
      refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr (oca_fsNameMemRaw_iff hαM hαSub (TransitiveModel.prod_mem h1M h1M) hFN
          (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩))
          (imp_congr (oca_fsInARaw_iff hαM hαSub hgU hη)
            (and_congr (oca_fsInARaw_iff hαM hαSub hgU hξ)
              ⟨fun h => h _ (mem_ran.mpr ⟨ξ, hEξ⟩) hEξ _ (mem_ran.mpr ⟨η, hEη⟩) hEη,
               fun h Sξ _ hξS Sη _ hηS =>
                 (apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS).symm ▸
                 (apply_eq_of_mem (isFunction_of_isFunc heFinF) hηS).symm ▸ h⟩))
  · refine forall_congr' fun γ => imp_congr_right fun _ =>
      forall_congr' fun η => imp_congr_right fun hη => forall_congr' fun q => by
      rw [hDomIff, and_imp]
      refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
        exists_congr fun r => by
        simp only [hDomIff, and_assoc]
        refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun ξ => and_congr_right fun hξ =>
          and_congr (oca_fsInARaw_iff hαM hαSub hgU hξ)
            (and_congr (oca_fsNameMemRaw_iff hαM hαSub (TransitiveModel.prod_mem h1M h1M) hFN
              (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)) ?_)
        have hEξ :=
            pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ)
        exact ⟨fun ⟨S, _, hξS, h⟩ => (apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS) ▸ h,
          fun h => ⟨apply eFin ξ, mem_ran.mpr ⟨ξ, hEξ⟩, hEξ, h⟩⟩

/-- **Simultaneous `wfRec` Bookkeeping for Model 8**: over `M ⊨ GCH`, build a single
`book : ω₂^M → fsNicePreorders M` in `M` that:
1. Hits every `F ∈ fsNicePreorders M` cofinally in `ω₂^M` (so `fsIter_satisfies_MA_aleph1` holds!);
2. Hits every `(p₁, τX, τB) ∈ ocaInstSpace M` cofinally in `ω₂^M`, and at every such OCA stage `α`,
   if `p₁ ∈ fsDomain M α` and there exists `(gU, F)` satisfying `OCAGoodPair` at stage `α`, then
   `apply book α = F` for such a pair `(gU, F)`! -/
def oca_book_stepLe (M : Set ZFSet.{u}) [TransitiveModel M] (α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p ∈ fsDomain M (aleph2In M), ∃ q ∈ fsDomain M (aleph2In M),
      pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
        ∀ leβ ∈ ZFSet.sUnion pairβ, ∀ Fβ ∈ ZFSet.sUnion pairβ, pairβ = ZFSet.pair leβ Fβ →
          oca_fsStageGoodRaw β leβ Fβ (aleph1In M) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ →
          oca_fsNameMemRaw β leβ Fβ (restrict p β) (apply p β) (apply q β)
            (fsDomain M (aleph2In M)))
    (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))

private theorem oca_book_stepLeCondPD (prI αI rI P2I w1I cntI empI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p ∈ ρ P2I, ∃ q ∈ ρ P2I, ρ prI = ZFSet.pair p q ∧ dom p ⊆ ρ αI ∧ dom q ⊆ ρ αI ∧
        (∀ β ∈ dom q, ∃ ξ ∈ ran p, ZFSet.pair β ξ ∈ p) ∧
        ∀ β ∈ dom q, ∀ pairβ ∈ ran (ρ rI), ZFSet.pair β pairβ ∈ ρ rI →
          ∀ leβ ∈ ZFSet.sUnion pairβ, ∀ Fβ ∈ ZFSet.sUnion pairβ, pairβ = ZFSet.pair leβ Fβ →
            oca_fsStageGoodRaw β leβ Fβ (ρ w1I) (ρ P2I) (ρ cntI) (ρ empI) →
            ∀ p' ∈ ρ P2I,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ w1I, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ w1I, z = ZFSet.pair γ ξ) → z ∈ p')) →
              ∀ a ∈ ran p, ZFSet.pair β a ∈ p → ∀ b ∈ ran q, ZFSet.pair β b ∈ q →
                oca_fsNameMemRaw β leβ Fβ p' a b (ρ P2I)) :=
  let hDom (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) ⊆ ρ j) :=
    PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))
  let hDomSub (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ β ∈ dom (ρ i), ∃ ξ ∈ ran (ρ j), ZFSet.pair β ξ ∈ ρ j) :=
    PureDelta0.ball_dom i (PureDelta0.bex_ran (j + 1) (PureDelta0.pair_mem 1 0 (j + 2)))
  let hRestr (p'I pI βI w1I : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ p'I, z ∈ ρ pI ∧ ∃ γ ∈ ρ βI, ∃ ξ ∈ ρ w1I, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ ρ pI, (∃ γ ∈ ρ βI, ∃ ξ ∈ ρ w1I, z = ZFSet.pair γ ξ) → z ∈ ρ p'I)) :=
    (PureDelta0.ball p'I ((PureDelta0.mem 0 (pI + 1)).and
      (PureDelta0.bex (βI + 1) (PureDelta0.bex (w1I + 2) (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball pI ((PureDelta0.bex (βI + 1) (PureDelta0.bex (w1I + 2)
      (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 (p'I + 1))))
  let hInner : PureDelta0 _ :=
    PureDelta0.ball (P2I + 6) ((hRestr 0 6 4 (w1I + 7)).imp
      (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 5 0 7).imp
        (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 6 0 7).imp
          (oca_pd_fsNameMemRaw 6 4 3 2 1 0 (P2I + 9)))))))
  PureDelta0.bex P2I (PureDelta0.bex (P2I + 1) ((PureDelta0.isPair 1 0 (prI + 2)).and
    ((hDom 1 (αI + 2)).and ((hDom 0 (αI + 2)).and ((hDomSub 0 1).and
      (PureDelta0.ball_dom 0 (PureDelta0.ball_ran (rI + 3) ((PureDelta0.pair_mem 1 0 (rI + 4)).imp
        (oca_pd_ball_sUnion 0 (oca_pd_ball_sUnion 1
          ((PureDelta0.isPair 1 0 2).imp
            ((oca_pd_fsStageGoodRaw 3 1 0 (w1I + 6) (P2I + 6) (cntI + 6) (empI + 6)).imp
              hInner))))))))))))

private theorem oca_book_stepLeCond_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (α r pr : ZFSet.{u}) :
    (∃ p ∈ fsDomain M (aleph2In M), ∃ q ∈ fsDomain M (aleph2In M),
      pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧
      (∀ β ∈ dom q, ∃ ξ ∈ ran p, ZFSet.pair β ξ ∈ p) ∧
      ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
        ∀ leβ ∈ ZFSet.sUnion pairβ, ∀ Fβ ∈ ZFSet.sUnion pairβ, pairβ = ZFSet.pair leβ Fβ →
          oca_fsStageGoodRaw β leβ Fβ (aleph1In M) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ →
          ∀ p' ∈ fsDomain M (aleph2In M),
            ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ p')) →
            ∀ a ∈ ran p, ZFSet.pair β a ∈ p → ∀ b ∈ ran q, ZFSet.pair β b ∈ q →
              oca_fsNameMemRaw β leβ Fβ p' a b (fsDomain M (aleph2In M))) ↔
    (∃ p ∈ fsDomain M (aleph2In M), ∃ q ∈ fsDomain M (aleph2In M),
      pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
        ∀ leβ ∈ ZFSet.sUnion pairβ, ∀ Fβ ∈ ZFSet.sUnion pairβ, pairβ = ZFSet.pair leβ Fβ →
          oca_fsStageGoodRaw β leβ Fβ (aleph1In M) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ →
          oca_fsNameMemRaw β leβ Fβ (restrict p β) (apply p β) (apply q β)
            (fsDomain M (aleph2In M))) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  refine exists_congr fun p => and_congr_right fun hp => exists_congr fun q =>
    and_congr_right fun hq => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => ?_
  have hDSubIff : (∀ β ∈ dom q, ∃ ξ ∈ ran p, ZFSet.pair β ξ ∈ p) ↔ dom q ⊆ dom p :=
    ⟨fun h β hβ => let ⟨ξ, _, hβξ⟩ := h β hβ; mem_dom.mpr ⟨ξ, hβξ⟩,
     fun h β hβ => let ⟨ξ, hβξ⟩ := mem_dom.mp (h hβ); ⟨ξ, mem_ran.mpr ⟨β, hβξ⟩, hβξ⟩⟩
  rw [hDSubIff]
  refine and_congr_right fun hDSub => forall_congr' fun β => imp_congr_right fun hβq =>
    forall_congr' fun pairβ => imp_congr_right fun _ => imp_congr_right fun _ =>
    forall_congr' fun leβ => imp_congr_right fun _ => forall_congr' fun Fβ =>
    imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ => ?_
  obtain ⟨_, hpSub, hpF, _⟩ := (mem_fsDomain h2M).mp hp
  obtain ⟨_, hqSub, hqF, _⟩ := (mem_fsDomain h2M).mp hq
  have hβ2 : β ∈ aleph2In M :=
    let ⟨ξ, hβξ⟩ := mem_dom.mp hβq; (ZFSet.pair_mem_prod.mp (hqSub hβξ)).1
  have hβM : β ∈ M := hT h2M hβ2
  have hp'In : restrict p β ∈ fsDomain M (aleph2In M) :=
    fsDomain_mono hβM h2M (fun _ h => isOrdinal_aleph2In.isTransitive _ hβ2 h)
      (restrict_mem_fsDomain h2M hβM (fun _ h => isOrdinal_aleph2In.isTransitive _ hβ2 h) hp)
  have hRestrChar : ∀ p', ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ p')) ↔
      p' = restrict p β := by
    intro p'; constructor
    · rintro ⟨h1, h2⟩; ext z; rw [mem_restrict]
      exact ⟨fun hz => let ⟨hzp, γ, hγ, ξ, _, hE⟩ := h1 z hz; ⟨hzp, γ, hγ, ξ, hE⟩,
        fun ⟨hzp, γ, hγ, ξ, hE⟩ => h2 z hzp ⟨γ, hγ, ξ,
          (ZFSet.pair_mem_prod.mp (hpSub (hE ▸ hzp))).2, hE⟩⟩
    · rintro rfl
      exact ⟨fun z hz => let ⟨hzp, γ, hγ, ξ, hE⟩ := mem_restrict.mp hz
          ⟨hzp, γ, hγ, ξ, (ZFSet.pair_mem_prod.mp (hpSub (hE ▸ hzp))).2, hE⟩,
        fun z hzp ⟨γ, hγ, ξ, _, hE⟩ => mem_restrict.mpr ⟨hzp, γ, hγ, ξ, hE⟩⟩
  have hpp := pair_apply_mem hpF (hDSub hβq)
  have hqp := pair_apply_mem hqF hβq
  exact ⟨fun h => h (restrict p β) hp'In ((hRestrChar _).mpr rfl)
      _ (mem_ran.mpr ⟨β, hpp⟩) hpp _ (mem_ran.mpr ⟨β, hqp⟩) hqp,
    fun h p' _ hp'Eq a _ hβa b _ hβb => by
      rw [(hRestrChar p').mp hp'Eq, ← apply_eq_of_mem hpF hβa, ← apply_eq_of_mem hqF hβb]; exact h⟩

theorem oca_book_stepLe_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {α r : ZFSet.{u}} (hαM : α ∈ M) (hrM : r ∈ M) : oca_book_stepLe M α r ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M := fsDomain_mem (M := M) h2M
  have hCntM := fsCntFuns_mem (M := M)
  have hD1 := (oca_book_stepLeCondPD 0 2 3 1 4 5 6).toDefinable1 (M := M)
    [fsDomain M (aleph2In M), α, r, aleph1In M, fsCntFuns M, ∅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hP2M
      · exact hαM
      · exact hrM
      · exact h1M
      · exact hCntM
      · exact TransitiveModel.empty_mem M)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hP2M hP2M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact oca_book_stepLeCond_iff α r (ρ 0)

/-- The bookkeeping `ocaBook` lists at `α` names for a good pair, and `enumPair` lists its
homogeneous poset `F` with the start `gU` at `γ`. -/
def oca_book_hasOcaWit (M : Set ZFSet.{u}) [TransitiveModel M]
    (eFin enumPair ocaBook α leα γ gU F : ZFSet.{u}) : Prop :=
  ∃ p₁ ∈ fsDomain M (aleph2In M), ∃ tb ∈ ZFSet.prod (ocaNiceX M) (ocaNiceB M),
    ZFSet.pair α (ZFSet.pair p₁ tb) ∈ ocaBook ∧
    ∃ τX ∈ ocaNiceX M, ∃ τB ∈ ocaNiceB M, tb = ZFSet.pair τX τB ∧
    dom p₁ ⊆ α ∧ ZFSet.pair γ (ZFSet.pair gU F) ∈ enumPair ∧
    oca_goodPairRaw eFin α leα p₁ τX τB gU F (aleph1In M) ZFSet.omega.{u}
      (finSeqs ZFSet.omega.{u}) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅

/-- The iterand at `α` is `F`: the one listed by `maBook` if the tag is `0`, and the poset of the
first good pair listed by `ocaBook`, or `trivF` if there is none, if the tag is `1`. -/
def oca_book_isStepF (M : Set ZFSet.{u}) [TransitiveModel M]
    (eFin enumPair tag maBook ocaBook trivF α leα F : ZFSet.{u}) : Prop :=
  (ZFSet.pair α (zfNat 0) ∈ tag ∧ ZFSet.pair α F ∈ maBook) ∨
  (ZFSet.pair α (zfNat 1) ∈ tag ∧
    ((∃ γ ∈ aleph2In M, ∃ gU ∈ fsCntFuns M,
      oca_book_hasOcaWit M eFin enumPair ocaBook α leα γ gU F ∧
        ∀ γ' ∈ γ, ∀ gU' ∈ fsCntFuns M, ∀ F' ∈ fsNicePreorders M,
          ¬ oca_book_hasOcaWit M eFin enumPair ocaBook α leα γ' gU' F') ∨
     (F = trivF ∧ ∀ γ ∈ aleph2In M, ∀ gU ∈ fsCntFuns M, ∀ F' ∈ fsNicePreorders M,
        ¬ oca_book_hasOcaWit M eFin enumPair ocaBook α leα γ gU F')))

theorem oca_book_exUniqF {M : Set ZFSet.{u}} [TransitiveModel M]
    {eFin enumPair tag maBook ocaBook trivF : ZFSet.{u}}
    (hEnumPairF : ZFSet.IsFunc (aleph2In M) (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)) enumPair)
    (hTagF : ZFSet.IsFunc (aleph2In M) (zfNat.{u} 2) tag)
    (hMaBookF : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) maBook)
    (hTrivFM : trivF ∈ fsNicePreorders M) :
    ∀ α ∈ aleph2In M, ∀ leα,
      ∃! F, F ∈ fsNicePreorders M ∧
        oca_book_isStepF M eFin enumPair tag maBook ocaBook trivF α leα F := by
  intro α hα leα
  obtain ⟨b, hαb, _⟩ := hTagF.2 α hα
  have hb2 := (ZFSet.pair_mem_prod.mp (hTagF.1 hαb)).2
  obtain ⟨t, ht, rfl⟩ := oca_mem_zfNat_iff.mp hb2
  rcases (show t = 0 ∨ t = 1 by omega) with rfl | rfl
  · obtain ⟨F, hαF, huF⟩ := hMaBookF.2 α hα
    have hFN := (ZFSet.pair_mem_prod.mp (hMaBookF.1 hαF)).2
    refine ⟨F, ⟨hFN, Or.inl ⟨hαb, hαF⟩⟩, fun F' ⟨_, hC⟩ => ?_⟩
    rcases hC with ⟨_, hαF'⟩ | ⟨hα1, _⟩
    · exact huF F' hαF'
    · exact (Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc hTagF).2 α _ _ hαb hα1))).elim
  · by_cases hEx : ∃ γ ∈ aleph2In M, ∃ gU ∈ fsCntFuns M, ∃ F ∈ fsNicePreorders M,
        oca_book_hasOcaWit M eFin enumPair ocaBook α leα γ gU F
    · obtain ⟨γ₀, hγ₀, gU₀, hgU₀, F₀, hF₀, hW₀⟩ := hEx
      let S : Set Ordinal.{u} := { rk | ∃ γ ∈ aleph2In M, ∃ gU ∈ fsCntFuns M,
        ∃ F ∈ fsNicePreorders M, oca_book_hasOcaWit M eFin enumPair ocaBook α leα γ gU F ∧
          rk = γ.rank }
      obtain ⟨γ, hγ2, gU, hgU, F, hFN, hW, hrk⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ₀.rank, γ₀, hγ₀, gU₀, hgU₀, F₀, hF₀, hW₀, rfl⟩
      have hMin : ∀ γ' ∈ γ, ∀ gU' ∈ fsCntFuns M, ∀ F' ∈ fsNicePreorders M,
          ¬ oca_book_hasOcaWit M eFin enumPair ocaBook α leα γ' gU' F' :=
            fun γ' hγ' gU' hgU' F' hF' hW' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ', isOrdinal_aleph2In.isTransitive _ hγ2 hγ', gU', hgU', F', hF', hW', rfl⟩
          (hrk ▸ ZFSet.rank_lt_of_mem hγ')
      refine ⟨F, ⟨hFN, Or.inr ⟨hαb, Or.inl ⟨γ, hγ2, gU, hgU, hW, hMin⟩⟩⟩, fun F' ⟨hF'N, hC⟩ => ?_⟩
      rcases hC with ⟨hα0, _⟩ | ⟨_, hC1⟩
      · exact (Nat.zero_ne_one (zfNat_injective
          ((isFunction_of_isFunc hTagF).2 α _ _ hα0 hαb))).elim
      · rcases hC1 with ⟨γ', hγ'2, gU', hgU', hW', hMin'⟩ | ⟨_, hNone⟩
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hγ'2)
              (isOrdinal_aleph2In.mem hγ2) with hlt | hEq | hgt
          · exact (hMin γ' hlt gU' hgU' F' hF'N hW').elim
          · subst hEq
            obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hPr1, _⟩ := hW
            obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hPr2, _⟩ := hW'
            exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hEnumPairF).2 γ' _ _ hPr2 hPr1)).2
          · exact (hMin' γ hgt gU hgU F hFN hW).elim
        · exact (hNone γ hγ2 gU hgU F hFN hW).elim
    · push Not at hEx
      refine ⟨trivF, ⟨hTrivFM, Or.inr ⟨hαb, Or.inr ⟨rfl, hEx⟩⟩⟩, fun F' ⟨hF'N, hC⟩ => ?_⟩
      rcases hC with ⟨hα0, _⟩ | ⟨_, hC1⟩
      · exact (Nat.zero_ne_one (zfNat_injective
          ((isFunction_of_isFunc hTagF).2 α _ _ hα0 hαb))).elim
      · rcases hC1 with ⟨γ', hγ'2, gU', hgU', hW', _⟩ | ⟨hEq, _⟩
        · exact (hEx γ' hγ'2 gU' hgU' F' hF'N hW').elim
        · exact hEq

theorem oca_book_G_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {eFin enumPair tag maBook ocaBook trivF : ZFSet.{u}}
    (heFinM : eFin ∈ M) (hEnumPairM : enumPair ∈ M) (hTagM : tag ∈ M)
    (hMaBookM : maBook ∈ M) (hOcaBookM : ocaBook ∈ M) (hTrivFM : trivF ∈ fsNicePreorders M)
    (hExUniqF : ∀ α ∈ aleph2In M, ∀ leα,
      ∃! F, F ∈ fsNicePreorders M ∧
        oca_book_isStepF M eFin enumPair tag maBook ocaBook trivF α leα F) :
    Definable3 M (fun α r y => y = ZFSet.pair (oca_book_stepLe M α r)
      (by classical
          exact if h : α ∈ aleph2In M then
            Classical.choose (hExUniqF α h (oca_book_stepLe M α r)).exists else trivF)) := by
  classical
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hP2M := fsDomain_mem (M := M) h2M
  have hCntM := fsCntFuns_mem (M := M)
  have hPreM := fsNicePreorders_mem (M := M)
  have hDom (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) ⊆ ρ j) :=
    PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))
  have hPairMemNested (aI bI cI fI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ρ aI) (ZFSet.pair (ρ bI) (ρ cI)) ∈ ρ fI) :=
    (PureDelta0.bex_pair_mem fI ((PureDelta0.eq 1 (aI + 2)).and
      (PureDelta0.isPair (bI + 2) (cI + 2) 0))).of_iff fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
         fun h => ⟨ρ aI, ZFSet.pair (ρ bI) (ρ cI), h, rfl, rfl⟩⟩
  have hWitPD (αI leI γI gUI FI P2I tbMI obI nxI nbI epI eFinI w1I wI fsI cntI empI : ℕ) :
      PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p₁ ∈ ρ P2I, ∃ tb ∈ ρ tbMI, ZFSet.pair (ρ αI) (ZFSet.pair p₁ tb) ∈ ρ obI ∧
          ∃ τX ∈ ρ nxI, ∃ τB ∈ ρ nbI, tb = ZFSet.pair τX τB ∧
          dom p₁ ⊆ ρ αI ∧ ZFSet.pair (ρ γI) (ZFSet.pair (ρ gUI) (ρ FI)) ∈ ρ epI ∧
          oca_goodPairRaw (ρ eFinI) (ρ αI) (ρ leI) p₁ τX τB (ρ gUI) (ρ FI)
            (ρ w1I) (ρ wI) (ρ fsI) (ρ P2I) (ρ cntI) (ρ empI)) :=
    PureDelta0.bex P2I (PureDelta0.bex (tbMI + 1)
      ((hPairMemNested (αI + 2) 1 0 (obI + 2)).and
       (PureDelta0.bex (nxI + 2) (PureDelta0.bex (nbI + 3)
         ((PureDelta0.isPair 1 0 2).and
          ((hDom 3 (αI + 4)).and
           ((hPairMemNested (γI + 4) (gUI + 4) (FI + 4) (epI + 4)).and
            (oca_pd_goodPairRaw (eFinI + 4) (αI + 4) (leI + 4) 3 1 0 (gUI + 4) (FI + 4)
              (w1I + 4) (wI + 4) (fsI + 4) (P2I + 4) (cntI + 4) (empI + 4)))))))))
  have hRaw : PureDelta0 _ :=
    oca_pd_bex_sUnion 2 (oca_pd_bex_sUnion 3
      ((PureDelta0.isPair 1 0 4).and
       ((PureDelta0.mem 0 23).and
        (((PureDelta0.ball 1 ((PureDelta0.mem 0 6).and
            (oca_book_stepLeCondPD 0 3 4 7 8 9 10))).and
          (PureDelta0.ball 5 ((oca_book_stepLeCondPD 0 3 4 7 8 9 10).imp (PureDelta0.mem 0 2)))).and
         ((((PureDelta0.mem 2 10).and
            (((PureDelta0.pair_mem 2 12 11).and (PureDelta0.pair_mem 2 0 13)).or
             ((PureDelta0.pair_mem 2 14 11).and
              ((PureDelta0.bex 10 (PureDelta0.bex 9
                 ((hWitPD 4 3 1 0 2 8 17 18 19 20 21 22 9 23 24 10 11).and
                  (PureDelta0.ball 1 (PureDelta0.ball 11 (PureDelta0.ball 27
                    (hWitPD 7 6 2 1 0 11 20 21 22 23 24 25 12 26 27 13 14).not)))))).or
               ((PureDelta0.eq 0 24).and
                (PureDelta0.ball 10 (PureDelta0.ball 9 (PureDelta0.ball 25
                  (hWitPD 5 4 2 1 0 9 18 19 20 21 22 23 10 24 25 11 12).not)))))))).or
           ((PureDelta0.mem 2 10).not.and (PureDelta0.eq 0 24))))))))
  have hD3 := hRaw.toDefinable3 (M := M)
    [ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)),
     fsDomain M (aleph2In M), aleph1In M, fsCntFuns M, ∅, aleph2In M,
     tag, zfNat.{u} 0, maBook, zfNat.{u} 1,
     ZFSet.prod (ocaNiceX M) (ocaNiceB M), ocaBook, ocaNiceX M, ocaNiceB M,
     enumPair, eFin, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u},
     fsNicePreorders M, trivF] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact TransitiveModel.prod_mem hP2M hP2M
      · exact hP2M
      · exact h1M
      · exact hCntM
      · exact TransitiveModel.empty_mem M
      · exact h2M
      · exact hTagM
      · exact hT hW (zfNat_mem_omega 0)
      · exact hMaBookM
      · exact hT hW (zfNat_mem_omega 1)
      · exact TransitiveModel.prod_mem ocaNiceX_mem ocaNiceB_mem
      · exact hOcaBookM
      · exact ocaNiceX_mem
      · exact ocaNiceB_mem
      · exact hEnumPairM
      · exact heFinM
      · exact hW
      · exact hFS
      · exact hPreM
      · exact hT hPreM hTrivFM)
  refine hD3.of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  set α := ρ 0; set r := ρ 1; set y := ρ 2
  have hLeEqIff : ∀ leα,
      ((∀ pr ∈ leα, pr ∈ ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)) ∧
        (∃ p ∈ fsDomain M (aleph2In M), ∃ q ∈ fsDomain M (aleph2In M),
          pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧
          (∀ β ∈ dom q, ∃ ξ ∈ ran p, ZFSet.pair β ξ ∈ p) ∧
          ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
            ∀ leβ ∈ ZFSet.sUnion pairβ, ∀ Fβ ∈ ZFSet.sUnion pairβ, pairβ = ZFSet.pair leβ Fβ →
              oca_fsStageGoodRaw β leβ Fβ (aleph1In M) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ →
              ∀ p' ∈ fsDomain M (aleph2In M),
                ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
                 (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ p')) →
                ∀ a ∈ ran p, ZFSet.pair β a ∈ p → ∀ b ∈ ran q, ZFSet.pair β b ∈ q →
                  oca_fsNameMemRaw β leβ Fβ p' a b (fsDomain M (aleph2In M)))) ∧
       ∀ pr ∈ ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)),
        (∃ p ∈ fsDomain M (aleph2In M), ∃ q ∈ fsDomain M (aleph2In M),
          pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧
          (∀ β ∈ dom q, ∃ ξ ∈ ran p, ZFSet.pair β ξ ∈ p) ∧
          ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
            ∀ leβ ∈ ZFSet.sUnion pairβ, ∀ Fβ ∈ ZFSet.sUnion pairβ, pairβ = ZFSet.pair leβ Fβ →
              oca_fsStageGoodRaw β leβ Fβ (aleph1In M) (fsDomain M (aleph2In M)) (fsCntFuns M) ∅ →
              ∀ p' ∈ fsDomain M (aleph2In M),
                ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
                 (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ p')) →
                ∀ a ∈ ran p, ZFSet.pair β a ∈ p → ∀ b ∈ ran q, ZFSet.pair β b ∈ q →
                  oca_fsNameMemRaw β leβ Fβ p' a b (fsDomain M (aleph2In M))) → pr ∈ leα) ↔
      leα = oca_book_stepLe M α r := fun leα =>
    ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun pr => by
       rw [oca_book_stepLe, ZFSet.mem_sep]
       exact ⟨fun h => let ⟨hp, hc⟩ := h1 pr h; ⟨hp, (oca_book_stepLeCond_iff α r pr).mp hc⟩,
         fun ⟨hp, hc⟩ => h2 pr hp ((oca_book_stepLeCond_iff α r pr).mpr hc)⟩,
     fun hEq => hEq ▸ ⟨fun pr hpr => let ⟨hp, hc⟩ := ZFSet.mem_sep.mp hpr
         ⟨hp, (oca_book_stepLeCond_iff α r pr).mpr hc⟩,
       fun pr hp hc => ZFSet.mem_sep.mpr ⟨hp, (oca_book_stepLeCond_iff α r pr).mp hc⟩⟩⟩
  constructor
  · rintro ⟨leα, _, F, _, hyEq, hFN, hLeRaw, hFC⟩
    have hLeEq : leα = oca_book_stepLe M α r := (hLeEqIff leα).mp hLeRaw
    subst hLeEq; rw [hyEq]; congr 1
    rcases hFC with ⟨hα2, hStep⟩ | ⟨hNot, hEq⟩
    · rw [dite_eq_left hα2]
      exact (hExUniqF α hα2 (oca_book_stepLe M α r)).unique ⟨hFN, hStep⟩
        (Classical.choose_spec (hExUniqF α hα2 (oca_book_stepLe M α r)).exists)
    · rw [dite_eq_right hNot]; exact hEq
  · intro hy; rw [hy]
    set F := if h : α ∈ aleph2In M then
      Classical.choose (hExUniqF α h (oca_book_stepLe M α r)).exists else trivF
    have hIn1 : oca_book_stepLe M α r ∈ ZFSet.sUnion (ZFSet.pair (oca_book_stepLe M α r) F) :=
      ZFSet.mem_sUnion.mpr ⟨{oca_book_stepLe M α r}, ZFSet.mem_pair.mpr (Or.inl rfl),
        ZFSet.mem_singleton.mpr rfl⟩
    have hIn2 : F ∈ ZFSet.sUnion (ZFSet.pair (oca_book_stepLe M α r) F) :=
      ZFSet.mem_sUnion.mpr ⟨{oca_book_stepLe M α r, F}, ZFSet.mem_pair.mpr (Or.inr rfl),
        ZFSet.mem_pair.mpr (Or.inr rfl)⟩
    refine ⟨oca_book_stepLe M α r, hIn1, F, hIn2, rfl, ?_,
        (hLeEqIff (oca_book_stepLe M α r)).mpr rfl, ?_⟩
    · by_cases h : α ∈ aleph2In M
      · dsimp only [F]; rw [dite_eq_left h]
        exact (Classical.choose_spec (hExUniqF α h (oca_book_stepLe M α r)).exists).1
      · dsimp only [F]; rw [dite_eq_right h]; exact hTrivFM
    · by_cases h : α ∈ aleph2In M
      · left; refine ⟨h, ?_⟩
        dsimp only [F]; rw [dite_eq_left h]
        exact (Classical.choose_spec (hExUniqF α h (oca_book_stepLe M α r)).exists).2
      · right; refine ⟨h, ?_⟩; dsimp only [F]; rw [dite_eq_right h]

theorem oca_book_leSync {M : Set ZFSet.{u}} [TransitiveModel M]
    {book : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hBookF : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hGraphVal : ∀ α ∈ aleph2In M,
      wfRec G α = ZFSet.pair (oca_book_stepLe M α (wfRecGraph G α)) (apply book α)) :
    ∀ α ∈ aleph2In M, oca_book_stepLe M α (wfRecGraph G α) = fsIterLe M book α := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hIsFnWf (H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
      IsFunction (wfRecGraph H x) :=
    ⟨fun _ hp => let ⟨z, _, hz⟩ := mem_wfRecGraph.mp hp; ⟨z, wfRec H z, hz⟩,
     fun _ _ _ h1 h2 => by
       obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
       rw [hEq]⟩
  intro α hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hαM : α ∈ M := hT h2M hα
    have hαSub : α ⊆ aleph2In M := fun β hβ => isOrdinal_aleph2In.isTransitive _ hα hβ
    rw [fsIterLe, wfRec_eq, fsIterStep, oca_book_stepLe]
    ext pr; rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hpr => ?_
    have hDomIff : ∀ q, q ∈ fsDomain M α ↔ q ∈ fsDomain M (aleph2In M) ∧ dom q ⊆ α :=
      fun q => mem_fsDomain_iff_dom_subset hαM h2M hαSub
    constructor
    · rintro ⟨p, hp2, q, hq2, hEq, hdp, hdq, hsub, hAll⟩
      refine ⟨p, q, hEq, (hDomIff p).mpr ⟨hp2, hdp⟩, (hDomIff q).mpr ⟨hq2, hdq⟩, hsub,
        fun β hβq hGood => ?_⟩
      have hβα : β ∈ α := hdq hβq
      have hβ2 : β ∈ aleph2In M := hαSub hβα
      have hβM : β ∈ M := hT h2M hβ2
      have hβSub : β ⊆ aleph2In M := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hβ2 hγ
      have hIH : oca_book_stepLe M β (wfRecGraph G β) = fsIterLe M book β := ih β hβα hβ2
      have hAppR : apply (wfRecGraph (fsIterStep M book) α) β = fsIterLe M book β :=
        apply_eq_of_mem (hIsFnWf (fsIterStep M book) α) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
      have hFβN : apply book β ∈ fsNicePreorders M :=
        (ZFSet.pair_mem_prod.mp (hBookF.1 (pair_apply_mem (isFunction_of_isFunc hBookF)
          ((dom_eq_of_isFunc hBookF).symm ▸ hβ2)))).2
      have hGβ : ZFSet.pair β (ZFSet.pair (fsIterLe M book β) (apply book β)) ∈ wfRecGraph G α := by
        rw [← hIH, ← hGraphVal β hβ2]
        exact mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
      have hIn1 : fsIterLe M book β ∈
          ZFSet.sUnion (ZFSet.pair (fsIterLe M book β) (apply book β)) :=
        ZFSet.mem_sUnion.mpr ⟨{fsIterLe M book β}, ZFSet.mem_pair.mpr (Or.inl rfl),
          ZFSet.mem_singleton.mpr rfl⟩
      have hIn2 : apply book β ∈ ZFSet.sUnion (ZFSet.pair (fsIterLe M book β) (apply book β)) :=
        ZFSet.mem_sUnion.mpr ⟨{fsIterLe M book β, apply book β},
          ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.mem_pair.mpr (Or.inr rfl)⟩
      rw [hAppR] at hGood ⊢
      have hRawGood := (oca_fsStageGoodRaw_iff hβM hβSub hFβN).mpr hGood
      have hRawMem := hAll β hβq _ (mem_ran.mpr ⟨β, hGβ⟩) hGβ _ hIn1 _ hIn2 rfl hRawGood
      obtain ⟨_, hpSub, hpF, _⟩ := (mem_fsDomain h2M).mp hp2
      obtain ⟨_, hqSub, hqF, _⟩ := (mem_fsDomain h2M).mp hq2
      have ha1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpF (hsub hβq)))).2
      have hb1 := (ZFSet.pair_mem_prod.mp (hqSub (pair_apply_mem hqF hβq))).2
      exact (oca_fsNameMemRaw_iff hβM hβSub (TransitiveModel.prod_mem h1M h1M) hFβN
        (ZFSet.pair_mem_prod.mpr ⟨ha1, hb1⟩)).mp hRawMem
    · rintro ⟨p, q, hEq, hpα, hqα, hsub, hAll⟩
      obtain ⟨hp2, hdp⟩ := (hDomIff p).mp hpα
      obtain ⟨hq2, hdq⟩ := (hDomIff q).mp hqα
      refine ⟨p, hp2, q, hq2, hEq, hdp, hdq, hsub,
        fun β hβq pairβ _ hβpair leβ _ Fβ _ hPairEq hRawGood => ?_⟩
      have hβα : β ∈ α := hdq hβq
      have hβ2 : β ∈ aleph2In M := hαSub hβα
      have hβM : β ∈ M := hT h2M hβ2
      have hβSub : β ⊆ aleph2In M := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hβ2 hγ
      obtain ⟨β', _, hGeq⟩ := mem_wfRecGraph.mp hβpair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hGeq
      rw [hGraphVal β hβ2] at hPairEq
      obtain ⟨hLeEq, hFEq⟩ := ZFSet.pair_inj.mp hPairEq
      have hIH : oca_book_stepLe M β (wfRecGraph G β) = fsIterLe M book β := ih β hβα hβ2
      have hLe' : leβ = fsIterLe M book β := hLeEq.symm.trans hIH
      subst hLe'; subst hFEq
      have hFβN : apply book β ∈ fsNicePreorders M :=
        (ZFSet.pair_mem_prod.mp (hBookF.1 (pair_apply_mem (isFunction_of_isFunc hBookF)
          ((dom_eq_of_isFunc hBookF).symm ▸ hβ2)))).2
      have hGood : FSStageGood M β (fsIterLe M book β) (apply book β) :=
        (oca_fsStageGoodRaw_iff hβM hβSub hFβN).mp hRawGood
      have hAppR : apply (wfRecGraph (fsIterStep M book) α) β = fsIterLe M book β :=
        apply_eq_of_mem (hIsFnWf (fsIterStep M book) α) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
      have hMem := hAppR ▸ hAll β hβq (hAppR.symm ▸ hGood)
      obtain ⟨_, hpSub, hpF, _⟩ := (mem_fsDomain h2M).mp hp2
      obtain ⟨_, hqSub, hqF, _⟩ := (mem_fsDomain h2M).mp hq2
      have ha1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpF (hsub hβq)))).2
      have hb1 := (ZFSet.pair_mem_prod.mp (hqSub (pair_apply_mem hqF hβq))).2
      exact (oca_fsNameMemRaw_iff hβM hβSub (TransitiveModel.prod_mem h1M h1M) hFβN
        (ZFSet.pair_mem_prod.mpr ⟨ha1, hb1⟩)).mpr hMem

private theorem oca_build_bookkeeping {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M) :
    ∃ eFin ∈ M, ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin ∧
      apply eFin ∅ = ∅ ∧
      (∀ S ∈ nsvFinSubsetsIn M (aleph1In M), ∃ ξ ∈ aleph1In M, apply eFin ξ = S) ∧
      ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
        (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
          ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F) ∧
        ∀ p₁ ∈ fsDomain M (aleph2In M), ∀ τX ∈ ocaNiceX M, ∀ τB ∈ ocaNiceB M,
          ∀ α₀ ∈ aleph2In M, ∃ α ∈ aleph2In M, α₀ ∈ α ∧
            (p₁ ∈ fsDomain M α →
              (∃ gU ∈ fsCntFuns M, ∃ F ∈ fsNicePreorders M,
                OCAGoodPair M eFin α (fsIterLe M book α) p₁ τX τB gU F) →
              ∃ gU ∈ fsCntFuns M,
                OCAGoodPair M eFin α (fsIterLe M book α) p₁ τX τB gU (apply book α)) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M := fsDomain_mem (M := M) h2M
  have hPreM := fsNicePreorders_mem (M := M)
  obtain ⟨⟨eFin, heFinM, heFinF, heFin0, heFinSurj⟩,
    ⟨enumPair, hEnumPairM, hEnumPairF, hEnumPairSurj⟩,
    ⟨tag, hTagM, hTagF, maBook, hMaBookM, hMaBookF, ocaBook, hOcaBookM, hOcaBookF,
      hMaCof, hOcaCof⟩⟩ := oca_fsIter_book_data hGCH
  let trivF := ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ({∅} : ZFSet.{u})
  have hTrivFM : trivF ∈ fsNicePreorders M :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M) (cntSubsetsIn_mem hP2M)).mpr
      ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => let ⟨k, hk, v, hv, hE⟩ := ZFSet.mem_prod.mp hp
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, (ZFSet.mem_singleton.mp hv) ▸
           (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.empty_mem M,
             fun _ h => (ZFSet.notMem_empty _ h).elim,
             ⟨∅, TransitiveModel.empty_mem M,
               ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
               fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩⟩,
       fun k hk => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.mem_singleton.mpr rfl⟩,
         fun v hv => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hv).2⟩⟩
  have hExUniqF := oca_book_exUniqF (eFin := eFin) (ocaBook := ocaBook)
    hEnumPairF hTagF hMaBookF hTrivFM
  classical
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pair (oca_book_stepLe M α r)
      (if h : α ∈
        aleph2In M then Classical.choose (hExUniqF α h (oca_book_stepLe M α r)).exists else trivF)
  have hGM : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α hαM r hrM => by
    refine TransitiveModel.pair_mem (oca_book_stepLe_mem hαM hrM) ?_
    by_cases h : α ∈ aleph2In M
    · rw [dite_eq_left h]; exact hT hPreM (Classical.choose_spec (hExUniqF α h
        (oca_book_stepLe M α r)).exists).1
    · rw [dite_eq_right h]; exact hT hPreM hTrivFM
  have hGDef : Definable3 M (fun α r y => y = G α r) :=
    oca_book_G_def heFinM hEnumPairM hTagM hMaBookM hOcaBookM hTrivFM hExUniqF
  let graph := wfRecGraph G (aleph2In M)
  have hGraphM : graph ∈ M := wfRecGraph_mem hGM hGDef h2M
  let book := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M, pr = ZFSet.pair α F ∧
      ∃ pairα ∈ ran graph, ZFSet.pair α pairα ∈ graph ∧
        ∃ leα ∈ ZFSet.sUnion pairα, pairα = ZFSet.pair leα F)
    (ZFSet.prod (aleph2In M) (fsNicePreorders M))
  have hBookM : book ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair α F ∧
          ∃ pairα ∈ ran (ρ 3), ZFSet.pair α pairα ∈ ρ 3 ∧
            ∃ leα ∈ ZFSet.sUnion pairα, pairα = ZFSet.pair leα F) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          (oca_pd_bex_sUnion 0 (PureDelta0.isPair 0 2 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, fsNicePreorders M, graph] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hPreM)
  have hGraphVal : ∀ α (hα : α ∈ aleph2In M),
      wfRec G α = ZFSet.pair (oca_book_stepLe M α (wfRecGraph G α))
        (Classical.choose (hExUniqF α hα (oca_book_stepLe M α (wfRecGraph G α))).exists) := by
    intro α hα; rw [wfRec_eq]; dsimp only [G]; rw [dite_eq_left hα]
  have hBookF : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    set leα := oca_book_stepLe M α (wfRecGraph G α)
    set F := Classical.choose (hExUniqF α hα leα).exists
    have hFN : F ∈ fsNicePreorders M := (Classical.choose_spec (hExUniqF α hα leα).exists).1
    have hGpr : ZFSet.pair α (ZFSet.pair leα F) ∈ graph :=
      (hGraphVal α hα) ▸ mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
    have hLeIn : leα ∈ ZFSet.sUnion (ZFSet.pair leα F) :=
      ZFSet.mem_sUnion.mpr ⟨{leα}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_singleton.mpr rfl⟩
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩, α, hα, F, hFN, rfl,
      ZFSet.pair leα F, mem_ran.mpr ⟨α, hGpr⟩, hGpr, leα, hLeIn, rfl⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, pairα, _, hpr', leα', _, hPairEq⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨α', _, hEqG⟩ := mem_wfRecGraph.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqG
    rw [hGraphVal α hα] at hPairEq
    exact (ZFSet.pair_inj.mp hPairEq).2.symm
  have hBookApp : ∀ α (hα : α ∈ aleph2In M),
      apply book α =
        Classical.choose (hExUniqF α hα (oca_book_stepLe M α (wfRecGraph G α))).exists := by
    intro α hα
    set leα := oca_book_stepLe M α (wfRecGraph G α)
    set F := Classical.choose (hExUniqF α hα leα).exists
    have hFN : F ∈ fsNicePreorders M := (Classical.choose_spec (hExUniqF α hα leα).exists).1
    have hGpr : ZFSet.pair α (ZFSet.pair leα F) ∈ graph :=
      (hGraphVal α hα) ▸ mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
    have hLeIn : leα ∈ ZFSet.sUnion (ZFSet.pair leα F) :=
      ZFSet.mem_sUnion.mpr ⟨{leα}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_singleton.mpr rfl⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hBookF)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩, α, hα, F, hFN, rfl,
        ZFSet.pair leα F, mem_ran.mpr ⟨α, hGpr⟩, hGpr, leα, hLeIn, rfl⟩)
  have hLeSync := oca_book_leSync hBookF fun α hα => (hGraphVal α hα).trans (by rw [hBookApp α hα])
  refine ⟨eFin, heFinM, heFinF, heFin0, heFinSurj, book, hBookM, hBookF, ?_, ?_⟩
  · intro F hFN α₀ hα₀
    obtain ⟨α, hα2, hα₀α, hTag0, hMaEq⟩ := hMaCof F hFN α₀ hα₀
    refine ⟨α, hα2, hα₀α, ?_⟩
    have hSpec :=
        (Classical.choose_spec (hExUniqF α hα2 (oca_book_stepLe M α (wfRecGraph G α))).exists).2
    rw [hBookApp α hα2]
    have hTag0p : ZFSet.pair α (zfNat 0) ∈ tag :=
      hTag0 ▸ pair_apply_mem (isFunction_of_isFunc hTagF) ((dom_eq_of_isFunc hTagF).symm ▸ hα2)
    have hMaP : ZFSet.pair α F ∈ maBook :=
      hMaEq ▸ pair_apply_mem (isFunction_of_isFunc hMaBookF) ((dom_eq_of_isFunc hMaBookF).symm ▸
        hα2)
    rcases hSpec with ⟨_, hMaP'⟩ | ⟨hTag1p, _⟩
    · exact (isFunction_of_isFunc hMaBookF).2 α _ F hMaP' hMaP
    · exact (Nat.zero_ne_one (zfNat_injective
        ((isFunction_of_isFunc hTagF).2 α _ _ hTag0p hTag1p))).elim
  · intro p₁ hp₁ τX hτX τB hτB α₀ hα₀
    have hInstIn : ZFSet.pair p₁ (ZFSet.pair τX τB) ∈ ocaInstSpace M :=
      ZFSet.pair_mem_prod.mpr ⟨hp₁, ZFSet.pair_mem_prod.mpr ⟨hτX, hτB⟩⟩
    obtain ⟨α, hα2, hα₀α, hTag1, hOcaEq⟩ := hOcaCof _ hInstIn α₀ hα₀
    refine ⟨α, hα2, hα₀α, fun hp₁α ⟨gU₀, hgU₀, F₀, hF₀, hGood₀⟩ => ?_⟩
    have hαM : α ∈ M := hT h2M hα2
    have hαSub : α ⊆ aleph2In M := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
    have hdomP₁ : dom p₁ ⊆ α := ((mem_fsDomain_iff_dom_subset hαM h2M hαSub).mp hp₁α).2
    have hTag1p : ZFSet.pair α (zfNat 1) ∈ tag :=
      hTag1 ▸ pair_apply_mem (isFunction_of_isFunc hTagF) ((dom_eq_of_isFunc hTagF).symm ▸ hα2)
    have hOcaP : ZFSet.pair α (ZFSet.pair p₁ (ZFSet.pair τX τB)) ∈ ocaBook :=
      hOcaEq ▸ pair_apply_mem (isFunction_of_isFunc hOcaBookF) ((dom_eq_of_isFunc hOcaBookF).symm ▸
        hα2)
    obtain ⟨γ₀, hγ₀2, hEnum0⟩ := hEnumPairSurj (ZFSet.pair gU₀ F₀)
      (ZFSet.pair_mem_prod.mpr ⟨hgU₀, hF₀⟩)
    have hEnum0p : ZFSet.pair γ₀ (ZFSet.pair gU₀ F₀) ∈ enumPair :=
      hEnum0 ▸
        pair_apply_mem (isFunction_of_isFunc hEnumPairF) ((dom_eq_of_isFunc hEnumPairF).symm ▸ hγ₀2)
    have hWit0 : oca_book_hasOcaWit M eFin enumPair ocaBook α (oca_book_stepLe M α
        (wfRecGraph G α)) γ₀ gU₀ F₀ :=
      ⟨p₁, hp₁, ZFSet.pair τX τB, ZFSet.pair_mem_prod.mpr ⟨hτX, hτB⟩, hOcaP,
       τX, hτX, τB, hτB, rfl, hdomP₁, hEnum0p,
       (hLeSync α hα2).symm ▸ (oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hgU₀ hF₀).mpr hGood₀⟩
    have hSpec :=
        Classical.choose_spec (hExUniqF α hα2 (oca_book_stepLe M α (wfRecGraph G α))).exists
    rw [hBookApp α hα2]
    rcases hSpec.2 with ⟨hTag0p, _⟩ | ⟨_, hC1⟩
    · exact (Nat.zero_ne_one (zfNat_injective
        ((isFunction_of_isFunc hTagF).2 α _ _ hTag0p hTag1p))).elim
    · rcases hC1 with ⟨γ, _, gU, hgU, hW, _⟩ | ⟨_, hNone⟩
      · obtain ⟨p₁', _, tb', _, hOcaP', τX', _, τB', _, htb', _, _, hRawG⟩ := hW
        have hEqInst := (isFunction_of_isFunc hOcaBookF).2 α _ _ hOcaP' hOcaP
        obtain ⟨rfl, htbEq⟩ := ZFSet.pair_inj.mp hEqInst
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (htb'.symm.trans htbEq)
        exact ⟨gU, hgU, (oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hgU hSpec.1).mp
          ((hLeSync α hα2) ▸ hRawG)⟩
      · exact (hNone γ₀ hγ₀2 gU₀ hgU₀ F₀ hF₀ hWit0).elim

/-! #### Piece 4.4: Nice-Name Evaluation, Antichain Mixing, and Stage Witness Existence -/

/-- Evaluate a general nice name `τ : D → cntSubsets P₂` on a generic filter set `GSet`. -/
def oca_evalNice (D τ GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k => ∃ t ∈ apply τ k, t ∈ GSet) D

theorem mem_oca_evalNice {D τ GSet k : ZFSet.{u}} :
    k ∈ oca_evalNice D τ GSet ↔ k ∈ D ∧ ∃ t ∈ apply τ k, t ∈ GSet :=
  ZFSet.mem_sep

theorem oca_evalNice_mem_ext (M : CTM.{u})
    {poset : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {D τ : ZFSet.{u}} (hDM : D ∈ M.carrier) (hτM : τ ∈ M.carrier) :
    oca_evalNice D τ (genericSet poset G) ∈ (M.extend poset hG).carrier := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  have hGMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ U ∈ ran (ρ 1), ZFSet.pair (ρ 0) U ∈ ρ 1 ∧ ∃ t ∈ U, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := MG) [τ, genericSet poset G] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hτM
    · exact hGMG)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) (hSub hDM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
  exact ⟨fun ⟨U, hU, hkU, t, htU, htG⟩ => ⟨t, ⟨U, ⟨hU, hkU⟩, htU⟩, htG⟩,
    fun ⟨t, ⟨U, ⟨hU, hkU⟩, htU⟩, htG⟩ => ⟨U, hU, hkU, t, htU, htG⟩⟩

/-- Semantic characterization of `oca_fsNiceMem`: holds iff `k ∈ oca_evalNice D τ K` in every
`P_α`-generic filter `K ∋ p`. -/
private theorem oca_fsNiceMem_iff_forall_generic (M : CTM.{u}) {book α D τ p k : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hDM : D ∈ M.carrier)
    (hτIn : τ ∈ TransitiveModel.funsIn M.carrier D
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier))))
    (hp : p ∈ fsDomain M.carrier α) (hk : k ∈ D) :
    oca_fsNiceMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ p k ↔
      ∀ K : Set ZFSet.{u},
        IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K → p ∈ K →
        k ∈ oca_evalNice D τ
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hT := TransitiveModel.trans (M := M.carrier)
  have hP2M := fsDomain_mem (M := M.carrier) aleph2In_mem
  have hτM := (TransitiveModel.mem_funsIn hDM (cntSubsetsIn_mem hP2M)).mp hτIn |>.1
  have hτF := (TransitiveModel.mem_funsIn hDM (cntSubsetsIn_mem hP2M)).mp hτIn |>.2
  have hAppM : apply τ k ∈ M.carrier :=
    hT (cntSubsetsIn_mem hP2M) (apply_mem_codomain hτF hk)
  constructor
  · intro hNice K hK hpK
    refine mem_oca_evalNice.mpr ⟨hk, ?_⟩
    let E := ZFSet.sep (fun r => (∃ t ∈ apply τ k, t ∈ Pα.P ∧ Pα.Le r t) ∨
        ∀ q ∈ Pα.P, Pα.Le q r → ¬ Pα.Le q p) Pα.P
    have hEM : E ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          ∀ q ∈ ρ 2, ZFSet.pair q (ρ 0) ∈ ρ 3 → ZFSet.pair q (ρ 4) ∉ ρ 3) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
          (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.pair_mem 0 5 4).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply τ k, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hAppM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact hT Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) Pα.P_mem
    have hEDense : Pα.IsDense E := by
      intro q hq
      by_cases hEx : ∃ w ∈ Pα.P, Pα.Le w q ∧ Pα.Le w p
      · obtain ⟨w, hwP, hwq, hwp⟩ := hEx
        obtain ⟨r, hrP, hrw, t, htApp, htP, hrt⟩ := hNice w hwP hwp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htApp, htP, hrt⟩⟩, Pα.le_trans hrw hwq⟩
      · push Not at hEx
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hEx⟩, Pα.le_refl q hq⟩
    obtain ⟨r, hrK, hrE⟩ := hK.meets_dense E hEM hEDense
    obtain ⟨hrP, ⟨t, htApp, htP, hrt⟩ | hNo⟩ := ZFSet.mem_sep.mp hrE
    · exact ⟨t, htApp, (mem_genericSet hK.subset).mpr (hK.upward hrK htP hrt)⟩
    · obtain ⟨w, hwK, hwr, hwp⟩ := hK.directed hrK hpK
      exact (hNo w (hK.subset hwK) hwr hwp).elim
  · intro hAll q hq hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hq
    have hpK : p ∈ K := hK.upward hqK hp hqp
    obtain ⟨_, t, htApp, htG⟩ := mem_oca_evalNice.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.directed hqK htK
    exact ⟨r, hK.subset hrK, hrq, t, htApp, hK.subset htK, hrt⟩

/-- Build a `P_α`-name `σ ∈ M` whose generic valuation under every `P_α`-generic `K` equals
`oca_evalNice D τ (genericSet P_α K)`. -/
theorem oca_nameOfNice_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hOneEmpty : poset.one = ∅) {D τ : ZFSet.{u}}
    (hDM : D ∈ M) (hτM : τ ∈ M) (hτF : IsFunction τ) :
    ∃ σ ∈ M, IsName poset.P σ ∧
      ∀ G : Set ZFSet.{u}, IsGeneric poset G →
        val G σ = oca_evalNice D τ (genericSet poset G) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0P : (∅ : ZFSet.{u}) ∈ poset.P := hOneEmpty ▸ poset.one_mem_P
  let S := ZFSet.sep (fun pr => ∃ k ∈ D, ∃ t ∈ poset.P, pr = ZFSet.pair k t ∧
      ∃ U ∈ ran τ, ZFSet.pair k U ∈ τ ∧ t ∈ U) (ZFSet.prod D poset.P)
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair k t ∧
          ∃ U ∈ ran (ρ 3), ZFSet.pair k U ∈ ρ 3 ∧ t ∈ U) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, poset.P, τ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hDM
      · exact poset.P_mem
      · exact hτM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hDM poset.P_mem)
  have hDef : Definable2 M (fun pr z =>
      ∃ k ∈ M, ∃ t ∈ M, pr = ZFSet.pair k t ∧ z = ZFSet.pair (check ∅ k) t) := by
    have hInner : DefinablePred M (fun ρ =>
        ∃ k ∈ M, ∃ t ∈ M, ∃ c ∈ M,
          ρ 0 = ZFSet.pair k t ∧ c = check ∅ k ∧ ρ 1 = ZFSet.pair c t) :=
      DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.isPair hT hNe 2 1 3).toDefinable.and
          (((definable2_check h0M).reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hT hNe 0 1 4).toDefinable))))
    refine hInner.of_iff fun ρ _ => ⟨fun ⟨k, hk, t, ht, c, _, hpr, hc, hz⟩ =>
        ⟨k, hk, t, ht, hpr, hc ▸ hz⟩,
      fun ⟨k, hk, t, ht, hpr, hz⟩ =>
        ⟨k, hk, t, ht, check ∅ k, check_mem h0M hk, hpr, rfl, hz⟩⟩
  have hFun : ∀ pr ∈ S, ∃! z, z ∈ M ∧
      ∃ k ∈ M, ∃ t ∈ M, pr = ZFSet.pair k t ∧ z = ZFSet.pair (check ∅ k) t := by
    intro pr hpr
    obtain ⟨_, k, hkD, t, htP, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    have hkM := hT hDM hkD
    have htM := hT poset.P_mem htP
    refine ⟨ZFSet.pair (check ∅ k) t,
      ⟨TransitiveModel.pair_mem (check_mem h0M hkM) htM, k, hkM, t, htM, rfl, rfl⟩,
      fun z ⟨_, k', _, t', _, hEq, hz⟩ => ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hz
  obtain ⟨σ, hσM, hσSpec⟩ := TransitiveModel.replacement_of_definable hDef hSM hFun
  have hMemσ : ∀ z, z ∈ σ ↔
      ∃ k ∈ D, ∃ t ∈ apply τ k, t ∈ poset.P ∧ z = ZFSet.pair (check ∅ k) t := by
    intro z; rw [hσSpec]; constructor
    · rintro ⟨_, pr, hprS, k, _, t, _, hprEq, hz⟩
      obtain ⟨_, k', hk'D, t', ht'P, hprEq', U, hU, hkU, htU⟩ := ZFSet.mem_sep.mp hprS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hprEq.symm.trans hprEq')
      exact ⟨k, hk'D, t, ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sep.mpr ⟨hU, hkU⟩, htU⟩, ht'P, hz⟩
    · rintro ⟨k, hkD, t, htApp, htP, rfl⟩
      obtain ⟨U, hU, htU⟩ := ZFSet.mem_sUnion.mp htApp
      obtain ⟨hURan, hkU⟩ := ZFSet.mem_sep.mp hU
      have hkM := hT hDM hkD
      have htM := hT poset.P_mem htP
      exact ⟨TransitiveModel.pair_mem (check_mem h0M hkM) htM, ZFSet.pair k t,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkD, htP⟩, k, hkD, t, htP, rfl,
          U, hURan, hkU, htU⟩, k, hkM, t, htM, rfl, rfl⟩
  refine ⟨σ, hσM, ?_, fun G hG => ?_⟩
  · rw [isName_iff]
    intro z hz
    obtain ⟨k, _, t, _, htP, rfl⟩ := (hMemσ z).mp hz
    exact ⟨check ∅ k, t, rfl, htP, isName_check h0P k⟩
  · have h0G : (∅ : ZFSet.{u}) ∈ G := hOneEmpty ▸ hG.one_mem
    ext x; rw [mem_val, mem_oca_evalNice]; constructor
    · rintro ⟨τ', t, hprσ, htG, rfl⟩
      obtain ⟨k, hkD, t', ht'App, _, hEq⟩ := (hMemσ _).mp hprσ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rw [val_check h0G]
      exact ⟨hkD, t, ht'App, (mem_genericSet hG.subset).mpr htG⟩
    · rintro ⟨hkD, t, htApp, htG⟩
      have htG' : t ∈ G := (mem_genericSet hG.subset).mp htG
      exact ⟨check ∅ x, t, (hMemσ _).mpr ⟨x, hkD, t, htApp, hG.subset htG', rfl⟩, htG',
        val_check h0G x⟩

private def oca_mix_isMaxB {M : Set ZFSet.{u}} [TransitiveModel M]
    (Pα : ForcingPoset M) (fMap r k B : ZFSet.{u}) : Prop :=
  B ∈ antichainsIn M Pα ∧
  (∀ t ∈ B, Pα.Le t r ∧ ∃ f ∈ ran fMap, ZFSet.pair r f ∈ fMap ∧
    ∃ U ∈ ran f, ZFSet.pair k U ∈ f ∧ ∃ s ∈ U, s ∈ Pα.P ∧ Pα.Le t s) ∧
  (∀ t ∈ Pα.P, Pα.Le t r →
    (∃ f ∈ ran fMap, ZFSet.pair r f ∈ fMap ∧
      ∃ U ∈ ran f, ZFSet.pair k U ∈ f ∧ ∃ s ∈ U, s ∈ Pα.P ∧ Pα.Le t s) →
    ∃ b ∈ B, ∃ u ∈ Pα.P, Pα.Le u t ∧ Pα.Le u b)

private theorem oca_mix_build_bMap {M : Set ZFSet.{u}} [TransitiveModel M]
    (Pα : ForcingPoset M) {D A fMap : ZFSet.{u}}
    (hDM : D ∈ M) (hAM : A ∈ M) (hFMapM : fMap ∈ M)
    (hFMapFunc : ZFSet.IsFunc A (TransitiveModel.funsIn M D
      (cntSubsetsIn M (fsDomain M (aleph2In M)))) fMap) :
    ∃ bMap ∈ M, ZFSet.IsFunc (ZFSet.prod A D) (antichainsIn M Pα) bMap ∧
      ∀ r ∈ A, ∀ k ∈ D, oca_mix_isMaxB Pα fMap r k (apply bMap (ZFSet.pair r k)) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hCnt2M := cntSubsetsIn_mem (fsDomain_mem (M := M) h2M)
  have hAntM : antichainsIn M Pα ∈ M := antichainsIn_mem Pα
  obtain ⟨θ, hθM, hθOrd, eAnt, heAntM, heAntF, heAntSurj⟩ := TransitiveModel.choice hAntM
  have hExB : ∀ r ∈ A, ∀ k ∈ D, ∃ B, oca_mix_isMaxB Pα fMap r k B := by
    intro r hr k hk
    have hfIn := apply_mem_codomain hFMapFunc hr
    have hfPair := pair_apply_mem (isFunction_of_isFunc hFMapFunc)
      ((dom_eq_of_isFunc hFMapFunc).symm ▸ hr)
    obtain ⟨_, hfF⟩ := (TransitiveModel.mem_funsIn hDM hCnt2M).mp hfIn
    have hUPair := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hk)
    have hUM : apply (apply fMap r) k ∈ M := hT hCnt2M (apply_mem_codomain hfF hk)
    let Srk := ZFSet.sep (fun t => Pα.Le t r ∧ ∃ s ∈ apply (apply fMap r) k,
        s ∈ Pα.P ∧ Pα.Le t s) Pα.P
    have hSrkM : Srk ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∧
          ∃ s ∈ ρ 3, s ∈ ρ 4 ∧ ZFSet.pair (ρ 0) s ∈ ρ 2) :=
        (PureDelta0.pair_mem 0 1 2).and
          (PureDelta0.bex 3 ((PureDelta0.mem 0 5).and (PureDelta0.pair_mem 1 0 3)))
      have hD1 := hRaw.toDefinable1 (M :=
          M) [r, Pα.le, apply (apply fMap r) k, Pα.P] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hT hAM hr
        · exact Pα.le_mem
        · exact hUM
        · exact Pα.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) Pα.P_mem
    obtain ⟨B, hBAnt, hBSub, hBMax⟩ := exists_max_antichain_in_subset Pα hSrkM ZFSet.sep_subset
    have hCondIff : ∀ t, (∃ f ∈ ran fMap, ZFSet.pair r f ∈ fMap ∧
        ∃ U ∈ ran f, ZFSet.pair k U ∈ f ∧ ∃ s ∈ U, s ∈ Pα.P ∧ Pα.Le t s) ↔
        (∃ s ∈ apply (apply fMap r) k, s ∈ Pα.P ∧ Pα.Le t s) := fun t =>
      ⟨fun ⟨f, _, hrf, U, _, hkU, s, hsU, hsP, hts⟩ => by
         have hfEq := apply_eq_of_mem (isFunction_of_isFunc hFMapFunc) hrf
         rw [← hfEq] at hkU
         have hUEq := apply_eq_of_mem (isFunction_of_isFunc hfF) hkU
         exact ⟨s, hUEq ▸ hsU, hsP, hts⟩,
       fun ⟨s, hsU, hsP, hts⟩ =>
         ⟨apply fMap r, mem_ran.mpr ⟨r, hfPair⟩, hfPair,
          apply (apply fMap r) k, mem_ran.mpr ⟨k, hUPair⟩, hUPair, s, hsU, hsP, hts⟩⟩
    refine ⟨B, hBAnt, fun t htB => ?_, fun t htP htr hC => ?_⟩
    · obtain ⟨_, htr, hS⟩ := ZFSet.mem_sep.mp (hBSub htB)
      exact ⟨htr, (hCondIff t).mpr hS⟩
    · obtain ⟨b, hbB, u, huP, hut, hub⟩ :=
        hBMax t (ZFSet.mem_sep.mpr ⟨htP, htr, (hCondIff t).mp hC⟩)
      exact ⟨b, hbB, u, huP, hut, hub⟩
  let bMap := ZFSet.sep (fun pr => ∃ r ∈ A, ∃ k ∈ D, ∃ B ∈ antichainsIn M Pα,
      pr = ZFSet.pair (ZFSet.pair r k) B ∧ oca_mix_isMaxB Pα fMap r k B ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ B ∈ eAnt ∧
        ∀ η ∈ ξ, ∀ B' ∈ antichainsIn M Pα, ZFSet.pair η B' ∈ eAnt → ¬ oca_mix_isMaxB Pα fMap r k B')
    (ZFSet.prod (ZFSet.prod A D) (antichainsIn M Pα))
  have hbMapM : bMap ∈ M := by
    let IsMaxRaw (r k B ant le fm P : ZFSet.{u}) : Prop :=
      B ∈ ant ∧
      (∀ t ∈ B, ZFSet.pair t r ∈ le ∧
        ∃ f ∈ ran fm, ZFSet.pair r f ∈ fm ∧
          ∃ U ∈ ran f, ZFSet.pair k U ∈ f ∧ ∃ s ∈ U, s ∈ P ∧ ZFSet.pair t s ∈ le) ∧
      (∀ t ∈ P, ZFSet.pair t r ∈ le →
        (∃ f ∈ ran fm, ZFSet.pair r f ∈ fm ∧
          ∃ U ∈ ran f, ZFSet.pair k U ∈ f ∧ ∃ s ∈ U, s ∈ P ∧ ZFSet.pair t s ∈ le) →
        ∃ b ∈ B, ∃ u ∈ P, ZFSet.pair u t ∈ le ∧ ZFSet.pair u b ∈ le)
    have hIsMaxPD (rI kI BI antI leI fmI PI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        IsMaxRaw (ρ rI) (ρ kI) (ρ BI) (ρ antI) (ρ leI) (ρ fmI) (ρ PI)) := by
      have hCond (tI rI' kI' leI' fmI' PI' : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ran (ρ fmI'), ZFSet.pair (ρ rI') f ∈ ρ fmI' ∧
            ∃ U ∈ ran f, ZFSet.pair (ρ kI') U ∈ f ∧
              ∃ s ∈ U, s ∈ ρ PI' ∧ ZFSet.pair (ρ tI) s ∈ ρ leI') :=
        PureDelta0.bex_ran fmI' ((PureDelta0.pair_mem (rI' + 1) 0 (fmI' + 1)).and
          (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem (kI' + 2) 0 1).and
            (PureDelta0.bex 0 ((PureDelta0.mem 0 (PI' + 3)).and
              (PureDelta0.pair_mem (tI + 3) 0 (leI' + 3)))))))
      exact (PureDelta0.mem BI antI).and
        ((PureDelta0.ball BI ((PureDelta0.pair_mem 0 (rI + 1) (leI + 1)).and
            (hCond 0 (rI + 1) (kI + 1) (leI + 1) (fmI + 1) (PI + 1)))).and
         (PureDelta0.ball PI ((PureDelta0.pair_mem 0 (rI + 1) (leI + 1)).imp
           ((hCond 0 (rI + 1) (kI + 1) (leI + 1) (fmI + 1) (PI + 1)).imp
             (PureDelta0.bex (BI + 1) (PureDelta0.bex (PI + 2)
               ((PureDelta0.pair_mem 0 2 (leI + 3)).and
                (PureDelta0.pair_mem 0 1 (leI + 3)))))))))
    have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ rk B, ρ 0 = ZFSet.pair rk B ∧ B ∈ ρ 3 ∧
          ∃ r ∈ ρ 1, ∃ k ∈ ρ 2, rk = ZFSet.pair r k ∧
            IsMaxRaw r k B (ρ 3) (ρ 4) (ρ 5) (ρ 6) ∧
            ∃ ξ ∈ ρ 7, ZFSet.pair ξ B ∈ ρ 8 ∧
              ∀ η ∈ ξ, ∀ B' ∈ ρ 3, ZFSet.pair η B' ∈ ρ 8 →
                ¬ IsMaxRaw r k B' (ρ 3) (ρ 4) (ρ 5) (ρ 6)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 0 5).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          ((hIsMaxPD 1 0 2 7 8 9 10).and
           (PureDelta0.bex 11 ((PureDelta0.pair_mem 0 3 13).and
             (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 15).imp
               (hIsMaxPD 4 3 0 10 11 12 13).not))))))))))
    have hD1 := hPD.toDefinable1 (M := M)
      [A, D, antichainsIn M Pα, Pα.le, fMap, Pα.P, θ, eAnt] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hAM
        · exact hDM
        · exact hAntM
        · exact Pα.le_mem
        · exact hFMapM
        · exact Pα.P_mem
        · exact hθM
        · exact heAntM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hAM hDM) hAntM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      IsMaxRaw, oca_mix_isMaxB, ForcingPoset.Le]
    exact ⟨fun ⟨_, B, hpr, hBA, r, hr, k, hk, hrk, hM, hMin⟩ =>
        ⟨r, hr, k, hk, B, hBA, hrk ▸ hpr, hM, hMin⟩,
      fun ⟨r, hr, k, hk, B, hBA, hpr, hM, hMin⟩ =>
        ⟨ZFSet.pair r k, B, hpr, hBA, r, hr, k, hk, rfl, hM, hMin⟩⟩
  have hbMapF : ZFSet.IsFunc (ZFSet.prod A D) (antichainsIn M Pα) bMap := by
    refine ⟨ZFSet.sep_subset, fun rk hrk => ?_⟩
    obtain ⟨r, hr, k, hk, rfl⟩ := ZFSet.mem_prod.mp hrk
    obtain ⟨B₀, hB₀⟩ := hExB r hr k hk
    obtain ⟨ξ₀, hξ₀, hξ₀B₀⟩ := heAntSurj B₀ hB₀.1
    let S : Set Ordinal.{u} := { o | ∃ ξ ∈ θ, ∃ B ∈ antichainsIn M Pα,
      ZFSet.pair ξ B ∈ eAnt ∧ oca_mix_isMaxB Pα fMap r k B ∧ o = ξ.rank }
    obtain ⟨ξ, hξ, B, hBA, hξB, hMax, hrk'⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀, B₀, hB₀.1, hξ₀B₀, hB₀, rfl⟩
    have hMin : ∀ η ∈ ξ, ∀ B' ∈ antichainsIn M Pα,
        ZFSet.pair η B' ∈ eAnt → ¬ oca_mix_isMaxB Pα fMap r k B' := fun η hη B' hB'A hηB' hMax' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξ hη, B', hB'A, hηB', hMax', rfl⟩
        (hrk' ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrk, hBA⟩, r, hr, k, hk, B, hBA,
      rfl, hMax, ξ, hξ, hξB, hMin⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, _, _, hB'A, hEq, hMax', ξ', hξ', hξ'B', hMin'⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ') (hθOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt B' hB'A hξ'B' hMax').elim
    · exact (isFunction_of_isFunc heAntF).2 ξ' B' B hξ'B' hξB
    · exact (hMin' ξ hgt B hBA hξB hMax).elim
  refine ⟨bMap, hbMapM, hbMapF, fun r hr k hk => ?_⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hbMapF)
    ((dom_eq_of_isFunc hbMapF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩)
  obtain ⟨_, _, _, _, _, _, _, hEq, hMax, _⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  exact h2 ▸ hMax

private theorem oca_mix_build_h {M : Set ZFSet.{u}} [TransitiveModel M]
    (Pα : ForcingPoset M) {D A base bMap : ZFSet.{u}}
    (hDM : D ∈ M) (hAM : A ∈ M) (hBaseM : base ∈ M) (hbMapM : bMap ∈ M)
    (hCCC : HasCCC M Pα) (hPαSubP2 : Pα.P ⊆ fsDomain M (aleph2In M))
    (hACnt : IsCountableIn M A) (hBaseSub : base ⊆ Pα.P) (hBaseCnt : IsCountableIn M base)
    (hbMapF : ZFSet.IsFunc (ZFSet.prod A D) (antichainsIn M Pα) bMap) :
    ∃ h ∈ TransitiveModel.funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M))),
      ∀ k ∈ D, ∀ t, t ∈ apply h k ↔ t ∈ base ∨ ∃ r ∈ A, t ∈ apply bMap (ZFSet.pair r k) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M := fsDomain_mem (M := M) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  have hAntM : antichainsIn M Pα ∈ M := antichainsIn_mem Pα
  have hPrB (rI kI BI fI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ rI) (ρ kI)) (ρ BI) ∈ ρ fI) :=
    (PureDelta0.bex_pair_mem fI ((PureDelta0.isPair (rI + 2) (kI + 2) 1).and
      (PureDelta0.eq 0 (BI + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
         fun h => ⟨ZFSet.pair (ρ rI) (ρ kI), ρ BI, h, rfl, rfl⟩⟩
  let h := ZFSet.sep (fun pr => ∃ k ∈ D, ∃ U ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      pr = ZFSet.pair k U ∧
      (∀ t ∈ U, t ∈ base ∨ ∃ r ∈ A, ∃ B ∈ ran bMap, ZFSet.pair (ZFSet.pair r k) B ∈ bMap ∧ t ∈ B) ∧
      (∀ t ∈ base, t ∈ U) ∧
      ∀ r ∈ A, ∀ B ∈ ran bMap, ZFSet.pair (ZFSet.pair r k) B ∈ bMap → ∀ t ∈ B, t ∈ U)
    (ZFSet.prod D (cntSubsetsIn M (fsDomain M (aleph2In M))))
  have hhM : h ∈ M := by
    have hRaw' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1, ∃ U ∈ ρ 2, ρ 0 = ZFSet.pair k U ∧
          (∀ t ∈ U, t ∈ ρ 3 ∨ ∃ r ∈ ρ 4, ∃ B ∈ ran (ρ 5),
            ZFSet.pair (ZFSet.pair r k) B ∈ ρ 5 ∧ t ∈ B) ∧
          (∀ t ∈ ρ 3, t ∈ U) ∧
          ∀ r ∈ ρ 4, ∀ B ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair r k) B ∈ ρ 5 → ∀ t ∈ B, t ∈ U) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).or
            (PureDelta0.bex 7 (PureDelta0.bex_ran 9 ((hPrB 1 4 0 10).and
              (PureDelta0.mem 2 0)))))).and
         ((PureDelta0.ball 5 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 6 (PureDelta0.ball_ran 8 ((hPrB 1 3 0 9).imp
            (PureDelta0.ball 0 (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw'.toDefinable1 (M := M) [D, cntSubsetsIn M
      (fsDomain M (aleph2In M)), base, A, bMap] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact hCnt2M
        · exact hBaseM
        · exact hAM
        · exact hbMapM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hDM hCnt2M)
  have hhFunc : ZFSet.IsFunc D (cntSubsetsIn M (fsDomain M (aleph2In M))) h := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    let Fam := ZFSet.sep (fun B => ∃ r ∈ A, ZFSet.pair (ZFSet.pair r k) B ∈ bMap) (ran bMap)
    have hFamM : Fam ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ r ∈ ρ 1, ZFSet.pair (ZFSet.pair r (ρ 2)) (ρ 0) ∈ ρ 3) :=
        PureDelta0.bex 1 (hPrB 0 3 1 4)
      have hD1 := hRaw.toDefinable1 (M := M) [A, k, bMap] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hAM
        · exact hT hDM hk
        · exact hbMapM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (ran_mem hbMapM)
    have hFamCnt : IsCountableIn M Fam := by
      let sur := ZFSet.sep (fun pr => ∃ r ∈ A, ∃ B ∈ Fam, pr = ZFSet.pair r B ∧
          ZFSet.pair (ZFSet.pair r k) B ∈ bMap) (ZFSet.prod A Fam)
      have hSurM : sur ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ r ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair r B ∧
              ZFSet.pair (ZFSet.pair r (ρ 3)) B ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (hPrB 1 5 0 6)))
        have hD1 := hRaw.toDefinable1 (M := M) [A, Fam, k, bMap] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hAM
          · exact hFamM
          · exact hT hDM hk
          · exact hbMapM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hFamM)
      refine isCountableIn_of_hasSurjectionIn hFamM hAM ⟨sur, hSurM, ⟨ZFSet.sep_subset,
        fun r hr => ?_⟩, fun B hB => ?_⟩ hACnt
      · have hp := pair_apply_mem (isFunction_of_isFunc hbMapF)
          ((dom_eq_of_isFunc hbMapF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩)
        have hBF : apply bMap (ZFSet.pair r k) ∈ Fam :=
          ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hp⟩, r, hr, hp⟩
        refine ⟨apply bMap (ZFSet.pair r k), ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hBF⟩, r, hr, _, hBF, rfl, hp⟩, fun B' hB' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hpr⟩ := ZFSet.mem_sep.mp hB'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (isFunction_of_isFunc hbMapF).2 _ B' _ hpr hp
      · obtain ⟨_, r, hr, hpr⟩ := ZFSet.mem_sep.mp hB
        exact ⟨r, hr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hB⟩, r, hr, B, hB, rfl, hpr⟩⟩
    let U := base ∪ ZFSet.sUnion Fam
    have hUM : U ∈ M := TransitiveModel.union_mem hBaseM (TransitiveModel.sUnion_mem hFamM)
    have hUCnt : IsCountableIn M U :=
      isCountableIn_union hBaseM (TransitiveModel.sUnion_mem hFamM) hBaseCnt
        (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt fun B hB => by
          obtain ⟨_, r, hr, hpr⟩ := ZFSet.mem_sep.mp hB
          have hBA : B ∈ antichainsIn M Pα := (ZFSet.pair_mem_prod.mp (hbMapF.1 hpr)).2
          exact hCCC B (hT hAntM hBA) ((mem_antichainsIn Pα).mp hBA).2)
    have hUSub : U ⊆ fsDomain M (aleph2In M) := fun t ht => by
      rcases ZFSet.mem_union.mp ht with htb | htF
      · exact hPαSubP2 (hBaseSub htb)
      · obtain ⟨B, hBF, htB⟩ := ZFSet.mem_sUnion.mp htF
        obtain ⟨_, r, hr, hpr⟩ := ZFSet.mem_sep.mp hBF
        have hBA : B ∈ antichainsIn M Pα := (ZFSet.pair_mem_prod.mp (hbMapF.1 hpr)).2
        exact hPαSubP2 (((mem_antichainsIn Pα).mp hBA).2.1 htB)
    have hUIn : U ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
      (mem_cntSubsetsIn hP2M).mpr ⟨hUM, hUSub, hUCnt⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hUIn⟩, k, hk, U, hUIn, rfl,
      fun t ht => (ZFSet.mem_union.mp ht).imp id fun htF =>
        let ⟨B, hBF, htB⟩ := ZFSet.mem_sUnion.mp htF
        let ⟨hBR, r, hr, hpr⟩ := ZFSet.mem_sep.mp hBF
        ⟨r, hr, B, hBR, hpr, htB⟩,
      fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
      fun r hr B hBR hpr t htB => ZFSet.mem_union.mpr (Or.inr
        (ZFSet.mem_sUnion.mpr ⟨B, ZFSet.mem_sep.mpr ⟨hBR, r, hr, hpr⟩, htB⟩))⟩,
      fun U' hU' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2, h3⟩ := ZFSet.mem_sep.mp hU'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    ext t; rw [ZFSet.mem_union]; constructor
    · intro ht; rcases h1 t ht with htb | ⟨r, hr, B, hBR, hpr, htB⟩
      · exact Or.inl htb
      · exact Or.inr (ZFSet.mem_sUnion.mpr ⟨B, ZFSet.mem_sep.mpr ⟨hBR, r, hr, hpr⟩, htB⟩)
    · rintro (htb | htF)
      · exact h2 t htb
      · obtain ⟨B, hBF, htB⟩ := ZFSet.mem_sUnion.mp htF
        obtain ⟨hBR, r, hr, hpr⟩ := ZFSet.mem_sep.mp hBF
        exact h3 r hr B hBR hpr t htB
  refine ⟨h, (TransitiveModel.mem_funsIn hDM hCnt2M).mpr ⟨hhM, hhFunc⟩, fun k hk t => ?_⟩
  have hpk := pair_apply_mem (isFunction_of_isFunc hhFunc) ((dom_eq_of_isFunc hhFunc).symm ▸ hk)
  obtain ⟨_, _, _, _, _, hEq, h1, h2, h3⟩ := ZFSet.mem_sep.mp hpk
  obtain ⟨rfl, hUEq⟩ := ZFSet.pair_inj.mp hEq
  constructor
  · intro ht
    rcases h1 t (hUEq.symm ▸ ht) with htb | ⟨r, hr, B, _, hpr, htB⟩
    · exact Or.inl htb
    · exact Or.inr ⟨r, hr, (apply_eq_of_mem (isFunction_of_isFunc hbMapF) hpr) ▸ htB⟩
  · rintro (htb | ⟨r, hr, htB⟩)
    · exact hUEq ▸ h2 t htb
    · have hpr := pair_apply_mem (isFunction_of_isFunc hbMapF)
        ((dom_eq_of_isFunc hbMapF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩)
      exact hUEq ▸ h3 r hr _ (mem_ran.mpr ⟨_, hpr⟩) hpr t htB

/-- Universal antichain mixer for nice names on `P_α`: given a countable antichain `A ⊆ P_α`,
a countable `base ⊆ P_α` incompatible with every `r ∈ A`, and `fMap : A → funsIn M D (cntSubsets
P₂)`,
produces `h ∈ funsIn M D (cntSubsets P₂)` that agrees with `apply fMap r` on every `P_α`-generic
`K ∋ r` (`r ∈ A`), evaluates to all of `D` on every `K` meeting `base`, and (when `base = ∅`)
evaluates to `∅` on every `K` disjoint from `A`. -/
private theorem oca_mix_nice_map (M : CTM.{u}) {book α D A base fMap : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hDM : D ∈ M.carrier) (hAM : A ∈ M.carrier) (hBaseM : base ∈ M.carrier)
    (hFMapM : fMap ∈ M.carrier)
    (hAAnti : (fsIterPoset M.carrier book hBookM hBookFunc α hα).IsAntichain A)
    (hBaseSub : base ⊆ (fsIterPoset M.carrier book hBookM hBookFunc α hα).P)
    (hBaseCnt : IsCountableIn M.carrier base)
    (hBaseIncomp : ∀ r ∈ A, ∀ b ∈ base,
      ¬ (fsIterPoset M.carrier book hBookM hBookFunc α hα).Compat r b)
    (hFMapFunc : ZFSet.IsFunc A (TransitiveModel.funsIn M.carrier D
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))) fMap) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    ∃ h ∈ TransitiveModel.funsIn M.carrier D
        (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier))),
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → ∀ k ∈ D,
        (∀ r ∈ A, r ∈ K →
          ((∃ t ∈ apply h k, t ∈ K) ↔ (∃ s ∈ apply (apply fMap r) k, s ∈ K))) ∧
        ((∃ b ∈ base, b ∈ K) → ∃ t ∈ apply h k, t ∈ K) ∧
        (base = ∅ → (∀ r ∈ A, r ∉ K) → ¬ ∃ t ∈ apply h k, t ∈ K) := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hT := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCnt2M := cntSubsetsIn_mem (fsDomain_mem (M := M.carrier) h2M)
  have hPαSubP2 : Pα.P ⊆ fsDomain M.carrier (aleph2In M.carrier) := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact fun _ h => h
    · exact fsDomain_mono (hT h2M hα2) h2M (fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h)
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hα
  have hACnt : IsCountableIn M.carrier A := hCCC A hAM hAAnti
  have hAntM : antichainsIn M.carrier Pα ∈ M.carrier := antichainsIn_mem Pα
  obtain ⟨bMap, hbMapM, hbMapF, hbMapSpec⟩ := oca_mix_build_bMap Pα hDM hAM hFMapM hFMapFunc
  obtain ⟨h, hhIn, hhAppIff⟩ :=
    oca_mix_build_h Pα hDM hAM hBaseM hbMapM hCCC hPαSubP2 hACnt hBaseSub hBaseCnt hbMapF
  refine ⟨h, hhIn,
    fun K hK k hk => ⟨fun r hr hrK => ?_, fun ⟨b, hbB, hbK⟩ => ?_, fun hB0 hNoA ⟨t, htApp, htK⟩ =>
      ?_⟩⟩
  · constructor
    · rintro ⟨t, htApp, htK⟩
      rcases (hhAppIff k hk t).mp htApp with htb | ⟨r', hr', htB⟩
      · obtain ⟨u, huK, hur, hub⟩ := hK.directed hrK htK
        exact (hBaseIncomp r hr t htb ⟨u, hK.subset huK, hur, hub⟩).elim
      · have hSpec := hbMapSpec r' hr' k hk
        obtain ⟨htr', f, _, hr'f, U, _, hkU, s, hsU, hsP, hts⟩ := hSpec.2.1 t htB
        have hr'K : r' ∈ K := hK.upward htK (hAAnti.1 hr') htr'
        have hrEq : r' = r := by
          by_contra hNe
          obtain ⟨u, huK, hur', hur⟩ := hK.directed hr'K hrK
          exact hAAnti.2 r' hr' r hr hNe ⟨u, hK.subset huK, hur', hur⟩
        subst hrEq
        have hfEq := apply_eq_of_mem (isFunction_of_isFunc hFMapFunc) hr'f
        rw [← hfEq] at hkU
        have hfF := ((TransitiveModel.mem_funsIn hDM hCnt2M).mp (apply_mem_codomain hFMapFunc hr)).2
        have hUEq := apply_eq_of_mem (isFunction_of_isFunc hfF) hkU
        exact ⟨s, hUEq ▸ hsU, hK.upward htK hsP hts⟩
    · rintro ⟨s, hsApp, hsK⟩
      have hSpec := hbMapSpec r hr k hk
      set B := apply bMap (ZFSet.pair r k)
      have hBM : B ∈ M.carrier :=
        hT hAntM (apply_mem_codomain hbMapF (ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩))
      let E := ZFSet.sep (fun u => (∃ b ∈ B, Pα.Le u b) ∨
          ∀ v ∈ Pα.P, Pα.Le v u → ¬ (Pα.Le v r ∧ Pα.Le v s)) Pα.P
      have hEM : E ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            (∃ b ∈ ρ 1, ZFSet.pair (ρ 0) b ∈ ρ 2) ∨
            ∀ v ∈ ρ 3, ZFSet.pair v (ρ 0) ∈ ρ 2 →
              ¬ (ZFSet.pair v (ρ 4) ∈ ρ 2 ∧ ZFSet.pair v (ρ 5) ∈ ρ 2)) :=
          (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
            (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 3).imp
              ((PureDelta0.pair_mem 0 5 3).and (PureDelta0.pair_mem 0 6 3)).not))
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [B, Pα.le, Pα.P, r, s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hBM
          · exact Pα.le_mem
          · exact Pα.P_mem
          · exact hT hAM hr
          · exact hT Pα.P_mem (hK.subset hsK))
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ, ForcingPoset.Le]) Pα.P_mem
      have hEDense : Pα.IsDense E := by
        intro p hp
        by_cases hEx : ∃ v ∈ Pα.P, Pα.Le v p ∧ Pα.Le v r ∧ Pα.Le v s
        · obtain ⟨v, hvP, hvp, hvr, hvs⟩ := hEx
          have hfp := pair_apply_mem (isFunction_of_isFunc hFMapFunc)
            ((dom_eq_of_isFunc hFMapFunc).symm ▸ hr)
          have hfF :=
              ((TransitiveModel.mem_funsIn hDM hCnt2M).mp (apply_mem_codomain hFMapFunc hr)).2
          have hUp := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hk)
          obtain ⟨b, hbB, u, huP, huv, hub⟩ := hSpec.2.2 v hvP hvr
            ⟨apply fMap r, mem_ran.mpr ⟨r, hfp⟩, hfp, apply (apply fMap r) k,
              mem_ran.mpr ⟨k, hUp⟩, hUp, s, hsApp, hK.subset hsK, hvs⟩
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨b, hbB, hub⟩⟩, Pα.le_trans huv hvp⟩
        · push Not at hEx
          exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inr fun v hvP hvp ⟨hvr, hvs⟩ =>
            hEx v hvP hvp hvr hvs⟩, Pα.le_refl p hp⟩
      obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
      obtain ⟨_, ⟨b, hbB, hub⟩ | hNo⟩ := ZFSet.mem_sep.mp huE
      · have hbP := ((mem_antichainsIn Pα).mp hSpec.1).2.1 hbB
        exact ⟨b, (hhAppIff k hk b).mpr (Or.inr ⟨r, hr, hbB⟩), hK.upward huK hbP hub⟩
      · obtain ⟨w₁, hw₁K, hw₁u, hw₁r⟩ := hK.directed huK hrK
        obtain ⟨w, hwK, hww₁, hws⟩ := hK.directed hw₁K hsK
        exact (hNo w (hK.subset hwK) (Pα.le_trans hww₁ hw₁u) ⟨Pα.le_trans hww₁ hw₁r, hws⟩).elim
  · exact ⟨b, (hhAppIff k hk b).mpr (Or.inl hbB), hbK⟩
  · rcases (hhAppIff k hk t).mp htApp with htb | ⟨r, hr, htB⟩
    · exact ZFSet.notMem_empty t (hB0 ▸ htb)
    · exact hNoA r hr (hK.upward htK (hAAnti.1 hr) ((hbMapSpec r hr k hk).2.1 t htB).1)

/-- First-order formula characterizing a valid local stage-`α` OCA forcing poset `(U_idx, R)`
relative to `(E_X, B, eFin, ω₁, ω, finSeqs ω)` (variables `0..7` in that order). -/
private def oca_stage_local_formula : ZFFormula :=
  -- `0=U_idx, 1=R, 2=E_X, 3=B, 4=eFin, 5=ω₁, 6=ω, 7=finSeqs ω`
  let isPre : ZFFormula :=
    .and (ball 5 (pairMemF 0 0 2))
      (.and (ball 5 (bex 6 (.and (ball 0 (.not (.eq 0 0))) (pairMemF 1 0 3))))
        (ball 5 (ball 6 (ball 7
          ((pairMemF 2 1 4).imp ((pairMemF 1 0 4).imp (pairMemF 2 0 4)))))))
  let isCCC : ZFFormula :=
    all ((ball 0 (ZFFormula.mem 0 7)).imp
      ((ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
          (.not (bex 8 (.and (pairMemF 0 2 5) (pairMemF 0 1 5))))))).imp
        (hasInjectionF 0 7)))
  -- Inside `clique`: `ξ ∈ U_idx` (depth 1), `S` with `(ξ, S) ∈ eFin` (depth 2),
  -- `a ∈ S` (depth 3), `b ∈ S` (depth 4): `E_X` at `6`, `B` at `7`, `ω` at `10`, `fs` at `11`.
  let diffAt : ZFFormula :=
    bex 10 (bex 11 (bex 12
      (.and (.not (.eq 1 0))
        (.and (.ex (.and (isPair 3 2 0) (pairMemF 5 0 10)))
          (.ex (.and (isPair 3 1 0) (pairMemF 4 0 10)))))))
  let edgeAt : ZFFormula :=
    bex 11 (bex 12
      (.and (pairMemF 1 0 9)
        (.and (ball 1 (pairMemF 4 0 9)) (ball 0 (pairMemF 3 0 9)))))
  let clique : ZFFormula :=
    ball 0 (all ((pairMemF 1 0 6).imp
      (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp (.and diffAt edgeAt))))))
  let downCl : ZFFormula :=
    ball 5 (ball 6 ((pairMemF 1 0 3).imp
      ((ZFFormula.mem 0 2).imp
        (.and (ZFFormula.mem 1 2)
          (all ((pairMemF 1 0 7).imp (all ((pairMemF 3 0 8).imp (subset 1 0)))))))))
  let cofinal : ZFFormula :=
    ball 5 (ball 6 (bex 2 (.and (pairMemF 0 1 4)
      (.ex (.and (pairMemF 1 0 8) (bex 0 (ZFFormula.mem 4 0)))))))
  .and isPre (.and isCCC (.and clique (.and downCl cofinal)))

private theorem realize_oca_stage_local_clique {N : Set ZFSet.{u}} [TransitiveModel N]
    {U_idx R E_X B eFin : ZFSet.{u}}
    (hUM : U_idx ∈ N) (hXM : E_X ∈ N) (hBM : B ∈ N) (heFinM : eFin ∈ N)
    (heFinF : ZFSet.IsFunc (aleph1In N) (nsvFinSubsetsIn N (aleph1In N)) eFin)
    (hUSub : U_idx ⊆ aleph1In N) :
    let ρ : ℕ → ZFSet.{u} := envOfList
      [U_idx, R, E_X, B, eFin, aleph1In N, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}]
    let diffAt : ZFFormula :=
      bex 10 (bex 11 (bex 12
        (.and (.not (.eq 1 0))
          (.and (.ex (.and (isPair 3 2 0) (pairMemF 5 0 10)))
            (.ex (.and (isPair 3 1 0) (pairMemF 4 0 10)))))))
    let edgeAt : ZFFormula :=
      bex 11 (bex 12
        (.and (pairMemF 1 0 9)
          (.and (ball 1 (pairMemF 4 0 9)) (ball 0 (pairMemF 3 0 9)))))
    Realize N (ball 0 (all ((pairMemF 1 0 6).imp
        (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp (.and diffAt edgeAt))))))) ρ ↔
      ∀ ξ ∈ U_idx, ∀ a ∈ apply eFin ξ, ∀ b ∈ apply eFin ξ, a ≠ b →
        (∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
          ZFSet.pair a (ZFSet.pair n m₁) ∈ E_X ∧ ZFSet.pair b (ZFSet.pair n m₂) ∈ E_X) ∧
        (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s t ∈ B ∧
          (∀ pr ∈ s, ZFSet.pair a pr ∈ E_X) ∧ (∀ pr ∈ t, ZFSet.pair b pr ∈ E_X)) := by
  have hT := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have hFSM : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem hW
  intro ρ _ _
  rw [realize_ball_of_transitive hT (by simpa only [envOfList_cons, envCons_zero, ρ] using hUM)]
  refine forall_congr' fun ξ => imp_congr_right fun hξU => ?_
  rw [realize_all]
  have hξp := pair_apply_mem (isFunction_of_isFunc heFinF)
    ((dom_eq_of_isFunc heFinF).symm ▸ hUSub hξU)
  have hAppM : apply eFin ξ ∈ N :=
    hT (nsvFinSubsetsIn_mem h1M) (apply_mem_codomain heFinF (hUSub hξU))
  have hBody (S : ZFSet.{u}) (hSM : S ∈ N) :
      Realize N (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
        (.and (bex 10 (bex 11 (bex 12
          (.and (.not (.eq 1 0))
            (.and (.ex (.and (isPair 3 2 0) (pairMemF 5 0 10)))
              (.ex (.and (isPair 3 1 0) (pairMemF 4 0 10))))))))
          (bex 11 (bex 12
            (.and (pairMemF 1 0 9)
              (.and (ball 1 (pairMemF 4 0 9)) (ball 0 (pairMemF 3 0 9))))))))))
        (envCons S (envCons ξ ρ)) ↔
      (∀ a ∈ S, ∀ b ∈ S, a ≠ b →
        (∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
          ZFSet.pair a (ZFSet.pair n m₁) ∈ E_X ∧ ZFSet.pair b (ZFSet.pair n m₂) ∈ E_X) ∧
        (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s t ∈ B ∧
          (∀ pr ∈ s, ZFSet.pair a pr ∈ E_X) ∧ (∀ pr ∈ t, ZFSet.pair b pr ∈ E_X))) := by
    rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun a => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hSM)]
    refine forall_congr' fun b => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_not, realize_eq, realize_and]
    refine imp_congr Iff.rfl (and_congr ?_ ?_)
    · rw [realize_bex_of_transitive hT (by simpa [ρ] using hW)]
      refine exists_congr fun n => and_congr_right fun hn => ?_
      rw [realize_bex_of_transitive hT (by simpa [ρ] using hW)]
      refine exists_congr fun m₁ => and_congr_right fun hm₁ => ?_
      rw [realize_bex_of_transitive hT (by simpa [ρ] using hW)]
      refine exists_congr fun m₂ => and_congr_right fun hm₂ => ?_
      rw [realize_and, realize_not, realize_eq, realize_and, realize_ex, realize_ex]
      refine and_congr Iff.rfl (and_congr ?_ ?_)
      · constructor
        · rintro ⟨p, hpM, hp⟩
          rw [realize_and, realize_isPair hT hpM, realize_pairMemF (by simpa [ρ] using hXM)] at hp
          have hEq : p = ZFSet.pair n m₁ := by simpa [ρ] using hp.1
          rw [← hEq]; simpa [ρ] using hp.2
        · intro hIn
          refine ⟨ZFSet.pair n m₁, TransitiveModel.pair_mem (hT hW hn) (hT hW hm₁), ?_⟩
          rw [realize_and, realize_isPair hT (TransitiveModel.pair_mem (hT hW hn) (hT hW hm₁)),
            realize_pairMemF (by simpa [ρ] using hXM)]
          exact ⟨rfl, by simpa only [envOfList_cons, envCons_succ, envCons_zero, ρ] using hIn⟩
      · constructor
        · rintro ⟨p, hpM, hp⟩
          rw [realize_and, realize_isPair hT hpM, realize_pairMemF (by simpa [ρ] using hXM)] at hp
          have hEq : p = ZFSet.pair n m₂ := by simpa [ρ] using hp.1
          rw [← hEq]; simpa [ρ] using hp.2
        · intro hIn
          refine ⟨ZFSet.pair n m₂, TransitiveModel.pair_mem (hT hW hn) (hT hW hm₂), ?_⟩
          rw [realize_and, realize_isPair hT (TransitiveModel.pair_mem (hT hW hn) (hT hW hm₂)),
            realize_pairMemF (by simpa [ρ] using hXM)]
          exact ⟨rfl, by simpa only [envOfList_cons, envCons_succ, envCons_zero, ρ] using hIn⟩
    · rw [realize_bex_of_transitive hT (by simpa [ρ] using hFSM)]
      refine exists_congr fun s => and_congr_right fun hs => ?_
      rw [realize_bex_of_transitive hT (by simpa [ρ] using hFSM)]
      refine exists_congr fun t => and_congr_right fun ht => ?_
      rw [realize_and, realize_pairMemF (by simpa [ρ] using hBM), realize_and,
        realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hFSM hs),
        realize_ball_of_transitive hT (by simpa only [envCons_zero] using hT hFSM ht)]
      refine and_congr Iff.rfl (and_congr
        (forall_congr' fun pr => imp_congr_right fun _ => by
          rw [realize_pairMemF (by simpa [ρ] using hXM)]; rfl)
        (forall_congr' fun pr => imp_congr_right fun _ => by
          rw [realize_pairMemF (by simpa [ρ] using hXM)]; rfl))
  constructor
  · intro hAll
    have h1 := hAll (apply eFin ξ) hAppM
    rw [realize_imp, realize_pairMemF (by simpa [ρ] using heFinM)] at h1
    exact (hBody _ hAppM).mp (h1 (by simpa [ρ] using hξp))
  · intro hOk S hSM
    rw [realize_imp, realize_pairMemF (by simpa [ρ] using heFinM)]
    intro hξS
    have hSEq : S = apply eFin ξ :=
      (apply_eq_of_mem (isFunction_of_isFunc heFinF) (by simpa [ρ] using hξS)).symm
    rw [hBody S hSM, hSEq]; exact hOk

private theorem realize_oca_stage_local_formula {N : Set ZFSet.{u}} [TransitiveModel N]
    {U_idx R E_X B eFin : ZFSet.{u}}
    (hUM : U_idx ∈ N) (hRM : R ∈ N) (hXM : E_X ∈ N) (hBM : B ∈ N) (heFinM : eFin ∈ N)
    (heFinF : ZFSet.IsFunc (aleph1In N) (nsvFinSubsetsIn N (aleph1In N)) eFin)
    (hUSub : U_idx ⊆ aleph1In N) :
    let ρ : ℕ → ZFSet.{u} := envOfList
      [U_idx, R, E_X, B, eFin, aleph1In N, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}]
    Realize N oca_stage_local_formula ρ ↔
      ((∀ ξ ∈ aleph1In N, ZFSet.pair ξ ξ ∈ R) ∧
       (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ R) ∧
       (∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ∀ ζ ∈ aleph1In N,
         ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)) ∧
      (∀ A ∈ N, A ⊆ aleph1In N →
        (∀ a ∈ A, ∀ b ∈ A, a ≠ b →
          ¬ ∃ c ∈ aleph1In N, ZFSet.pair c a ∈ R ∧ ZFSet.pair c b ∈ R) →
        IsCountableIn N A) ∧
      (∀ ξ ∈ U_idx, ∀ a ∈ apply eFin ξ, ∀ b ∈ apply eFin ξ, a ≠ b →
        (∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
          ZFSet.pair a (ZFSet.pair n m₁) ∈ E_X ∧ ZFSet.pair b (ZFSet.pair n m₂) ∈ E_X) ∧
        (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s t ∈ B ∧
          (∀ pr ∈ s, ZFSet.pair a pr ∈ E_X) ∧ (∀ pr ∈ t, ZFSet.pair b pr ∈ E_X))) ∧
      (∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R → η ∈ U_idx →
        ξ ∈ U_idx ∧ apply eFin η ⊆ apply eFin ξ) ∧
      (∀ γ ∈ aleph1In N, ∀ η ∈ aleph1In N, ∃ ξ ∈ U_idx,
        ZFSet.pair ξ η ∈ R ∧ ∃ δ ∈ apply eFin ξ, γ ∈ δ) := by
  have hT := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  intro ρ
  unfold oca_stage_local_formula
  simp only [realize_and]
  refine and_congr ?_ (and_congr ?_ (and_congr
    (realize_oca_stage_local_clique hUM hXM hBM heFinM heFinF hUSub) (and_congr ?_ ?_)))
  · rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M),
      realize_ball_of_transitive hT (by simpa [ρ] using h1M),
      realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
    simp only [ρ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine and_congr (forall_congr' fun ξ => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa [ρ] using hRM)]; rfl)
      (and_congr (forall_congr' fun ξ => imp_congr_right fun _ => ?_)
        (forall_congr' fun ξ => imp_congr_right fun _ => ?_))
    · rw [realize_bex_of_transitive hT (by simpa [ρ] using h1M)]
      constructor
      · rintro ⟨z, hz1, hz⟩
        rw [realize_and, realize_ball_of_transitive hT (by simpa using hT h1M hz1),
          realize_pairMemF (by simpa [ρ] using hRM)] at hz
        have hz0 : z = ∅ := ZFSet.ext fun w =>
          ⟨fun hw => by
            have hnw := hz.1 w hw; rw [realize_not, realize_eq] at hnw; exact (hnw rfl).elim,
           fun hw => (ZFSet.notMem_empty w hw).elim⟩
        simpa only [hz0, envOfList_cons, envCons_succ, envCons_zero] using hz.2
      · intro h0
        refine ⟨∅, h01, ?_⟩
        rw [realize_and, realize_ball_of_transitive hT (TransitiveModel.empty_mem N),
          realize_pairMemF (by simpa only [envOfList_cons, envCons_succ, envCons_zero] using hRM)]
        exact ⟨fun w hw => (ZFSet.notMem_empty w hw).elim, by simpa using h0⟩
    · rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
      refine forall_congr' fun η => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
      refine forall_congr' fun ζ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_imp, realize_pairMemF (by simpa [ρ] using hRM),
        realize_pairMemF (by simpa [ρ] using hRM), realize_pairMemF (by simpa [ρ] using hRM)]
      rfl
  · rw [realize_all]
    refine forall_congr' fun A => imp_congr_right fun hAM => ?_
    rw [realize_imp, realize_ball_of_transitive hT hAM, realize_imp,
      realize_ball_of_transitive hT hAM, realize_hasInjectionF hT hAM (by simpa [ρ] using hW)]
    simp only [realize_mem, envCons_zero, envCons_succ, ρ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ, IsCountableIn]
    refine imp_congr (by rfl) (imp_congr ?_ Iff.rfl)
    refine forall_congr' fun a => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hAM)]
    refine forall_congr' fun b => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_not, realize_eq, realize_not,
      realize_bex_of_transitive hT (by simpa [ρ] using h1M)]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine imp_congr Iff.rfl (not_congr (exists_congr fun c => and_congr_right fun _ => ?_))
    rw [realize_and, realize_pairMemF (by simpa [ρ] using hRM),
      realize_pairMemF (by simpa only [envOfList_cons, envCons_succ, envCons_zero] using hRM)]
    rfl
  · rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
    refine forall_congr' fun ξ => imp_congr_right fun hξ1 => ?_
    rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
    refine forall_congr' fun η => imp_congr_right fun hη1 => ?_
    rw [realize_imp, realize_pairMemF (by simpa [ρ] using hRM), realize_imp, realize_mem,
      realize_and, realize_mem, realize_all]
    simp only [envCons_zero, envCons_succ, ρ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine imp_congr Iff.rfl (imp_congr Iff.rfl (and_congr Iff.rfl ?_))
    simp only [envCons_succ, ρ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at hξ1 hη1
    have hηp := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hη1)
    have hξp := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ1)
    have hS1M : apply eFin η ∈ N := hT (nsvFinSubsetsIn_mem h1M) (apply_mem_codomain heFinF hη1)
    have hS2M : apply eFin ξ ∈ N := hT (nsvFinSubsetsIn_mem h1M) (apply_mem_codomain heFinF hξ1)
    constructor
    · intro hAll
      have h1 := hAll (apply eFin η) hS1M
      rw [realize_imp, realize_pairMemF (by simpa [ρ] using heFinM), realize_all] at h1
      have h2 := h1 (by simpa [ρ] using hηp) (apply eFin ξ) hS2M
      rw [realize_imp, realize_pairMemF (by simpa [ρ] using heFinM),
        realize_subset hT (by simpa using hS1M)] at h2
      exact h2 (by simpa only [envOfList_cons, envCons_succ, envCons_zero] using hξp)
    · intro hSub S₁ hS₁M
      rw [realize_imp, realize_pairMemF (by simpa [ρ] using heFinM), realize_all]
      intro hηS₁ S₂ hS₂M
      rw [realize_imp, realize_pairMemF (by simpa [ρ] using heFinM),
        realize_subset hT (by simpa only [envOfList_cons, envCons_succ, envCons_zero] using hS₁M)]
      intro hξS₂
      have h1 := apply_eq_of_mem (isFunction_of_isFunc heFinF) (by simpa [ρ] using hηS₁)
      have h2 := apply_eq_of_mem (isFunction_of_isFunc heFinF) (by simpa [ρ] using hξS₂)
      simpa only [← h2, ← h1, envOfList_cons, envCons_succ, envCons_zero, ge_iff_le] using hSub
  · rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
    refine forall_congr' fun γ => imp_congr_right fun hγ1 => ?_
    rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
    refine forall_congr' fun η => imp_congr_right fun hη1 => ?_
    rw [realize_bex_of_transitive hT (by simpa [ρ] using hUM)]
    refine exists_congr fun ξ => and_congr_right fun hξU => ?_
    rw [realize_and, realize_pairMemF (by simpa [ρ] using hRM), realize_ex]
    refine and_congr Iff.rfl ?_
    have hξp := pair_apply_mem (isFunction_of_isFunc heFinF)
      ((dom_eq_of_isFunc heFinF).symm ▸ hUSub hξU)
    have hSM : apply eFin ξ ∈ N :=
      hT (nsvFinSubsetsIn_mem h1M) (apply_mem_codomain heFinF (hUSub hξU))
    constructor
    · rintro ⟨S, hSM', hS⟩
      rw [realize_and, realize_pairMemF (by simpa [ρ] using heFinM),
        realize_bex_of_transitive hT hSM'] at hS
      have hSEq := apply_eq_of_mem (isFunction_of_isFunc heFinF) (by simpa [ρ] using hS.1)
      simpa only [← hSEq, envCons_zero, realize_mem, envCons_succ] using hS.2
    · rintro ⟨δ, hδS, hγδ⟩
      refine ⟨apply eFin ξ, hSM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa [ρ] using heFinM),
        realize_bex_of_transitive hT hSM]
      exact ⟨by simpa [ρ] using hξp, δ, hδS, by simpa using hγδ⟩

private theorem oca_local_R_ccc {N : Set ZFSet.{u}} [TransitiveModel N]
    {eFin U U' U_idx R A : ZFSet.{u}}
    (heFinM : eFin ∈ N) (hU'M : U' ∈ N) (hAM : A ∈ N)
    (heFinF : ZFSet.IsFunc (aleph1In N) (nsvFinSubsetsIn N (aleph1In N)) eFin)
    (heFinSurj : ∀ S ∈ nsvFinSubsetsIn N (aleph1In N), ∃ ξ ∈ aleph1In N, apply eFin ξ = S)
    (hU'Def : U' = ZFSet.sep (fun S => S ≠ ∅) U)
    (hU'Ne : ∃ S₁ ∈ U', True)
    (hU'Sub : U' ⊆ nsvFinSubsetsIn N (aleph1In N))
    (hUCCC : ∀ A' ∈ N, A' ⊆ U →
      (∀ S₁ ∈ A', ∀ S₂ ∈ A', S₁ ≠ S₂ → ¬ ∃ S₃ ∈ U, S₁ ⊆ S₃ ∧ S₂ ⊆ S₃) → IsCountableIn N A')
    (hUidxIff : ∀ ξ ∈ aleph1In N, ξ ∈ U_idx ↔ apply eFin ξ ∈ U')
    (hRIff : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ R ↔ η ∉ U_idx ∨ (ξ ∈ U_idx ∧ apply eFin η ⊆ apply eFin ξ))
    (hASub : A ⊆ aleph1In N)
    (hAAnti : ∀ a ∈ A, ∀ b ∈ A, a ≠ b →
      ¬ ∃ c ∈ aleph1In N, ZFSet.pair c a ∈ R ∧ ZFSet.pair c b ∈ R) :
    IsCountableIn N A := by
  have hT0 := TransitiveModel.trans (M := N)
  by_cases hAllU : ∀ a ∈ A, a ∈ U_idx
  · let A' := ZFSet.sep (fun S => ∃ a ∈ A, ZFSet.pair a S ∈ eFin) U'
    have hA'M0 : A' ∈ N := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ a ∈ ρ 1, ZFSet.pair a (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := N) [A, eFin] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hU'M
    have hA'Cnt : IsCountableIn N A' := by
      refine hUCCC A' hA'M0 (fun S hS => (ZFSet.mem_sep.mp (hU'Def ▸ (ZFSet.mem_sep.mp hS).1)).1)
        fun S₁ hS₁ S₂ hS₂ hNe ⟨S₃, hS₃U, h13, h23⟩ => ?_
      obtain ⟨hS₁U', a₁, ha₁, ha₁S₁⟩ := ZFSet.mem_sep.mp hS₁
      obtain ⟨_, a₂, ha₂, ha₂S₂⟩ := ZFSet.mem_sep.mp hS₂
      have haNe : a₁ ≠ a₂ := fun hEq =>
        hNe ((isFunction_of_isFunc heFinF).2 a₁ S₁ S₂ ha₁S₁ (hEq ▸ ha₂S₂))
      have hS₁Sep : S₁ ∈ ZFSet.sep (fun S => S ≠ ∅) U := by rwa [← hU'Def]
      have hS₃Ne : S₃ ≠ ∅ := fun h0 =>
        (ZFSet.mem_sep.mp hS₁Sep).2 (ZFSet.ext fun x =>
          ⟨fun hx => (ZFSet.notMem_empty x (h0 ▸ h13 hx)).elim,
           fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      have hS₃U' : S₃ ∈ U' := hU'Def.symm ▸ ZFSet.mem_sep.mpr ⟨hS₃U, hS₃Ne⟩
      obtain ⟨c, hc1, hcS₃⟩ := heFinSurj S₃ (hU'Sub hS₃U')
      have hcU : c ∈ U_idx := (hUidxIff c hc1).mpr (hcS₃.symm ▸ hS₃U')
      have hE1 := apply_eq_of_mem (isFunction_of_isFunc heFinF) ha₁S₁
      have hE2 := apply_eq_of_mem (isFunction_of_isFunc heFinF) ha₂S₂
      exact hAAnti a₁ ha₁ a₂ ha₂ haNe ⟨c, hc1,
        (hRIff c hc1 a₁ (hASub ha₁)).mpr (Or.inr ⟨hcU, hE1.symm ▸ hcS₃.symm ▸ h13⟩),
        (hRIff c hc1 a₂ (hASub ha₂)).mpr (Or.inr ⟨hcU, hE2.symm ▸ hcS₃.symm ▸ h23⟩)⟩
    let f := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ S ∈ A', pr = ZFSet.pair a S ∧
        ZFSet.pair a S ∈ eFin) (ZFSet.prod A A')
    have hfM0 : f ∈ N := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair a S ∧ ZFSet.pair a S ∈ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.pair_mem 1 0 5)))
      have hD1 := hRaw.toDefinable1 (M := N) [A, A', eFin] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hA'M0)
    have hfInj : HasInjectionIn N A A' := by
      refine ⟨f, hfM0, ⟨ZFSet.sep_subset, fun a ha => ?_⟩, fun a₁ ha₁ a₂ ha₂ S _ h1 h2 => ?_⟩
      · have hpa := pair_apply_mem (isFunction_of_isFunc heFinF)
          ((dom_eq_of_isFunc heFinF).symm ▸ hASub ha)
        have hSA' : apply eFin a ∈ A' :=
          ZFSet.mem_sep.mpr ⟨(hUidxIff a (hASub ha)).mp (hAllU a ha), a, ha, hpa⟩
        refine ⟨apply eFin a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hSA'⟩,
          a, ha, _, hSA', rfl, hpa⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hpr⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (isFunction_of_isFunc heFinF).2 a S' _ hpr hpa
      · by_contra hNe
        obtain ⟨_, _, _, _, _, hE1, hp1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, hp2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hAppEq : apply eFin a₁ = apply eFin a₂ :=
          (apply_eq_of_mem (isFunction_of_isFunc heFinF) hp1).trans
            (apply_eq_of_mem (isFunction_of_isFunc heFinF) hp2).symm
        exact hAAnti a₁ ha₁ a₂ ha₂ hNe ⟨a₁, hASub ha₁,
          (hRIff a₁ (hASub ha₁) a₁ (hASub ha₁)).mpr (Or.inr ⟨hAllU a₁ ha₁, fun _ x => x⟩),
          (hRIff a₁ (hASub ha₁) a₂ (hASub ha₂)).mpr
            (Or.inr ⟨hAllU a₁ ha₁, hAppEq ▸ fun _ x => x⟩)⟩
    exact isCountableIn_of_hasInjectionIn hAM hA'M0 hfInj hA'Cnt
  · push Not at hAllU
    obtain ⟨a₀, ha₀A, ha₀NotU⟩ := hAllU
    obtain ⟨S₁, hS₁U', _⟩ := hU'Ne
    obtain ⟨c₀, hc₀1, hc₀S₁⟩ := heFinSurj S₁ (hU'Sub hS₁U')
    have hASing : A = {a₀} := ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_singleton.mpr (by
      by_contra hNe
      by_cases hxU : x ∈ U_idx
      · exact hAAnti x hx a₀ ha₀A hNe ⟨x, hASub hx,
          (hRIff x (hASub hx) x (hASub hx)).mpr (Or.inr ⟨hxU, fun _ z => z⟩),
          (hRIff x (hASub hx) a₀ (hASub ha₀A)).mpr (Or.inl ha₀NotU)⟩
      · exact hAAnti x hx a₀ ha₀A hNe ⟨c₀, hc₀1,
          (hRIff c₀ hc₀1 x (hASub hx)).mpr (Or.inl hxU),
          (hRIff c₀ hc₀1 a₀ (hASub ha₀A)).mpr (Or.inl ha₀NotU)⟩),
      fun hx => (ZFSet.mem_singleton.mp hx) ▸ ha₀A⟩
    rw [hASing]
    exact isCountableIn_insert (hT0 hAM ha₀A) (TransitiveModel.empty_mem N)
      (hasInjectionIn_of_subset (TransitiveModel.empty_mem N) (ZFSet.empty_subset _))

private theorem oca_local_build_Uidx_R {N : Set ZFSet.{u}} [TransitiveModel N]
    {eFin xEnum EX B : ZFSet.{u}}
    (hCH : CHIn N) (heFinM : eFin ∈ N) (hxM : xEnum ∈ N) (hEXM : EX ∈ N) (hBM : B ∈ N)
    (heFinF : ZFSet.IsFunc (aleph1In N) (nsvFinSubsetsIn N (aleph1In N)) eFin)
    (heFin0 : apply eFin ∅ = ∅)
    (heFinSurj : ∀ S ∈ nsvFinSubsetsIn N (aleph1In N), ∃ ξ ∈ aleph1In N, apply eFin ξ = S)
    (hxF : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) xEnum)
    (hEXIff : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a)
    (hSymm : OCABasisSymm B) (hNotSig : ¬ OCASigmaK1HomIn N (ran xEnum) B) :
    ∃ U_idx ∈ N, ∃ R ∈ N,
      U_idx ⊆ aleph1In N ∧ R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      Realize N oca_stage_local_formula (envOfList
        [U_idx, R, EX, B, eFin, aleph1In N, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}]) := by
  have h1M : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨U, hUM0, hUSub, ⟨S₀, hS₀U, _⟩, hUCl, hUCCC, hUCof⟩ :=
    oca_exists_ccc_hom_subset_of_ch (M := N) hCH hxM hBM hxF hSymm hNotSig
  let U' := ZFSet.sep (fun S => S ≠ ∅) U
  have hU'M0 : U' ∈ N := by
    have hD1 := (PureDelta0.isEmpty 0).not.toDefinable1 (M := N) [] (by simp)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by simp [envCons_zero]) hUM0
  have hU'Ne : ∃ S₁ ∈ U', True := by
    obtain ⟨S₁, hS₁U, _, a, haS₁, _⟩ :=
      hUCof S₀ hS₀U ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))
    exact ⟨S₁, ZFSet.mem_sep.mpr ⟨hS₁U, fun h0 => ZFSet.notMem_empty a (h0 ▸ haS₁)⟩, trivial⟩
  have hU'Sub : U' ⊆ nsvFinSubsetsIn N (aleph1In N) := fun S hS => hUSub (ZFSet.mem_sep.mp hS).1
  have hU'Cof : ∀ S ∈ U', ∀ γ ∈ aleph1In N, ∃ S' ∈ U', S ⊆ S' ∧ ∃ a ∈ S', γ ∈ a :=
      fun S hS γ hγ => by
    obtain ⟨S', hS'U, hSS', a, haS', hγa⟩ := hUCof S (ZFSet.mem_sep.mp hS).1 γ hγ
    exact ⟨S', ZFSet.mem_sep.mpr ⟨hS'U, fun h0 =>
        ZFSet.notMem_empty a (h0 ▸ haS')⟩, hSS', a, haS', hγa⟩
  let U_idx := ZFSet.sep (fun ξ => ∃ S ∈ U', ZFSet.pair ξ S ∈ eFin) (aleph1In N)
  have hUidxM0 : U_idx ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ S ∈ ρ 1, ZFSet.pair (ρ 0) S ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := N) [U', eFin] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) h1M
  have hUidxIff : ∀ ξ ∈ aleph1In N, ξ ∈ U_idx ↔ apply eFin ξ ∈ U' := fun ξ hξ => by
    rw [ZFSet.mem_sep]; refine ⟨fun ⟨_, S, hSU', hξS⟩ => ?_, fun h => ?_⟩
    · rwa [apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS]
    · exact ⟨hξ, apply eFin ξ, h, pair_apply_mem (isFunction_of_isFunc heFinF)
        ((dom_eq_of_isFunc heFinF).symm ▸ hξ)⟩
  have h0NotU : (∅ : ZFSet.{u}) ∉ U_idx := fun h => by
    have h1 := (hUidxIff ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))).mp h
    rw [heFin0] at h1; exact (ZFSet.mem_sep.mp h1).2 rfl
  let R := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
      pr = ZFSet.pair ξ η ∧
      (η ∉ U_idx ∨ (ξ ∈ U_idx ∧ ∀ S₁ ∈ U', ZFSet.pair η S₁ ∈ eFin →
        ∀ S₂ ∈ U', ZFSet.pair ξ S₂ ∈ eFin → S₁ ⊆ S₂)))
    (ZFSet.prod (aleph1In N) (aleph1In N))
  have hRM0 : R ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ρ 0 = ZFSet.pair ξ η ∧
          (η ∉ ρ 2 ∨ (ξ ∈ ρ 2 ∧ ∀ S₁ ∈ ρ 3, ZFSet.pair η S₁ ∈ ρ 4 →
            ∀ S₂ ∈ ρ 3, ZFSet.pair ξ S₂ ∈ ρ 4 → S₁ ⊆ S₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.mem 0 4).not.or
          ((PureDelta0.mem 1 4).and (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball 6 ((PureDelta0.pair_mem 3 0 8).imp (PureDelta0.subset 1 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := N) [aleph1In N, U_idx, U', eFin] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  have hRIff : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ R ↔ η ∉ U_idx ∨ (ξ ∈ U_idx ∧ apply eFin η ⊆ apply eFin ξ) := by
    intro ξ hξ η hη; rw [ZFSet.mem_sep]; constructor
    · rintro ⟨_, _, _, _, _, hEq, hOr⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      by_cases hηU : η ∈ U_idx
      · refine hOr.imp id fun ⟨hξU, hSub⟩ => ⟨hξU, ?_⟩
        exact hSub _ ((hUidxIff η hη).mp hηU)
          (pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hη))
          _ ((hUidxIff ξ hξ).mp hξU)
          (pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ))
      · exact Or.inl hηU
    · intro hOr
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        hOr.imp id fun ⟨hξU, hSub⟩ => ⟨hξU, fun S₁ _ hηS₁ S₂ _ hξS₂ => ?_⟩⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc heFinF) hηS₁,
        ← apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS₂]
      exact hSub
  refine ⟨U_idx, hUidxM0, R, hRM0, ZFSet.sep_subset, ZFSet.sep_subset,
    (realize_oca_stage_local_formula hUidxM0 hRM0 hEXM hBM heFinM heFinF ZFSet.sep_subset).mpr ?_⟩
  refine ⟨⟨fun ξ hξ => (hRIff ξ hξ ξ hξ).mpr
      ((Classical.em (ξ ∈ U_idx)).elim (fun h => Or.inr ⟨h, fun _ x => x⟩) Or.inl),
    fun ξ hξ => (hRIff ξ hξ ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))).mpr (Or.inl h0NotU),
    fun ξ hξ η hη ζ hζ h1 h2 => (hRIff ξ hξ ζ hζ).mpr ?_⟩,
    fun A hAM0 hASub hAAnti => oca_local_R_ccc heFinM hU'M0 hAM0 heFinF heFinSurj rfl hU'Ne
      hU'Sub hUCCC hUidxIff hRIff hASub hAAnti,
    fun ξ hξU a ha b hb hab => ?_, fun ξ hξ η hη hξη hηU => ?_, fun γ hγ η hη => ?_⟩
  · rcases (hRIff η hη ζ hζ).mp h2 with hζN | ⟨hηU, hζη⟩
    · exact Or.inl hζN
    · rcases (hRIff ξ hξ η hη).mp h1 with hηN | ⟨hξU, hηξ⟩
      · exact (hηN hηU).elim
      · exact Or.inr ⟨hξU, fun _ x => hηξ (hζη x)⟩
  · have hSU' := (hUidxIff ξ (ZFSet.sep_subset hξU)).mp hξU
    obtain ⟨hNeX, hOpen⟩ := hUCl _ (ZFSet.mem_sep.mp hSU').1 a ha b hb hab
    have hS1 := ((mem_nsvFinSubsetsIn h1M).mp (hU'Sub hSU')).2.1
    have ha1 := hS1 ha; have hb1 := hS1 hb
    have hxaF := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (apply_mem_codomain hxF ha1)).2
    have hxbF := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (apply_mem_codomain hxF hb1)).2
    constructor
    · by_contra hSame; push Not at hSame
      apply hNeX; ext pr; constructor <;> intro hpr
      · obtain ⟨n, hn, m₁, hm₁, rfl⟩ := ZFSet.mem_prod.mp (hxaF.1 hpr)
        obtain ⟨m₂, hnm₂, _⟩ := hxbF.2 n hn
        have hm₂ := (ZFSet.pair_mem_prod.mp (hxbF.1 hnm₂)).2
        have hEq : m₁ = m₂ := by
          by_contra hne
          exact hSame n hn m₁ hm₁ m₂ hm₂ hne ((hEXIff a ha1 n hn m₁ hm₁).mpr hpr)
            ((hEXIff b hb1 n hn m₂ hm₂).mpr hnm₂)
        exact hEq ▸ hnm₂
      · obtain ⟨n, hn, m₂, hm₂, rfl⟩ := ZFSet.mem_prod.mp (hxbF.1 hpr)
        obtain ⟨m₁, hnm₁, _⟩ := hxaF.2 n hn
        have hm₁ := (ZFSet.pair_mem_prod.mp (hxaF.1 hnm₁)).2
        have hEq : m₁ = m₂ := by
          by_contra hne
          exact hSame n hn m₁ hm₁ m₂ hm₂ hne ((hEXIff a ha1 n hn m₁ hm₁).mpr hnm₁)
            ((hEXIff b hb1 n hn m₂ hm₂).mpr hpr)
        exact hEq ▸ hnm₁
    · obtain ⟨s, hs, t, ht, hstB, hsx, hty⟩ := hOpen
      refine ⟨s, hs, t, ht, hstB, fun pr hprs => ?_, fun pr hprt => ?_⟩
      · obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hxaF.1 (hsx hprs))
        exact (hEXIff a ha1 n hn m hm).mpr (hsx hprs)
      · obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hxbF.1 (hty hprt))
        exact (hEXIff b hb1 n hn m hm).mpr (hty hprt)
  · rcases (hRIff ξ hξ η hη).mp hξη with hηN | hOk
    · exact (hηN hηU).elim
    · exact hOk
  · by_cases hηU : η ∈ U_idx
    · obtain ⟨S', hS'U', hSubS, δ, hδS', hγδ⟩ :=
        hU'Cof (apply eFin η) ((hUidxIff η hη).mp hηU) γ hγ
      obtain ⟨ξ, hξ1, hξS'⟩ := heFinSurj S' (hU'Sub hS'U')
      have hξU : ξ ∈ U_idx := (hUidxIff ξ hξ1).mpr (hξS'.symm ▸ hS'U')
      exact ⟨ξ, hξU, (hRIff ξ hξ1 η hη).mpr (Or.inr ⟨hξU, hξS'.symm ▸ hSubS⟩),
        δ, hξS'.symm ▸ hδS', hγδ⟩
    · obtain ⟨S₁, hS₁U', _⟩ := hU'Ne
      obtain ⟨S', hS'U', _, δ, hδS', hγδ⟩ := hU'Cof S₁ hS₁U' γ hγ
      obtain ⟨ξ, hξ1, hξS'⟩ := heFinSurj S' (hU'Sub hS'U')
      have hξU : ξ ∈ U_idx := (hUidxIff ξ hξ1).mpr (hξS'.symm ▸ hS'U')
      exact ⟨ξ, hξU, (hRIff ξ hξ1 η hη).mpr (Or.inl hηU), δ, hξS'.symm ▸ hδS', hγδ⟩

private theorem oca_local_force_names (M : CTM.{u}) {eFin book α τX τB q U_idx R : ZFSet.{u}}
    {K₀ : Set ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τX ∈ ocaNiceX M.carrier) (hτB : τB ∈ ocaNiceB M.carrier)
    (hK₀ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K₀) (hqK₀ : q ∈ K₀)
    (hUM0 : U_idx ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) hK₀).carrier)
    (hRM0 : R ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) hK₀).carrier)
    (hUIdxSub : U_idx ⊆ aleph1In M.carrier)
    (hRSub : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hReal0 : Realize (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) hK₀).carrier oca_stage_local_formula (envOfList
      [U_idx, R,
       oca_evalNice (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
         τX (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
           (ZFSet.mem_insert_of_mem _ hα2)) K₀),
       oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
         τB (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
           (ZFSet.mem_insert_of_mem _ hα2)) K₀),
       eFin, aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}])) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
    ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ g0Ant ∈ fsCntFuns M.carrier, ∃ F0Ant ∈ fsNicePreorders M.carrier,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pα K), r ∈ K →
        Realize (M.extend Pα hK).carrier oca_stage_local_formula (envOfList
          [oca_evalNice (aleph1In M.carrier) g0Ant (genericSet Pα K),
           oca_evalNice (ZFSet.prod (aleph1In M.carrier)
             (aleph1In M.carrier)) F0Ant (genericSet Pα K),
           oca_evalNice DX τX (genericSet Pα K), oca_evalNice DB τB (genericSet Pα K), eFin,
           aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}]) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hPαSubP2 : Pα.P ⊆ fsDomain M.carrier (aleph2In M.carrier) :=
    fsDomain_mono (hT h2M hα2) h2M (fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h)
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  have hτXM := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).1
  have hτXF := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).2
  have hτBM := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).1
  have hτBF := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).2
  obtain ⟨τU, hτUM, hτUN, hValU⟩ := hUM0
  obtain ⟨τR, hτRM, hτRN, hValR⟩ := hRM0
  obtain ⟨g0Ant, hg0AntIn, _, hg0Eval⟩ := ccc_nice_antichain_map M Pα h1M hτUM hτUN
  obtain ⟨F0Ant, hF0AntIn, _, hF0Eval⟩ :=
    ccc_nice_antichain_map M Pα (TransitiveModel.prod_mem h1M h1M) hτRM hτRN
  have hAntSubCnt : antichainsIn M.carrier Pα ⊆
      cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) := fun A hA => by
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn Pα).mp hA
    exact (mem_cntSubsetsIn hP2M).mpr ⟨hAM, fun _ h => hPαSubP2 (hAnti.1 h), hCCC A hAM hAnti⟩
  have hg0In : g0Ant ∈ fsCntFuns M.carrier := by
    obtain ⟨hM, hF⟩ := (TransitiveModel.mem_funsIn h1M (antichainsIn_mem Pα)).mp hg0AntIn
    exact (TransitiveModel.mem_funsIn h1M hCnt2M).mpr ⟨hM, fun p hp =>
      let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hF.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hAntSubCnt hb⟩, hF.2⟩
  have hF0In : F0Ant ∈ fsNicePreorders M.carrier := by
    obtain ⟨hM, hF⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (antichainsIn_mem Pα)).mp hF0AntIn
    exact (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M) hCnt2M).mpr ⟨hM,
      fun p hp => let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hF.1 hp)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hAntSubCnt hb⟩, hF.2⟩
  have hg0M := ((TransitiveModel.mem_funsIn h1M hCnt2M).mp hg0In).1
  have hg0F := ((TransitiveModel.mem_funsIn h1M hCnt2M).mp hg0In).2
  have hF0M := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M) hCnt2M).mp hF0In).1
  have hF0F := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M) hCnt2M).mp hF0In).2
  obtain ⟨σU, hσUM, hσUN, hσUVal⟩ :=
      oca_nameOfNice_exists Pα rfl h1M hg0M (isFunction_of_isFunc hg0F)
  obtain ⟨σR, hσRM, hσRN, hσRVal⟩ :=
    oca_nameOfNice_exists Pα rfl (TransitiveModel.prod_mem h1M h1M) hF0M (isFunction_of_isFunc hF0F)
  obtain ⟨σX, hσXM, hσXN, hσXVal⟩ :=
      oca_nameOfNice_exists Pα rfl hDXM hτXM (isFunction_of_isFunc hτXF)
  obtain ⟨σB, hσBM, hσBN, hσBVal⟩ :=
      oca_nameOfNice_exists Pα rfl hDBM hτBM (isFunction_of_isFunc hτBF)
  let ρN : ℕ → ZFSet.{u} := envOfList
    [σU, σR, σX, σB, check ∅ eFin, check ∅ (aleph1In M.carrier),
     check ∅ ZFSet.omega.{u}, check ∅ (finSeqs ZFSet.omega.{u})]
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h0P : (∅ : ZFSet.{u}) ∈ Pα.P := Pα.one_mem_P
  have hρNM : ∀ i, ρN i ∈ M.carrier := fun i => by
    match i with
    | 0 => exact hσUM | 1 => exact hσRM | 2 => exact hσXM | 3 => exact hσBM
    | 4 => exact check_mem h0M heFinM | 5 => exact check_mem h0M h1M
    | 6 => exact check_mem h0M hW | 7 => exact check_mem h0M hFS
    | _ + 8 => exact h0M
  have hρNN : ∀ i, IsName Pα.P (ρN i) := fun i => by
    match i with
    | 0 => exact hσUN | 1 => exact hσRN | 2 => exact hσXN | 3 => exact hσBN
    | 4 => exact isName_check h0P eFin | 5 => exact isName_check h0P (aleph1In M.carrier)
    | 6 => exact isName_check h0P ZFSet.omega.{u}
    | 7 => exact isName_check h0P (finSeqs ZFSet.omega.{u})
    | _ + 8 => exact isName_empty Pα.P
  have hVal0Eq : val K₀ ∘ ρN = envOfList
      [U_idx, R, oca_evalNice DX τX (genericSet Pα K₀), oca_evalNice DB τB (genericSet Pα K₀),
       eFin, aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}] := by
    have hUeq : oca_evalNice (aleph1In M.carrier) g0Ant (genericSet Pα K₀) = U_idx := by
      ext ξ; rw [mem_oca_evalNice]; constructor
      · rintro ⟨hξ, t, ht, htG⟩
        exact hValU ▸ (hg0Eval ξ hξ K₀ hK₀).mpr ⟨t, ht, (mem_genericSet hK₀.subset).mp htG⟩
      · intro hξU
        obtain ⟨t, ht, htK⟩ := (hg0Eval ξ (hUIdxSub hξU) K₀ hK₀).mp (hValU.symm ▸ hξU)
        exact ⟨hUIdxSub hξU, t, ht, (mem_genericSet hK₀.subset).mpr htK⟩
    have hReq : oca_evalNice (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
        F0Ant (genericSet Pα K₀) = R := by
      ext pr; rw [mem_oca_evalNice]; constructor
      · rintro ⟨hpr, t, ht, htG⟩
        exact hValR ▸ (hF0Eval pr hpr K₀ hK₀).mpr ⟨t, ht, (mem_genericSet hK₀.subset).mp htG⟩
      · intro hprR
        obtain ⟨t, ht, htK⟩ := (hF0Eval pr (hRSub hprR) K₀ hK₀).mp (hValR.symm ▸ hprR)
        exact ⟨hRSub hprR, t, ht, (mem_genericSet hK₀.subset).mpr htK⟩
    have h0K₀ : (∅ : ZFSet.{u}) ∈ K₀ := hK₀.one_mem
    funext i; match i with
    | 0 => simp only [envOfList_cons, Function.comp_apply, envCons_zero, hσUVal K₀ hK₀, hUeq, ρN]
    | 1 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        hσRVal K₀ hK₀, hReq, ρN]
    | 2 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        hσXVal K₀ hK₀, ρN]
    | 3 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        hσBVal K₀ hK₀, ρN]
    | 4 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K₀, ρN]
    | 5 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K₀, ρN]
    | 6 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K₀, ρN]
    | 7 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K₀, ρN]
    | _ + 8 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envOfList,
        List.getD_eq_getElem?_getD, List.length_nil, not_lt_zero, not_false_eq_true, getElem?_neg,
        Option.getD_none, val_empty, List.length_cons, zero_add, Nat.reduceAdd,
        add_lt_iff_neg_right, ρN]
  obtain ⟨r₀, hr₀K₀, hr₀Forc⟩ :=
    (truth_lemma hK₀ oca_stage_local_formula hρNM hρNN).mp (hVal0Eq.symm ▸ hReal0)
  obtain ⟨r, hrK₀, hrq, hrr₀⟩ := hK₀.directed hqK₀ hr₀K₀
  refine ⟨r, hK₀.subset hrK₀, hrq, g0Ant, hg0In, F0Ant, hF0In, fun K hK hrK => ?_⟩
  have hRealK := (truth_lemma hK oca_stage_local_formula hρNM hρNN).mpr
    ⟨r₀, hK.upward hrK (hK₀.subset hr₀K₀) hrr₀, hr₀Forc⟩
  have h0K : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  have hValKEq : val K ∘ ρN = envOfList
      [oca_evalNice (aleph1In M.carrier) g0Ant (genericSet Pα K),
       oca_evalNice (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) F0Ant (genericSet Pα K),
       oca_evalNice DX τX (genericSet Pα K), oca_evalNice DB τB (genericSet Pα K), eFin,
       aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}] := by
    funext i; match i with
    | 0 => simp only [envOfList_cons, Function.comp_apply, envCons_zero, hσUVal K hK, ρN]
    | 1 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero, hσRVal K hK,
        ρN]
    | 2 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero, hσXVal K hK,
        ρN]
    | 3 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero, hσBVal K hK,
        ρN]
    | 4 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K, ρN]
    | 5 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K, ρN]
    | 6 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K, ρN]
    | 7 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0K, ρN]
    | _ + 8 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envOfList,
        List.getD_eq_getElem?_getD, List.length_nil, not_lt_zero, not_false_eq_true, getElem?_neg,
        Option.getD_none, val_empty, List.length_cons, zero_add, Nat.reduceAdd,
        add_lt_iff_neg_right, ρN]
  exact hValKEq ▸ hRealK

private theorem oca_stage_antichain_cover {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {p₁ A : ZFSet.{u}} (hp₁ : p₁ ∈ P.P) (hAM : A ∈ M)
    (hAAnti : P.IsAntichain A) (hALe : ∀ r ∈ A, P.Le r p₁)
    (hCompatA : ∀ q ∈ P.P, P.Le q p₁ → ∃ r ∈ A, P.Compat q r) :
    ∃ Abot ∈ M, P.IsAntichain Abot ∧
      (∀ r ∈ A, ∀ b ∈ Abot, ¬ P.Compat r b) ∧
      (∀ b ∈ Abot, ¬ P.Compat b p₁) ∧
      (∀ K : Set ZFSet.{u}, IsGeneric P K → (∃ r ∈ A, r ∈ K) ∨ ∃ b ∈ Abot, b ∈ K) := by
  have hp₁M : p₁ ∈ M := TransitiveModel.trans P.P_mem hp₁
  let Sbot := ZFSet.sep (fun s => ∀ u ∈ P.P, ¬ (P.Le u s ∧ P.Le u p₁)) P.P
  have hSbotM : Sbot ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 3) ∈ ρ 2)) :=
      PureDelta0.ball 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not
    have hD1 := hRaw.toDefinable1 (M := M) [P.P, P.le, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact P.P_mem
      · exact P.le_mem
      · exact hp₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ForcingPoset.Le]) P.P_mem
  obtain ⟨Abot, hAbotAnt, hAbotSub, hAbotMax⟩ :=
    exists_max_antichain_in_subset P hSbotM ZFSet.sep_subset
  obtain ⟨hAbotM, hAbotA⟩ := (mem_antichainsIn P).mp hAbotAnt
  refine ⟨Abot, hAbotM, hAbotA,
    fun r hr b hb ⟨u, huP, hur, hub⟩ =>
      (ZFSet.mem_sep.mp (hAbotSub hb)).2 u huP ⟨hub, P.le_trans hur (hALe r hr)⟩,
    fun b hb ⟨u, huP, hub, hup₁⟩ =>
      (ZFSet.mem_sep.mp (hAbotSub hb)).2 u huP ⟨hub, hup₁⟩,
    fun K hK => ?_⟩
  let E := ZFSet.sep (fun u => (∃ r ∈ A, P.Le u r) ∨ ∃ b ∈ Abot, P.Le u b) P.P
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ZFSet.pair (ρ 0) r ∈ ρ 2) ∨ ∃ b ∈ ρ 3, ZFSet.pair (ρ 0) b ∈ ρ 2) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
        (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3))
    have hD1 := hRaw.toDefinable1 (M := M) [A, P.le, Abot] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hAM
      · exact P.le_mem
      · exact hAbotM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ForcingPoset.Le]) P.P_mem
  have hED : P.IsDense E := by
    intro q hq
    by_cases hC : P.Compat q p₁
    · obtain ⟨w, hwP, hwq, hwp₁⟩ := hC
      obtain ⟨r, hrA, u, huP, huw, hur⟩ := hCompatA w hwP hwp₁
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨r, hrA, hur⟩⟩, P.le_trans huw hwq⟩
    · have hqS : q ∈ Sbot :=
        ZFSet.mem_sep.mpr ⟨hq, fun u huP ⟨huq, hup₁⟩ => hC ⟨u, huP, huq, hup₁⟩⟩
      obtain ⟨b, hbA, u, huP, huq, hub⟩ := hAbotMax q hqS
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨b, hbA, hub⟩⟩, huq⟩
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hED
  obtain ⟨_, ⟨r, hrA, hur⟩ | ⟨b, hbA, hub⟩⟩ := ZFSet.mem_sep.mp huE
  · exact Or.inl ⟨r, hrA, hK.upward huK (hAAnti.1 hrA) hur⟩
  · exact Or.inr ⟨b, hbA, hK.upward huK (hAbotA.1 hbA) hub⟩

private theorem oca_local_stage_good (M : CTM.{u}) {book α F_r Abot : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hF_rIn : F_r ∈ fsNicePreorders M.carrier)
    (hCoverK : ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
      (let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
       let MK := (M.extend Pα hK).carrier
       let RK := fsEvalRel M.carrier F_r (genericSet Pα K)
       ((∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RK) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RK) ∧
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∀ ζ ∈ aleph1In M.carrier,
          ZFSet.pair ξ η ∈ RK → ZFSet.pair η ζ ∈ RK → ZFSet.pair ξ ζ ∈ RK)) ∧
       (∀ A ∈ MK, A ⊆ aleph1In M.carrier →
         (∀ a ∈ A, ∀ b ∈ A, a ≠ b →
           ¬ ∃ c ∈ aleph1In M.carrier, ZFSet.pair c a ∈ RK ∧ ZFSet.pair c b ∈ RK) →
         HasInjectionIn MK A ZFSet.omega.{u})) ∨
      ∃ b ∈ Abot, b ∈ K)
    (hF_rBot : ∀ (K : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K →
      ∀ pr ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
        (∃ b ∈ Abot, b ∈ K) → ∃ t ∈ apply F_r pr, t ∈ K) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F_r := by
  have : TransitiveModel M.carrier := M.model
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F_r := by
    refine (fsIter_isPreorder_iff M hBookM hBookFunc hαI hF_rIn).mpr fun K hK => ?_
    rcases hCoverK K hK with hL | hB
    · exact ⟨hL.1.1, hL.1.2.1, fun ξ η ζ h1 h2 => hL.1.2.2 ξ (mem_fsEvalRel.mp h1).1
        η (mem_fsEvalRel.mp h1).2.1 ζ (mem_fsEvalRel.mp h2).2.1 h1 h2⟩
    · have hAllR : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair ξ η ∈ fsEvalRel M.carrier F_r (genericSet Pα K) := fun ξ hξ η hη => by
        obtain ⟨t, htApp, htK⟩ := hF_rBot K hK _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩) hB
        exact mem_fsEvalRel.mpr ⟨hξ, hη, t, htApp, (mem_genericSet hK.subset).mpr htK⟩
      exact ⟨fun ξ hξ => hAllR ξ hξ ξ hξ,
        fun ξ hξ => hAllR ξ hξ ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0)),
        fun ξ η ζ h1 h2 => hAllR ξ (mem_fsEvalRel.mp h1).1 ζ (mem_fsEvalRel.mp h2).2.1⟩
  refine ⟨hPre, (fsIter_isCCC_iff M hBookM hBookFunc hαI hF_rIn hPre hCCC).mpr
    fun K hK A hAM hAnti => ?_⟩
  have : TransitiveModel (M.extend Pα hK).carrier := (M.extend Pα hK).model
  rcases hCoverK K hK with hL | hB
  · exact hL.2 A hAM hAnti.1 hAnti.2
  · by_cases hA0 : A = ∅
    · exact hA0 ▸ hasInjectionIn_of_subset
        (TransitiveModel.empty_mem (M.extend Pα hK).carrier) (ZFSet.empty_subset _)
    · obtain ⟨a₀, ha₀A⟩ : ∃ a₀, a₀ ∈ A := by
        by_contra hNo; push Not at hNo
        exact hA0 (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim,
          fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      have hASing : A = {a₀} := ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_singleton.mpr (by
        by_contra hNe
        obtain ⟨t1, ht1, ht1K⟩ :=
            hF_rBot K hK _ (ZFSet.pair_mem_prod.mpr ⟨hAnti.1 hx, hAnti.1 hx⟩) hB
        obtain ⟨t2, ht2, ht2K⟩ :=
            hF_rBot K hK _ (ZFSet.pair_mem_prod.mpr ⟨hAnti.1 hx, hAnti.1 ha₀A⟩) hB
        exact hAnti.2 x hx a₀ ha₀A hNe ⟨x, hAnti.1 hx,
          mem_fsEvalRel.mpr ⟨hAnti.1 hx, hAnti.1 hx, t1, ht1, (mem_genericSet hK.subset).mpr ht1K⟩,
          mem_fsEvalRel.mpr ⟨hAnti.1 hx, hAnti.1 ha₀A, t2, ht2,
            (mem_genericSet hK.subset).mpr ht2K⟩⟩),
        fun hx => (ZFSet.mem_singleton.mp hx) ▸ ha₀A⟩
      rw [hASing]
      exact isCountableIn_insert (TransitiveModel.trans hAM ha₀A)
        (TransitiveModel.empty_mem (M.extend Pα hK).carrier)
        (hasInjectionIn_of_subset (TransitiveModel.empty_mem (M.extend Pα hK).carrier)
          (ZFSet.empty_subset _))

private theorem oca_local_condition_r (M : CTM.{u}) {eFin book α τX τB r g0Ant F0Ant : ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (heFinF : ZFSet.IsFunc (aleph1In M.carrier) (nsvFinSubsetsIn M.carrier
      (aleph1In M.carrier)) eFin)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τX ∈ ocaNiceX M.carrier) (hτB : τB ∈ ocaNiceB M.carrier)
    (hrP : r ∈ fsDomain M.carrier α)
    (hg0In : g0Ant ∈ fsCntFuns M.carrier) (hF0In : F0Ant ∈ fsNicePreorders M.carrier)
    (hForcR : ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
      r ∈ K → Realize (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) hK).carrier oca_stage_local_formula (envOfList
        [oca_evalNice (aleph1In M.carrier) g0Ant (genericSet
           (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K),
         oca_evalNice (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) F0Ant (genericSet
           (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K),
         oca_evalNice (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
           τX (genericSet
             (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K),
         oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
           τB (genericSet
             (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K),
         eFin, aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}])) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
    ∃ g_r ∈ fsCntFuns M.carrier, ∃ F_r ∈ fsNicePreorders M.carrier,
      FSStageGood M.carrier α Pα.le F_r ∧
      ∀ (K : Set ZFSet.{u}), IsGeneric Pα K → r ∈ K →
        let GK := genericSet Pα K
        let UK := fsEvalSet M.carrier g_r GK
        let RK := fsEvalRel M.carrier F_r GK
        let EXK := oca_evalNice DX τX GK
        let BK := oca_evalNice DB τB GK
        (∀ ξ ∈ UK, ∀ a ∈ apply eFin ξ, ∀ b ∈ apply eFin ξ, a ≠ b →
          (∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
            ZFSet.pair a (ZFSet.pair n m₁) ∈ EXK ∧ ZFSet.pair b (ZFSet.pair n m₂) ∈ EXK) ∧
          (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s t ∈ BK ∧
            (∀ pr ∈ s, ZFSet.pair a pr ∈ EXK) ∧ (∀ pr ∈ t, ZFSet.pair b pr ∈ EXK))) ∧
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ RK → η ∈ UK →
          ξ ∈ UK ∧ apply eFin η ⊆ apply eFin ξ) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∃ ξ ∈ UK,
          ZFSet.pair ξ η ∈ RK ∧ ∃ δ ∈ apply eFin ξ, γ ∈ δ) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hCnt2M := cntSubsetsIn_mem (fsDomain_mem (M := M.carrier) h2M)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hrM : r ∈ M.carrier := hT Pα.P_mem hrP
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  have hτXM := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).1
  have hτBM := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).1
  have hg0M := ((TransitiveModel.mem_funsIn h1M hCnt2M).mp hg0In).1
  have hF0M := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M) hCnt2M).mp hF0In).1
  have hSingAnti : Pα.IsAntichain {r} :=
    ⟨fun s hs => (ZFSet.mem_singleton.mp hs) ▸ hrP,
     fun s₁ h1 s₂ h2 hNe =>
       (hNe ((ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm)).elim⟩
  obtain ⟨Abot, hAbotM, hAbotA, hAbotIncomp, _, hCoverK0⟩ :=
    oca_stage_antichain_cover Pα hrP (TransitiveModel.singleton_mem hrM) hSingAnti
      (fun s hs => (ZFSet.mem_singleton.mp hs).symm ▸ Pα.le_refl r hrP)
      (fun q hq hqr => ⟨r, ZFSet.mem_singleton.mpr rfl, q, hq, Pα.le_refl q hq, hqr⟩)
  have hgMapF : ZFSet.IsFunc {r} (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))) {ZFSet.pair r g0Ant} :=
    ⟨fun p hp => (ZFSet.mem_singleton.mp hp) ▸
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hg0In⟩,
     fun s hs => ⟨g0Ant, (ZFSet.mem_singleton.mp hs).symm ▸ ZFSet.mem_singleton.mpr rfl,
      fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩
  have hFMapF : ZFSet.IsFunc {r} (TransitiveModel.funsIn M.carrier
      (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))) {ZFSet.pair r F0Ant} :=
    ⟨fun p hp => (ZFSet.mem_singleton.mp hp) ▸
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hF0In⟩,
     fun s hs => ⟨F0Ant, (ZFSet.mem_singleton.mp hs).symm ▸ ZFSet.mem_singleton.mpr rfl,
      fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩
  obtain ⟨g_r, hg_rIn, hg_rEval⟩ := oca_mix_nice_map M hBookM hBookFunc hαI h1M
    (TransitiveModel.singleton_mem hrM) h0M (TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem hrM hg0M)) hSingAnti (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset h0M (ZFSet.empty_subset _))
    (fun _ _ b hb => (ZFSet.notMem_empty b hb).elim) hgMapF
  obtain ⟨F_r, hF_rIn, hF_rEval⟩ := oca_mix_nice_map M hBookM hBookFunc hαI
    (TransitiveModel.prod_mem h1M h1M) (TransitiveModel.singleton_mem hrM) hAbotM
    (TransitiveModel.singleton_mem (TransitiveModel.pair_mem hrM hF0M)) hSingAnti
    hAbotA.1 (hCCC Abot hAbotM hAbotA) hAbotIncomp hFMapF
  have hgMapApp : apply {ZFSet.pair r g0Ant} r = g0Ant :=
    apply_eq_of_mem (isFunction_of_isFunc hgMapF) (ZFSet.mem_singleton.mpr rfl)
  have hFMapApp : apply {ZFSet.pair r F0Ant} r = F0Ant :=
    apply_eq_of_mem (isFunction_of_isFunc hFMapF) (ZFSet.mem_singleton.mpr rfl)
  have hCoverK : ∀ K : Set ZFSet.{u}, IsGeneric Pα K → r ∈ K ∨ ∃ b ∈ Abot, b ∈ K := fun K hK =>
    (hCoverK0 K hK).elim (fun ⟨s, hs, hsK⟩ => Or.inl ((ZFSet.mem_singleton.mp hs) ▸ hsK)) Or.inr
  have hLocalOnR : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pα K), r ∈ K →
      let MK := (M.extend Pα hK).carrier
      let GK := genericSet Pα K
      let UK := fsEvalSet M.carrier g_r GK
      let RK := fsEvalRel M.carrier F_r GK
      let EXK := oca_evalNice DX τX GK
      let BK := oca_evalNice DB τB GK
      ((∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RK) ∧
       (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RK) ∧
       (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∀ ζ ∈ aleph1In M.carrier,
         ZFSet.pair ξ η ∈ RK → ZFSet.pair η ζ ∈ RK → ZFSet.pair ξ ζ ∈ RK)) ∧
      (∀ A ∈ MK, A ⊆ aleph1In M.carrier →
        (∀ a ∈ A, ∀ b ∈ A, a ≠ b →
          ¬ ∃ c ∈ aleph1In M.carrier, ZFSet.pair c a ∈ RK ∧ ZFSet.pair c b ∈ RK) →
        HasInjectionIn MK A ZFSet.omega.{u}) ∧
      (∀ ξ ∈ UK, ∀ a ∈ apply eFin ξ, ∀ b ∈ apply eFin ξ, a ≠ b →
        (∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
          ZFSet.pair a (ZFSet.pair n m₁) ∈ EXK ∧ ZFSet.pair b (ZFSet.pair n m₂) ∈ EXK) ∧
        (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s t ∈ BK ∧
          (∀ pr ∈ s, ZFSet.pair a pr ∈ EXK) ∧ (∀ pr ∈ t, ZFSet.pair b pr ∈ EXK))) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ RK → η ∈ UK →
        ξ ∈ UK ∧ apply eFin η ⊆ apply eFin ξ) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∃ ξ ∈ UK,
        ZFSet.pair ξ η ∈ RK ∧ ∃ δ ∈ apply eFin ξ, γ ∈ δ) := by
    intro K hK hrK
    let MK := (M.extend Pα hK).carrier
    have : TransitiveModel MK := (M.extend Pα hK).model
    have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.one_mem
    have h1EqK : aleph1In MK = aleph1In M.carrier := ccc_aleph1In_eq M Pα hCCC hK
    have hFinEqK : nsvFinSubsetsIn MK (aleph1In MK) =
        nsvFinSubsetsIn M.carrier (aleph1In M.carrier) := oca_nsvFinSubsetsIn_eq hSubK h1EqK
    have hUEq : oca_evalNice (aleph1In M.carrier) g0Ant (genericSet Pα K) =
        fsEvalSet M.carrier g_r (genericSet Pα K) := by
      ext ξ; rw [mem_oca_evalNice, mem_fsEvalSet]
      refine and_congr_right fun hξ => ?_
      have h1 := (hg_rEval K hK ξ hξ).1 r (ZFSet.mem_singleton.mpr rfl) hrK
      rw [hgMapApp] at h1; simpa only [mem_genericSet hK.subset] using h1.symm
    have hREq : oca_evalNice (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
        F0Ant (genericSet Pα K) = fsEvalRel M.carrier F_r (genericSet Pα K) := by
      ext pr; rw [mem_oca_evalNice, fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hpr => ?_
      have h1 := (hF_rEval K hK pr hpr).1 r (ZFSet.mem_singleton.mpr rfl) hrK
      rw [hFMapApp] at h1; simpa only [mem_genericSet hK.subset] using h1.symm
    have hRealK : Realize MK oca_stage_local_formula (envOfList
        [oca_evalNice (aleph1In M.carrier) g0Ant (genericSet Pα K),
         oca_evalNice (ZFSet.prod (aleph1In M.carrier)
           (aleph1In M.carrier)) F0Ant (genericSet Pα K),
         oca_evalNice DX τX (genericSet Pα K), oca_evalNice DB τB (genericSet Pα K),
         eFin, aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}]) := hForcR K hK hrK
    rw [hUEq, hREq, ← h1EqK] at hRealK
    have heFinFK : ZFSet.IsFunc (aleph1In MK) (nsvFinSubsetsIn MK (aleph1In MK)) eFin := by
      rw [hFinEqK, h1EqK]; exact heFinF
    have hRes := (realize_oca_stage_local_formula (N := MK)
      (fsEvalSet_mem_ext (N := MK) hSubK hg_rIn (genericSet_mem_genericExtension Pα hK.toIsFilter))
      (fsEvalRel_mem_ext (N := MK) hSubK hF_rIn (genericSet_mem_genericExtension Pα hK.toIsFilter))
      (oca_evalNice_mem_ext M hK hDXM hτXM) (oca_evalNice_mem_ext M hK hDBM hτBM)
      (hSubK heFinM) heFinFK (h1EqK.symm ▸ ZFSet.sep_subset)).mp hRealK
    simpa only [h1EqK, IsCountableIn] using hRes
  have hStageGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) F_r :=
    oca_local_stage_good M hBookM hBookFunc hα2 hF_rIn
      (fun K hK => (hCoverK K hK).elim (fun hrK => Or.inl ⟨(hLocalOnR K hK hrK).1,
        (hLocalOnR K hK hrK).2.1⟩) Or.inr)
      (fun K hK pr hpr hB => (hF_rEval K hK pr hpr).2.1 hB)
  exact ⟨g_r, hg_rIn, F_r, hF_rIn, hStageGood, fun K hK hrK => (hLocalOnR K hK hrK).2.2⟩

/-- Local stage-`α` density lemma: below any `q ≤ p₁`, there exists `r ≤ q` and `(g_r, F_r)`
satisfying `OCAGoodPair` below `r`. -/
private theorem oca_stage_local_witness (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {eFin book α p₁ τX τB q : ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (heFinF : ZFSet.IsFunc (aleph1In M.carrier) (nsvFinSubsetsIn M.carrier
      (aleph1In M.carrier)) eFin)
    (heFin0 : apply eFin ∅ = ∅)
    (heFinSurj : ∀ S ∈ nsvFinSubsetsIn M.carrier (aleph1In M.carrier),
      ∃ ξ ∈ aleph1In M.carrier, apply eFin ξ = S)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τX ∈ ocaNiceX M.carrier) (hτB : τB ∈ ocaNiceB M.carrier)
    (hp₁ : p₁ ∈ fsDomain M.carrier α)
    (hq : q ∈ fsDomain M.carrier α)
    (hqp₁ : ZFSet.pair q p₁ ∈ fsIterLe M.carrier book α)
    (hAllGen : ∀ K : Set ZFSet.{u},
      ∀ (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K), p₁ ∈ K →
      let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
      let MG := (M.extend Pα hK).carrier
      let EX := oca_evalNice (ZFSet.prod (aleph1In M.carrier)
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet Pα K)
      let B := oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
        τB (genericSet Pα K)
      ∃ xEnum ∈ MG, ZFSet.IsFunc (aleph1In MG) (omegaFunsIn MG) xEnum ∧
        (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) ∧
        OCABasisSymm B ∧ ¬ OCASigmaK1HomIn MG (ran xEnum) B) :
    ∃ r ∈ fsDomain M.carrier α, ZFSet.pair r q ∈ fsIterLe M.carrier book α ∧
      ∃ g ∈ fsCntFuns M.carrier, ∃ F ∈ fsNicePreorders M.carrier,
        OCAGoodPair M.carrier eFin α (fsIterLe M.carrier book α) r τX τB g F := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hCnt2M := cntSubsetsIn_mem (fsDomain_mem (M := M.carrier) h2M)
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  have hτXM := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).1
  have hτBM := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).1
  obtain ⟨K₀, hK₀, hqK₀⟩ := exists_generic M Pα hq
  have hp₁K₀ : p₁ ∈ K₀ := hK₀.upward hqK₀ hp₁ hqp₁
  let M0 := M.extend Pα hK₀
  have : TransitiveModel M0.carrier := M0.model
  have hSub0 : M.carrier ⊆ M0.carrier := subset_genericExtension Pα hK₀.one_mem
  have h1Eq0 : aleph1In M0.carrier = aleph1In M.carrier := ccc_aleph1In_eq M Pα hCCC hK₀
  have hCH0 : CHIn M0.carrier := oca_fsIter_stage_chIn M hGCH hBookM hBookFunc hα2 hK₀
  have hFinEq0 : nsvFinSubsetsIn M0.carrier (aleph1In M0.carrier) =
      nsvFinSubsetsIn M.carrier (aleph1In M.carrier) := oca_nsvFinSubsetsIn_eq hSub0 h1Eq0
  obtain ⟨xEnum, hxM0, hxF0, hEXIff0, hSymm0, hNotSig0⟩ := hAllGen K₀ hK₀ hp₁K₀
  have heFinF0 : ZFSet.IsFunc (aleph1In M0.carrier)
      (nsvFinSubsetsIn M0.carrier (aleph1In M0.carrier)) eFin := by
    rw [hFinEq0, h1Eq0]; exact heFinF
  obtain ⟨U_idx, hUM0, R, hRM0, hUIdxSub, hRSub, hReal0⟩ :=
    oca_local_build_Uidx_R (N := M0.carrier) hCH0 (hSub0 heFinM) hxM0
      (oca_evalNice_mem_ext M hK₀ hDXM hτXM) (oca_evalNice_mem_ext M hK₀ hDBM hτBM)
      heFinF0 heFin0 (fun S hS => by rw [h1Eq0]; exact heFinSurj S (hFinEq0 ▸ hS))
      hxF0 (fun a ha => hEXIff0 a (h1Eq0 ▸ ha)) hSymm0 hNotSig0
  rw [h1Eq0] at hUIdxSub hRSub hReal0
  obtain ⟨r, hrP, hrq, g0Ant, hg0In, F0Ant, hF0In, hForcR⟩ :=
    oca_local_force_names M heFinM hBookM hBookFunc hα2 hτX hτB hK₀ hqK₀ hUM0 hRM0 hUIdxSub hRSub
      hReal0
  obtain ⟨g_r, hg_rIn, F_r, hF_rIn, hGoodStage, hLocalOnR⟩ :=
    oca_local_condition_r M heFinM heFinF hBookM hBookFunc hα2 hτX hτB hrP hg0In hF0In hForcR
  refine ⟨r, hrP, hrq, g_r, hg_rIn, F_r, hF_rIn, hGoodStage, ?_, ?_, ?_⟩
  · intro ξ hξ p hp hpr hpIn a ha b hb hab
    have ha1 := ((mem_nsvFinSubsetsIn h1M).mp (apply_mem_codomain heFinF hξ)).2.1 ha
    have hb1 := ((mem_nsvFinSubsetsIn h1M).mp (apply_mem_codomain heFinF hξ)).2.1 hb
    constructor
    · intro q' hq' hq'p
      obtain ⟨K, hK, hq'K⟩ := exists_generic M Pα hq'
      have hpK := hK.upward hq'K hp hq'p
      have hrK := hK.upward hpK hrP hpr
      have hξU := (fsInA_iff_forall_generic M hBookM hBookFunc hαI hg_rIn hp hξ).mp hpIn K hK hpK
      obtain ⟨n, hn, m₁, hm₁, m₂, hm₂, hNe, h1, h2⟩ :=
        ((hLocalOnR K hK hrK).1 ξ hξU a ha b hb hab).1
      obtain ⟨_, t₁, ht₁, ht₁G⟩ := mem_oca_evalNice.mp h1
      obtain ⟨_, t₂, ht₂, ht₂G⟩ := mem_oca_evalNice.mp h2
      obtain ⟨w₁, hw₁K, hw₁q', hw₁t₁⟩ := hK.directed hq'K ((mem_genericSet hK.subset).mp ht₁G)
      obtain ⟨w, hwK, hww₁, hwt₂⟩ := hK.directed hw₁K ((mem_genericSet hK.subset).mp ht₂G)
      refine ⟨w, hK.subset hwK, Pα.le_trans hww₁ hw₁q', n, hn, m₁, hm₁, m₂, hm₂, hNe,
        (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX (hK.subset hwK)
          (ZFSet.pair_mem_prod.mpr ⟨ha1, ZFSet.pair_mem_prod.mpr ⟨hn, hm₁⟩⟩)).mpr
          fun K' hK' hwK' => mem_oca_evalNice.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ha1, ZFSet.pair_mem_prod.mpr ⟨hn, hm₁⟩⟩, t₁, ht₁,
            (mem_genericSet hK'.subset).mpr (hK'.upward hwK' (hK.subset
              ((mem_genericSet hK.subset).mp ht₁G))
              (Pα.le_trans hww₁ hw₁t₁))⟩,
        (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX (hK.subset hwK)
          (ZFSet.pair_mem_prod.mpr ⟨hb1, ZFSet.pair_mem_prod.mpr ⟨hn, hm₂⟩⟩)).mpr
          fun K' hK' hwK' => mem_oca_evalNice.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hb1, ZFSet.pair_mem_prod.mpr ⟨hn, hm₂⟩⟩, t₂, ht₂,
            (mem_genericSet hK'.subset).mpr (hK'.upward hwK' (hK.subset
              ((mem_genericSet hK.subset).mp ht₂G))
              hwt₂)⟩⟩
    · intro q' hq' hq'p
      obtain ⟨K, hK, hq'K⟩ := exists_generic M Pα hq'
      have hpK := hK.upward hq'K hp hq'p
      have hrK := hK.upward hpK hrP hpr
      have hξU := (fsInA_iff_forall_generic M hBookM hBookFunc hαI hg_rIn hp hξ).mp hpIn K hK hpK
      obtain ⟨s, hs, t, ht, hstB, hsa, htb⟩ := ((hLocalOnR K hK hrK).1 ξ hξU a ha b hb hab).2
      obtain ⟨_, tB, htB, htBG⟩ := mem_oca_evalNice.mp hstB
      obtain ⟨ns, hnsW, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨ks, rfl⟩ := mem_omega_iff.mp hnsW
      obtain ⟨nt, hntW, htF⟩ := mem_finSeqs.mp ht
      obtain ⟨kt, rfl⟩ := mem_omega_iff.mp hntW
      have hFinBind (k : ℕ) (u a' : ZFSet.{u}) (huF : ZFSet.IsFunc (zfNat k) ZFSet.omega.{u} u)
          (ha'1 : a' ∈ aleph1In M.carrier)
          (hall : ∀ pr ∈ u, ZFSet.pair a' pr ∈ oca_evalNice DX τX (genericSet Pα K)) :
          ∀ w₀ ∈ K, ∃ w ∈ K, Pα.Le w w₀ ∧ ∀ pr ∈ u,
            oca_fsNiceMem Pα.P Pα.le τX w (ZFSet.pair a' pr) := by
        intro w₀ hw₀
        have hStep : ∀ m ≤ k, ∃ w ∈ K, Pα.Le w w₀ ∧ ∀ i < m, ∀ pr ∈ u,
            ZFSet.pair (zfNat i) (apply u (zfNat i)) = pr →
            oca_fsNiceMem Pα.P Pα.le τX w (ZFSet.pair a' pr) := by
          intro m; induction m with
          | zero => exact fun _ => ⟨w₀, hw₀, Pα.le_refl w₀ (hK.subset hw₀), fun _ h =>
            (Nat.not_lt_zero _ h).elim⟩
          | succ m ih =>
            intro hmk
            obtain ⟨w₁, hw₁K, hw₁0, hPrev⟩ := ih (Nat.le_of_succ_le hmk)
            have hmk' : zfNat m ∈ zfNat k := zfNat_mem_iff.mpr hmk
            have hpm :=
                pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ hmk')
            have hmW := (ZFSet.pair_mem_prod.mp (huF.1 hpm)).2
            obtain ⟨_, tw, htw, htwG⟩ := mem_oca_evalNice.mp (hall _ hpm)
            have htwK := (mem_genericSet hK.subset).mp htwG
            obtain ⟨w, hwK, hww₁, hwtw⟩ := hK.directed hw₁K htwK
            refine ⟨w, hwK, Pα.le_trans hww₁ hw₁0, fun i hi pr hpru hEq => ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
            · exact fun q₁ hq₁ hq₁w => hPrev i hlt pr hpru hEq q₁ hq₁ (Pα.le_trans hq₁w hww₁)
            · rw [← hEq]
              exact (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX
                  (hK.subset hwK)
                (ZFSet.pair_mem_prod.mpr ⟨ha'1, ZFSet.pair_mem_prod.mpr
                  ⟨zfNat_mem_omega i, hmW⟩⟩)).mpr fun K' hK' hwK' => mem_oca_evalNice.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨ha'1, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hmW⟩⟩,
                  tw, htw, (mem_genericSet hK'.subset).mpr (hK'.upward hwK' (hK.subset htwK) hwtw)⟩
        obtain ⟨w, hwK, hww₀, hAll⟩ := hStep k le_rfl
        refine ⟨w, hwK, hww₀, fun pr hpru => ?_⟩
        obtain ⟨j, hj, y, _, rfl⟩ := ZFSet.mem_prod.mp (huF.1 hpru)
        obtain ⟨i, hi, rfl⟩ := oca_mem_zfNat_iff.mp hj
        exact hAll i hi _ hpru (by rw [apply_eq_of_mem (isFunction_of_isFunc huF) hpru])
      obtain ⟨w₀, hw₀K, hw₀q', hw₀tB⟩ := hK.directed hq'K ((mem_genericSet hK.subset).mp htBG)
      obtain ⟨w₁, hw₁K, hw₁0, hSForc⟩ := hFinBind ks s a hsF ha1 hsa w₀ hw₀K
      obtain ⟨w, hwK, hww₁, hTForc⟩ := hFinBind kt t b htF hb1 htb w₁ hw₁K
      refine ⟨w, hK.subset hwK, Pα.le_trans (Pα.le_trans hww₁ hw₁0) hw₀q', s, hs, t, ht,
        (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDBM hτB (hK.subset hwK)
          (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩)).mpr fun K' hK' hwK' => mem_oca_evalNice.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, tB, htB, (mem_genericSet hK'.subset).mpr
            (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp htBG))
              (Pα.le_trans (Pα.le_trans hww₁ hw₁0) hw₀tB))⟩,
        fun pr hprs q₁ hq₁ hq₁w => hSForc pr hprs q₁ hq₁ (Pα.le_trans hq₁w hww₁), hTForc⟩
  · intro ξ hξ η hη p hp hpr hLe hηIn
    constructor
    · refine (fsInA_iff_forall_generic M hBookM hBookFunc hαI hg_rIn hp hξ).mpr fun K hK hpK => ?_
      have hrK := hK.upward hpK hrP hpr
      exact ((hLocalOnR K hK hrK).2.1 ξ hξ η hη
        ((fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hF_rIn hp hξ hη).mp hLe K hK hpK)
        ((fsInA_iff_forall_generic M hBookM hBookFunc hαI hg_rIn hp hη).mp hηIn K hK hpK)).1
    · obtain ⟨K, hK, hpK⟩ := exists_generic M Pα hp
      have hrK := hK.upward hpK hrP hpr
      exact ((hLocalOnR K hK hrK).2.1 ξ hξ η hη
        ((fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hF_rIn hp hξ hη).mp hLe K hK hpK)
        ((fsInA_iff_forall_generic M hBookM hBookFunc hαI hg_rIn hp hη).mp hηIn K hK hpK)).2
  · intro γ hγ η hη q' hq' hq'r
    obtain ⟨K, hK, hq'K⟩ := exists_generic M Pα hq'
    have hrK := hK.upward hq'K hrP hq'r
    obtain ⟨ξ, hξU, hξη, δ, hδ, hγδ⟩ := (hLocalOnR K hK hrK).2.2 γ hγ η hη
    have hξ1 := (mem_fsEvalSet.mp hξU).1
    obtain ⟨_, t₁, ht₁, ht₁G⟩ := mem_fsEvalSet.mp hξU
    obtain ⟨_, _, t₂, ht₂, ht₂G⟩ := mem_fsEvalRel.mp hξη
    obtain ⟨w₁, hw₁K, hw₁q', hw₁t₁⟩ := hK.directed hq'K ((mem_genericSet hK.subset).mp ht₁G)
    obtain ⟨w, hwK, hww₁, hwt₂⟩ := hK.directed hw₁K ((mem_genericSet hK.subset).mp ht₂G)
    refine ⟨w, hK.subset hwK, Pα.le_trans hww₁ hw₁q', ξ, hξ1,
      (fsInA_iff_forall_generic M hBookM hBookFunc hαI hg_rIn (hK.subset hwK) hξ1).mpr
        fun K' hK' hwK' => mem_fsEvalSet.mpr ⟨hξ1, t₁, ht₁, (mem_genericSet hK'.subset).mpr
          (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp ht₁G))
            (Pα.le_trans hww₁ hw₁t₁))⟩,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hF_rIn (hK.subset hwK) hξ1 hη).mpr
        fun K' hK' hwK' => mem_fsEvalRel.mpr ⟨hξ1, hη, t₂, ht₂, (mem_genericSet hK'.subset).mpr
          (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp ht₂G)) hwt₂)⟩,
      δ, hδ, hγδ⟩

private theorem oca_stage_pick_maps {M : Set ZFSet.{u}} [TransitiveModel M]
    (Pα : ForcingPoset M) {eFin α τX τB A : ZFSet.{u}}
    (heFinM : eFin ∈ M)
    (heFinF : ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin)
    (hα2 : α ∈ aleph2In M) (hτX : τX ∈ ocaNiceX M) (hτB : τB ∈ ocaNiceB M) (hAM : A ∈ M)
    (hAEx : ∀ r ∈ A, ∃ g ∈ fsCntFuns M, ∃ F ∈ fsNicePreorders M,
      OCAGoodPair M eFin α Pα.le r τX τB g F) :
    ∃ gMap ∈ M, ZFSet.IsFunc A (fsCntFuns M) gMap ∧
      ∃ FMap ∈ M, ZFSet.IsFunc A (fsNicePreorders M) FMap ∧
      ∀ r ∈ A, OCAGoodPair M eFin α Pα.le r τX τB (apply gMap r) (apply FMap r) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M) h2M
  have hCntM : fsCntFuns M ∈ M := fsCntFuns_mem
  have hPreM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hαM : α ∈ M := hT h2M hα2
  have hαSub : α ⊆ aleph2In M := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hτXM : τX ∈ M := hT ocaNiceX_mem hτX
  have hτBM : τB ∈ M := hT ocaNiceB_mem hτB
  have hPairN (aI bI cI fI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ρ aI) (ZFSet.pair (ρ bI) (ρ cI)) ∈ ρ fI) :=
    (PureDelta0.bex_pair_mem fI ((PureDelta0.eq 1 (aI + 2)).and
      (PureDelta0.isPair (bI + 2) (cI + 2) 0))).of_iff fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
         fun h => ⟨ρ aI, ZFSet.pair (ρ bI) (ρ cI), h, rfl, rfl⟩⟩
  obtain ⟨θ, hθM, hθOrd, eGF, heGFM, heGFF, heGFSurj⟩ :=
    TransitiveModel.choice (TransitiveModel.prod_mem hCntM hPreM)
  let pickGF := ZFSet.sep (fun pr => ∃ r ∈ A, ∃ g ∈ fsCntFuns M,
      ∃ F ∈ fsNicePreorders M, pr = ZFSet.pair r (ZFSet.pair g F) ∧
      OCAGoodPair M eFin α Pα.le r τX τB g F ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ (ZFSet.pair g F) ∈ eGF ∧
        ∀ η ∈ ξ, ∀ g' ∈ fsCntFuns M, ∀ F' ∈ fsNicePreorders M,
          ZFSet.pair η (ZFSet.pair g' F') ∈ eGF → ¬ OCAGoodPair M eFin α Pα.le r τX τB g' F')
    (ZFSet.prod A (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)))
  have hPickM : pickGF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ r gf, ρ 0 = ZFSet.pair r gf ∧ r ∈ ρ 1 ∧
          ∃ g ∈ ρ 2, ∃ F ∈ ρ 3, gf = ZFSet.pair g F ∧
            oca_goodPairRaw (ρ 4) (ρ 5) (ρ 6) r (ρ 7) (ρ 8) g F
              (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 2) (ρ 13) ∧
            ∃ ξ ∈ ρ 14, ZFSet.pair ξ (ZFSet.pair g F) ∈ ρ 15 ∧
              ∀ η ∈ ξ, ∀ g' ∈ ρ 2, ∀ F' ∈ ρ 3, ZFSet.pair η (ZFSet.pair g' F') ∈ ρ 15 →
                ¬ oca_goodPairRaw (ρ 4) (ρ 5) (ρ 6) r (ρ 7) (ρ 8) g' F'
                  (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 2) (ρ 13)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
        (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
          ((oca_pd_goodPairRaw 8 9 10 3 11 12 1 0 13 14 15 16 6 17).and
           (PureDelta0.bex 18 ((hPairN 0 2 1 20).and
             (PureDelta0.ball 0 (PureDelta0.ball 8 (PureDelta0.ball 10
               ((hPairN 2 1 0 23).imp
                 (oca_pd_goodPairRaw 12 13 14 7 15 16 1 0 17 18 19 20 10 21).not)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [A, fsCntFuns M, fsNicePreorders M, eFin, α, Pα.le, τX, τB,
       aleph1In M, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u},
       fsDomain M (aleph2In M), ∅, θ, eGF] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl | rfl | rfl
        · exact hAM
        · exact hCntM
        · exact hPreM
        · exact heFinM
        · exact hαM
        · exact Pα.le_mem
        · exact hτXM
        · exact hτBM
        · exact h1M
        · exact hW
        · exact hFS
        · exact hP2M
        · exact h0M
        · exact hθM
        · exact heGFM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hAM (TransitiveModel.prod_mem hCntM hPreM))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨r, gf, hpr, hr, g, hg, F, hF, hgf, hRawG, ξ, hξ, hξpr, hMin⟩
      refine ⟨r, hr, g, hg, F, hF, hgf ▸ hpr,
        (oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hg hF).mp hRawG,
        ξ, hξ, hξpr, fun η hη g' hg' F' hF' hηpr hG' =>
          hMin η hη g' hg' F' hF' hηpr ((oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hg' hF').mpr
            hG')⟩
    · rintro ⟨r, hr, g, hg, F, hF, hpr, hG, ξ, hξ, hξpr, hMin⟩
      refine ⟨r, ZFSet.pair g F, hpr, hr, g, hg, F, hF, rfl,
        (oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hg hF).mpr hG,
        ξ, hξ, hξpr, fun η hη g' hg' F' hF' hηpr hRaw' =>
          hMin η hη g' hg' F' hF' hηpr ((oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hg' hF').mp
            hRaw')⟩
  have hPickF : ZFSet.IsFunc A (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)) pickGF := by
    refine ⟨ZFSet.sep_subset, fun r hr => ?_⟩
    obtain ⟨g₀, hg₀, F₀, hF₀, hG₀⟩ := hAEx r hr
    obtain ⟨ξ₀, hξ₀, hξ₀pr⟩ := heGFSurj _ (ZFSet.pair_mem_prod.mpr ⟨hg₀, hF₀⟩)
    let S : Set Ordinal.{u} := { o | ∃ ξ ∈ θ, ∃ g ∈ fsCntFuns M,
      ∃ F ∈ fsNicePreorders M, ZFSet.pair ξ (ZFSet.pair g F) ∈ eGF ∧
        OCAGoodPair M eFin α Pα.le r τX τB g F ∧ o = ξ.rank }
    obtain ⟨ξ, hξ, g, hg, F, hF, hξpr, hG, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀, g₀, hg₀, F₀, hF₀, hξ₀pr, hG₀, rfl⟩
    have hMin : ∀ η ∈ ξ, ∀ g' ∈ fsCntFuns M, ∀ F' ∈ fsNicePreorders M,
        ZFSet.pair η (ZFSet.pair g' F') ∈ eGF → ¬ OCAGoodPair M eFin α Pα.le r τX τB g' F' :=
      fun η hη g' hg' F' hF' hηpr hG' => WellFounded.not_lt_min (wellFounded_lt (α :=
        Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξ hη, g', hg', F', hF', hηpr, hG', rfl⟩
        (hrk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨ZFSet.pair g F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hr, ZFSet.pair_mem_prod.mpr ⟨hg, hF⟩⟩, r, hr, g, hg, F, hF, rfl, hG, ξ, hξ, hξpr, hMin⟩,
      fun y hy => ?_⟩
    obtain ⟨_, _, _, g', hg', F', hF', hEq, hG', ξ', hξ', hξ'pr, hMin'⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ') (hθOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt g' hg' F' hF' hξ'pr hG').elim
    · exact (isFunction_of_isFunc heGFF).2 ξ' _ _ hξ'pr hξpr
    · exact (hMin' ξ hgt g hg F hF hξpr hG).elim
  let gMap := ZFSet.sep (fun pr => ∃ r ∈ A, ∃ g ∈ fsCntFuns M, pr = ZFSet.pair r g ∧
      ∃ F ∈ fsNicePreorders M, ZFSet.pair r (ZFSet.pair g F) ∈ pickGF)
    (ZFSet.prod A (fsCntFuns M))
  let FMap := ZFSet.sep (fun pr => ∃ r ∈ A, ∃ F ∈ fsNicePreorders M, pr = ZFSet.pair r F ∧
      ∃ g ∈ fsCntFuns M, ZFSet.pair r (ZFSet.pair g F) ∈ pickGF)
    (ZFSet.prod A (fsNicePreorders M))
  have hgMapM : gMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ r ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair r g ∧
          ∃ F ∈ ρ 3, ZFSet.pair r (ZFSet.pair g F) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (hPairN 2 1 0 7))))
    have hD1 := hRaw.toDefinable1 (M :=
        M) [A, fsCntFuns M, fsNicePreorders M, pickGF] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hCntM)
  have hFMapM : FMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ r ∈ ρ 1, ∃ F ∈ ρ 3, ρ 0 = ZFSet.pair r F ∧
          ∃ g ∈ ρ 2, ZFSet.pair r (ZFSet.pair g F) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (hPairN 2 0 1 7))))
    have hD1 := hRaw.toDefinable1 (M :=
        M) [A, fsCntFuns M, fsNicePreorders M, pickGF] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hPreM)
  have hgMapF : ZFSet.IsFunc A (fsCntFuns M) gMap := by
    refine ⟨ZFSet.sep_subset, fun r hr => ?_⟩
    obtain ⟨y, hry, _⟩ := hPickF.2 r hr
    obtain ⟨g, hg, F, hF, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hPickF.1 hry)).2
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hg⟩, r, hr, g, hg, rfl, F, hF, hry⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, F', _, hry'⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hPickF).2 r _ _ hry' hry)).1
  have hFMapF : ZFSet.IsFunc A (fsNicePreorders M) FMap := by
    refine ⟨ZFSet.sep_subset, fun r hr => ?_⟩
    obtain ⟨y, hry, _⟩ := hPickF.2 r hr
    obtain ⟨g, hg, F, hF, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hPickF.1 hry)).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hF⟩, r, hr, F, hF, rfl, g, hg, hry⟩,
      fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, g', _, hry'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hPickF).2 r _ _ hry' hry)).2
  refine ⟨gMap, hgMapM, hgMapF, FMap, hFMapM, hFMapF, fun r hr => ?_⟩
  have hpr := pair_apply_mem (isFunction_of_isFunc hPickF) ((dom_eq_of_isFunc hPickF).symm ▸ hr)
  obtain ⟨_, _, _, g, hg, F, hF, hEq, hG, _⟩ := ZFSet.mem_sep.mp hpr
  obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hEq
  have hgEq : apply gMap r = g := apply_eq_of_mem (isFunction_of_isFunc hgMapF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hg⟩, r, hr, g, hg, rfl, F, hF, hY ▸ hpr⟩)
  have hFEq : apply FMap r = F := apply_eq_of_mem (isFunction_of_isFunc hFMapF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hF⟩, r, hr, F, hF, rfl, g, hg, hY ▸ hpr⟩)
  rw [hgEq, hFEq]; exact hG

private theorem oca_stage_mix_pre_and_ccc (M : CTM.{u}) {book α A Abot FMap FU : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hFMapF : ZFSet.IsFunc A (fsNicePreorders M.carrier) FMap)
    (hFUIn : FU ∈ fsNicePreorders M.carrier)
    (hCoverK : ∀ K : Set ZFSet.{u},
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K →
      (∃ r ∈ A, r ∈ K) ∨ (∃ b ∈ Abot, b ∈ K))
    (hFUEval : ∀ K : Set ZFSet.{u},
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K →
      ∀ pr ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
        (∀ r ∈ A, r ∈ K → ((∃ t ∈ apply FU pr, t ∈ K) ↔ (∃ s ∈ apply (apply FMap r) pr, s ∈ K))) ∧
        ((∃ b ∈ Abot, b ∈ K) → ∃ t ∈ apply FU pr, t ∈ K))
    (hPickGood : ∀ r ∈ A, FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply FMap r)) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) FU := by
  have : TransitiveModel M.carrier := M.model
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hRelEq : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pα K) (r : ZFSet.{u}), r ∈ A → r ∈ K →
      fsEvalRel M.carrier FU (genericSet Pα K) =
      fsEvalRel M.carrier (apply FMap r) (genericSet Pα K) := fun K hK r hr hrK => by
    ext pr; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hpr => ?_
    have h1 := (hFUEval K hK pr hpr).1 r hr hrK
    constructor
    · rintro ⟨t, ht, htG⟩
      obtain ⟨s, hs, hsK⟩ := h1.mp ⟨t, ht, (mem_genericSet hK.subset).mp htG⟩
      exact ⟨s, hs, (mem_genericSet hK.subset).mpr hsK⟩
    · rintro ⟨s, hs, hsG⟩
      obtain ⟨t, ht, htK⟩ := h1.mpr ⟨s, hs, (mem_genericSet hK.subset).mp hsG⟩
      exact ⟨t, ht, (mem_genericSet hK.subset).mpr htK⟩
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) FU := by
    refine (fsIter_isPreorder_iff M hBookM hBookFunc hαI hFUIn).mpr fun K hK => ?_
    rcases hCoverK K hK with ⟨r, hr, hrK⟩ | hB
    · have hFrIn := apply_mem_codomain hFMapF hr
      rw [hRelEq K hK r hr hrK]
      exact (fsIter_isPreorder_iff M hBookM hBookFunc hαI hFrIn).mp (hPickGood r hr).1 K hK
    · have hAllR : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair ξ η ∈ fsEvalRel M.carrier FU (genericSet Pα K) := fun ξ hξ η hη => by
        obtain ⟨t, htApp, htK⟩ := (hFUEval K hK _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)).2 hB
        exact mem_fsEvalRel.mpr ⟨hξ, hη, t, htApp, (mem_genericSet hK.subset).mpr htK⟩
      exact ⟨fun ξ hξ => hAllR ξ hξ ξ hξ,
        fun ξ hξ => hAllR ξ hξ ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0)),
        fun ξ η ζ h1 h2 => hAllR ξ (mem_fsEvalRel.mp h1).1 ζ (mem_fsEvalRel.mp h2).2.1⟩
  refine ⟨hPre,
      (fsIter_isCCC_iff M hBookM hBookFunc hαI hFUIn hPre hCCC).mpr fun K hK A' hA'M hA'Anti => ?_⟩
  have : TransitiveModel (M.extend Pα hK).carrier := (M.extend Pα hK).model
  rcases hCoverK K hK with ⟨r, hr, hrK⟩ | hB
  · have hFrIn := apply_mem_codomain hFMapF hr
    have hFrCCC := (fsIter_isCCC_iff M hBookM hBookFunc hαI hFrIn (hPickGood r hr).1 hCCC).mp
      (hPickGood r hr).2 K hK
    have hEq := hRelEq K hK r hr hrK
    refine hFrCCC A' hA'M ⟨hA'Anti.1, fun a ha b hb hne ⟨c, hc, h1, h2⟩ => ?_⟩
    change ZFSet.pair c a ∈ fsEvalRel M.carrier (apply FMap r) (genericSet Pα K) at h1
    change ZFSet.pair c b ∈ fsEvalRel M.carrier (apply FMap r) (genericSet Pα K) at h2
    exact hA'Anti.2 a ha b hb hne ⟨c, hc,
      show ZFSet.pair c a ∈ fsEvalRel M.carrier FU (genericSet Pα K) by rwa [hEq],
      show ZFSet.pair c b ∈ fsEvalRel M.carrier FU (genericSet Pα K) by rwa [hEq]⟩
  · by_cases hA0 : A' = ∅
    · exact hA0 ▸ hasInjectionIn_of_subset
        (TransitiveModel.empty_mem (M.extend Pα hK).carrier) (ZFSet.empty_subset _)
    · obtain ⟨a₀, ha₀A⟩ : ∃ a₀, a₀ ∈ A' := by
        by_contra hNo; push Not at hNo
        exact hA0 (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim,
          fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      have hASing : A' = {a₀} := ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_singleton.mpr (by
        by_contra hNe
        obtain ⟨t1, ht1, ht1K⟩ := (hFUEval K hK _ (ZFSet.pair_mem_prod.mpr
          ⟨hA'Anti.1 hx, hA'Anti.1 hx⟩)).2 hB
        obtain ⟨t2, ht2, ht2K⟩ := (hFUEval K hK _ (ZFSet.pair_mem_prod.mpr
          ⟨hA'Anti.1 hx, hA'Anti.1 ha₀A⟩)).2 hB
        exact hA'Anti.2 x hx a₀ ha₀A hNe ⟨x, hA'Anti.1 hx,
          mem_fsEvalRel.mpr ⟨hA'Anti.1 hx, hA'Anti.1 hx, t1, ht1,
            (mem_genericSet hK.subset).mpr ht1K⟩,
          mem_fsEvalRel.mpr ⟨hA'Anti.1 hx, hA'Anti.1 ha₀A, t2, ht2,
            (mem_genericSet hK.subset).mpr ht2K⟩⟩),
        fun hx => (ZFSet.mem_singleton.mp hx) ▸ ha₀A⟩
      rw [hASing]
      exact isCountableIn_insert (TransitiveModel.trans hA'M ha₀A)
        (TransitiveModel.empty_mem (M.extend Pα hK).carrier)
        (hasInjectionIn_of_subset (TransitiveModel.empty_mem (M.extend Pα hK).carrier)
          (ZFSet.empty_subset _))

/-- Global stage-`α` witness existence: mixes local `OCAGoodPair` witnesses across a maximal
antichain below `p₁` via `oca_mix_nice_map` to produce `(gU, FU)` satisfying `OCAGoodPair`
below `p₁`. -/
theorem oca_stage_witness_exists (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {eFin book α p₁ τX τB : ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (heFinF : ZFSet.IsFunc (aleph1In M.carrier) (nsvFinSubsetsIn M.carrier
      (aleph1In M.carrier)) eFin)
    (heFin0 : apply eFin ∅ = ∅)
    (heFinSurj : ∀ S ∈ nsvFinSubsetsIn M.carrier (aleph1In M.carrier),
      ∃ ξ ∈ aleph1In M.carrier, apply eFin ξ = S)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τX ∈ ocaNiceX M.carrier) (hτB : τB ∈ ocaNiceB M.carrier)
    (hp₁ : p₁ ∈ fsDomain M.carrier α)
    (hAllGen : ∀ K : Set ZFSet.{u},
      ∀ (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K), p₁ ∈ K →
      let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
      let MG := (M.extend Pα hK).carrier
      let EX := oca_evalNice (ZFSet.prod (aleph1In M.carrier)
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet Pα K)
      let B := oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
        τB (genericSet Pα K)
      ∃ xEnum ∈ MG, ZFSet.IsFunc (aleph1In MG) (omegaFunsIn MG) xEnum ∧
        (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) ∧
        OCABasisSymm B ∧ ¬ OCASigmaK1HomIn MG (ran xEnum) B) :
    ∃ gU ∈ fsCntFuns M.carrier, ∃ FU ∈ fsNicePreorders M.carrier,
      OCAGoodPair M.carrier eFin α (fsIterLe M.carrier book α) p₁ τX τB gU FU := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hCntM : fsCntFuns M.carrier ∈ M.carrier := fsCntFuns_mem
  have hPreM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hp₁M : p₁ ∈ M.carrier := hT Pα.P_mem hp₁
  have hτXM : τX ∈ M.carrier := hT ocaNiceX_mem hτX
  have hτBM : τB ∈ M.carrier := hT ocaNiceB_mem hτB
  let GoodLocal := ZFSet.sep (fun r => Pα.Le r p₁ ∧
      ∃ g ∈ fsCntFuns M.carrier, ∃ F ∈ fsNicePreorders M.carrier,
        OCAGoodPair M.carrier eFin α Pα.le r τX τB g F) Pα.P
  have hGoodM : GoodLocal ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∧ ∃ g ∈ ρ 3, ∃ F ∈ ρ 4,
          oca_goodPairRaw (ρ 5) (ρ 6) (ρ 2) (ρ 0) (ρ 7) (ρ 8) g F
            (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 3) (ρ 13)) :=
      (PureDelta0.pair_mem 0 1 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5
          (oca_pd_goodPairRaw 7 8 4 2 9 10 1 0 11 12 13 14 5 15)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [p₁, Pα.le, fsCntFuns M.carrier, fsNicePreorders M.carrier, eFin, α, τX, τB,
       aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u},
       fsDomain M.carrier (aleph2In M.carrier), ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl
        · exact hp₁M
        · exact Pα.le_mem
        · exact hCntM
        · exact hPreM
        · exact heFinM
        · exact hαM
        · exact hτXM
        · exact hτBM
        · exact h1M
        · exact hW
        · exact hFS
        · exact hP2M
        · exact h0M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) Pα.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      ForcingPoset.Le]
    exact and_congr_right fun _ => exists_congr fun g => and_congr_right fun hg =>
      exists_congr fun F => and_congr_right fun hF =>
        oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hg hF
  obtain ⟨A, hAAnt, hASub, hAMax⟩ := exists_max_antichain_in_subset Pα hGoodM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn Pα).mp hAAnt
  have hCompatA : ∀ q ∈ Pα.P, Pα.Le q p₁ → ∃ r ∈ A, Pα.Compat q r := fun q hq hqp₁ => by
    obtain ⟨w, hwP, hwq, g, hg, F, hF, hG⟩ :=
      oca_stage_local_witness M hGCH heFinM heFinF heFin0 heFinSurj hBookM hBookFunc hα2
        hτX hτB hp₁ hq hqp₁ hAllGen
    have hwGood : w ∈ GoodLocal := ZFSet.mem_sep.mpr ⟨hwP, Pα.le_trans hwq hqp₁, g, hg, F, hF, hG⟩
    obtain ⟨r, hrA, u, huP, huw, hur⟩ := hAMax w hwGood
    exact ⟨r, hrA, u, huP, Pα.le_trans huw hwq, hur⟩
  obtain ⟨Abot, hAbotM, hAbotA, hAbotIncomp, hAbotNotP1, hCoverK⟩ :=
    oca_stage_antichain_cover Pα hp₁ hAM hAAnti
      (fun r hr => (ZFSet.mem_sep.mp (hASub hr)).2.1) hCompatA
  obtain ⟨gMap, hgMapM, hgMapF, FMap, hFMapM, hFMapF, hPickGood⟩ :=
    oca_stage_pick_maps Pα heFinM heFinF hα2 hτX hτB hAM fun r hr =>
      (ZFSet.mem_sep.mp (hASub hr)).2.2
  obtain ⟨gU, hgUIn, hgUEval⟩ := oca_mix_nice_map M hBookM hBookFunc hαI h1M hAM h0M hgMapM
    hAAnti (ZFSet.empty_subset _) (hasInjectionIn_of_subset h0M (ZFSet.empty_subset _))
    (fun _ _ b hb => (ZFSet.notMem_empty b hb).elim) hgMapF
  obtain ⟨FU, hFUIn, hFUEval⟩ := oca_mix_nice_map M hBookM hBookFunc hαI
    (TransitiveModel.prod_mem h1M h1M) hAM hAbotM hFMapM hAAnti hAbotA.1
    (hCCC Abot hAbotM hAbotA) hAbotIncomp hFMapF
  have hInAIff : ∀ r ∈ A, ∀ u ∈ Pα.P, Pα.Le u r → ∀ ξ ∈ aleph1In M.carrier,
      FSInA Pα.P Pα.le gU u ξ ↔ FSInA Pα.P Pα.le (apply gMap r) u ξ := fun r hr u hu hur ξ hξ => by
    have hgrIn := apply_mem_codomain hgMapF hr
    change FSInA (fsDomain M.carrier α) (fsIterLe M.carrier book α) gU u ξ ↔
      FSInA (fsDomain M.carrier α) (fsIterLe M.carrier book α) (apply gMap r) u ξ
    rw [fsInA_iff_forall_generic M hBookM hBookFunc hαI hgUIn hu hξ,
      fsInA_iff_forall_generic M hBookM hBookFunc hαI hgrIn hu hξ]
    refine forall_congr' fun K => forall_congr' fun hK => imp_congr_right fun huK => ?_
    have hrK := hK.upward huK (hAAnti.1 hr) hur
    simp only [mem_fsEvalSet, mem_genericSet hK.subset]
    exact and_congr_right fun _ => (hgUEval K hK ξ hξ).1 r hr hrK
  have hMemIff : ∀ r ∈ A, ∀ u ∈ Pα.P, Pα.Le u r →
      ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      FSNameMem Pα.P Pα.le FU u ξ η ↔ FSNameMem Pα.P Pα.le (apply FMap r) u ξ η :=
    fun r hr u hu hur ξ hξ η hη => by
      have hFrIn := apply_mem_codomain hFMapF hr
      change FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) FU u ξ η ↔
        FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) (apply FMap r) u ξ η
      rw [fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hFUIn hu hξ hη,
        fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hFrIn hu hξ hη]
      refine forall_congr' fun K => forall_congr' fun hK => imp_congr_right fun huK => ?_
      have hrK := hK.upward huK (hAAnti.1 hr) hur
      simp only [mem_fsEvalRel, mem_genericSet hK.subset]
      exact and_congr_right fun _ => and_congr_right fun _ =>
        (hFUEval K hK _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)).1 r hr hrK
  refine ⟨gU, hgUIn, FU, hFUIn,
    oca_stage_mix_pre_and_ccc M hBookM hBookFunc hα2 hFMapF hFUIn hCoverK
      (fun K hK pr hpr => ⟨(hFUEval K hK pr hpr).1, (hFUEval K hK pr hpr).2.1⟩)
      (fun r hr => (hPickGood r hr).1), ?_, ?_, ?_⟩
  · intro ξ hξ p hp hpp₁ hpIn a ha b hb hab
    constructor
    · intro q hq hqp
      obtain ⟨r, hr, u, huP, huq, hur⟩ := hCompatA q hq (Pα.le_trans hqp hpp₁)
      have huIn : FSInA Pα.P Pα.le (apply gMap r) u ξ :=
        (hInAIff r hr u huP hur ξ hξ).mp
          (fun w hw hwu => hpIn w hw (Pα.le_trans hwu (Pα.le_trans huq hqp)))
      obtain ⟨w, hwP, hwu, hRest⟩ :=
        ((hPickGood r hr).2.1 ξ hξ u huP hur huIn a ha b hb hab).1 u huP (Pα.le_refl u huP)
      exact ⟨w, hwP, Pα.le_trans hwu huq, hRest⟩
    · intro q hq hqp
      obtain ⟨r, hr, u, huP, huq, hur⟩ := hCompatA q hq (Pα.le_trans hqp hpp₁)
      have huIn : FSInA Pα.P Pα.le (apply gMap r) u ξ :=
        (hInAIff r hr u huP hur ξ hξ).mp
          (fun w hw hwu => hpIn w hw (Pα.le_trans hwu (Pα.le_trans huq hqp)))
      obtain ⟨w, hwP, hwu, hRest⟩ :=
        ((hPickGood r hr).2.1 ξ hξ u huP hur huIn a ha b hb hab).2 u huP (Pα.le_refl u huP)
      exact ⟨w, hwP, Pα.le_trans hwu huq, hRest⟩
  · intro ξ hξ η hη p hp hpp₁ hLe hηIn
    constructor
    · refine (fsInA_iff_forall_generic M hBookM hBookFunc hαI hgUIn hp hξ).mpr fun K hK hpK => ?_
      have hp₁K := hK.upward hpK hp₁ hpp₁
      rcases hCoverK K hK with ⟨r, hr, hrK⟩ | ⟨b, hbA, hbK⟩
      · obtain ⟨w, hwK, hwp, hwr⟩ := hK.directed hpK hrK
        have hwLe := (hMemIff r hr w (hK.subset hwK) hwr ξ hξ η hη).mp
          (fun v hv hvw => hLe v hv (Pα.le_trans hvw hwp))
        have hwIn := (hInAIff r hr w (hK.subset hwK) hwr η hη).mp
          (fun v hv hvw => hηIn v hv (Pα.le_trans hvw hwp))
        have hwξ := ((hPickGood r hr).2.2.1 ξ hξ η hη w (hK.subset hwK) hwr hwLe hwIn).1
        have hwξU := (hInAIff r hr w (hK.subset hwK) hwr ξ hξ).mpr hwξ
        exact (fsInA_iff_forall_generic M hBookM hBookFunc hαI hgUIn (hK.subset hwK) hξ).mp
          hwξU K hK hwK
      · obtain ⟨u, huK, hub, hup₁⟩ := hK.directed hbK hp₁K
        exact (hAbotNotP1 b hbA ⟨u, hK.subset huK, hub, hup₁⟩).elim
    · obtain ⟨r, hr, u, huP, hup, hur⟩ := hCompatA p hp hpp₁
      have huLe := (hMemIff r hr u huP hur ξ hξ η hη).mp
        (fun v hv hvu => hLe v hv (Pα.le_trans hvu hup))
      have huIn := (hInAIff r hr u huP hur η hη).mp
        (fun v hv hvu => hηIn v hv (Pα.le_trans hvu hup))
      exact ((hPickGood r hr).2.2.1 ξ hξ η hη u huP hur huLe huIn).2
  · intro γ hγ η hη q hq hqp₁
    obtain ⟨r, hr, u, huP, huq, hur⟩ := hCompatA q hq hqp₁
    obtain ⟨w, hwP, hwu, ξ, hξ, hwIn, hwLe, δ, hδ, hγδ⟩ :=
      (hPickGood r hr).2.2.2 γ hγ η hη u huP hur
    have hwr := Pα.le_trans hwu hur
    exact ⟨w, hwP, Pα.le_trans hwu huq, ξ, hξ,
      (hInAIff r hr w hwP hwr ξ hξ).mpr hwIn,
      (hMemIff r hr w hwP hwr ξ hξ η hη).mpr hwLe, δ, hδ, hγδ⟩

/-! #### Piece 4.5: `OCA(ℵ₁)` Holds in the Final `fsIterPoset` Extension -/

/-- First-order formula asserting that `E_X` codes a total function `ω₁ → ω^ω`, `B ⊆ (ω^{<ω})²`
is symmetric, and the range of `E_X` is NOT `σ`-`K₁`-homogeneous for `B`
(variables `0=E_X, 1=B, 2=ω₁, 3=ω, 4=finSeqs ω`). -/
private def oca_outer_formula : ZFFormula :=
  -- `0=E_X, 1=B, 2=ω₁, 3=ω, 4=finSeqs ω`
  let isTotalEX : ZFFormula :=
    ball 2 (ball 4 (bex 5 (.and (ZFFormula.ex (.and (isPair 2 1 0) (pairMemF 3 0 4)))
      (ball 6 ((ZFFormula.ex (.and (isPair 3 1 0) (pairMemF 4 0 5))).imp (.eq 0 1))))))
  let isSymmB : ZFFormula :=
    ball 4 (ball 5 ((pairMemF 1 0 3).imp (pairMemF 0 1 3)))
  -- Inside `∃ X`: `0=X, 1=E_X, 2=B, 3=ω₁, 4=ω, 5=finSeqs ω`
  let matchesRow (xI aI wI exI : ℕ) : ZFFormula :=
    ball wI (ball (wI + 1)
      ((pairMemF 1 0 (xI + 2)).iff
        (ZFFormula.ex (.and (isPair 2 1 0) (pairMemF (aI + 3) 0 (exI + 3))))))
  let notSig : ZFFormula :=
    ZFFormula.ex (.and (ball 0 (bex 4 (.and (isFunc 6 6 1) (matchesRow 1 0 6 3))))
      (.and (ball 3 (bex 1 (matchesRow 0 1 6 3)))
        (.not (ocaSigmaK1HomF 4 5 0 2))))
  .and isTotalEX (.and isSymmB notSig)

private theorem realize_oca_outer_formula {N : Set ZFSet.{u}} [TransitiveModel N]
    {EX B : ZFSet.{u}} (hEXM : EX ∈ N) (hBM : B ∈ N) :
    let ρ : ℕ → ZFSet.{u} := envOfList [EX, B, aleph1In N, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}]
    Realize N oca_outer_formula ρ ↔
      (∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        ZFSet.pair a (ZFSet.pair n m) ∈ EX ∧
        ∀ m' ∈ ZFSet.omega.{u}, ZFSet.pair a (ZFSet.pair n m') ∈ EX → m' = m) ∧
      (∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ t ∈ finSeqs ZFSet.omega.{u},
        ZFSet.pair s t ∈ B → ZFSet.pair t s ∈ B) ∧
      ∃ X ∈ N,
        (∀ x ∈ X, ∃ a ∈ aleph1In N, ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x ∧
          ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
            ZFSet.pair n m ∈ x ↔ ZFSet.pair a (ZFSet.pair n m) ∈ EX) ∧
        (∀ a ∈ aleph1In N, ∃ x ∈ X, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair n m ∈ x ↔ ZFSet.pair a (ZFSet.pair n m) ∈ EX) ∧
        ¬ OCASigmaK1HomIn N X B := by
  have hT := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have hFSM : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem hW
  intro ρ
  have hPair3 (σ : ℕ → ZFSet.{u}) {aI nI mI exI : ℕ}
      (hn : σ nI ∈ N) (hm : σ mI ∈ N) (hex : σ exI ∈ N) :
      Realize N (.ex (.and (isPair (nI + 1) (mI + 1) 0) (pairMemF (aI + 1) 0 (exI + 1)))) σ ↔
        ZFSet.pair (σ aI) (ZFSet.pair (σ nI) (σ mI)) ∈ σ exI := by
    rw [realize_ex]; constructor
    · rintro ⟨p, hpM, hp⟩
      rw [realize_and, realize_isPair hT hpM, realize_pairMemF (by simpa using hex)] at hp
      have hEq : p = ZFSet.pair (σ nI) (σ mI) := by simpa only [envCons_zero,
          envCons_succ] using hp.1
      rw [← hEq]; simpa only [envCons_succ, envCons_zero] using hp.2
    · intro hIn
      refine ⟨ZFSet.pair (σ nI) (σ mI), TransitiveModel.pair_mem hn hm, ?_⟩
      rw [realize_and, realize_isPair hT (TransitiveModel.pair_mem hn hm),
        realize_pairMemF (by simpa only [envCons_succ] using hex)]
      exact ⟨rfl, by simpa only [envCons_succ, envCons_zero] using hIn⟩
  unfold oca_outer_formula
  simp only [realize_and]
  refine and_congr ?_ (and_congr ?_ ?_)
  · -- `isTotalEX`
    rw [realize_ball_of_transitive hT (by simpa [ρ] using h1M)]
    refine forall_congr' fun a => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hW)]
    refine forall_congr' fun n => imp_congr_right fun hn => ?_
    rw [realize_bex_of_transitive hT (by simpa [ρ] using hW)]
    refine exists_congr fun m => and_congr_right fun hm => ?_
    rw [realize_and, hPair3 _ (by simpa using hT hW hn) (by simpa using hT hW hm)
      (by simpa [ρ] using hEXM), realize_ball_of_transitive hT (by simpa [ρ] using hW)]
    refine and_congr (by rfl) (forall_congr' fun m' => imp_congr_right fun hm' => ?_)
    rw [realize_imp, hPair3 _ (by simpa using hT hW hn) (by simpa using hT hW hm')
      (by simpa only [envOfList_cons, envCons_succ, envCons_zero, ρ] using hEXM), realize_eq]
    rfl
  · -- `isSymmB`
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hFSM)]
    refine forall_congr' fun s => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hFSM)]
    refine forall_congr' fun t => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa [ρ] using hBM),
      realize_pairMemF (by simpa only [envOfList_cons, envCons_succ, envCons_zero, ρ] using hBM)]
    rfl
  · -- `notSig`
    rw [realize_ex]
    refine exists_congr fun X => and_congr_right fun hXM => ?_
    rw [realize_and, realize_and, realize_ball_of_transitive hT hXM,
      realize_ball_of_transitive hT (by simpa [ρ] using h1M), realize_not,
      realize_ocaSigmaK1HomF (by rfl) (by rfl) hXM (by simpa [ρ] using hBM)]
    refine and_congr ?_ (and_congr ?_ Iff.rfl)
    · refine forall_congr' fun x => imp_congr_right fun hxX => ?_
      rw [realize_bex_of_transitive hT (by simpa [ρ] using h1M)]
      refine exists_congr fun a => and_congr_right fun _ => ?_
      rw [realize_and, realize_isFunc hT (by simpa [ρ] using hW) (by simpa [ρ] using hW)
        (by simpa using hT hXM hxX), realize_ball_of_transitive hT (by simpa [ρ] using hW)]
      refine and_congr (by rfl) (forall_congr' fun n => imp_congr_right fun hn => ?_)
      rw [realize_ball_of_transitive hT (by simpa [ρ] using hW)]
      refine forall_congr' fun m => imp_congr_right fun hm => ?_
      rw [realize_iff, realize_pairMemF (by simpa using hT hXM hxX),
        hPair3 _ (by simpa using hT hW hn) (by simpa using hT hW hm) (by simpa [ρ] using hEXM)]
      rfl
    · refine forall_congr' fun a => imp_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hXM)]
      refine exists_congr fun x => and_congr_right fun hxX => ?_
      rw [realize_ball_of_transitive hT (by simpa [ρ] using hW)]
      refine forall_congr' fun n => imp_congr_right fun hn => ?_
      rw [realize_ball_of_transitive hT (by simpa [ρ] using hW)]
      refine forall_congr' fun m => imp_congr_right fun hm => ?_
      rw [realize_iff, realize_pairMemF (by simpa using hT hXM hxX),
        hPair3 _ (by simpa using hT hW hn) (by simpa using hT hW hm) (by simpa [ρ] using hEXM)]
      rfl

/-- Coordinate amalgamation in `P₂`: given `w ∈ P₂`, `α ∈ ω₂^M`, `r ∈ P_α` with
`r ≤ restrict w α` in `P_α`, and `ξ ∈ ω₁^M` with `FSNameMem P_α le_α (book α) r ξ (w α)` (when
`α ∈ dom w`), builds `p' ∈ P₂` with `p' ≤ w` in `P₂`, `(α, ξ) ∈ p'`, and `restrict p' α = r`. -/
private theorem oca_amalgamate_coord {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α w r ξ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα2 : α ∈ aleph2In M) (hw : w ∈ fsDomain M (aleph2In M))
    (hr : r ∈ fsDomain M α) (hξ : ξ ∈ aleph1In M)
    (hrw : ZFSet.pair r (restrict w α) ∈ fsIterLe M book α)
    (hAtα : α ∈ dom w → FSStageGood M α (fsIterLe M book α) (apply book α) →
      FSNameMem (fsDomain M α) (fsIterLe M book α) (apply book α) r ξ (apply w α)) :
    ∃ p' ∈ fsDomain M (aleph2In M),
      ZFSet.pair p' w ∈ fsIterLe M book (aleph2In M) ∧
      ZFSet.pair α ξ ∈ p' ∧ restrict p' α = r := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hαM : α ∈ M := hT h2M hα2
  have hαSub : α ⊆ aleph2In M := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have h2Ord := isOrdinal_aleph2In (M := M)
  obtain ⟨hwM, hwSub, hwFn, hwFin⟩ := (mem_fsDomain h2M).mp hw
  obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hr
  let tail := ZFSet.sep (fun z => ∃ β ∈ aleph2In M, α ∈ β ∧ ∃ ζ ∈ aleph1In M, z = ZFSet.pair β ζ) w
  have hTailM : tail ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ρ 2 ∈ β ∧ ∃ ζ ∈ ρ 3, ρ 0 = ZFSet.pair β ζ) :=
      PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, α, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hwM
  let p' := insert (ZFSet.pair α ξ) (r ∪ tail)
  have hp'M : p' ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hαM (hT h1M hξ)) (TransitiveModel.union_mem hrM hTailM)
  have hp'Sub : p' ⊆ ZFSet.prod (aleph2In M) (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzU
    · exact ZFSet.pair_mem_prod.mpr ⟨hα2, hξ⟩
    · rcases ZFSet.mem_union.mp hzU with hzr | hzt
      · obtain ⟨β, hβα, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
        exact ZFSet.pair_mem_prod.mpr ⟨hαSub hβα, hζ⟩
      · exact hwSub (ZFSet.sep_subset hzt)
  have hp'Fn : IsFunction p' := by
    refine ⟨fun z hz => let ⟨β, _, ζ, _, hE⟩ := ZFSet.mem_prod.mp (hp'Sub hz); ⟨β, ζ, hE⟩,
      fun β y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1Eq | h1U <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2Eq | h2U
    · exact (ZFSet.pair_inj.mp h1Eq).2.trans (ZFSet.pair_inj.mp h2Eq).2.symm
    · have hβα : β = α := (ZFSet.pair_inj.mp h1Eq).1
      subst β
      rcases ZFSet.mem_union.mp h2U with h2r | h2t
      · exact (ZFSet.mem_irrefl α (ZFSet.pair_mem_prod.mp (hrSub h2r)).1).elim
      · obtain ⟨_, β', _, hαβ', ζ', _, hEq⟩ := ZFSet.mem_sep.mp h2t
        exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hEq).1 ▸ hαβ')).elim
    · have hβα : β = α := (ZFSet.pair_inj.mp h2Eq).1
      subst β
      rcases ZFSet.mem_union.mp h1U with h1r | h1t
      · exact (ZFSet.mem_irrefl α (ZFSet.pair_mem_prod.mp (hrSub h1r)).1).elim
      · obtain ⟨_, β', _, hαβ', ζ', _, hEq⟩ := ZFSet.mem_sep.mp h1t
        exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hEq).1 ▸ hαβ')).elim
    · rcases ZFSet.mem_union.mp h1U with h1r | h1t <;>
        rcases ZFSet.mem_union.mp h2U with h2r | h2t
      · exact hrFn.2 β y₁ y₂ h1r h2r
      · have hβα := (ZFSet.pair_mem_prod.mp (hrSub h1r)).1
        obtain ⟨_, β', _, hαβ', _, _, hEq⟩ := ZFSet.mem_sep.mp h2t
        exact (ZFSet.mem_asymm hβα ((ZFSet.pair_inj.mp hEq).1 ▸ hαβ')).elim
      · have hβα := (ZFSet.pair_mem_prod.mp (hrSub h2r)).1
        obtain ⟨_, β', _, hαβ', _, _, hEq⟩ := ZFSet.mem_sep.mp h1t
        exact (ZFSet.mem_asymm hβα ((ZFSet.pair_inj.mp hEq).1 ▸ hαβ')).elim
      · exact hwFn.2 β y₁ y₂ (ZFSet.sep_subset h1t) (ZFSet.sep_subset h2t)
  have hp'DomSub : dom p' ⊆ insert α (dom r ∪ dom w) := fun β hβ => by
    obtain ⟨ζ, hβζ⟩ := mem_dom.mp hβ
    rcases ZFSet.mem_insert_iff.mp hβζ with hEq | hU
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.pair_inj.mp hEq).1)
    · rcases ZFSet.mem_union.mp hU with hzr | hzt
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ζ, hzr⟩)))
      · exact ZFSet.mem_insert_of_mem _
          (ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ζ, ZFSet.sep_subset hzt⟩)))
  have hp'Fin : IsFiniteIn M (dom p') :=
    isFiniteIn_of_subset (dom_mem hp'M)
      (TransitiveModel.insert_mem hαM (TransitiveModel.union_mem (dom_mem hrM) (dom_mem hwM)))
      hp'DomSub (isFiniteIn_insert hαM (TransitiveModel.union_mem (dom_mem hrM) (dom_mem hwM))
        (isFiniteIn_union (dom_mem hrM) (dom_mem hwM) hrFin hwFin))
  have hp'In : p' ∈ fsDomain M (aleph2In M) := (mem_fsDomain h2M).mpr ⟨hp'M, hp'Sub, hp'Fn, hp'Fin⟩
  have hRestrEq : restrict p' α = r := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzp', β, hβα, ζ, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzp' with hEq | hU
      · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hEq).1 ▸ hβα)).elim
      · rcases ZFSet.mem_union.mp hU with hzr | hzt
        · exact hzr
        · obtain ⟨_, β', _, hαβ', _, _, hEq⟩ := ZFSet.mem_sep.mp hzt
          exact (ZFSet.mem_asymm hβα ((ZFSet.pair_inj.mp hEq).1 ▸ hαβ')).elim
    · intro hzr
      obtain ⟨β, hβα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
      exact ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hzr)), β, hβα, ζ, rfl⟩
  have hrwLe := (mem_fsIterLe_iff hαSub hαM).mp hrw
  refine ⟨p', hp'In, (mem_fsIterLe_iff (fun _ h => h) h2M).mpr ⟨hp'In, hw, ?_, ?_⟩,
    ZFSet.mem_insert _ _, hRestrEq⟩
  · intro β hβw
    obtain ⟨ζ, hβζ⟩ := mem_dom.mp hβw
    have hβ2 := (ZFSet.pair_mem_prod.mp (hwSub hβζ)).1
    have hζ1 := (ZFSet.pair_mem_prod.mp (hwSub hβζ)).2
    rcases ZFSet.IsOrdinal.mem_trichotomous (h2Ord.mem hβ2) (h2Ord.mem hα2) with hβα | rfl | hαβ
    · have hβrw : β ∈ dom (restrict w α) := mem_dom.mpr ⟨ζ, mem_restrict.mpr ⟨hβζ, β, hβα, ζ, rfl⟩⟩
      obtain ⟨ζ', hβζ'⟩ := mem_dom.mp (hrwLe.2.2.1 hβrw)
      exact mem_dom.mpr ⟨ζ', ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hβζ'))⟩
    · exact mem_dom.mpr ⟨ξ, ZFSet.mem_insert _ _⟩
    · exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr
        (Or.inr (ZFSet.mem_sep.mpr ⟨hβζ, β, hβ2, hαβ, ζ, hζ1, rfl⟩)))⟩
  · intro β hβw hGoodβ
    obtain ⟨ζ, hβζ⟩ := mem_dom.mp hβw
    have hβ2 := (ZFSet.pair_mem_prod.mp (hwSub hβζ)).1
    have hζ1 := (ZFSet.pair_mem_prod.mp (hwSub hβζ)).2
    rcases ZFSet.IsOrdinal.mem_trichotomous (h2Ord.mem hβ2) (h2Ord.mem hα2) with hβα | rfl | hαβ
    · have hβrw : β ∈ dom (restrict w α) := mem_dom.mpr ⟨ζ, mem_restrict.mpr ⟨hβζ, β, hβα, ζ, rfl⟩⟩
      have hRestrβ : restrict p' β = restrict r β := by
        ext z; rw [mem_restrict, mem_restrict]
        refine ⟨fun ⟨hzp', γ, hγβ, η, hE⟩ => ?_, fun ⟨hzr, γ, hγβ, η, hE⟩ =>
          ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hzr)), γ, hγβ, η, hE⟩⟩
        have hγα := (h2Ord.mem hα2).isTransitive _ hβα hγβ
        have hzp'r : z ∈ restrict p' α := mem_restrict.mpr ⟨hzp', γ, hγα, η, hE⟩
        exact ⟨hRestrEq ▸ hzp'r, γ, hγβ, η, hE⟩
      have hAppP' : apply p' β = apply r β := by
        have hp := pair_apply_mem hrFn (hrwLe.2.2.1 hβrw)
        exact apply_eq_of_mem hp'Fn (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hp)))
      have hAppW : apply w β = apply (restrict w α) β := by
        have hp := pair_apply_mem hwFn hβw
        exact (apply_eq_of_mem ((mem_fsDomain hαM).mp hrwLe.2.1).2.2.1
          (mem_restrict.mpr ⟨hp, β, hβα, apply w β, rfl⟩)).symm
      rw [hRestrβ, hAppP', hAppW]
      exact hrwLe.2.2.2 β hβrw hGoodβ
    · rw [hRestrEq, apply_eq_of_mem hp'Fn (ZFSet.mem_insert _ _)]
      exact hAtα hβw hGoodβ
    · have hAppP' : apply p' β = apply w β := by
        have hEqW := apply_eq_of_mem hwFn hβζ
        have hMemT : ZFSet.pair β ζ ∈ tail := ZFSet.mem_sep.mpr ⟨hβζ, β, hβ2, hαβ, ζ, hζ1, rfl⟩
        rw [hEqW]
        exact apply_eq_of_mem hp'Fn (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hMemT)))
      rw [hAppP']
      have ha1 : apply w β ∈ aleph1In M :=
        (ZFSet.pair_mem_prod.mp (hwSub (pair_apply_mem hwFn hβw))).2
      have hRefl := hGoodβ.1.1 (apply w β) ha1
      let Pβ := fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
      intro q hq hqLe
      exact hRefl q hq (Pβ.le_one q hq)

private theorem oca_final_step1_enum {M MG : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel MG]
    (hSubG : M ⊆ MG) (h1EqG : aleph1In MG = aleph1In M)
    {X B : ZFSet.{u}} (hXMG : X ∈ MG) (hXSub : X ⊆ omegaFunsIn MG)
    (hXInj : HasInjectionIn MG X (aleph1In MG))
    (hBMG : B ∈ MG) (hSymm : OCABasisSymm B) (hSig : ¬ OCASigmaK1HomIn MG X B) :
    ∃ xEnum ∈ MG, ∃ EX ∈ MG,
      ZFSet.IsFunc (aleph1In M) (omegaFunsIn MG) xEnum ∧
      ran xEnum = X ∧ EX ⊆ ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∧
      (∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) ∧
      Realize MG oca_outer_formula (envOfList [EX, B, aleph1In M, ZFSet.omega.{u},
        finSeqs ZFSet.omega.{u}]) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let DX := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDXM : DX ∈ M := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hXNe : ∃ x₀, x₀ ∈ X := by
    by_contra hNo; push Not at hNo
    have hX0 : X = ∅ := ZFSet.ext fun z =>
      ⟨fun hz => (hNo z hz).elim, fun hz => (ZFSet.notMem_empty z hz).elim⟩
    exact hSig (oca_sigmaK1HomIn_of_isCountableIn (M := MG) hXMG
      (hX0 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem MG) (ZFSet.empty_subset _)))
  obtain ⟨x₀, hx₀X⟩ := hXNe
  obtain ⟨xEnum, hxM, hxSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hXMG aleph1In_mem hx₀X hXInj
  have hxFunc : ZFSet.IsFunc (aleph1In M) (omegaFunsIn MG) xEnum := by
    refine ⟨fun pr hpr => ?_, fun a ha => hxSurj.1.2 a (h1EqG.symm ▸ ha)⟩
    obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxSurj.1.1 hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨h1EqG ▸ ha, hXSub hy⟩
  have hxRan : ran xEnum = X := ZFSet.ext fun y => ⟨fun hy => by
    obtain ⟨a, hay⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hxSurj.1.1 hay)).2,
    fun hy => by obtain ⟨a, _, hay⟩ := hxSurj.2 y hy; exact mem_ran.mpr ⟨a, hay⟩⟩
  let EX := ZFSet.sep (fun pr => ∃ a ∈ aleph1In M, ∃ nm ∈ ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}, pr = ZFSet.pair a nm ∧ ∃ f ∈ ran xEnum, ZFSet.pair a f ∈ xEnum ∧ nm ∈ f) DX
  have hEXM : EX ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ nm ∈ ρ 2, ρ 0 = ZFSet.pair a nm ∧
          ∃ f ∈ ran (ρ 3), ZFSet.pair a f ∈ ρ 3 ∧ nm ∈ f) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In M, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, xEnum] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hSubG h1M
        · exact TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem
        · exact hxM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubG hDXM)
  have hEXIff : ∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a := by
    intro a ha n hn m hm; rw [ZFSet.mem_sep]; constructor
    · rintro ⟨_, _, _, _, _, hEq, f, _, haf, hnmf⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rwa [apply_eq_of_mem (isFunction_of_isFunc hxFunc) haf]
    · intro hnm
      have hap := pair_apply_mem (isFunction_of_isFunc hxFunc) ((dom_eq_of_isFunc hxFunc).symm ▸ ha)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩⟩,
        a, ha, ZFSet.pair n m, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl,
        apply xEnum a, mem_ran.mpr ⟨a, hap⟩, hap, hnm⟩
  refine ⟨xEnum, hxM, EX, hEXM, hxFunc, hxRan, ZFSet.sep_subset, hEXIff, ?_⟩
  rw [← h1EqG]
  refine (realize_oca_outer_formula (N := MG) hEXM hBMG).mpr
    ⟨?_, fun s _ t _ hst => hSymm s t hst, X, hXMG, ?_, ?_, hSig⟩
  · intro a ha n hn
    have ha' : a ∈ aleph1In M := h1EqG ▸ ha
    have hfF := ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (apply_mem_codomain hxFunc ha')).2
    obtain ⟨m, hnm, hUniq⟩ := hfF.2 n hn
    have hmW := (ZFSet.pair_mem_prod.mp (hfF.1 hnm)).2
    exact ⟨m, hmW, (hEXIff a ha' n hn m hmW).mpr hnm,
      fun m' hm' hIn => hUniq m' ((hEXIff a ha' n hn m' hm').mp hIn)⟩
  · intro x hxX
    obtain ⟨a, ha1, hax⟩ := hxSurj.2 x hxX
    have ha' : a ∈ aleph1In M := h1EqG ▸ ha1
    have hxEq : x = apply xEnum a := (apply_eq_of_mem (isFunction_of_isFunc hxFunc) hax).symm
    have hfF := ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (hXSub hxX)).2
    exact ⟨a, ha1, hfF, fun n hn m hm => by rw [hxEq, hEXIff a ha' n hn m hm]⟩
  · intro a ha1
    have ha' : a ∈ aleph1In M := h1EqG ▸ ha1
    have hap := pair_apply_mem (isFunction_of_isFunc hxFunc) ((dom_eq_of_isFunc hxFunc).symm ▸ ha')
    have hxX : apply xEnum a ∈ X := hxRan ▸ mem_ran.mpr ⟨a, hap⟩
    exact ⟨apply xEnum a, hxX, fun n hn m hm => (hEXIff a ha' n hn m hm).symm⟩

private theorem oca_pick_cnt_inj {M : Set ZFSet.{u}} [TransitiveModel M] {D τ : ZFSet.{u}}
    (hDM : D ∈ M)
    (hτIn : τ ∈ TransitiveModel.funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M)))) :
    ∃ pick ∈ M, ZFSet.IsFunc (ran τ)
      (TransitiveModel.powersetIn M (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u})) pick ∧
      ∀ U ∈ ran τ, ∀ f, ZFSet.pair U f ∈ pick → IsInjection U ZFSet.omega.{u} f := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M := fsDomain_mem (M := M) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  obtain ⟨hτM', hτF'⟩ := (TransitiveModel.mem_funsIn hDM hCnt2M).mp hτIn
  obtain ⟨θ, hθM, hθOrd, eInj, heInjM, heInjF, heInjSurj⟩ :=
    TransitiveModel.choice (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hP2M hW))
  let pick := ZFSet.sep (fun pr => ∃ U ∈ ran τ, ∃ f ∈ TransitiveModel.powersetIn M
      (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u}),
      pr = ZFSet.pair U f ∧ IsInjection U ZFSet.omega.{u} f ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ f ∈ eInj ∧
        ∀ η ∈ ξ, ∀ f' ∈ TransitiveModel.powersetIn M
          (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u}),
          ZFSet.pair η f' ∈ eInj → ¬ IsInjection U ZFSet.omega.{u} f')
    (ZFSet.prod (ran τ) (TransitiveModel.powersetIn M
      (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u})))
  have hPickM : pick ∈ M := by
    have hInjPD (UI wI fI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        IsInjection (ρ UI) (ρ wI) (ρ fI)) :=
      (PureDelta0.isFunc UI wI fI).and
        (PureDelta0.ball UI (PureDelta0.ball (UI + 1) (PureDelta0.ball (wI + 2)
          ((PureDelta0.pair_mem 2 0 (fI + 3)).imp
            ((PureDelta0.pair_mem 1 0 (fI + 3)).imp (PureDelta0.eq 2 1))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ U ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair U f ∧ IsInjection U (ρ 3) f ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ f ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ f' ∈ ρ 2, ZFSet.pair η f' ∈ ρ 5 → ¬ IsInjection U (ρ 3) f') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((hInjPD 1 5 0).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
            (hInjPD 4 8 0).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ran τ, TransitiveModel.powersetIn M (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u}),
       ZFSet.omega.{u}, θ, eInj] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact ran_mem hτM'
        · exact TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hP2M hW)
        · exact hW
        · exact hθM
        · exact heInjM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ])
      (TransitiveModel.prod_mem (ran_mem hτM')
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hP2M hW)))
  refine ⟨pick, hPickM, ⟨ZFSet.sep_subset, fun U hU => ?_⟩, fun U _ f hUf => ?_⟩
  · obtain ⟨k, hkU⟩ := mem_ran.mp hU
    obtain ⟨hUM, hUSub, f₀, hf₀M, hf₀Inj⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hτF'.1 hkU)).2
    have hf₀P : f₀ ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u}) :=
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hP2M hW)).mpr
        ⟨hf₀M, fun p hp => let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hf₀Inj.1.1 hp)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hUSub ha, hb⟩⟩
    obtain ⟨ξ₀, hξ₀, hξ₀f₀⟩ := heInjSurj f₀ hf₀P
    let S : Set Ordinal.{u} := { o | ∃ ξ ∈ θ, ∃ f ∈ TransitiveModel.powersetIn M
      (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u}),
      ZFSet.pair ξ f ∈ eInj ∧ IsInjection U ZFSet.omega.{u} f ∧ o = ξ.rank }
    obtain ⟨ξ, hξ, f, hfP, hξf, hfInj, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀, f₀, hf₀P, hξ₀f₀, hf₀Inj, rfl⟩
    have hMin : ∀ η ∈ ξ, ∀ f' ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (fsDomain M (aleph2In M)) ZFSet.omega.{u}),
        ZFSet.pair η f' ∈ eInj → ¬ IsInjection U ZFSet.omega.{u} f' :=
      fun η hη f' hf'P hηf' hf'Inj => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξ hη, f', hf'P, hηf', hf'Inj, rfl⟩
        (hrk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hU, hfP⟩, U, hU, f, hfP, rfl,
      hfInj, ξ, hξ, hξf, hMin⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, hf'P, hEq, hf'Inj, ξ', hξ', hξ'f', hMin'⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ') (hθOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt f' hf'P hξ'f' hf'Inj).elim
    · exact (isFunction_of_isFunc heInjF).2 ξ' f' f hξ'f' hξf
    · exact (hMin' ξ hgt f hfP hξf hfInj).elim
  · obtain ⟨_, _, _, _, _, hEq, hfInj, _⟩ := ZFSet.mem_sep.mp hUf
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hfInj

theorem oca_sUnion_cnt_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M] {D τ : ZFSet.{u}}
    (hDM : D ∈ M) (hDInj1 : HasInjectionIn M D (aleph1In M))
    (hτIn : τ ∈ TransitiveModel.funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M)))) :
    HasInjectionIn M (ZFSet.sUnion (ran τ)) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M := fsDomain_mem (M := M) h2M
  obtain ⟨hτM', hτF'⟩ := (TransitiveModel.mem_funsIn hDM (cntSubsetsIn_mem hP2M)).mp hτIn
  let Tset := ZFSet.sUnion (ran τ)
  have hTsetM : Tset ∈ M := TransitiveModel.sUnion_mem (ran_mem hτM')
  have hRanInj1 : HasInjectionIn M (ran τ) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hτM') hDM h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hτM') hDM ⟨τ, hτM',
        ⟨fun p hp => let ⟨k, hk, U, _, hE⟩ := ZFSet.mem_prod.mp (hτF'.1 hp)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hE ▸ hp⟩⟩, hτF'.2⟩,
        fun U hU => let ⟨k, hkU⟩ := mem_ran.mp hU
          ⟨k, (ZFSet.pair_mem_prod.mp (hτF'.1 hkU)).1, hkU⟩⟩) hDInj1
  obtain ⟨eR, heRM, heRInj⟩ := hRanInj1
  obtain ⟨pick, hPickM, hPickF, hPickInj⟩ := oca_pick_cnt_inj hDM hτIn
  let g := ZFSet.sep (fun pr => ∃ t ∈ Tset, ∃ q ∈ ZFSet.prod (aleph1In M) ZFSet.omega.{u},
      pr = ZFSet.pair t q ∧ ∃ U ∈ ran τ, t ∈ U ∧
        ∃ γ ∈ aleph1In M, ZFSet.pair U γ ∈ eR ∧
        (∀ U' ∈ ran τ, t ∈ U' → ∀ γ' ∈ aleph1In M, ZFSet.pair U' γ' ∈ eR → γ ⊆ γ') ∧
        ∃ n ∈ ZFSet.omega.{u}, q = ZFSet.pair γ n ∧
          ∃ f ∈ ran pick, ZFSet.pair U f ∈ pick ∧ ZFSet.pair t n ∈ f)
    (ZFSet.prod Tset (ZFSet.prod (aleph1In M) ZFSet.omega.{u}))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair t q ∧ ∃ U ∈ ρ 3, t ∈ U ∧
          ∃ γ ∈ ρ 4, ZFSet.pair U γ ∈ ρ 5 ∧
          (∀ U' ∈ ρ 3, t ∈ U' → ∀ γ' ∈ ρ 4, ZFSet.pair U' γ' ∈ ρ 5 → γ ⊆ γ') ∧
          ∃ n ∈ ρ 6, q = ZFSet.pair γ n ∧
            ∃ f ∈ ran (ρ 7), ZFSet.pair U f ∈ ρ 7 ∧ ZFSet.pair t n ∈ f) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.mem 2 0).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
            ((PureDelta0.ball 7 ((PureDelta0.mem 4 0).imp
              (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.subset 2 0))))).and
             (PureDelta0.bex 10 ((PureDelta0.isPair 1 0 3).and
              (PureDelta0.bex_ran 12 ((PureDelta0.pair_mem 3 0 13).and
                (PureDelta0.pair_mem 5 1 0))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [Tset, ZFSet.prod (aleph1In M) ZFSet.omega.{u}, ran τ,
       aleph1In M, eR, ZFSet.omega.{u}, pick] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hTsetM
        · exact TransitiveModel.prod_mem h1M hW
        · exact ran_mem hτM'
        · exact h1M
        · exact heRM
        · exact hW
        · exact hPickM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ])
      (TransitiveModel.prod_mem hTsetM (TransitiveModel.prod_mem h1M hW))
  refine hasInjectionIn_trans hTsetM (TransitiveModel.prod_mem h1M hW) h1M
    ⟨g, hgM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun t₁ _ t₂ _ q _ h1 h2 => ?_⟩
    (hasInjectionIn_trans (TransitiveModel.prod_mem h1M hW)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
  · obtain ⟨U₀, hU₀, htU₀⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨γ₀, hU₀γ₀, _⟩ := heRInj.1.2 U₀ hU₀
    let S : Set Ordinal.{u} := { o | ∃ U ∈ ran τ, t ∈ U ∧ ∃ γ ∈ aleph1In M,
      ZFSet.pair U γ ∈ eR ∧ o = γ.rank }
    obtain ⟨U, hU, htU, γ, hγ1, hUγ, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ₀.rank, U₀, hU₀, htU₀, γ₀, (ZFSet.pair_mem_prod.mp (heRInj.1.1 hU₀γ₀)).2, hU₀γ₀, rfl⟩
    have hMin : ∀ U' ∈ ran τ, t ∈ U' → ∀ γ' ∈ aleph1In M, ZFSet.pair U' γ' ∈ eR →
        γ ⊆ γ' := fun U' hU' htU' γ' hγ' hU'γ' => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
          (isOrdinal_aleph1In.mem hγ') with hlt | rfl | hgt
      · exact (isOrdinal_aleph1In.mem hγ').isTransitive _ hlt
      · exact fun _ h => h
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨U', hU', htU', γ', hγ', hU'γ', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hgt)).elim
    obtain ⟨f, hUf, _⟩ := hPickF.2 U hU
    have hfInj := hPickInj U hU f hUf
    obtain ⟨n, htn, _⟩ := hfInj.1.2 t htU
    have hnW := (ZFSet.pair_mem_prod.mp (hfInj.1.1 htn)).2
    refine ⟨ZFSet.pair γ n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hγ1, hnW⟩⟩, t, ht, _, ZFSet.pair_mem_prod.mpr ⟨hγ1, hnW⟩,
        rfl, U, hU, htU, γ, hγ1, hUγ, hMin, n, hnW, rfl, f, mem_ran.mpr ⟨U, hUf⟩, hUf, htn⟩,
      fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, U', hU', htU', γ', hγ', hU'γ', hMin', n', _, hq'Eq,
      f', _, hU'f', htn'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hγEq : γ' = γ := ZFSet.ext fun z =>
      ⟨fun hz => hMin' U hU htU γ hγ1 hUγ hz, fun hz => hMin U' hU' htU' γ' hγ' hU'γ' hz⟩
    subst hγEq
    have hUEq : U' = U := heRInj.2 U' hU' U hU γ' hγ' hU'γ' hUγ
    subst hUEq
    have hfEq : f' = f := (isFunction_of_isFunc hPickF).2 U' f' f hU'f' hUf
    subst hfEq
    rw [hq'Eq, (isFunction_of_isFunc hfInj.1).2 t n' n htn' htn]
  · obtain ⟨_, _, _, _, _, hE1, U₁, hU₁, ht₁U₁, γ₁, hγ₁, hU₁γ₁, _, n₁, hn₁, hq1,
      f₁, _, hU₁f₁, htn₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, U₂, hU₂, ht₂U₂, γ₂, hγ₂, hU₂γ₂, _, n₂, hn₂, hq2,
      f₂, _, hU₂f₂, htn₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
    have hUEq : U₁ = U₂ := heRInj.2 U₁ hU₁ U₂ hU₂ γ₁ hγ₁ hU₁γ₁ hU₂γ₂
    subst hUEq
    have hfEq : f₁ = f₂ := (isFunction_of_isFunc hPickF).2 U₁ f₁ f₂ hU₁f₁ hU₂f₂
    subst hfEq
    exact (hPickInj U₁ hU₁ f₁ hU₁f₁).2 t₁ ht₁U₁ t₂ ht₂U₂ n₁ hn₁ htn₁ htn₂

private theorem oca_pick_dom_inj {M : Set ZFSet.{u}} [TransitiveModel M] {Tset : ZFSet.{u}}
    (hTsetM : Tset ∈ M) (hTsetSub : Tset ⊆ fsDomain M (aleph2In M)) :
    ∃ pickD ∈ M, ZFSet.IsFunc Tset
      (TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) ZFSet.omega.{u})) pickD ∧
      ∀ t ∈ Tset, ∀ f, ZFSet.pair t f ∈ pickD → IsInjection (dom t) ZFSet.omega.{u} f := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨θ, hθM, hθOrd, eD, heDM, heDF, heDSurj⟩ :=
    TransitiveModel.choice (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem h2M hW))
  let pickD := ZFSet.sep (fun pr => ∃ t ∈ Tset, ∃ f ∈ TransitiveModel.powersetIn M
      (ZFSet.prod (aleph2In M) ZFSet.omega.{u}), pr = ZFSet.pair t f ∧
      IsInjection (dom t) ZFSet.omega.{u} f ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ f ∈ eD ∧
        ∀ η ∈ ξ, ∀ f' ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) ZFSet.omega.{u}),
          ZFSet.pair η f' ∈ eD → ¬ IsInjection (dom t) ZFSet.omega.{u} f')
    (ZFSet.prod Tset (TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) ZFSet.omega.{u})))
  have hPickDM : pickD ∈ M := by
    have hInjDom (tI wI fI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        IsInjection (dom (ρ tI)) (ρ wI) (ρ fI)) :=
      (((PureDelta0.ball fI (PureDelta0.bex_dom (tI + 1) (PureDelta0.bex (wI + 2)
          (PureDelta0.isPair 1 0 2)))).and
        (PureDelta0.ball_dom tI (PureDelta0.bex (wI + 1) ((PureDelta0.pair_mem 1 0 (fI + 2)).and
          (PureDelta0.ball (wI + 2) ((PureDelta0.pair_mem 2 0 (fI + 3)).imp
            (PureDelta0.eq 0 1))))))).and
        (PureDelta0.ball_dom tI (PureDelta0.ball_dom (tI + 1) (PureDelta0.ball (wI + 2)
          ((PureDelta0.pair_mem 2 0 (fI + 3)).imp
            ((PureDelta0.pair_mem 1 0 (fI + 3)).imp (PureDelta0.eq 2 1))))))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ, IsInjection, ZFSet.IsFunc]
        constructor
        · rintro ⟨⟨hSub, hTot⟩, hInj⟩
          have hSub' : ρ fI ⊆ ZFSet.prod (dom (ρ tI)) (ρ wI) := fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hSub p hp; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
          refine ⟨⟨hSub', fun a ha => ?_⟩, hInj⟩
          obtain ⟨b, _, hab, hU⟩ := hTot a ha
          exact ⟨b, hab, fun b' hb' => hU b' (ZFSet.pair_mem_prod.mp (hSub' hb')).2 hb'⟩
        · rintro ⟨⟨hSub', hTot⟩, hInj⟩
          refine ⟨⟨fun p hp => ZFSet.mem_prod.mp (hSub' hp), fun a ha => ?_⟩, hInj⟩
          obtain ⟨b, hab, hU⟩ := hTot a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (hSub' hab)).2, hab, fun b' _ hb' => hU b' hb'⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair t f ∧ IsInjection (dom t) (ρ 3) f ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ f ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ f' ∈ ρ 2, ZFSet.pair η f' ∈ ρ 5 → ¬ IsInjection (dom t) (ρ 3) f') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((hInjDom 1 5 0).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
            (hInjDom 4 8 0).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [Tset, TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) ZFSet.omega.{u}),
       ZFSet.omega.{u}, θ, eD] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hTsetM
        · exact TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem h2M hW)
        · exact hW
        · exact hθM
        · exact heDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ])
      (TransitiveModel.prod_mem hTsetM
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem h2M hW)))
  refine ⟨pickD, hPickDM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun t _ f htf => ?_⟩
  · obtain ⟨htM, htSub, _, htFin⟩ := (mem_fsDomain h2M).mp (hTsetSub ht)
    obtain ⟨f₀, hf₀M, hf₀Inj⟩ := isCountableIn_of_isFiniteIn (dom_mem htM) htFin
    have hf₀P : f₀ ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) ZFSet.omega.{u}) :=
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h2M hW)).mpr
        ⟨hf₀M, fun p hp => let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hf₀Inj.1.1 hp)
          let ⟨ξ, haξ⟩ := mem_dom.mp ha
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (htSub haξ)).1, hb⟩⟩
    obtain ⟨ξ₀, hξ₀, hξ₀f₀⟩ := heDSurj f₀ hf₀P
    let S : Set Ordinal.{u} := { o | ∃ ξ ∈ θ, ∃ f ∈ TransitiveModel.powersetIn M
      (ZFSet.prod (aleph2In M) ZFSet.omega.{u}),
      ZFSet.pair ξ f ∈ eD ∧ IsInjection (dom t) ZFSet.omega.{u} f ∧ o = ξ.rank }
    obtain ⟨ξ, hξ, f, hfP, hξf, hfInj, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀, f₀, hf₀P, hξ₀f₀, hf₀Inj, rfl⟩
    have hMin : ∀ η ∈ ξ, ∀ f' ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (aleph2In M) ZFSet.omega.{u}),
        ZFSet.pair η f' ∈ eD → ¬ IsInjection (dom t) ZFSet.omega.{u} f' :=
      fun η hη f' hf'P hηf' hf'Inj => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξ hη, f', hf'P, hηf', hf'Inj, rfl⟩
        (hrk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hfP⟩, t, ht, f, hfP, rfl,
      hfInj, ξ, hξ, hξf, hMin⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, hf'P, hEq, hf'Inj, ξ', hξ', hξ'f', hMin'⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ') (hθOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt f' hf'P hξ'f' hf'Inj).elim
    · exact (isFunction_of_isFunc heDF).2 ξ' f' f hξ'f' hξf
    · exact (hMin' ξ hgt f hfP hξf hfInj).elim
  · obtain ⟨_, _, _, _, _, hEq, hfInj, _⟩ := ZFSet.mem_sep.mp htf
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hfInj

theorem oca_finDom_union_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {Tset : ZFSet.{u}} (hTsetM : Tset ∈ M) (hTsetSub : Tset ⊆ fsDomain M (aleph2In M))
    (hTsetInj1 : HasInjectionIn M Tset (aleph1In M)) :
    let AllDom := ZFSet.sep (fun γ => ∃ t ∈ Tset, ∃ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ t) (aleph2In M)
    AllDom ∈ M ∧ HasInjectionIn M AllDom (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let AllDom := ZFSet.sep (fun γ => ∃ t ∈ Tset, ∃ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ t) (aleph2In M)
  have hAllDomM : AllDom ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair (ρ 0) ξ ∈ t) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.pair_mem 2 0 1))
    have hD1 := hRaw.toDefinable1 (M := M) [Tset, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) h2M
  obtain ⟨eT, heTM, heTInj⟩ := hTsetInj1
  obtain ⟨pickD, hPickDM, hPickDF, hPickDInj⟩ := oca_pick_dom_inj hTsetM hTsetSub
  let gD := ZFSet.sep (fun pr => ∃ γ ∈ AllDom, ∃ q ∈ ZFSet.prod (aleph1In M) ZFSet.omega.{u},
      pr = ZFSet.pair γ q ∧ ∃ t ∈ Tset, (∃ ζ ∈ aleph1In M, ZFSet.pair γ ζ ∈ t) ∧
        ∃ α₁ ∈ aleph1In M, ZFSet.pair t α₁ ∈ eT ∧
        (∀ t' ∈ Tset, (∃ ζ ∈ aleph1In M, ZFSet.pair γ ζ ∈ t') →
          ∀ α' ∈ aleph1In M, ZFSet.pair t' α' ∈ eT → α₁ ⊆ α') ∧
        ∃ n ∈ ZFSet.omega.{u}, q = ZFSet.pair α₁ n ∧
          ∃ f ∈ ran pickD, ZFSet.pair t f ∈ pickD ∧ ZFSet.pair γ n ∈ f)
    (ZFSet.prod AllDom (ZFSet.prod (aleph1In M) ZFSet.omega.{u}))
  have hgDM : gD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair γ q ∧ ∃ t ∈ ρ 3,
          (∃ ζ ∈ ρ 4, ZFSet.pair γ ζ ∈ t) ∧
          ∃ α₁ ∈ ρ 4, ZFSet.pair t α₁ ∈ ρ 5 ∧
          (∀ t' ∈ ρ 3, (∃ ζ ∈ ρ 4, ZFSet.pair γ ζ ∈ t') →
            ∀ α' ∈ ρ 4, ZFSet.pair t' α' ∈ ρ 5 → α₁ ⊆ α') ∧
          ∃ n ∈ ρ 6, q = ZFSet.pair α₁ n ∧
            ∃ f ∈ ran (ρ 7), ZFSet.pair t f ∈ ρ 7 ∧ ZFSet.pair γ n ∈ f) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.bex 7 (PureDelta0.pair_mem 3 0 1)).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
            ((PureDelta0.ball 7 ((PureDelta0.bex 9 (PureDelta0.pair_mem 5 0 1)).imp
              (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.subset 2 0))))).and
             (PureDelta0.bex 10 ((PureDelta0.isPair 1 0 3).and
              (PureDelta0.bex_ran 12 ((PureDelta0.pair_mem 3 0 13).and
                (PureDelta0.pair_mem 5 1 0))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [AllDom, ZFSet.prod (aleph1In M) ZFSet.omega.{u}, Tset,
       aleph1In M, eT, ZFSet.omega.{u}, pickD] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hAllDomM
        · exact TransitiveModel.prod_mem h1M hW
        · exact hTsetM
        · exact h1M
        · exact heTM
        · exact hW
        · exact hPickDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ])
      (TransitiveModel.prod_mem hAllDomM (TransitiveModel.prod_mem h1M hW))
  refine ⟨hAllDomM, hasInjectionIn_trans hAllDomM (TransitiveModel.prod_mem h1M hW) h1M
    ⟨gD, hgDM, ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩, fun γ₁ _ γ₂ _ q _ h1 h2 => ?_⟩
    (hasInjectionIn_trans (TransitiveModel.prod_mem h1M hW)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))⟩
  · obtain ⟨_, t₀, ht₀, ζ₀, hζ₀, hγζ₀⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨α₀, ht₀α₀, _⟩ := heTInj.1.2 t₀ ht₀
    let S : Set Ordinal.{u} := { o | ∃ t ∈ Tset, (∃ ζ ∈ aleph1In M, ZFSet.pair γ ζ ∈ t) ∧
      ∃ α₁ ∈ aleph1In M, ZFSet.pair t α₁ ∈ eT ∧ o = α₁.rank }
    obtain ⟨t, ht, ⟨ζ, hζ, hγζ⟩, α₁, hα₁, htα₁, hrk⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨α₀.rank, t₀, ht₀, ⟨ζ₀, hζ₀, hγζ₀⟩, α₀,
         (ZFSet.pair_mem_prod.mp (heTInj.1.1 ht₀α₀)).2, ht₀α₀, rfl⟩
    have hMin : ∀ t' ∈ Tset, (∃ ζ ∈ aleph1In M, ZFSet.pair γ ζ ∈ t') →
        ∀ α' ∈ aleph1In M, ZFSet.pair t' α' ∈ eT → α₁ ⊆ α' :=
      fun t' ht' hEx' α' hα' ht'α' => by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα₁)
            (isOrdinal_aleph1In.mem hα') with hlt | rfl | hgt
        · exact (isOrdinal_aleph1In.mem hα').isTransitive _ hlt
        · exact fun _ h => h
        · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨t', ht', hEx', α', hα', ht'α', rfl⟩ (hrk ▸ ZFSet.rank_lt_of_mem hgt)).elim
    obtain ⟨f, htf, _⟩ := hPickDF.2 t ht
    have hfInj := hPickDInj t ht f htf
    obtain ⟨n, hγn, _⟩ := hfInj.1.2 γ (mem_dom.mpr ⟨ζ, hγζ⟩)
    have hnW := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hγn)).2
    refine ⟨ZFSet.pair α₁ n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hγ, ZFSet.pair_mem_prod.mpr ⟨hα₁, hnW⟩⟩, γ, hγ, _, ZFSet.pair_mem_prod.mpr ⟨hα₁, hnW⟩,
        rfl, t, ht, ⟨ζ, hζ, hγζ⟩, α₁, hα₁, htα₁, hMin, n, hnW, rfl,
        f, mem_ran.mpr ⟨t, htf⟩, htf, hγn⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, t', ht', hEx', α', hα', ht'α', hMin', n', _, hq'Eq,
      f', _, ht'f', hγn'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hαEq : α' = α₁ := ZFSet.ext fun z =>
      ⟨fun hz => hMin' t ht ⟨ζ, hζ, hγζ⟩ α₁ hα₁ htα₁ hz,
       fun hz => hMin t' ht' hEx' α' hα' ht'α' hz⟩
    subst hαEq
    have htEq : t' = t := heTInj.2 t' ht' t ht α' hα' ht'α' htα₁
    subst htEq
    have hfEq : f' = f := (isFunction_of_isFunc hPickDF).2 t' f' f ht'f' htf
    subst hfEq
    rw [hq'Eq, (isFunction_of_isFunc hfInj.1).2 γ n' n hγn' hγn]
  · obtain ⟨_, _, _, _, _, hE1, t₁, ht₁, ⟨ζ₁, _, hγ₁t₁⟩, α₁, hα₁, ht₁α₁, _, n₁, hn₁, hq1,
      f₁, _, ht₁f₁, hγ₁n₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, t₂, ht₂, ⟨ζ₂, _, hγ₂t₂⟩, α₂, hα₂, ht₂α₂, _, n₂, hn₂, hq2,
      f₂, _, ht₂f₂, hγ₂n₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
    have htEq : t₁ = t₂ := heTInj.2 t₁ ht₁ t₂ ht₂ α₁ hα₁ ht₁α₁ ht₂α₂
    subst htEq
    have hfEq : f₁ = f₂ := (isFunction_of_isFunc hPickDF).2 t₁ f₁ f₂ ht₁f₁ ht₂f₂
    subst hfEq
    exact (hPickDInj t₁ ht₁ f₁ ht₁f₁).2 γ₁ (mem_dom.mpr ⟨ζ₁, hγ₁t₁⟩)
      γ₂ (mem_dom.mpr ⟨ζ₂, hγ₂t₂⟩) n₁ hn₁ hγ₁n₁ hγ₂n₂

private theorem oca_supp_bound_all {M : Set ZFSet.{u}} [TransitiveModel M]
    {p₁ τXAnt τBAnt : ZFSet.{u}}
    (hp₁P2 : p₁ ∈ fsDomain M (aleph2In M))
    (hτX : τXAnt ∈ ocaNiceX M) (hτB : τBAnt ∈ ocaNiceB M) :
    let DX := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
    ∃ α₀ ∈ aleph2In M,
      dom p₁ ⊆ α₀ ∧
      (∀ k ∈ DX, ∀ t ∈ apply τXAnt k, dom t ⊆ α₀) ∧
      (∀ k ∈ DB, ∀ t ∈ apply τBAnt k, dom t ⊆ α₀) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M) h2M
  let DX := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M := TransitiveModel.prod_mem hFS hFS
  have hSuppBnd (D τ : ZFSet.{u}) (hDM : D ∈ M) (hDInj1 : HasInjectionIn M D (aleph1In M))
      (hτIn : τ ∈ TransitiveModel.funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M)))) :
      ∃ β ∈ aleph2In M, ∀ k ∈ D, ∀ t ∈ apply τ k, dom t ⊆ β := by
    obtain ⟨hτM', hτF'⟩ := (TransitiveModel.mem_funsIn hDM (cntSubsetsIn_mem hP2M)).mp hτIn
    let Tset := ZFSet.sUnion (ran τ)
    have hTsetM : Tset ∈ M := TransitiveModel.sUnion_mem (ran_mem hτM')
    have hTsetSub : Tset ⊆ fsDomain M (aleph2In M) := fun t ht => by
      obtain ⟨U, hUR, htU⟩ := ZFSet.mem_sUnion.mp ht
      obtain ⟨k, hkU⟩ := mem_ran.mp hUR
      exact ((mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hτF'.1 hkU)).2).2.1 htU
    obtain ⟨hAllDomM, hAllDomInj1⟩ := oca_finDom_union_inj_aleph1 hTsetM hTsetSub
      (oca_sUnion_cnt_inj_aleph1 hDM hDInj1 hτIn)
    obtain ⟨β, hβ2, hβBnd⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 hAllDomM ZFSet.sep_subset hAllDomInj1
    refine ⟨β, hβ2, fun k hk t htApp γ hγt => ?_⟩
    have htk := pair_apply_mem (isFunction_of_isFunc hτF') ((dom_eq_of_isFunc hτF').symm ▸ hk)
    have htT : t ∈ Tset := ZFSet.mem_sUnion.mpr ⟨apply τ k, mem_ran.mpr ⟨k, htk⟩, htApp⟩
    obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγt
    have hPair := ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp (hTsetSub htT)).2.1 hγζ)
    exact hβBnd (ZFSet.mem_sep.mpr ⟨hPair.1, t, htT, ζ, hPair.2, hγζ⟩)
  have hDXInj1 : HasInjectionIn M DX (aleph1In M) :=
    hasInjectionIn_trans hDXM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M (TransitiveModel.prod_mem hW hW) h1M h1M
        (hasInjectionIn_refl h1M) (hasInjectionIn_trans (TransitiveModel.prod_mem hW hW) hW h1M
          hasInjectionIn_omega_prod_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
  have hDBInj1 : HasInjectionIn M DB (aleph1In M) :=
    hasInjectionIn_trans hDBM hW h1M
      (hasInjectionIn_trans hDBM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hFS hFS hW hW hFSCnt hFSCnt) hasInjectionIn_omega_prod_omega)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  obtain ⟨βX, hβX, hBndX⟩ := hSuppBnd DX τXAnt hDXM hDXInj1 hτX
  obtain ⟨βB, hβB, hBndB⟩ := hSuppBnd DB τBAnt hDBM hDBInj1 hτB
  obtain ⟨hp₁M, hp₁Sub, _, hp₁Fin⟩ := (mem_fsDomain h2M).mp hp₁P2
  have hDomP₁Sub : dom p₁ ⊆ aleph2In M := fun γ hγ =>
    let ⟨ζ, hγζ⟩ := mem_dom.mp hγ; (ZFSet.pair_mem_prod.mp (hp₁Sub hγζ)).1
  obtain ⟨βp, hβp, hBndP⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (dom_mem hp₁M) hDomP₁Sub
    (hasInjectionIn_trans (dom_mem hp₁M) hW h1M (isCountableIn_of_isFiniteIn (dom_mem hp₁M) hp₁Fin)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
  have hMax2 (a b : ZFSet.{u}) (ha : a ∈ aleph2In M) (hb : b ∈ aleph2In M) :
      ∃ c ∈ aleph2In M, a ⊆ c ∧ b ⊆ c := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
        (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
    · exact ⟨b, hb, (isOrdinal_aleph2In.mem hb).isTransitive _ hlt, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, (isOrdinal_aleph2In.mem ha).isTransitive _ hgt⟩
  obtain ⟨β₁, hβ₁, h1X, h1B⟩ := hMax2 βX βB hβX hβB
  obtain ⟨α₀, hα₀, h01, h0P⟩ := hMax2 β₁ βp hβ₁ hβp
  exact ⟨α₀, hα₀, fun _ h => h0P (hBndP h), fun k hk t ht _ h => h01 (h1X (hBndX k hk t ht h)),
    fun k hk t ht _ h => h01 (h1B (hBndB k hk t ht h))⟩

theorem oca_final_reconstruct_xE {MK : Set ZFSet.{u}} [TransitiveModel MK]
    {EXK : ZFSet.{u}} (hEXKM : EXK ∈ MK)
    (hTot : ∀ a ∈ aleph1In MK, ∀ n ∈ ZFSet.omega.{u},
      ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair a (ZFSet.pair n m) ∈ EXK ∧
        ∀ m' ∈ ZFSet.omega.{u}, ZFSet.pair a (ZFSet.pair n m') ∈ EXK → m' = m) :
    ∃ xE ∈ MK, ZFSet.IsFunc (aleph1In MK) (omegaFunsIn MK) xE ∧
      (∀ a ∈ aleph1In MK, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair a (ZFSet.pair n m) ∈ EXK ↔ ZFSet.pair n m ∈ apply xE a) := by
  let xE := ZFSet.sep (fun pr => ∃ a ∈ aleph1In MK, ∃ f ∈ omegaFunsIn MK, pr = ZFSet.pair a f ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair n m ∈ f ↔ ZFSet.pair a (ZFSet.pair n m) ∈ EXK)
    (ZFSet.prod (aleph1In MK) (omegaFunsIn MK))
  have hxEM : xE ∈ MK := by
    have hPair3 (aI nI mI exI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ aI) (ZFSet.pair (ρ nI) (ρ mI)) ∈ ρ exI) :=
      (PureDelta0.bex_pair_mem exI ((PureDelta0.eq 1 (aI + 2)).and
        (PureDelta0.isPair (nI + 2) (mI + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ aI, ZFSet.pair (ρ nI) (ρ mI), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair a f ∧
          ∀ n ∈ ρ 3, ∀ m ∈ ρ 3, ZFSet.pair n m ∈ f ↔ ZFSet.pair a (ZFSet.pair n m) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 6
          ((PureDelta0.pair_mem 1 0 2).iff (hPair3 3 1 0 8))))))
    have hD1 := hRaw.toDefinable1 (M := MK)
      [aleph1In MK, omegaFunsIn MK, ZFSet.omega.{u}, EXK] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact aleph1In_mem
        · exact TransitiveModel.funsIn_mem TransitiveModel.omega_mem TransitiveModel.omega_mem
        · exact TransitiveModel.omega_mem
        · exact hEXKM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem aleph1In_mem
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem TransitiveModel.omega_mem))
  have hxEF : ZFSet.IsFunc (aleph1In MK) (omegaFunsIn MK) xE := by
    refine ⟨ZFSet.sep_subset, fun a ha => ?_⟩
    let fa := ZFSet.sep (fun nm => ZFSet.pair a nm ∈ EXK)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hfaM : fa ∈ MK := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
        PureDelta0.pair_mem 1 0 2
      have hD1 := hRaw.toDefinable1 (M := MK) [a, EXK] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact TransitiveModel.trans aleph1In_mem ha
        · exact hEXKM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ])
        (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
    have hfaF : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} fa := by
      refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
      obtain ⟨m, hm, hIn, hUniq⟩ := hTot a ha n hn
      refine ⟨m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, hIn⟩, fun m' hm' => ?_⟩
      obtain ⟨hPr, hIn'⟩ := ZFSet.mem_sep.mp hm'
      exact hUniq m' (ZFSet.pair_mem_prod.mp hPr).2 hIn'
    have hfaIn : fa ∈ omegaFunsIn MK :=
      (TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mpr
        ⟨hfaM, hfaF⟩
    refine ⟨fa, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hfaIn⟩, a, ha, fa, hfaIn, rfl,
      fun n hn m hm => by
        rw [ZFSet.mem_sep]; exact ⟨fun h => h.2, fun h => ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, h⟩⟩⟩,
      fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, hf'In, hEq, hIff'⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hf'F := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp hf'In).2
    ext z; constructor <;> intro hz
    · obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hf'F.1 hz)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, (hIff' n hn m hm).mp hz⟩
    · obtain ⟨hPr, hIn⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp hPr
      exact (hIff' n hn m hm).mpr hIn
  refine ⟨xE, hxEM, hxEF, fun a ha n hn m hm => ?_⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hxEF) ((dom_eq_of_isFunc hxEF).symm ▸ ha)
  obtain ⟨_, _, _, _, _, hEq, hIff'⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, hfEq⟩ := ZFSet.pair_inj.mp hEq
  exact (hfEq ▸ hIff' n hn m hm).symm

private theorem oca_final_step4_allGen (M : CTM.{u})
    {book α p₁ τXAnt τBAnt σX σB : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τXAnt ∈ ocaNiceX M.carrier) (hτB : τBAnt ∈ ocaNiceB M.carrier)
    (hσXM : σX ∈ M.carrier)
    (hσXN : IsName (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)).P σX)
    (hσXVal : ∀ (K : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) K →
      val K σX = oca_evalNice (ZFSet.prod (aleph1In M.carrier)
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τXAnt
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) K))
    (hσBM : σB ∈ M.carrier)
    (hσBN : IsName (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)).P σB)
    (hσBVal : ∀ (K : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) K →
      val K σB = oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
        τBAnt (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) K))
    (hp₁P2 : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hRestrP₁ : restrict p₁ α = p₁)
    (hτXInα : ∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∀ t ∈ apply τXAnt k, t ∈ fsDomain M.carrier α)
    (hτBInα : ∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
      ∀ t ∈ apply τBAnt k, t ∈ fsDomain M.carrier α)
    (hp₁Forc : Forces (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) oca_outer_formula p₁
      (envOfList [σX, σB, check ∅ (aleph1In M.carrier), check ∅ ZFSet.omega.{u},
        check ∅ (finSeqs ZFSet.omega.{u})])) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
    ∀ K : Set ZFSet.{u}, ∀ (hK : IsGeneric Pα K), p₁ ∈ K →
      let MK := (M.extend Pα hK).carrier
      let EXK := oca_evalNice DX τXAnt (genericSet Pα K)
      let BK := oca_evalNice DB τBAnt (genericSet Pα K)
      ∃ xE ∈ MK, ZFSet.IsFunc (aleph1In MK) (omegaFunsIn MK) xE ∧
        (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair a (ZFSet.pair n m) ∈ EXK ↔ ZFSet.pair n m ∈ apply xE a) ∧
        OCABasisSymm BK ∧ ¬ OCASigmaK1HomIn MK (ran xE) BK := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hCnt2M := cntSubsetsIn_mem (fsDomain_mem (M := M.carrier) h2M)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) h2I
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) h2I
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  have hτXM := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).1
  have hτBM := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).1
  let ρN : ℕ → ZFSet.{u} := envOfList
    [σX, σB, check ∅ (aleph1In M.carrier), check ∅ ZFSet.omega.{u},
      check ∅ (finSeqs ZFSet.omega.{u})]
  have hρNM : ∀ i, ρN i ∈ M.carrier := fun i => by
    match i with
    | 0 => exact hσXM | 1 => exact hσBM | 2 => exact check_mem h0M h1M
    | 3 => exact check_mem h0M hW | 4 => exact check_mem h0M hFS | _ + 5 => exact h0M
  have hρNN : ∀ i, IsName P₂.P (ρN i) := fun i => by
    match i with
    | 0 => exact hσXN | 1 => exact hσBN | 2 => exact isName_check P₂.one_mem_P (aleph1In M.carrier)
    | 3 => exact isName_check P₂.one_mem_P ZFSet.omega.{u}
    | 4 => exact isName_check P₂.one_mem_P (finSeqs ZFSet.omega.{u})
    | _ + 5 => exact isName_empty P₂.P
  dsimp only
  intro K hK hp₁K
  obtain ⟨G', hG', hp₁G', hInterK⟩ :=
    fsIter_generic_extend M hBookM hBookFunc h2I hαI hαSub hK hp₁P2 (hRestrP₁.symm ▸ hp₁K)
  let MK := (M.extend Pα hK).carrier
  let MG' := (M.extend P₂ hG').carrier
  have hSubKG' : MK ⊆ MG' := fsIter_extend_subset hBookM hBookFunc h2I hαI hαSub hK hG' hInterK
  have h1EqK : aleph1In MK = aleph1In M.carrier := ccc_aleph1In_eq M Pα hCCCα hK
  have h1EqG' : aleph1In MG' = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG'
  have hEXEq : oca_evalNice DX τXAnt (genericSet Pα K) =
      oca_evalNice DX τXAnt (genericSet P₂ G') := by
    ext k; rw [mem_oca_evalNice, mem_oca_evalNice]
    refine and_congr_right fun hk => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hK.subset, mem_genericSet hG'.subset, ← hInterK]
    exact ⟨fun h => h.1, fun h => ⟨h, hτXInα k hk t ht⟩⟩
  have hBEq : oca_evalNice DB τBAnt (genericSet Pα K) =
      oca_evalNice DB τBAnt (genericSet P₂ G') := by
    ext k; rw [mem_oca_evalNice, mem_oca_evalNice]
    refine and_congr_right fun hk => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hK.subset, mem_genericSet hG'.subset, ← hInterK]
    exact ⟨fun h => h.1, fun h => ⟨h, hτBInα k hk t ht⟩⟩
  have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
  have hValG'Eq : val G' ∘ ρN = envOfList [oca_evalNice DX τXAnt (genericSet P₂ G'),
      oca_evalNice DB τBAnt (genericSet P₂ G'), aleph1In MG', ZFSet.omega.{u},
      finSeqs ZFSet.omega.{u}] := by
    funext i; match i with
    | 0 => simp only [envOfList_cons, Function.comp_apply, envCons_zero, hσXVal G' hG', ρN, DX, P₂]
    | 1 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        hσBVal G' hG', ρN, P₂, DB]
    | 2 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0G', h1EqG', ρN]
    | 3 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0G', ρN]
    | 4 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0G', ρN]
    | _ + 5 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envOfList,
        List.getD_eq_getElem?_getD, List.length_nil, not_lt_zero, not_false_eq_true, getElem?_neg,
        Option.getD_none, val_empty, List.length_cons, zero_add, Nat.reduceAdd,
        add_lt_iff_neg_right, ρN]
  have hRealG' := (truth_lemma hG' oca_outer_formula hρNM hρNN).mpr ⟨p₁, hp₁G', hp₁Forc⟩
  rw [hValG'Eq] at hRealG'
  have : TransitiveModel MG' := (M.extend P₂ hG').model
  obtain ⟨hTotG', hSymmG', X', hX'MG', hX'Sub1, hX'Sub2, hNotSigG'⟩ :=
    (realize_oca_outer_formula (N := MG') (oca_evalNice_mem_ext M hG' hDXM hτXM)
      (oca_evalNice_mem_ext M hG' hDBM hτBM)).mp hRealG'
  have : TransitiveModel MK := (M.extend Pα hK).model
  obtain ⟨xE, hxEM, hxEF, hIffK0⟩ := oca_final_reconstruct_xE (MK := MK)
    (oca_evalNice_mem_ext M hK hDXM hτXM) fun a ha n hn => by
      obtain ⟨m, hm, hIn, hUniq⟩ := hTotG' a (h1EqG'.symm ▸ h1EqK ▸ ha) n hn
      exact ⟨m, hm, hEXEq.symm ▸ hIn, fun m' hm' hIn' => hUniq m' hm' (hEXEq ▸ hIn')⟩
  have hIffK : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ oca_evalNice DX τXAnt (genericSet Pα K) ↔
      ZFSet.pair n m ∈ apply xE a := fun a ha => hIffK0 a (h1EqK.symm ▸ ha)
  have hRanEqX' : ran xE = X' := ZFSet.ext fun x => ⟨fun hx => by
    obtain ⟨a, hax⟩ := mem_ran.mp hx
    have ha1 := (ZFSet.pair_mem_prod.mp (hxEF.1 hax)).1
    have hxf := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
      (ZFSet.pair_mem_prod.mp (hxEF.1 hax)).2).2
    obtain ⟨x', hx'X', hIff'⟩ := hX'Sub2 a (h1EqG'.symm ▸ h1EqK ▸ ha1)
    obtain ⟨_, _, hx'F, _⟩ := hX'Sub1 x' hx'X'
    have hxEq : x = x' := ZFSet.ext fun z => ⟨fun hz => by
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
      exact (hIff' n hn m hm).mpr (hEXEq ▸ (hIffK a (h1EqK ▸ ha1) n hn m hm).mpr
        ((apply_eq_of_mem (isFunction_of_isFunc hxEF) hax) ▸ hz)),
      fun hz => by
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hx'F.1 hz)
      rw [← apply_eq_of_mem (isFunction_of_isFunc hxEF) hax]
      exact (hIffK a (h1EqK ▸ ha1) n hn m hm).mp (hEXEq.symm ▸ (hIff' n hn m hm).mp hz)⟩
    exact hxEq ▸ hx'X',
    fun hxX' => by
    obtain ⟨a, ha1, hxf, hIff'⟩ := hX'Sub1 x hxX'
    have haK : a ∈ aleph1In MK := h1EqK.symm ▸ h1EqG' ▸ ha1
    have hap := pair_apply_mem (isFunction_of_isFunc hxEF) ((dom_eq_of_isFunc hxEF).symm ▸ haK)
    have haF := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
      (ZFSet.pair_mem_prod.mp (hxEF.1 hap)).2).2
    have hxEq : x = apply xE a := ZFSet.ext fun z => ⟨fun hz => by
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
      exact (hIffK a (h1EqG' ▸ ha1) n hn m hm).mp (hEXEq.symm ▸ (hIff' n hn m hm).mp hz),
      fun hz => by
      obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (haF.1 hz)
      exact (hIff' n hn m hm).mpr (hEXEq ▸ (hIffK a (h1EqG' ▸ ha1) n hn m hm).mpr hz)⟩
    exact hxEq ▸ mem_ran.mpr ⟨a, hap⟩⟩
  refine ⟨xE, hxEM, hxEF, hIffK, ?_, fun ⟨C, hCMK, hCF, hCov, hHom⟩ => ?_⟩
  · intro s t hst
    obtain ⟨hs, ht⟩ := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hst)
    exact hBEq.symm ▸ hSymmG' s hs t ht (hBEq ▸ hst)
  apply hNotSigG'
  refine ⟨C, hSubKG' hCMK, ⟨fun pr hpr => ?_, hCF.2⟩,
    fun x hx => hCov x (hRanEqX'.symm ▸ hx), fun n hn x hx y hy hxy =>
      hBEq ▸ hHom n hn x hx y hy hxy⟩
  obtain ⟨n, hn, A, hAP, rfl⟩ := ZFSet.mem_prod.mp (hCF.1 hpr)
  obtain ⟨hAMK, hASub⟩ := (TransitiveModel.mem_powersetIn (M := MK) (ran_mem hxEM)).mp hAP
  exact ZFSet.pair_mem_prod.mpr ⟨hn, (TransitiveModel.mem_powersetIn (M := MG') hX'MG').mpr
    ⟨hSubKG' hAMK, hRanEqX' ▸ hASub⟩⟩

theorem oca_final_H'_dir (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hStageGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let P₂ :=
        fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let K : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let H' := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    (∀ p ∈ G, restrict p α ∈ K) ∧
    (∀ ξ₁ ∈ H', ∀ ξ₂ ∈ H', ∃ ξ₃ ∈ H',
      ZFSet.pair ξ₃ ξ₁ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα K) ∧
      ZFSet.pair ξ₃ ξ₂ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα K)) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) h2I
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  let K : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hK : IsGeneric Pα K := fsIter_generic_restrict hBookM hBookFunc h2I hαI hαSub hG
  have hFαN : apply book α ∈ fsNicePreorders M.carrier := apply_mem_codomain hBookFunc hα2
  have hRestrMemK : ∀ p ∈ G, restrict p α ∈ K := fun p hpG => by
    have hpP2 := hG.subset hpG
    have hrPα := restrict_mem_fsDomain h2M hαM hαSub hpP2
    have hrP2 := fsDomain_mono hαM h2M hαSub hrPα
    have hLe : P₂.Le p (restrict p α) := (mem_fsIterLe_iff (fun _ h => h) h2M).mpr
      ⟨hpP2, hrP2, fun β hβ => let ⟨ζ, hβζ⟩ := mem_dom.mp hβ
          mem_dom.mpr ⟨ζ, (mem_restrict.mp hβζ).1⟩,
        fun β hβ hGoodβ => by
          obtain ⟨ζ, hβζ⟩ := mem_dom.mp hβ
          obtain ⟨hβζp, β', hβα, _, hEqβ⟩ := mem_restrict.mp hβζ
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEqβ
          have hβ2 := hαSub hβα
          have hpFn := ((mem_fsDomain h2M).mp hpP2).2.2.1
          have hrFn := ((mem_fsDomain hαM).mp hrPα).2.2.1
          have hAppEq : apply p β = apply (restrict p α) β :=
            (apply_eq_of_mem hpFn hβζp).trans (apply_eq_of_mem hrFn hβζ).symm
          rw [hAppEq]
          have ha1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hpP2).2.1 hβζp)).2
          have hRefl := hGoodβ.1.1 (apply (restrict p α) β)
            ((apply_eq_of_mem hrFn hβζ).symm ▸ ha1)
          let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
          intro q hq _
          exact hRefl q hq (Pβ.le_one q hq)⟩
    exact ⟨hG.upward hpG hrP2 hLe, hrPα⟩
  refine ⟨hRestrMemK, fun ξ₁ hξ₁ ξ₂ hξ₂ => ?_⟩
  obtain ⟨hξ₁1, p, hpG, hαξ₁⟩ := ZFSet.mem_sep.mp hξ₁
  obtain ⟨hξ₂1, q, hqG, hαξ₂⟩ := ZFSet.mem_sep.mp hξ₂
  have hpG' := (mem_genericSet hG.subset).mp hpG
  have hqG' := (mem_genericSet hG.subset).mp hqG
  obtain ⟨w, hwG, hwp, hwq⟩ := hG.directed hpG' hqG'
  have hwP2 := hG.subset hwG
  have hwpLe := (mem_fsIterLe_iff (fun _ h => h) h2M).mp hwp
  have hwqLe := (mem_fsIterLe_iff (fun _ h => h) h2M).mp hwq
  have hαp : α ∈ dom p := mem_dom.mpr ⟨ξ₁, hαξ₁⟩
  have hαq : α ∈ dom q := mem_dom.mpr ⟨ξ₂, hαξ₂⟩
  have hαw : α ∈ dom w := hwpLe.2.2.1 hαp
  have hwFn := ((mem_fsDomain h2M).mp hwP2).2.2.1
  have hpFn := ((mem_fsDomain h2M).mp (hG.subset hpG')).2.2.1
  have hqFn := ((mem_fsDomain h2M).mp (hG.subset hqG')).2.2.1
  let ξ₃ := apply w α
  have hαξ₃ : ZFSet.pair α ξ₃ ∈ w := pair_apply_mem hwFn hαw
  have hξ₃1 : ξ₃ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hwP2).2.1 hαξ₃)).2
  have hξ₃H' : ξ₃ ∈ ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p)
      (aleph1In M.carrier) :=
    ZFSet.mem_sep.mpr ⟨hξ₃1, w, (mem_genericSet hG.subset).mpr hwG, hαξ₃⟩
  have hLe1 := hwpLe.2.2.2 α hαp hStageGood
  have hLe2 := hwqLe.2.2.2 α hαq hStageGood
  rw [apply_eq_of_mem hpFn hαξ₁] at hLe1
  rw [apply_eq_of_mem hqFn hαξ₂] at hLe2
  have hrwK := hRestrMemK w hwG
  exact ⟨ξ₃, hξ₃H',
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hFαN hrwK.2 hξ₃1 hξ₁1).mp hLe1 K hK hrwK,
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hFαN hrwK.2 hξ₃1 hξ₂1).mp hLe2 K hK hrwK⟩

theorem oca_final_J_unb (M : CTM.{u}) {eFin book α p₁ gU : ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (heFinF : ZFSet.IsFunc (aleph1In M.carrier) (nsvFinSubsetsIn M.carrier
      (aleph1In M.carrier)) eFin)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hp₁P2 : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hRestrP₁ : restrict p₁ α = p₁)
    (hgUIn : gU ∈ fsCntFuns M.carrier)
    (hGoodDense : ∀ γ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∀ q ∈ fsDomain M.carrier α, ZFSet.pair q p₁ ∈ fsIterLe M.carrier book α →
      ∃ r ∈ fsDomain M.carrier α, ZFSet.pair r q ∈ fsIterLe M.carrier book α ∧
        ∃ ξ ∈ aleph1In M.carrier, FSInA (fsDomain M.carrier α) (fsIterLe M.carrier book α) gU r ξ ∧
          FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) (apply book α) r ξ η ∧
          ∃ δ ∈ apply eFin ξ, γ ∈ δ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hp₁G : p₁ ∈ G)
    (hRestrMemK : ∀ p ∈ G, restrict p α ∈ ({ p | p ∈ G ∧
      p ∈ fsDomain M.carrier α } : Set ZFSet.{u})) :
    let P₂ :=
        fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let K : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let H' := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    let U_idx := fsEvalSet M.carrier gU (genericSet Pα K)
    ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ aleph1In M.carrier,
      (∃ ξ ∈ H', ξ ∈ U_idx ∧ δ ∈ apply eFin ξ) ∧ γ ∈ δ := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) h2I
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  let K : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hK : IsGeneric Pα K := fsIter_generic_restrict hBookM hBookFunc h2I hαI hαSub hG
  dsimp only
  intro γ hγ1
  let Eγ := ZFSet.sep (fun p =>
      (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
        FSInA (fsDomain M.carrier α) (fsIterLe M.carrier book α) gU (restrict p α) ξ ∧
        ∃ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin ∧ ∃ δ ∈ S, γ ∈ δ) ∨
      ∀ w ∈ P₂.P, P₂.Le w p → ¬ P₂.Le w p₁) P₂.P
  have hEγM : Eγ ∈ M.carrier := by
    have hRestr (p'I pI αI w1I : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ p'I, z ∈ ρ pI ∧ ∃ β ∈ ρ αI, ∃ ζ ∈ ρ w1I, z = ZFSet.pair β ζ) ∧
        (∀ z ∈ ρ pI, (∃ β ∈ ρ αI, ∃ ζ ∈ ρ w1I, z = ZFSet.pair β ζ) → z ∈ ρ p'I)) :=
      (PureDelta0.ball p'I ((PureDelta0.mem 0 (pI + 1)).and
        (PureDelta0.bex (αI + 1) (PureDelta0.bex (w1I + 2) (PureDelta0.isPair 1 0 2))))).and
      (PureDelta0.ball pI ((PureDelta0.bex (αI + 1) (PureDelta0.bex (w1I + 2)
        (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 (p'I + 1))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ ξ ∈ ρ 1, ZFSet.pair (ρ 2) ξ ∈ ρ 0 ∧
          ∃ p' ∈ ρ 5, ((∀ z ∈ p', z ∈ ρ 0 ∧ ∃ β ∈ ρ 2, ∃ ζ ∈ ρ 1, z = ZFSet.pair β ζ) ∧
            (∀ z ∈ ρ 0, (∃ β ∈ ρ 2, ∃ ζ ∈ ρ 1, z = ZFSet.pair β ζ) → z ∈ p')) ∧
          oca_fsInARaw (ρ 2) (ρ 3) (ρ 4) p' ξ (ρ 5) ∧
          ∃ S ∈ ran (ρ 6), ZFSet.pair ξ S ∈ ρ 6 ∧ ∃ δ ∈ S, ρ 7 ∈ δ) ∨
        ∀ w ∈ ρ 5, ZFSet.pair w (ρ 0) ∈ ρ 8 → ZFSet.pair w (ρ 9) ∉ ρ 8) :=
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 3 0 1).and
        (PureDelta0.bex 6 ((hRestr 0 2 4 3).and
          ((oca_pd_fsInARaw 4 5 6 0 1 7).and
           (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 2 0 9).and
             (PureDelta0.bex 0 (PureDelta0.mem 11 0))))))))).or
      (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 1 9).imp (PureDelta0.pair_mem 0 10 9).not))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, α, fsIterLe M.carrier book α, gU,
       fsDomain M.carrier (aleph2In M.carrier), eFin, γ, P₂.le, p₁] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hαM
        · exact Pα.le_mem
        · exact hT fsCntFuns_mem hgUIn
        · exact hP2M
        · exact heFinM
        · exact hT h1M hγ1
        · exact P₂.le_mem
        · exact hT hP2M hp₁P2)
    have hRawM := TransitiveModel.sep_mem_of_definable hD1 P₂.P_mem
    have hEq : Eγ = ZFSet.sep (fun p =>
        (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
          ∃ p' ∈ fsDomain M.carrier (aleph2In M.carrier),
            ((∀ z ∈ p', z ∈ p ∧ ∃ β ∈ α, ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ) ∧
             (∀ z ∈ p, (∃ β ∈ α, ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ) → z ∈ p')) ∧
            oca_fsInARaw α (fsIterLe M.carrier book α) gU p' ξ
              (fsDomain M.carrier (aleph2In M.carrier)) ∧
            ∃ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin ∧ ∃ δ ∈ S, γ ∈ δ) ∨
        ∀ w ∈ P₂.P, P₂.Le w p → ¬ P₂.Le w p₁) P₂.P := by
      ext p; rw [ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun hpP2 => or_congr (exists_congr fun ξ =>
        and_congr_right fun hξ1 => and_congr_right fun _ => ?_) Iff.rfl
      have hpSub := ((mem_fsDomain h2M).mp hpP2).2.1
      have hrP2 : restrict p α ∈ fsDomain M.carrier (aleph2In M.carrier) :=
        fsDomain_mono hαM h2M hαSub (restrict_mem_fsDomain h2M hαM hαSub hpP2)
      have hRestrIff : ∀ p',
          ((∀ z ∈ p', z ∈ p ∧ ∃ β ∈ α, ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ) ∧
           (∀ z ∈ p, (∃ β ∈ α, ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ) → z ∈ p')) ↔
          p' = restrict p α := fun p' => by
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [mem_restrict]
          exact ⟨fun hz => let ⟨hzp, β, hβα, ζ, _, hE⟩ := h1 z hz; ⟨hzp, β, hβα, ζ, hE⟩,
            fun ⟨hzp, β, hβα, ζ, hE⟩ => h2 z hzp ⟨β, hβα, ζ,
              (ZFSet.pair_mem_prod.mp (hpSub (hE ▸ hzp))).2, hE⟩⟩
        · rintro rfl
          exact ⟨fun z hz => let ⟨hzp, β, hβα, ζ, hE⟩ := mem_restrict.mp hz
              ⟨hzp, β, hβα, ζ, (ZFSet.pair_mem_prod.mp (hpSub (hE ▸ hzp))).2, hE⟩,
            fun z hzp ⟨β, hβα, ζ, _, hE⟩ => mem_restrict.mpr ⟨hzp, β, hβα, ζ, hE⟩⟩
      constructor
      · rintro ⟨hInA, hRest⟩
        exact ⟨restrict p α, hrP2, (hRestrIff _).mpr rfl,
          (oca_fsInARaw_iff hαM hαSub hgUIn hξ1).mpr hInA, hRest⟩
      · rintro ⟨p', _, hR, hInAR, hRest⟩
        rw [(hRestrIff p').mp hR] at hInAR
        exact ⟨(oca_fsInARaw_iff hαM hαSub hgUIn hξ1).mp hInAR, hRest⟩
    rw [hEq]; convert hRawM using 2
    ext p; simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ, ForcingPoset.Le]; rfl
  have hEγDense : P₂.IsDense Eγ := by
    intro p hp
    by_cases hC : P₂.Compat p p₁
    · obtain ⟨w, hwP2, hwp, hwp₁⟩ := hC
      have hqPα : restrict w α ∈ fsDomain M.carrier α := restrict_mem_fsDomain h2M hαM hαSub hwP2
      have hqp₁ : ZFSet.pair (restrict w α) p₁ ∈ fsIterLe M.carrier book α :=
        hRestrP₁ ▸ fsIter_le_restrict h2I hαI hαSub hwp₁
      classical
      let η := if α ∈ dom w then apply w α else ∅
      have hη1 : η ∈ aleph1In M.carrier := by
        by_cases h : α ∈ dom w
        · dsimp only [η]; rw [ite_eq_left h]
          exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hwP2).2.1
            (pair_apply_mem ((mem_fsDomain h2M).mp hwP2).2.2.1 h))).2
        · dsimp only [η]; rw [ite_eq_right h]; exact omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
      obtain ⟨r, hrPα, hrq, ξ, hξ1, hrIn, hrLe, δ, hδ, hγδ⟩ :=
        hGoodDense γ hγ1 η hη1 (restrict w α) hqPα hqp₁
      obtain ⟨p', hp'P2, hp'w, hαξ, hRestrP'⟩ :=
        oca_amalgamate_coord hBookM hBookFunc hα2 hwP2 hrPα hξ1 hrq
          (fun hαw _ => by
            have hηEq : η = apply w α := by dsimp only [η]; rw [ite_eq_left hαw]
            exact hηEq ▸ hrLe)
      have hξp :=
          pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ1)
      exact ⟨p', ZFSet.mem_sep.mpr ⟨hp'P2, Or.inl ⟨ξ, hξ1, hαξ, hRestrP'.symm ▸ hrIn,
        apply eFin ξ, mem_ran.mpr ⟨ξ, hξp⟩, hξp, δ, hδ, hγδ⟩⟩, P₂.le_trans hp'w hwp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inr fun w hwP2 hwp hwp₁ => hC ⟨w, hwP2, hwp, hwp₁⟩⟩,
        P₂.le_refl p hp⟩
  obtain ⟨p, hpG, hpE⟩ := hG.meets_dense Eγ hEγM hEγDense
  obtain ⟨_, ⟨ξ, hξ1, hαξ, hpIn, S, _, hξS, δ, hδS, hγδ⟩ | hNo⟩ := ZFSet.mem_sep.mp hpE
  · have hξH' : ξ ∈ ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p)
        (aleph1In M.carrier) :=
      ZFSet.mem_sep.mpr ⟨hξ1, p, (mem_genericSet hG.subset).mpr hpG, hαξ⟩
    have hrpK := hRestrMemK p hpG
    have hξU : ξ ∈ fsEvalSet M.carrier gU (genericSet Pα K) :=
      (fsInA_iff_forall_generic M hBookM hBookFunc hαI hgUIn hrpK.2 hξ1).mp hpIn K hK hrpK
    have hSEq := apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS
    have hδ1 := ((mem_nsvFinSubsetsIn (M := M.carrier) h1M).mp (apply_mem_codomain heFinF hξ1)).2.1
      (hSEq ▸ hδS)
    exact ⟨δ, hδ1, ⟨ξ, hξH', hξU, hSEq ▸ hδS⟩, hγδ⟩
  · obtain ⟨w, hwG, hwp, hwp₁⟩ := hG.directed hpG hp₁G
    exact (hNo w (hG.subset hwG) hwp hwp₁).elim

private theorem oca_final_diff_dense (M : CTM.{u}) {book α τXAnt EX xEnum δ₁ δ₂ w : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτX : τXAnt ∈ ocaNiceX M.carrier)
    (hδ₁1 : δ₁ ∈ aleph1In M.carrier) (hδ₂1 : δ₂ ∈ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hwK : w ∈ K)
    {MG : Set ZFSet.{u}} [TransitiveModel MG]
    (hxFunc : ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn MG) xEnum)
    (hEXIff : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a)
    (hEXEqK : oca_evalNice (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τXAnt
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) = EX)
    (hDiffD : ∀ q ∈ fsDomain M.carrier α, ZFSet.pair q w ∈ fsIterLe M.carrier book α →
      ∃ r ∈ fsDomain M.carrier α, ZFSet.pair r q ∈ fsIterLe M.carrier book α ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u}, ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
        oca_fsNiceMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τXAnt r
          (ZFSet.pair δ₁ (ZFSet.pair n m₁)) ∧
        oca_fsNiceMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τXAnt r
          (ZFSet.pair δ₂ (ZFSet.pair n m₂))) :
    apply xEnum δ₁ ≠ apply xEnum δ₂ := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hτXM := ((TransitiveModel.mem_funsIn hDXM (cntSubsetsIn_mem hP2M)).mp hτX).1
  have hwPα := hK.subset hwK
  let D1 := ZFSet.sep (fun r => (∃ n ∈ ZFSet.omega.{u}, ∃ m₁ ∈ ZFSet.omega.{u},
      ∃ m₂ ∈ ZFSet.omega.{u}, m₁ ≠ m₂ ∧
      oca_fsNiceMem Pα.P Pα.le τXAnt r (ZFSet.pair δ₁ (ZFSet.pair n m₁)) ∧
      oca_fsNiceMem Pα.P Pα.le τXAnt r (ZFSet.pair δ₂ (ZFSet.pair n m₂))) ∨
      ∀ u ∈ Pα.P, Pα.Le u r → ¬ Pα.Le u w) Pα.P
  have hD1M : D1 ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ n ∈ ρ 1, ∃ m₁ ∈ ρ 1, ∃ m₂ ∈ ρ 1, m₁ ≠ m₂ ∧
          oca_fsNiceMem3Raw (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 5) n m₁ (ρ 7) ∧
          oca_fsNiceMem3Raw (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 6) n m₂ (ρ 7)) ∨
        ∀ u ∈ ρ 8, ZFSet.pair u (ρ 0) ∈ ρ 3 → ZFSet.pair u (ρ 9) ∉ ρ 3) :=
      (PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
        ((PureDelta0.eq 1 0).not.and
          ((oca_pd_fsNiceMem3Raw 5 6 7 3 8 2 1 10).and
           (oca_pd_fsNiceMem3Raw 5 6 7 3 9 2 0 10)))))).or
      (PureDelta0.ball 8 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.pair_mem 0 10 4).not))
    have hD := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, α, Pα.le, τXAnt, δ₁, δ₂, fsDomain M.carrier (aleph2In M.carrier),
       Pα.P, w] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hαM
        · exact Pα.le_mem
        · exact hτXM
        · exact hT h1M hδ₁1
        · exact hT h1M hδ₂1
        · exact hP2M
        · exact Pα.P_mem
        · exact hT Pα.P_mem hwPα)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_) Pα.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ, ForcingPoset.Le]
    refine or_congr (exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun m₁ => and_congr_right fun hm₁ =>
      exists_congr fun m₂ => and_congr_right fun hm₂ => and_congr_right fun _ =>
      and_congr (oca_fsNiceMem3Raw_iff hαM hαSub hτX hδ₁1 hn hm₁)
        (oca_fsNiceMem3Raw_iff hαM hαSub hτX hδ₂1 hn hm₂)) Iff.rfl
  have hD1Dense : Pα.IsDense D1 := by
    intro q hq
    by_cases hC : Pα.Compat q w
    · obtain ⟨u, huP, huq, huw⟩ := hC
      obtain ⟨r, hrP, hru, hRest⟩ := hDiffD u huP huw
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl hRest⟩, Pα.le_trans hru huq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr fun u huP huq huw => hC ⟨u, huP, huq, huw⟩⟩,
        Pα.le_refl q hq⟩
  obtain ⟨r, hrK, hrD1⟩ := hK.meets_dense D1 hD1M hD1Dense
  obtain ⟨hrP, ⟨n, hn, m₁, hm₁, m₂, hm₂, hNeM, hF1, hF2⟩ | hNo⟩ := ZFSet.mem_sep.mp hrD1
  · have hIn1' := hEXEqK ▸ (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX
      hrP (ZFSet.pair_mem_prod.mpr ⟨hδ₁1, ZFSet.pair_mem_prod.mpr ⟨hn, hm₁⟩⟩)).mp hF1 K hK hrK
    have hIn2' := hEXEqK ▸ (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX
      hrP (ZFSet.pair_mem_prod.mpr ⟨hδ₂1, ZFSet.pair_mem_prod.mpr ⟨hn, hm₂⟩⟩)).mp hF2 K hK hrK
    have h1f := (hEXIff δ₁ hδ₁1 n hn m₁ hm₁).mp hIn1'
    have h2f := (hEXIff δ₂ hδ₂1 n hn m₂ hm₂).mp hIn2'
    intro hEq
    have hfF := ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (apply_mem_codomain hxFunc hδ₁1)).2
    exact hNeM ((isFunction_of_isFunc hfF).2 n m₁ m₂ h1f (hEq ▸ h2f))
  · obtain ⟨u, huK, hur, huw⟩ := hK.directed hrK hwK
    exact (hNo u (hK.subset huK) hur huw).elim

private theorem oca_final_edge_dense (M : CTM.{u}) {book α τXAnt τBAnt EX B xEnum δ₁ δ₂ w
    : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τXAnt ∈ ocaNiceX M.carrier) (hτB : τBAnt ∈ ocaNiceB M.carrier)
    (hδ₁1 : δ₁ ∈ aleph1In M.carrier) (hδ₂1 : δ₂ ∈ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hwK : w ∈ K)
    (hEXIff : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a)
    (hEXEqK : oca_evalNice (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τXAnt
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) = EX)
    (hBEqK : oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τBAnt
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) = B)
    (hEdgeD : ∀ q ∈ fsDomain M.carrier α, ZFSet.pair q w ∈ fsIterLe M.carrier book α →
      ∃ r ∈ fsDomain M.carrier α, ZFSet.pair r q ∈ fsIterLe M.carrier book α ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        oca_fsNiceMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τBAnt r (ZFSet.pair s t) ∧
        (∀ pr ∈ s, oca_fsNiceMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τXAnt r
          (ZFSet.pair δ₁ pr)) ∧
        (∀ pr ∈ t, oca_fsNiceMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τXAnt r
          (ZFSet.pair δ₂ pr))) :
    OCAOpenPair B (apply xEnum δ₁) (apply xEnum δ₂) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  have hτXM := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).1
  have hτBM := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).1
  have hwPα := hK.subset hwK
  let D2 := ZFSet.sep (fun r => (∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      oca_fsNiceMem Pα.P Pα.le τBAnt r (ZFSet.pair s t) ∧
      (∀ pr ∈ s, oca_fsNiceMem Pα.P Pα.le τXAnt r (ZFSet.pair δ₁ pr)) ∧
      (∀ pr ∈ t, oca_fsNiceMem Pα.P Pα.le τXAnt r (ZFSet.pair δ₂ pr))) ∨
      ∀ u ∈ Pα.P, Pα.Le u r → ¬ Pα.Le u w) Pα.P
  have hD2M : D2 ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ s ∈ ρ 1, ∃ t ∈ ρ 1,
          oca_fsNameMemRaw (ρ 2) (ρ 3) (ρ 4) (ρ 0) s t (ρ 8) ∧
          (∀ pr ∈ s, oca_fsNameMemRaw (ρ 2) (ρ 3) (ρ 5) (ρ 0) (ρ 6) pr (ρ 8)) ∧
          (∀ pr ∈ t, oca_fsNameMemRaw (ρ 2) (ρ 3) (ρ 5) (ρ 0) (ρ 7) pr (ρ 8))) ∨
        ∀ u ∈ ρ 9, ZFSet.pair u (ρ 0) ∈ ρ 3 → ZFSet.pair u (ρ 10) ∉ ρ 3) :=
      (PureDelta0.bex 1 (PureDelta0.bex 2
        ((oca_pd_fsNameMemRaw 4 5 6 2 1 0 10).and
          ((PureDelta0.ball 1 (oca_pd_fsNameMemRaw 5 6 8 3 9 0 11)).and
           (PureDelta0.ball 0 (oca_pd_fsNameMemRaw 5 6 8 3 10 0 11)))))).or
      (PureDelta0.ball 9 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.pair_mem 0 11 4).not))
    have hD := hRaw.toDefinable1 (M := M.carrier)
      [finSeqs ZFSet.omega.{u}, α, Pα.le, τBAnt, τXAnt, δ₁, δ₂,
       fsDomain M.carrier (aleph2In M.carrier), Pα.P, w] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFS
        · exact hαM
        · exact Pα.le_mem
        · exact hτBM
        · exact hτXM
        · exact hT h1M hδ₁1
        · exact hT h1M hδ₂1
        · exact hP2M
        · exact Pα.P_mem
        · exact hT Pα.P_mem hwPα)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_) Pα.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ, ForcingPoset.Le]
    refine or_congr (exists_congr fun s => and_congr_right fun hs =>
      exists_congr fun t => and_congr_right fun ht =>
      and_congr (oca_fsNameMemRaw_iff hαM hαSub hDBM hτB (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩))
        (and_congr (forall_congr' fun pr => imp_congr_right fun hpr => by
          obtain ⟨_, hn, hsF⟩ := mem_finSeqs.mp hs
          obtain ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
          exact oca_fsNameMemRaw_iff hαM hαSub hDXM hτX
            (hE ▸ ZFSet.pair_mem_prod.mpr ⟨hδ₁1, ZFSet.pair_mem_prod.mpr
              ⟨isOrdinal_omega.isTransitive _ hn hj, hy⟩⟩))
          (forall_congr' fun pr => imp_congr_right fun hpr => by
          obtain ⟨_, hn, htF⟩ := mem_finSeqs.mp ht
          obtain ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
          exact oca_fsNameMemRaw_iff hαM hαSub hDXM hτX
            (hE ▸ ZFSet.pair_mem_prod.mpr ⟨hδ₂1, ZFSet.pair_mem_prod.mpr
              ⟨isOrdinal_omega.isTransitive _ hn hj, hy⟩⟩)))) Iff.rfl
  have hD2Dense : Pα.IsDense D2 := by
    intro q hq
    by_cases hC : Pα.Compat q w
    · obtain ⟨u, huP, huq, huw⟩ := hC
      obtain ⟨r, hrP, hru, hRest⟩ := hEdgeD u huP huw
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl hRest⟩, Pα.le_trans hru huq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr fun u huP huq huw => hC ⟨u, huP, huq, huw⟩⟩,
        Pα.le_refl q hq⟩
  obtain ⟨r, hrK, hrD2⟩ := hK.meets_dense D2 hD2M hD2Dense
  obtain ⟨hrP, ⟨s, hs, t, ht, hFB, hFS1, hFS2⟩ | hNo⟩ := ZFSet.mem_sep.mp hrD2
  · refine ⟨s, hs, t, ht,
      hBEqK ▸ (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDBM hτB hrP
        (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩)).mp hFB K hK hrK,
      fun pr hpr => ?_, fun pr hpr => ?_⟩
    · obtain ⟨_, hn, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      have hjW := isOrdinal_omega.isTransitive _ hn hj
      exact (hEXIff δ₁ hδ₁1 j hjW y hy).mp (hEXEqK ▸
        (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX hrP
          (ZFSet.pair_mem_prod.mpr ⟨hδ₁1, ZFSet.pair_mem_prod.mpr ⟨hjW, hy⟩⟩)).mp
          (hFS1 _ hpr) K hK hrK)
    · obtain ⟨_, hn, htF⟩ := mem_finSeqs.mp ht
      obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
      have hjW := isOrdinal_omega.isTransitive _ hn hj
      exact (hEXIff δ₂ hδ₂1 j hjW y hy).mp (hEXEqK ▸
        (oca_fsNiceMem_iff_forall_generic M hBookM hBookFunc hαI hDXM hτX hrP
          (ZFSet.pair_mem_prod.mpr ⟨hδ₂1, ZFSet.pair_mem_prod.mpr ⟨hjW, hy⟩⟩)).mp
          (hFS2 _ hpr) K hK hrK)
  · obtain ⟨u, huK, hur, huw⟩ := hK.directed hrK hwK
    exact (hNo u (hK.subset huK) hur huw).elim

theorem oca_final_J_clique (M : CTM.{u})
    {eFin book α p₁ τXAnt τBAnt gU EX B xEnum H' : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τXAnt ∈ ocaNiceX M.carrier) (hτB : τBAnt ∈ ocaNiceB M.carrier)
    (hgUIn : gU ∈ fsCntFuns M.carrier)
    (hGoodα : OCAGoodPair M.carrier eFin α (fsIterLe M.carrier book α) p₁ τXAnt τBAnt gU
      (apply book α))
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hp₁K : p₁ ∈ K)
    {MG : Set ZFSet.{u}} [TransitiveModel MG]
    (hxFunc : ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn MG) xEnum)
    (hEXIff : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a)
    (hEXEqK : oca_evalNice (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τXAnt
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) = EX)
    (hBEqK : oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τBAnt
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) = B)
    (hH'Sub : H' ⊆ aleph1In M.carrier)
    (hH'Dir : ∀ ξ₁ ∈ H', ∀ ξ₂ ∈ H', ∃ ξ₃ ∈ H',
      ZFSet.pair ξ₃ ξ₁ ∈ fsEvalRel M.carrier (apply book α)
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
          (ZFSet.mem_insert_of_mem _ hα2)) K) ∧
      ZFSet.pair ξ₃ ξ₂ ∈ fsEvalRel M.carrier (apply book α)
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
          (ZFSet.mem_insert_of_mem _ hα2)) K))
    {δ₁ δ₂ : ZFSet.{u}} (hδ₁1 : δ₁ ∈ aleph1In M.carrier) (hδ₂1 : δ₂ ∈ aleph1In M.carrier)
    (hNe : δ₁ ≠ δ₂)
    {ξ₁ ξ₂ : ZFSet.{u}} (hξ₁H' : ξ₁ ∈ H') (hξ₂H' : ξ₂ ∈ H')
    (hξ₁U : ξ₁ ∈ fsEvalSet M.carrier gU
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K))
    (hξ₂U : ξ₂ ∈ fsEvalSet M.carrier gU
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K))
    (hδ₁S : δ₁ ∈ apply eFin ξ₁) (hδ₂S : δ₂ ∈ apply eFin ξ₂) :
    apply xEnum δ₁ ≠ apply xEnum δ₂ ∧ OCAOpenPair B (apply xEnum δ₁) (apply xEnum δ₂) := by
  have : TransitiveModel M.carrier := M.model
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hFαN : apply book α ∈ fsNicePreorders M.carrier := apply_mem_codomain hBookFunc hα2
  obtain ⟨ξ₃, hξ₃H', h31, h32⟩ := hH'Dir ξ₁ hξ₁H' ξ₂ hξ₂H'
  have hξ₁1 := hH'Sub hξ₁H'
  have hξ₂1 := hH'Sub hξ₂H'
  have hξ₃1 := hH'Sub hξ₃H'
  obtain ⟨_, t₁, ht₁, ht₁G⟩ := mem_fsEvalSet.mp hξ₁U
  obtain ⟨_, t₂, ht₂, ht₂G⟩ := mem_fsEvalSet.mp hξ₂U
  obtain ⟨_, _, t₃, ht₃, ht₃G⟩ := mem_fsEvalRel.mp h31
  obtain ⟨_, _, t₄, ht₄, ht₄G⟩ := mem_fsEvalRel.mp h32
  obtain ⟨w₁, hw₁K, hw₁p₁, hw₁t₁⟩ := hK.directed hp₁K ((mem_genericSet hK.subset).mp ht₁G)
  obtain ⟨w₂, hw₂K, hw₂w₁, hw₂t₂⟩ := hK.directed hw₁K ((mem_genericSet hK.subset).mp ht₂G)
  obtain ⟨w₃, hw₃K, hw₃w₂, hw₃t₃⟩ := hK.directed hw₂K ((mem_genericSet hK.subset).mp ht₃G)
  obtain ⟨w, hwK, hww₃, hwt₄⟩ := hK.directed hw₃K ((mem_genericSet hK.subset).mp ht₄G)
  have hwPα := hK.subset hwK
  have hwp₁ : Pα.Le w p₁ := Pα.le_trans hww₃ (Pα.le_trans hw₃w₂ (Pα.le_trans hw₂w₁ hw₁p₁))
  have hIn1 : FSInA Pα.P Pα.le gU w ξ₁ :=
    (fsInA_iff_forall_generic M hBookM hBookFunc hαI hgUIn hwPα hξ₁1).mpr fun K' hK' hwK' =>
      mem_fsEvalSet.mpr ⟨hξ₁1, t₁, ht₁, (mem_genericSet hK'.subset).mpr
        (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp ht₁G))
          (Pα.le_trans hww₃ (Pα.le_trans hw₃w₂ (Pα.le_trans hw₂w₁ hw₁t₁))))⟩
  have hIn2 : FSInA Pα.P Pα.le gU w ξ₂ :=
    (fsInA_iff_forall_generic M hBookM hBookFunc hαI hgUIn hwPα hξ₂1).mpr fun K' hK' hwK' =>
      mem_fsEvalSet.mpr ⟨hξ₂1, t₂, ht₂, (mem_genericSet hK'.subset).mpr
        (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp ht₂G))
          (Pα.le_trans hww₃ (Pα.le_trans hw₃w₂ hw₂t₂)))⟩
  have hLe31 : FSNameMem Pα.P Pα.le (apply book α) w ξ₃ ξ₁ :=
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hFαN hwPα hξ₃1 hξ₁1).mpr
      fun K' hK' hwK' => mem_fsEvalRel.mpr ⟨hξ₃1, hξ₁1, t₃, ht₃, (mem_genericSet hK'.subset).mpr
        (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp ht₃G))
          (Pα.le_trans hww₃ hw₃t₃))⟩
  have hLe32 : FSNameMem Pα.P Pα.le (apply book α) w ξ₃ ξ₂ :=
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hαI hFαN hwPα hξ₃1 hξ₂1).mpr
      fun K' hK' hwK' => mem_fsEvalRel.mpr ⟨hξ₃1, hξ₂1, t₄, ht₄, (mem_genericSet hK'.subset).mpr
        (hK'.upward hwK' (hK.subset ((mem_genericSet hK.subset).mp ht₄G)) hwt₄)⟩
  obtain ⟨hIn3, hSub13⟩ := hGoodα.2.2.1 ξ₃ hξ₃1 ξ₁ hξ₁1 w hwPα hwp₁ hLe31 hIn1
  obtain ⟨_, hSub23⟩ := hGoodα.2.2.1 ξ₃ hξ₃1 ξ₂ hξ₂1 w hwPα hwp₁ hLe32 hIn2
  obtain ⟨hDiffD, hEdgeD⟩ :=
      hGoodα.2.1 ξ₃ hξ₃1 w hwPα hwp₁ hIn3 δ₁ (hSub13 hδ₁S) δ₂ (hSub23 hδ₂S) hNe
  exact ⟨oca_final_diff_dense M hBookM hBookFunc hα2 hτX hδ₁1 hδ₂1 hK hwK hxFunc hEXIff hEXEqK
      hDiffD,
    oca_final_edge_dense M hBookM hBookFunc hα2 hτX hτB hδ₁1 hδ₂1 hK hwK hEXIff hEXEqK hBEqK hEdgeD⟩

private theorem oca_final_step2_names (M : CTM.{u}) {book EX B : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hEXM : EX ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier)
    (hEXSub : EX ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
    (hBMG : B ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier)
    (hBSub : B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
    (hRealOuterG : Realize (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier oca_outer_formula
      (envOfList [EX, B, aleph1In M.carrier, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}])) :
    let P₂ :=
        fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
    let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
    ∃ τXAnt ∈ ocaNiceX M.carrier, ∃ τBAnt ∈ ocaNiceB M.carrier,
      ∃ σX ∈ M.carrier, ∃ σB ∈ M.carrier, ∃ p₁ ∈ G,
        IsName P₂.P σX ∧ IsName P₂.P σB ∧
        (∀ (K : Set ZFSet.{u}), IsGeneric P₂ K →
          val K σX = oca_evalNice DX τXAnt (genericSet P₂ K)) ∧
        (∀ (K : Set ZFSet.{u}), IsGeneric P₂ K →
          val K σB = oca_evalNice DB τBAnt (genericSet P₂ K)) ∧
        oca_evalNice DX τXAnt (genericSet P₂ G) = EX ∧
        oca_evalNice DB τBAnt (genericSet P₂ G) = B ∧
        Forces P₂ oca_outer_formula p₁
          (envOfList [σX, σB, check ∅ (aleph1In M.carrier), check ∅ ZFSet.omega.{u},
            check ∅ (finSeqs ZFSet.omega.{u})]) := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) h2I
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) h2I
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  obtain ⟨τEX0, hτEX0M, hτEX0N, hValEX0⟩ := hEXM
  obtain ⟨τB0, hτB0M, hτB0N, hValB0⟩ := hBMG
  obtain ⟨τXAnt, hτXAntIn, _, hτXEval⟩ := ccc_nice_antichain_map M P₂ hDXM hτEX0M hτEX0N
  obtain ⟨τBAnt, hτBAntIn, _, hτBEval⟩ := ccc_nice_antichain_map M P₂ hDBM hτB0M hτB0N
  have hAntSubCnt : antichainsIn M.carrier P₂ ⊆
      cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) := fun A hA => by
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P₂).mp hA
    exact (mem_cntSubsetsIn hP2M).mpr ⟨hAM, hAnti.1, hCCC₂ A hAM hAnti⟩
  have hτX : τXAnt ∈ ocaNiceX M.carrier := by
    obtain ⟨hM, hF⟩ := (TransitiveModel.mem_funsIn hDXM (antichainsIn_mem P₂)).mp hτXAntIn
    exact (TransitiveModel.mem_funsIn hDXM hCnt2M).mpr ⟨hM, fun p hp =>
      let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hF.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hAntSubCnt hb⟩, hF.2⟩
  have hτB : τBAnt ∈ ocaNiceB M.carrier := by
    obtain ⟨hM, hF⟩ := (TransitiveModel.mem_funsIn hDBM (antichainsIn_mem P₂)).mp hτBAntIn
    exact (TransitiveModel.mem_funsIn hDBM hCnt2M).mpr ⟨hM, fun p hp =>
      let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hF.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hAntSubCnt hb⟩, hF.2⟩
  have hτXM := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).1
  have hτXF := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).2
  have hτBM := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).1
  have hτBF := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).2
  obtain ⟨σX, hσXM, hσXN, hσXVal⟩ :=
    oca_nameOfNice_exists P₂ rfl hDXM hτXM (isFunction_of_isFunc hτXF)
  obtain ⟨σB, hσBM, hσBN, hσBVal⟩ :=
    oca_nameOfNice_exists P₂ rfl hDBM hτBM (isFunction_of_isFunc hτBF)
  let ρN : ℕ → ZFSet.{u} := envOfList
    [σX, σB, check ∅ (aleph1In M.carrier), check ∅ ZFSet.omega.{u},
      check ∅ (finSeqs ZFSet.omega.{u})]
  have hρNM : ∀ i, ρN i ∈ M.carrier := fun i => by
    match i with
    | 0 => exact hσXM | 1 => exact hσBM | 2 => exact check_mem h0M h1M
    | 3 => exact check_mem h0M hW | 4 => exact check_mem h0M hFS | _ + 5 => exact h0M
  have hρNN : ∀ i, IsName P₂.P (ρN i) := fun i => by
    match i with
    | 0 => exact hσXN | 1 => exact hσBN | 2 => exact isName_check P₂.one_mem_P (aleph1In M.carrier)
    | 3 => exact isName_check P₂.one_mem_P ZFSet.omega.{u}
    | 4 => exact isName_check P₂.one_mem_P (finSeqs ZFSet.omega.{u})
    | _ + 5 => exact isName_empty P₂.P
  have hEXEqG : oca_evalNice DX τXAnt (genericSet P₂ G) = EX := by
    ext k; rw [mem_oca_evalNice]; constructor
    · rintro ⟨hk, t, ht, htG⟩
      exact hValEX0 ▸ (hτXEval k hk G hG).mpr ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩
    · intro hkEX
      obtain ⟨t, ht, htG⟩ := (hτXEval k (hEXSub hkEX) G hG).mp (hValEX0.symm ▸ hkEX)
      exact ⟨hEXSub hkEX, t, ht, (mem_genericSet hG.subset).mpr htG⟩
  have hBEqG : oca_evalNice DB τBAnt (genericSet P₂ G) = B := by
    ext k; rw [mem_oca_evalNice]; constructor
    · rintro ⟨hk, t, ht, htG⟩
      exact hValB0 ▸ (hτBEval k hk G hG).mpr ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩
    · intro hkB
      obtain ⟨t, ht, htG⟩ := (hτBEval k (hBSub hkB) G hG).mp (hValB0.symm ▸ hkB)
      exact ⟨hBSub hkB, t, ht, (mem_genericSet hG.subset).mpr htG⟩
  have hValGEq : val G ∘ ρN = envOfList [EX, B, aleph1In M.carrier, ZFSet.omega.{u},
      finSeqs ZFSet.omega.{u}] := by
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    funext i; match i with
    | 0 => simp only [envOfList_cons, Function.comp_apply, envCons_zero, hσXVal G hG, hEXEqG, ρN]
    | 1 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero, hσBVal G hG,
        hBEqG, ρN]
    | 2 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0G, ρN]
    | 3 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0G, ρN]
    | 4 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envCons_zero,
        val_check h0G, ρN]
    | _ + 5 => simp only [envOfList_cons, Function.comp_apply, envCons_succ, envOfList,
        List.getD_eq_getElem?_getD, List.length_nil, not_lt_zero, not_false_eq_true, getElem?_neg,
        Option.getD_none, val_empty, List.length_cons, zero_add, Nat.reduceAdd,
        add_lt_iff_neg_right, ρN]
  obtain ⟨p₁, hp₁G, hp₁Forc⟩ :=
    (truth_lemma hG oca_outer_formula hρNM hρNN).mp (hValGEq.symm ▸ hRealOuterG)
  exact ⟨τXAnt, hτX, τBAnt, hτB, σX, hσXM, σB, hσBM, p₁, hp₁G, hσXN, hσBN, hσXVal, hσBVal,
    hEXEqG, hBEqG, hp₁Forc⟩

theorem oca_final_build_H {M MG : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel MG]
    (h1EqG : aleph1In MG = aleph1In M) {X B xEnum J : ZFSet.{u}}
    (hXMG : X ∈ MG) (hxM : xEnum ∈ MG)
    (hxFunc : ZFSet.IsFunc (aleph1In M) (omegaFunsIn MG) xEnum) (hxRan : ran xEnum = X)
    (hJMG : J ∈ MG) (hJSub : J ⊆ aleph1In M)
    (hJUnb : ∀ γ ∈ aleph1In M, ∃ δ ∈ J, γ ∈ δ)
    (hJClique : ∀ δ₁ ∈ J, ∀ δ₂ ∈ J, δ₁ ≠ δ₂ →
      apply xEnum δ₁ ≠ apply xEnum δ₂ ∧ OCAOpenPair B (apply xEnum δ₁) (apply xEnum δ₂)) :
    ∃ H ∈ MG, H ⊆ X ∧ ¬ IsCountableIn MG H ∧
      ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y := by
  let H := ZFSet.sep (fun x => ∃ δ ∈ J, ZFSet.pair δ x ∈ xEnum) X
  have hHMG : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ δ ∈ ρ 1, ZFSet.pair δ (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := MG) [J, xEnum] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hXMG
  have hJUnc : ¬ IsCountableIn MG J := fun hCnt => by
    obtain ⟨γ, hγ1, hγBnd⟩ := exists_bound_of_isCountableIn_aleph1 hJMG
      (h1EqG.symm ▸ hJSub) hCnt
    obtain ⟨δ, hδJ, hγδ⟩ := hJUnb γ (h1EqG ▸ hγ1)
    exact ZFSet.mem_asymm hγδ (hγBnd δ hδJ)
  have hHUnc : ¬ IsCountableIn MG H := fun hCnt => by
    let e := restrict xEnum J
    have heM : e ∈ MG := restrict_mem hxM hJMG
    have heInj : HasInjectionIn MG J H := by
      refine ⟨e, heM, ⟨fun pr hpr => ?_, fun δ hδJ => ?_⟩, fun δ₁ hδ₁ δ₂ hδ₂ x _ h1 h2 => ?_⟩
      · obtain ⟨hprx, δ, hδJ, x, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hδJ, ZFSet.mem_sep.mpr ⟨hxRan ▸ mem_ran.mpr ⟨δ, hprx⟩,
          δ, hδJ, hprx⟩⟩
      · have hδ1 := hJSub hδJ
        have hp :=
            pair_apply_mem (isFunction_of_isFunc hxFunc) ((dom_eq_of_isFunc hxFunc).symm ▸ hδ1)
        refine ⟨apply xEnum δ, mem_restrict.mpr ⟨hp, δ, hδJ, apply xEnum δ, rfl⟩, fun y hy =>
          (isFunction_of_isFunc hxFunc).2 δ y _ (mem_restrict.mp hy).1 hp⟩
      · by_contra hNe
        have hE1 := apply_eq_of_mem (isFunction_of_isFunc hxFunc) (mem_restrict.mp h1).1
        have hE2 := apply_eq_of_mem (isFunction_of_isFunc hxFunc) (mem_restrict.mp h2).1
        exact (hJClique δ₁ hδ₁ δ₂ hδ₂ hNe).1 (hE1.trans hE2.symm)
    exact hJUnc (isCountableIn_of_hasInjectionIn hJMG hHMG heInj hCnt)
  refine ⟨H, hHMG, ZFSet.sep_subset, hHUnc, fun x hx y hy hxy => ?_⟩
  obtain ⟨_, δ₁, hδ₁J, hδ₁x⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨_, δ₂, hδ₂J, hδ₂y⟩ := ZFSet.mem_sep.mp hy
  have hδNe : δ₁ ≠ δ₂ := fun hEq =>
    hxy ((isFunction_of_isFunc hxFunc).2 δ₁ x y hδ₁x (hEq ▸ hδ₂y))
  rw [← apply_eq_of_mem (isFunction_of_isFunc hxFunc) hδ₁x,
    ← apply_eq_of_mem (isFunction_of_isFunc hxFunc) hδ₂y]
  exact (hJClique δ₁ hδ₁J δ₂ hδ₂J hδNe).2

/-- **Main OCA Theorem (`oca_fsIter_satisfies_OCAAleph1In`)**: forcing over `M ⊨ GCH` with the
length-`ω₂` finite-support ccc iteration `fsIterPoset` using the bookkeeping from
`oca_build_bookkeeping` yields a generic extension satisfying `OCAAleph1In`. -/
private theorem oca_fsIter_satisfies_OCAAleph1In (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {eFin book : ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (heFinF : ZFSet.IsFunc (aleph1In M.carrier) (nsvFinSubsetsIn M.carrier
      (aleph1In M.carrier)) eFin)
    (heFin0 : apply eFin ∅ = ∅)
    (heFinSurj : ∀ S ∈ nsvFinSubsetsIn M.carrier (aleph1In M.carrier),
      ∃ ξ ∈ aleph1In M.carrier, apply eFin ξ = S)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hOcaHit : ∀ p₁ ∈ fsDomain M.carrier (aleph2In M.carrier),
      ∀ τX ∈ ocaNiceX M.carrier, ∀ τB ∈ ocaNiceB M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧
        (p₁ ∈ fsDomain M.carrier α →
          (∃ gU ∈ fsCntFuns M.carrier, ∃ F ∈ fsNicePreorders M.carrier,
            OCAGoodPair M.carrier eFin α (fsIterLe M.carrier book α) p₁ τX τB gU F) →
          ∃ gU ∈ fsCntFuns M.carrier,
            OCAGoodPair M.carrier eFin α (fsIterLe M.carrier book α) p₁ τX τB gU (apply book α)))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    OCAAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) h2I
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) h2I
  let MG := (M.extend P₂ hG).carrier
  have hSubG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.one_mem
  have h1EqG : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  -- Take any `(X, B)` in `MG` with `|X| ≤ ℵ₁` and symmetric `B ⊆ (ω^{<ω})²`.
  intro X hXMG hXSub hXInj B hBMG hBSub hSymm
  by_cases hSig : OCASigmaK1HomIn MG X B
  · exact Or.inr hSig
  left
  -- Step 1: Build `xEnum : ω₁ → X` surjective and `EX ⊆ DX` in `MG`.
  have : TransitiveModel MG := (M.extend P₂ hG).model
  obtain ⟨xEnum, hxM, EX, hEXM, hxFunc, hxRan, hEXSub, hEXIff, hRealOuterG⟩ :=
    oca_final_step1_enum hSubG h1EqG hXMG hXSub hXInj hBMG hSymm hSig
  -- Step 2: Convert `EX, B` into nice names `τX ∈ ocaNiceX M`, `τB ∈ ocaNiceB M` on `P₂`,
  -- and pick `p₁ ∈ G` forcing `oca_outer_formula`.
  obtain ⟨τXAnt, hτX, τBAnt, hτB, σX, hσXM, σB, hσBM, p₁, hp₁G, hσXN, hσBN, hσXVal, hσBVal,
    hEXEqG, hBEqG, hp₁Forc⟩ :=
    oca_final_step2_names M hBookM hBookFunc hG hEXM hEXSub hBMG hBSub hRealOuterG
  have hτXF := ((TransitiveModel.mem_funsIn hDXM hCnt2M).mp hτX).2
  have hτBF := ((TransitiveModel.mem_funsIn hDBM hCnt2M).mp hτB).2
  have hp₁P2 : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier) := hG.subset hp₁G
  -- Step 3: Bound all supports of `p₁, τXAnt, τBAnt` below some `α₀ ∈ ω₂^M`.
  obtain ⟨α₀, hα₀2, hDomP₁, hBndX, hBndB⟩ := oca_supp_bound_all hp₁P2 hτX hτB
  -- Step 4: Pick stage `α > α₀` from `hOcaHit`, verify `oca_stage_witness_exists`, get `gU`.
  obtain ⟨α, hα2, hα₀α, hHitα⟩ := hOcaHit p₁ hp₁P2 τXAnt hτX τBAnt hτB α₀ hα₀2
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hα₀Subα : α₀ ⊆ α := (isOrdinal_aleph2In.mem hα2).isTransitive _ hα₀α
  have hp₁Pα : p₁ ∈ fsDomain M.carrier α :=
    (mem_fsDomain_iff_dom_subset hαM h2M hαSub).mpr ⟨hp₁P2, fun _ h => hα₀Subα (hDomP₁ h)⟩
  have hRestrP₁ : restrict p₁ α = p₁ := by
    ext z; rw [mem_restrict]; constructor
    · exact fun h => h.1
    · intro hz
      obtain ⟨β, hβα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain hαM).mp hp₁Pα).2.1 hz)
      exact ⟨hz, β, hβα, ζ, rfl⟩
  have hτXInα : ∀ k ∈ DX, ∀ t ∈ apply τXAnt k, t ∈ fsDomain M.carrier α := fun k hk t ht =>
    (mem_fsDomain_iff_dom_subset hαM h2M hαSub).mpr
      ⟨((mem_cntSubsetsIn hP2M).mp (apply_mem_codomain hτXF hk)).2.1 ht,
       fun _ h => hα₀Subα (hBndX k hk t ht h)⟩
  have hτBInα : ∀ k ∈ DB, ∀ t ∈ apply τBAnt k, t ∈ fsDomain M.carrier α := fun k hk t ht =>
    (mem_fsDomain_iff_dom_subset hαM h2M hαSub).mpr
      ⟨((mem_cntSubsetsIn hP2M).mp (apply_mem_codomain hτBF hk)).2.1 ht,
       fun _ h => hα₀Subα (hBndB k hk t ht h)⟩
  have hAllGenα := oca_final_step4_allGen M hBookM hBookFunc hα2 hτX hτB hσXM hσXN hσXVal
    hσBM hσBN hσBVal hp₁P2 hRestrP₁ hτXInα hτBInα hp₁Forc
  obtain ⟨gU₀, hgU₀, FU₀, hFU₀, hGood₀⟩ := oca_stage_witness_exists M hGCH heFinM heFinF heFin0
    heFinSurj hBookM hBookFunc hα2 hτX hτB hp₁Pα hAllGenα
  obtain ⟨gU, hgUIn, hGoodα⟩ := hHitα hp₁Pα ⟨gU₀, hgU₀, FU₀, hFU₀, hGood₀⟩
  -- Step 5: Extract uncountable `K₀`-homogeneous `H ⊆ X` in `MG` from coordinate `α` of `G`!
  let K : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hK : IsGeneric Pα K := fsIter_generic_restrict hBookM hBookFunc h2I hαI hαSub hG
  have hp₁K : p₁ ∈ K := ⟨hp₁G, hp₁Pα⟩
  obtain ⟨hRestrMemK, hH'Dir⟩ := oca_final_H'_dir M hBookM hBookFunc hα2 hGoodα.1 hG
  have hGK_MG : genericSet Pα K ∈ MG := by
    have hEq : genericSet Pα K = genericSet P₂ G ∩ Pα.P := by
      ext p; rw [mem_genericSet hK.subset, ZFSet.mem_inter, mem_genericSet hG.subset]; rfl
    rw [hEq]
    exact TransitiveModel.inter_mem (genericSet_mem_genericExtension P₂ hG.toIsFilter)
      (hSubG Pα.P_mem)
  let H' := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hH'MG : H' ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [genericSet P₂ G, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact hSubG hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubG h1M)
  let U_idx := fsEvalSet M.carrier gU (genericSet Pα K)
  have hUidxMG : U_idx ∈ MG := fsEvalSet_mem_ext (N := MG) hSubG hgUIn hGK_MG
  let J := ZFSet.sep (fun δ => ∃ ξ ∈ H', ξ ∈ U_idx ∧ ∃ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin ∧ δ ∈ S)
    (aleph1In M.carrier)
  have hJMG : J ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ξ ∈ ρ 2 ∧ ∃ S ∈ ran (ρ 3), ZFSet.pair ξ S ∈ ρ 3 ∧ ρ 0 ∈ S) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.mem 2 0))))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', U_idx, eFin] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hH'MG
      · exact hUidxMG
      · exact hSubG heFinM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubG h1M)
  have hJIff : ∀ δ, δ ∈ J ↔ δ ∈ aleph1In M.carrier ∧ ∃ ξ ∈ H', ξ ∈ U_idx ∧ δ ∈ apply eFin ξ := by
    intro δ; rw [ZFSet.mem_sep]; refine and_congr_right fun _ => exists_congr fun ξ =>
      and_congr_right fun hξH' => and_congr_right fun _ => ?_
    have hξ1 := (ZFSet.mem_sep.mp hξH').1
    have hξp := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ1)
    exact ⟨fun ⟨S, _, hξS, hδS⟩ => (apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS) ▸ hδS,
      fun hδ => ⟨apply eFin ξ, mem_ran.mpr ⟨ξ, hξp⟩, hξp, hδ⟩⟩
  have hJUnb : ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ J, γ ∈ δ := fun γ hγ1 => by
    obtain ⟨δ, hδ1, hEx, hγδ⟩ :=
      oca_final_J_unb M heFinM heFinF hBookM hBookFunc hα2 hp₁P2 hRestrP₁ hgUIn hGoodα.2.2.2
        hG hp₁G hRestrMemK γ hγ1
    exact ⟨δ, (hJIff δ).mpr ⟨hδ1, hEx⟩, hγδ⟩
  have hEXEqK : oca_evalNice DX τXAnt (genericSet Pα K) = EX := by
    rw [← hEXEqG]; ext k; rw [mem_oca_evalNice, mem_oca_evalNice]
    refine and_congr_right fun hk => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset]
    exact ⟨fun h => h.1, fun h => ⟨h, hτXInα k hk t ht⟩⟩
  have hBEqK : oca_evalNice DB τBAnt (genericSet Pα K) = B := by
    rw [← hBEqG]; ext k; rw [mem_oca_evalNice, mem_oca_evalNice]
    refine and_congr_right fun hk => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset]
    exact ⟨fun h => h.1, fun h => ⟨h, hτBInα k hk t ht⟩⟩
  have hJClique : ∀ δ₁ ∈ J, ∀ δ₂ ∈ J, δ₁ ≠ δ₂ →
      apply xEnum δ₁ ≠ apply xEnum δ₂ ∧ OCAOpenPair B (apply xEnum δ₁) (apply xEnum δ₂) := by
    intro δ₁ hδ₁ δ₂ hδ₂ hNe
    obtain ⟨hδ₁1, ξ₁, hξ₁H', hξ₁U, hδ₁S⟩ := (hJIff δ₁).mp hδ₁
    obtain ⟨hδ₂1, ξ₂, hξ₂H', hξ₂U, hδ₂S⟩ := (hJIff δ₂).mp hδ₂
    exact oca_final_J_clique M hBookM hBookFunc hα2 hτX hτB hgUIn hGoodα hK hp₁K hxFunc hEXIff
      hEXEqK hBEqK ZFSet.sep_subset hH'Dir hδ₁1 hδ₂1 hNe hξ₁H' hξ₂H' hξ₁U hξ₂U hδ₁S hδ₂S
  exact oca_final_build_H h1EqG hXMG hxM hxFunc hxRan hJMG ZFSet.sep_subset hJUnb hJClique

/-! #### Piece 4.6: Model 8 (`OCA(ℵ₁) + MA(ℵ₁) + 𝔠 = ℵ₂ + ¬ExistsNSVTower`) & Full ZFC Independence
-/

/-- **Model 8 (`Con(ZFC + OCA(ℵ₁) + MA(ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ¬ExistsNSVTower)`):**
forcing over `L ⊨ GCH` with the length-`ω₂` finite-support ccc iteration `fsIterPoset` using the
simultaneous `MA(ℵ₁) + OCA(ℵ₁)` bookkeeping (`oca_build_bookkeeping`, ZERO proper forcing!) yields
a countable transitive model of ZFC deciding all 18 tracked set-theoretic axioms:
- True (7): `OCA(ℵ₁)`, `MA(ℵ₁)`, `MA(σ-centred)`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔱 = 𝔠`, `𝔭 = 𝔠`.
- False (11): `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔰 = ℵ₁`, `♢`,
  binary Souslin tree, `♣*`, and `ExistsNSVTowerIn` (by internal NSV Theorem 1.1). -/
theorem exists_ctm_model8_oca_aleph1_ma_aleph1 :
    ∃ M₈ : CTM.{u},
      OCAAleph1In M₈.carrier ∧
      MartinAxiomAleph1In M₈.carrier ∧
      ContinuumEqAleph2In M₈.carrier ∧
      ¬ ContinuumGtAleph2In M₈.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M₈.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₈.carrier ∧
      PowerAleph1EqContinuumIn M₈.carrier ∧
      ¬ CHIn M₈.carrier ∧
      ¬ BoundingNumberEqAleph1In M₈.carrier ∧
      ¬ TowerNumberEqAleph1In M₈.carrier ∧
      TowerNumberEqContinuumIn M₈.carrier ∧
      ¬ SplittingNumberEqAleph1In M₈.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M₈.carrier ∧
      MartinAxiomSigmaCentredIn M₈.carrier ∧
      ¬ DiamondIn M₈.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₈.carrier ∧
      ¬ ClubGuessingStarIn M₈.carrier ∧
      ¬ ExistsNSVTowerIn M₈.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨eFin, heFinM, heFinF, heFin0, heFinSurj, book, hBookM, hBookFunc, hMaHit, hOcaHit⟩ :=
    oca_build_bookkeeping (M := M₀.carrier) hGCH
  let P₂ := fsIterPoset M₀.carrier book hBookM hBookFunc (aleph2In M₀.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₀.carrier P₂ :=
    fsIter_hasCCC M₀ hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hPInj : HasInjectionIn M₀.carrier P₂.P (aleph2In M₀.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₀.carrier)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let M₈ := M₀.extend P₂ hG
  have : TransitiveModel M₈.carrier := M₈.model
  have hOCA : OCAAleph1In M₈.carrier :=
    oca_fsIter_satisfies_OCAAleph1In M₀ hGCH heFinM heFinF heFin0 heFinSurj hBookM hBookFunc
      hOcaHit hG
  have hMA : MartinAxiomAleph1In M₈.carrier :=
    fsIter_satisfies_MA_aleph1 M₀ hBookM hBookFunc hMaHit hG
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₈.carrier :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In M₈.carrier :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotS1 : ¬ SplittingNumberEqAleph1In M₈.carrier :=
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn M₈.carrier :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn M₈.carrier :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn M₈.carrier := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn M₈.carrier (aleph2In M₈.carrier)
      (TransitiveModel.powersetIn M₈.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  obtain ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ P₂ hCCC₂ hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In M₈.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn M₈.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC : TowerNumberEqContinuumIn M₈.carrier :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  have hMASC : MartinAxiomSigmaCentredIn M₈.carrier :=
    martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  have hPC : PseudoIntersectionNumberEqContinuumIn M₈.carrier :=
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC
  have hNotNSV : ¬ ExistsNSVTowerIn M₈.carrier :=
    ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn hOCA hMA
  exact ⟨M₈, hOCA, hMA, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hNotCH, hNotB1, hNotT1, hTC, hNotS1, hPC, hMASC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hNotST, hNotClub, hNotNSV⟩

/-- `ZFC` does not prove `existsNSVTowerSentence` (witnessed by Model 8). -/
theorem not_provable_zfc_existsNSVTower :
    ¬ Provable zfcTheory existsNSVTowerSentence := by
  apply not_provable_zfc_of_ctm
  obtain ⟨M, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
    exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
  exact ⟨M, fun hSat => hNotNSV (satisfies_existsNSVTowerSentence.mp hSat)⟩

/-- **Full Syntactic ZFC Independence of `existsNSVTowerSentence`:** neither
`existsNSVTowerSentence`
nor its negation is provable in `ZFC` (witnessed by Model 6 and Model 8). -/
theorem existsNSVTower_independent_of_zfc :
    ¬ Provable zfcTheory existsNSVTowerSentence ∧
    ¬ Provable zfcTheory (.not existsNSVTowerSentence) :=
  ⟨not_provable_zfc_existsNSVTower, not_provable_zfc_not_existsNSVTower⟩

/-- `ZFC` does not refute `ocaAleph1Sentence` (witnessed by Model 8). -/
theorem not_provable_zfc_not_ocaAleph1 :
    ¬ Provable zfcTheory (.not ocaAleph1Sentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, hOCA, _⟩ := exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
  exact ⟨M, satisfies_ocaAleph1Sentence.mpr hOCA⟩

/-- **Full Syntactic ZFC Independence of `ocaAleph1Sentence`:** neither `ocaAleph1Sentence` nor its
negation is provable in `ZFC` (witnessed by Model 6 and Model 8). -/
theorem ocaAleph1_independent_of_zfc :
    ¬ Provable zfcTheory ocaAleph1Sentence ∧
    ¬ Provable zfcTheory (.not ocaAleph1Sentence) :=
  ⟨not_provable_zfc_ocaAleph1, not_provable_zfc_not_ocaAleph1⟩

end Part4Model8

end TopologyByExample.Forcing
