/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.CriticalPoint

/-!
# Restriction of the ultrafilter to a smaller ordinal

For `λ₀ ⊆ λ` the image of the ultrafilter on `P_κ(λ)` under `x ↦ x ∩ λ₀` is a normal fine
`κ`-complete ultrafilter on `P_κ(λ₀)`. It is described by the embedding of the larger ultrapower.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The projection function `x ↦ x ∩ lam₀` from `P_κ(λ)^M` to `P_κ(λ₀)^M`. -/
def projUltFun {κ lam lam₀ : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) :
    UltFun M κ lam := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let g := ZFSet.sep (fun p => ∃ x ∈ P, ∃ y ∈ P₀, p = ZFSet.pair x y ∧ y = x ∩ lam₀)
    (ZFSet.prod P P₀)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=P₀, 3=lam₀`
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          (∀ z ∈ y, z ∈ x ∧ z ∈ ρ 3) ∧ (∀ z ∈ x, z ∈ ρ 3 → z ∈ y)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
            (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, P₀, lam₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hPM hP₀M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun x => and_congr_right fun _ =>
      exists_congr fun y => and_congr_right fun _ => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]; exact ⟨h1 z, fun ⟨h1', h2'⟩ => h2 z h1' h2'⟩
    · intro heq; rw [heq]; exact ⟨fun z hz => ZFSet.mem_inter.mp hz,
        fun z h1 h2 => ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩
  have hgFunc : ZFSet.IsFunc P P₀ g := by
    refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
    obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
    have hInterM : x ∩ lam₀ ∈ M := TransitiveModel.inter_mem hxM hlam₀M
    have hInterP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
      ⟨hInterM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
        hasInjectionIn_trans hInterM hxM (TransitiveModel.trans hκM hγκ)
          (hasInjectionIn_of_subset hInterM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
    refine ⟨x ∩ lam₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hInterP₀⟩,
      x, hxP, x ∩ lam₀, hInterP₀, rfl, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hyEq⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hyEq
  exact ⟨g, hgM, isFunction_of_isFunc hgFunc, dom_eq_of_isFunc hgFunc⟩

theorem apply_projUltFun {κ lam lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hx : x ∈ pKappaLambdaIn M κ lam) :
    apply (projUltFun (M := M) hκM hlamM hlam₀M).val x = x ∩ lam₀ := by
  have hp := pair_apply_mem (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
    (by rw [(projUltFun (M := M) hκM hlamM hlam₀M).property.2.2]; exact hx)
  dsimp only [projUltFun] at hp
  obtain ⟨_, _, _, _, _, hpeq, hyEq⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  exact hyEq

/-- `ultCollapse ⟦projUltFun⟧ = j_U '' lam₀`. -/
theorem mem_ultCollapse_projUltFun {κ lam lam₀ U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {w : ZFSet.{u}} :
    w ∈ ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M)) ↔
      ∃ α ∈ lam₀, w = ultrapowerEmb M hκM hWκ hlamM hU α := by
  rw [mem_ultCollapse]
  constructor
  · rintro ⟨z, hz, rfl⟩
    induction z using Quotient.inductionOn with
    | _ g =>
      have hAU : ultMemSet M κ lam g.val (projUltFun hκM hlamM hlam₀M).val ∈ U := hz
      have hInId : ultMemSet M κ lam g.val (idUltFun hκM hlamM).val ∈ U := by
        refine hU.mem_of_superset hκM hlamM hAU
          (ultMemSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
            (idUltFun hκM hlamM).property.1 (idUltFun hκM hlamM).property.2.1
            (idUltFun hκM hlamM).property.2.2) ZFSet.sep_subset fun x hx => ?_
        obtain ⟨hxP, hmem⟩ := ZFSet.mem_sep.mp hx
        rw [apply_projUltFun hκM hlamM hlam₀M hxP, ZFSet.mem_inter] at hmem
        exact ZFSet.mem_sep.mpr ⟨hxP, by rw [apply_idUltFun hκM hlamM hxP]; exact hmem.1⟩
      have hwId : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) g) ∈
          ultCollapse hκM hWκ hlamM hU
            (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM)) :=
        (ultCollapse_mem_iff hκM hWκ hlamM hU).mpr hInId
      obtain ⟨α, hαlam, hαEq⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hwId
      have hαM := TransitiveModel.trans hlamM hαlam
      have hQEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
          Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM) :=
        ultCollapse_injective hκM hWκ hlamM hU
          (hαEq.trans (ultrapowerEmb_eq hκM hWκ hlamM hU hαM))
      have hEqU : ultEqSet M κ lam g.val (constUltFun hκM hlamM hαM).val ∈ U :=
        Quotient.exact hQEq
      obtain ⟨x, hx⟩ := hU.nonempty_of_mem (hU.inter_mem _ hAU _ hEqU)
      obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hxP, hmem⟩ := ZFSet.mem_sep.mp hx1
      have happ := (ZFSet.mem_sep.mp hx2).2
      rw [constUltFun, apply_mkConstFunc hxP] at happ
      rw [apply_projUltFun hκM hlamM hlam₀M hxP, happ, ZFSet.mem_inter] at hmem
      exact ⟨α, hmem.2, hαEq⟩
  · rintro ⟨α, hαlam₀, rfl⟩
    have hαM := TransitiveModel.trans hlam₀M hαlam₀
    refine ⟨Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM), ?_,
      (ultrapowerEmb_eq hκM hWκ hlamM hU hαM).symm⟩
    have hEq : ultMemSet M κ lam (constUltFun hκM hlamM hαM).val
        (projUltFun hκM hlamM hlam₀M).val =
        ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M κ lam) := by
      ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
      refine and_congr_right fun hxP => ?_
      rw [apply_mkConstFunc hxP, apply_projUltFun hκM hlamM hlam₀M hxP, ZFSet.mem_inter,
        and_iff_left hαlam₀]
    change ultMemSet M κ lam (constUltFun hκM hlamM hαM).val
      (projUltFun hκM hlamM hlam₀M).val ∈ U
    rw [hEq]
    exact hU.fine α (hsub hαlam₀)

/-- The restricted ultrafilter `U₀ = { A ∈ 𝒫^M(P_κ(λ₀)^M) | { x ∈ P_κ(λ)^M | x ∩ λ₀ ∈ A } ∈ U }`. -/
def restrictedUltrafilter (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ lam U lam₀ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A => ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ U)
    (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₀))

theorem mem_restrictedUltrafilter {κ lam U lam₀ A : ZFSet.{u}} :
    A ∈ restrictedUltrafilter M κ lam U lam₀ ↔
      A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₀) ∧
      ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ U := by
  unfold restrictedUltrafilter; rw [ZFSet.mem_sep]

/-- Characterization of `U₀` via the ultrapower embedding:
`A ∈ U₀ ↔ A ∈ 𝒫^M(P_κ(λ₀)^M) ∧ j_U '' λ₀ ∈ j_U A`. -/
theorem mem_restrictedUltrafilter_iff_jImage {κ lam U lam₀ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAP : A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₀)) :
    A ∈ restrictedUltrafilter M κ lam U lam₀ ↔
      ultCollapse hκM hWκ hlamM hU
        (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M)) ∈
      ultrapowerEmb M hκM hWκ hlamM hU A := by
  have hAM := ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlam₀M)).mp hAP).1
  rw [mem_restrictedUltrafilter, and_iff_right hAP,
    ultrapowerEmb_eq hκM hWκ hlamM hU hAM, ultCollapse_mem_iff hκM hWκ hlamM hU]
  change ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ U ↔
    ultMemSet M κ lam (projUltFun hκM hlamM hlam₀M).val (constUltFun hκM hlamM hAM).val ∈ U
  have hEq : ultMemSet M κ lam (projUltFun hκM hlamM hlam₀M).val (constUltFun hκM hlamM hAM).val =
      ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) := by
    ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
    refine and_congr_right fun hxP => ?_
    rw [apply_projUltFun hκM hlamM hlam₀M hxP, apply_mkConstFunc hxP]
  rw [hEq]

theorem restrictedUltrafilter_mem {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    restrictedUltrafilter M κ lam U lam₀ ∈ M := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM : pr ∈ M := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=U, 2=P, 3=pr`
      ∃ B ∈ ρ 1, ∀ x ∈ ρ 2, x ∈ B ↔ ∃ y ∈ ρ 0, ZFSet.pair x y ∈ ρ 3) :=
    PureDelta0.bex 1 (PureDelta0.ball 3
      ((PureDelta0.mem 0 1).iff (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 6))))
  have hD1 := hRaw.toDefinable1 (M := M) [U, P, pr] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact hU.mem
    · exact hPM
    · exact hprM)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.powersetIn_mem hP₀M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hChar : ∀ x ∈ P, (∃ y ∈ ρ 0, ZFSet.pair x y ∈ pr) ↔ x ∩ lam₀ ∈ ρ 0 := fun x hxP => by
    constructor
    · rintro ⟨y, hy, hxy⟩
      have hyEq : y = x ∩ lam₀ :=
        (apply_eq_of_mem (projUltFun hκM hlamM hlam₀M).property.2.1 hxy).symm.trans
          (apply_projUltFun hκM hlamM hlam₀M hxP)
      exact hyEq ▸ hy
    · intro hmem
      refine ⟨x ∩ lam₀, hmem, ?_⟩
      rw [← apply_projUltFun hκM hlamM hlam₀M hxP]
      exact pair_apply_mem (projUltFun hκM hlamM hlam₀M).property.2.1
        (by rw [(projUltFun hκM hlamM hlam₀M).property.2.2]; exact hxP)
  constructor
  · rintro ⟨B, hBU, hBiff⟩
    have hBEq : B = ZFSet.sep (fun x => x ∩ lam₀ ∈ ρ 0) P := by
      have hBsub := (hU.mem_subset_pKappaLambda hκM hlamM hBU).2
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hxB => ⟨hBsub hxB, (hChar x (hBsub hxB)).mp ((hBiff x (hBsub hxB)).mp hxB)⟩,
        fun ⟨hxP, hm⟩ => (hBiff x hxP).mpr ((hChar x hxP).mpr hm)⟩
    exact hBEq ▸ hBU
  · intro hSepU
    exact ⟨ZFSet.sep (fun x => x ∩ lam₀ ∈ ρ 0) P, hSepU, fun x hxP => by
      rw [ZFSet.mem_sep, and_iff_right hxP, hChar x hxP]⟩

private theorem restrictedUltrafilter_pull_mem {κ lam lam₀ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hAM : A ∈ M) :
    ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ M := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
    PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
  have hD1 := hRaw.toDefinable1 (M := M) [A, pr] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P =
      ZFSet.sep (fun x => ∃ y ∈ A, ZFSet.pair x y ∈ pr) P := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun hxP => ?_
    constructor
    · intro hmem; refine ⟨x ∩ lam₀, hmem, ?_⟩
      rw [← apply_projUltFun hκM hlamM hlam₀M hxP]
      exact pair_apply_mem hprFn (by rw [hprDom]; exact hxP)
    · rintro ⟨y, hy, hxy⟩
      have hyEq : y = x ∩ lam₀ :=
        (apply_eq_of_mem hprFn hxy).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
      exact hyEq ▸ hy
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hPM

private theorem restrictedUltrafilter_kappa_complete {κ lam U lam₀ γ g : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hγκ : γ ∈ κ) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc γ (restrictedUltrafilter M κ lam U lam₀) g) :
    ZFSet.sep (fun y => ∀ ξ ∈ γ, y ∈ apply g ξ) (pKappaLambdaIn M κ lam₀) ∈
      restrictedUltrafilter M κ lam U lam₀ := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hγM := TransitiveModel.trans hκM hγκ
  let g' := ZFSet.sep (fun p => ∃ ξ ∈ γ, ∃ B ∈ U, p = ZFSet.pair ξ B ∧
      ∀ x ∈ P, x ∈ B ↔ ∃ A ∈ ran g, ZFSet.pair ξ A ∈ g ∧ ∃ y ∈ A, ZFSet.pair x y ∈ pr)
    (ZFSet.prod γ U)
  have hg'M : g' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=γ, 2=U, 3=P, 4=g, 5=pr`
        ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
          ∀ x ∈ ρ 3, x ∈ B ↔ ∃ A ∈ ran (ρ 4), ZFSet.pair ξ A ∈ ρ 4 ∧
            ∃ y ∈ A, ZFSet.pair x y ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff
              (PureDelta0.bex_ran 7
                ((PureDelta0.pair_mem 3 0 8).and
                  (PureDelta0.bex 0 (PureDelta0.pair_mem 2 0 10))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [γ, U, P, g, pr] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hγM
      · exact hU.mem
      · exact hPM
      · exact hgM
      · exact hprM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hγM hU.mem)
  have hg'Func : ZFSet.IsFunc γ U g' := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hAU₀ := apply_mem_codomain hgFunc hξ
    have hBU := (mem_restrictedUltrafilter.mp hAU₀).2
    have hgFn := isFunction_of_isFunc hgFunc
    have hgDom := dom_eq_of_isFunc hgFunc
    have hChar : ∀ x ∈ P,
        (∃ A ∈ ran g, ZFSet.pair ξ A ∈ g ∧ ∃ y ∈ A, ZFSet.pair x y ∈ pr) ↔
        x ∩ lam₀ ∈ apply g ξ := fun x hxP => by
      constructor
      · rintro ⟨A, _, hξA, y, hyA, hxy⟩
        have hAEq : A = apply g ξ := (apply_eq_of_mem hgFn hξA).symm
        have hyEq : y = x ∩ lam₀ :=
          (apply_eq_of_mem hprFn hxy).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
        exact hAEq ▸ hyEq ▸ hyA
      · intro hmem
        have hξA := pair_apply_mem hgFn (hgDom.symm ▸ hξ)
        refine ⟨apply g ξ, mem_ran.mpr ⟨ξ, hξA⟩, hξA, x ∩ lam₀, hmem, ?_⟩
        rw [← apply_projUltFun hκM hlamM hlam₀M hxP]
        exact pair_apply_mem hprFn (by rw [hprDom]; exact hxP)
    refine ⟨ZFSet.sep (fun x => x ∩ lam₀ ∈ apply g ξ) P,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hBU⟩, ξ, hξ, _, hBU, rfl,
        fun x hxP => by rw [ZFSet.mem_sep, and_iff_right hxP, hChar x hxP]⟩,
      fun B' hB' => ?_⟩
    obtain ⟨_, _, _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hBsub := (hU.mem_subset_pKappaLambda hκM hlamM hB''U).2
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => ⟨hBsub hx, (hChar x (hBsub hx)).mp ((hiff x (hBsub hx)).mp hx)⟩,
      fun ⟨hxP, hm⟩ => (hiff x hxP).mpr ((hChar x hxP).mpr hm)⟩
  have hInterU := hU.kappa_complete γ hγκ g' hg'M hg'Func
  have hSepM : ZFSet.sep (fun y => ∀ ξ ∈ γ, y ∈ apply g ξ) P₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ ξ ∈ ρ 1, ∀ A ∈ ran (ρ 2), ZFSet.pair ξ A ∈ ρ 2 → ρ 0 ∈ A) :=
      PureDelta0.ball 1 (PureDelta0.ball_ran 3
        ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 2 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [γ, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hP₀M
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    have hgFn := isFunction_of_isFunc hgFunc
    have hgDom := dom_eq_of_isFunc hgFunc
    exact ⟨fun h => h (apply g ξ) (mem_ran.mpr ⟨ξ, pair_apply_mem hgFn (hgDom.symm ▸ hξ)⟩)
        (pair_apply_mem hgFn (hgDom.symm ▸ hξ)),
      fun h A _ hξA => (apply_eq_of_mem hgFn hξA).symm ▸ h⟩
  refine mem_restrictedUltrafilter.mpr
    ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hSepM, ZFSet.sep_subset⟩, ?_⟩
  refine hU.mem_of_superset hκM hlamM hInterU
    (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hSepM) ZFSet.sep_subset fun x hx => ?_
  obtain ⟨hxP, hall⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨hxM, _, γ', hγ'κ, hxγ'⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
  have hIM := TransitiveModel.inter_mem hxM hlam₀M
  have hIP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
    ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ', hγ'κ,
      hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγ'κ)
        (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ'⟩
  refine ZFSet.mem_sep.mpr ⟨hxP, ZFSet.mem_sep.mpr ⟨hIP₀, fun ξ hξ => ?_⟩⟩
  have hpg' := pair_apply_mem (isFunction_of_isFunc hg'Func)
    ((dom_eq_of_isFunc hg'Func).symm ▸ hξ)
  obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpg'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨A, _, hξA, y, hyA, hxy⟩ := (hiff x hxP).mp (hall ξ hξ)
  have hAEq : A = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξA).symm
  have hyEq : y = x ∩ lam₀ :=
    (apply_eq_of_mem hprFn hxy).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
  exact hAEq ▸ hyEq ▸ hyA

private theorem restrictedUltrafilter_normal {κ lam U lam₀ A g : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAU₀ : A ∈ restrictedUltrafilter M κ lam U lam₀)
    (hgM : g ∈ M) (hgFunc : ZFSet.IsFunc A lam₀ g)
    (hreg : ∀ y ∈ A, apply g y ∈ y) :
    ∃ α ∈ lam₀, ZFSet.sep (fun y => apply g y = α) A ∈ restrictedUltrafilter M κ lam U lam₀ := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hAP₀ := (mem_restrictedUltrafilter.mp hAU₀).1
  have hAM := ((TransitiveModel.mem_powersetIn hP₀M).mp hAP₀).1
  have hA'U := (mem_restrictedUltrafilter.mp hAU₀).2
  let A' := ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P
  have hA'M : A' ∈ M := restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hAM
  let g' := compFunc A' A lam (restrict pr A') g
  have hg'M : g' ∈ M := compFunc_mem hA'M hAM hlamM (restrict_mem hprM hA'M) hgM
  have hprA'Func : ZFSet.IsFunc A' A (restrict pr A') := by
    refine ⟨fun p hp => ?_, fun x hxA' => ?_⟩
    · obtain ⟨hprp, x, hxA', y, rfl⟩ := mem_restrict.mp hp
      have hxP := (ZFSet.mem_sep.mp hxA').1
      have hyEq : y = x ∩ lam₀ :=
        (apply_eq_of_mem hprFn hprp).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
      exact ZFSet.pair_mem_prod.mpr ⟨hxA', hyEq ▸ (ZFSet.mem_sep.mp hxA').2⟩
    · have hxP := (ZFSet.mem_sep.mp hxA').1
      refine ⟨x ∩ lam₀, pair_mem_restrict.mpr
        ⟨apply_projUltFun hκM hlamM hlam₀M hxP ▸ pair_apply_mem hprFn (by rw [hprDom]; exact hxP),
          hxA'⟩, fun y hy =>
        (apply_eq_of_mem hprFn (pair_mem_restrict.mp hy).1).symm.trans
          (apply_projUltFun hκM hlamM hlam₀M hxP)⟩
  have hgFuncLam : ZFSet.IsFunc A lam g :=
    ⟨fun p hp => by
      obtain ⟨y, hyA, α, hα, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hyA, hsub hα⟩, hgFunc.2⟩
  have hg'Func : ZFSet.IsFunc A' lam g' := isFunc_compFunc hprA'Func hgFuncLam
  have hg'App : ∀ x ∈ A', apply g' x = apply g (x ∩ lam₀) := fun x hxA' => by
    have hxP := (ZFSet.mem_sep.mp hxA').1
    have hxA := (ZFSet.mem_sep.mp hxA').2
    refine apply_eq_of_mem (isFunction_of_isFunc hg'Func) (pair_mem_compFunc.mpr
      ⟨hxA', hsub (apply_mem_codomain hgFunc hxA), x ∩ lam₀, hxA,
        pair_mem_restrict.mpr ⟨apply_projUltFun hκM hlamM hlam₀M hxP ▸
          pair_apply_mem hprFn (by rw [hprDom]; exact hxP), hxA'⟩,
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hxA)⟩)
  have hreg' : ∀ x ∈ A', apply g' x ∈ x := fun x hxA' => by
    rw [hg'App x hxA']
    exact (ZFSet.mem_inter.mp (hreg (x ∩ lam₀) (ZFSet.mem_sep.mp hxA').2)).1
  obtain ⟨α, hαlam, hCU⟩ := hU.normal A' hA'U g' hg'M hg'Func hreg'
  obtain ⟨x₀, hx₀C⟩ := hU.nonempty_of_mem hCU
  obtain ⟨hx₀A', hx₀Eq⟩ := ZFSet.mem_sep.mp hx₀C
  have hαlam₀ : α ∈ lam₀ := by
    rw [← hx₀Eq, hg'App x₀ hx₀A']
    exact apply_mem_codomain hgFunc (ZFSet.mem_sep.mp hx₀A').2
  have hαM := TransitiveModel.trans hlam₀M hαlam₀
  have hFiberM : ZFSet.sep (fun y => apply g y = α) A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      PureDelta0.pair_mem 0 1 2
    have hD1 := hRaw.toDefinable1 (M := M) [α, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    have hEq : ZFSet.sep (fun y => apply g y = α) A =
        ZFSet.sep (fun y => ZFSet.pair y α ∈ g) A := by
      ext y; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun hyA => ?_
      exact ⟨fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hyA),
        fun h => apply_eq_of_mem (isFunction_of_isFunc hgFunc) h⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM
  refine ⟨α, hαlam₀, mem_restrictedUltrafilter.mpr
    ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr
      ⟨hFiberM, fun y hy => ((TransitiveModel.mem_powersetIn hP₀M).mp hAP₀).2
        (ZFSet.mem_sep.mp hy).1⟩, ?_⟩⟩
  refine hU.mem_of_superset hκM hlamM hCU
    (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hFiberM) ZFSet.sep_subset fun x hxC => ?_
  obtain ⟨hxA', happ⟩ := ZFSet.mem_sep.mp hxC
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hxA').1,
    ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hxA').2, (hg'App x hxA').symm.trans happ⟩⟩

/-- The restricted ultrafilter `U₀` is a normal, fine, `κ`-complete ultrafilter on `P_κ(λ₀)^M`. -/
theorem isNormalFineKappaCompleteUltrafilterIn_restricted {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    IsNormalFineKappaCompleteUltrafilterIn M κ lam₀ (restrictedUltrafilter M κ lam U lam₀) := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  refine
    { mem := restrictedUltrafilter_mem hκM hlamM hlam₀M hU
      subset_powerset := fun A hA => (mem_restrictedUltrafilter.mp hA).1
      empty_notMem := fun h0 => by
        have h := (mem_restrictedUltrafilter.mp h0).2
        have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ (∅ : ZFSet.{u})) P = ∅ := by ext x; simp only [
            ZFSet.notMem_empty, ZFSet.mem_sep, and_false]
        exact hU.empty_notMem (hEq ▸ h)
      top_mem := mem_restrictedUltrafilter.mpr
        ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hP₀M, fun _ h => h⟩, by
          have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ P₀) P = P := by
            ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]; intro hxP
            obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
            have hIM := TransitiveModel.inter_mem hxM hlam₀M
            exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2,
              γ, hγκ, hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
                (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
          rw [hEq]; exact hU.top_mem⟩
      upward := fun A hA B hB hAB => mem_restrictedUltrafilter.mpr ⟨hB, by
        have hBM := ((TransitiveModel.mem_powersetIn hP₀M).mp hB).1
        exact hU.mem_of_superset hκM hlamM (mem_restrictedUltrafilter.mp hA).2
          (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hBM) ZFSet.sep_subset fun x hx =>
            ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hx).1, hAB (ZFSet.mem_sep.mp hx).2⟩⟩
      inter_mem := fun A hA B hB => mem_restrictedUltrafilter.mpr
        ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr
          ⟨TransitiveModel.inter_mem
            ((TransitiveModel.mem_powersetIn hP₀M).mp (mem_restrictedUltrafilter.mp hA).1).1
            ((TransitiveModel.mem_powersetIn hP₀M).mp (mem_restrictedUltrafilter.mp hB).1).1,
           fun z hz => ((TransitiveModel.mem_powersetIn hP₀M).mp
             (mem_restrictedUltrafilter.mp hA).1).2 (ZFSet.mem_inter.mp hz).1⟩, by
          have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ A ∩ B) P =
              ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P ∩ ZFSet.sep (fun x => x ∩ lam₀ ∈ B) P := by
            ext x; simp only [ZFSet.mem_sep, ZFSet.mem_inter]; tauto
          rw [hEq]
          exact hU.inter_mem _ (mem_restrictedUltrafilter.mp hA).2
            _ (mem_restrictedUltrafilter.mp hB).2⟩
      ultra := fun A hA => by
        have hAM := ((TransitiveModel.mem_powersetIn hP₀M).mp hA).1
        rcases hU.ultra (ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P)
          ((TransitiveModel.mem_powersetIn hPM).mpr
            ⟨restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hAM, ZFSet.sep_subset⟩) with
          h1 | h2
        · exact Or.inl (mem_restrictedUltrafilter.mpr ⟨hA, h1⟩)
        · right
          refine mem_restrictedUltrafilter.mpr
            ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr
              ⟨TransitiveModel.sdiff_mem hP₀M hAM, fun _ h => (ZFSet.mem_sdiff.mp h).1⟩, ?_⟩
          refine hU.mem_of_superset hκM hlamM h2
            (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M
              (TransitiveModel.sdiff_mem hP₀M hAM)) ZFSet.sep_subset fun x hx => ?_
          obtain ⟨hxP, hnot⟩ := ZFSet.mem_sdiff.mp hx
          obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
          have hIM := TransitiveModel.inter_mem hxM hlam₀M
          have hIP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
            ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
              hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
                (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
          exact ZFSet.mem_sep.mpr ⟨hxP, ZFSet.mem_sdiff.mpr
            ⟨hIP₀, fun hmem => hnot (ZFSet.mem_sep.mpr ⟨hxP, hmem⟩)⟩⟩
      fine := fun α hα => by
        have hαM := TransitiveModel.trans hlam₀M hα
        have hSepM : ZFSet.sep (fun y => α ∈ y) P₀ ∈ M := by
          have hD1 := (PureDelta0.mem 1 0).toDefinable1 (M := M) [α] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hαM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hP₀M
        refine mem_restrictedUltrafilter.mpr
          ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hSepM, ZFSet.sep_subset⟩, ?_⟩
        refine hU.mem_of_superset hκM hlamM (hU.fine α (hsub hα))
          (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hSepM) ZFSet.sep_subset fun x hx => ?_
        obtain ⟨hxP, hαx⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
        have hIM := TransitiveModel.inter_mem hxM hlam₀M
        have hIP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
          ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
            hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
              (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
        exact ZFSet.mem_sep.mpr ⟨hxP, ZFSet.mem_sep.mpr ⟨hIP₀, ZFSet.mem_inter.mpr ⟨hαx, hα⟩⟩⟩
      kappa_complete := fun γ hγκ g hgM hgFunc =>
        restrictedUltrafilter_kappa_complete hκM hlamM hlam₀M hU hγκ hgM hgFunc
      normal := fun A hAU₀ g hgM hgFunc hreg =>
        restrictedUltrafilter_normal hκM hlamM hlam₀M hsub hU hAU₀ hgM hgFunc hreg }

end TopologyByExample.Forcing
