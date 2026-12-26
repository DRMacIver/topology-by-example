/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Closure
public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Restricted

/-!
# The factor embedding between two ultrapowers

The ultrapower by the restricted ultrafilter embeds elementarily into the ultrapower by the given
one, and the embeddings of the model commute with this map.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Pullback of a function `g ∈ UltFun M κ lam₀` along `x ↦ x ∩ lam₀` into `UltFun M κ lam`. -/
def pullbackUltFun {κ lam lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (g : UltFun M κ lam₀) : UltFun M κ lam := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hprFunc : ZFSet.IsFunc P P₀ pr := by
    refine ⟨fun p hp => ?_, fun x hxP => ?_⟩
    · dsimp only [pr, projUltFun] at hp; exact ZFSet.sep_subset hp
    · refine ⟨apply pr x, pair_apply_mem hprFn (by rw [hprDom]; exact hxP),
        fun y hy => (apply_eq_of_mem hprFn hy).symm⟩
  have hgFunc : ZFSet.IsFunc P₀ (ran g.val) g.val := by
    refine ⟨fun p hp => ?_, fun a ha => ?_⟩
    · obtain ⟨a, b, rfl⟩ := g.property.2.1.1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨by
          change a ∈ pKappaLambdaIn M κ lam₀; rw [← g.property.2.2]; exact mem_dom.mpr ⟨b, hp⟩,
        mem_ran.mpr ⟨a, hp⟩⟩
    · exact ⟨apply g.val a, pair_apply_mem g.property.2.1 (g.property.2.2.symm ▸ ha),
        fun b hb => (apply_eq_of_mem g.property.2.1 hb).symm⟩
  let f := compFunc P P₀ (ran g.val) pr g.val
  have hfM : f ∈ M := compFunc_mem hPM hP₀M (ran_mem g.property.1) hprM g.property.1
  have hfFunc : ZFSet.IsFunc P (ran g.val) f := isFunc_compFunc hprFunc hgFunc
  exact ⟨f, hfM, isFunction_of_isFunc hfFunc, dom_eq_of_isFunc hfFunc⟩

theorem apply_pullbackUltFun {κ lam lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (g : UltFun M κ lam₀) (hx : x ∈ pKappaLambdaIn M κ lam) :
    apply (pullbackUltFun hκM hlamM hlam₀M g).val x = apply g.val (x ∩ lam₀) := by
  have hx0 : x ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
    obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hx
    have hIM := TransitiveModel.inter_mem hxM hlam₀M
    exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
      hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
        (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
  have hprp : ZFSet.pair x (x ∩ lam₀) ∈ (projUltFun (M := M) hκM hlamM hlam₀M).val := by
    rw [← apply_projUltFun hκM hlamM hlam₀M hx]
    exact pair_apply_mem (projUltFun hκM hlamM hlam₀M).property.2.1
      (by rw [(projUltFun hκM hlamM hlam₀M).property.2.2]; exact hx)
  have hgp : ZFSet.pair (x ∩ lam₀) (apply g.val (x ∩ lam₀)) ∈ g.val :=
    pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hx0)
  have hmem : ZFSet.pair x (apply g.val (x ∩ lam₀)) ∈ (pullbackUltFun hκM hlamM hlam₀M g).val := by
    dsimp only [pullbackUltFun]
    exact pair_mem_compFunc.mpr ⟨hx, mem_ran.mpr ⟨_, hgp⟩, x ∩ lam₀, hx0, hprp, hgp⟩
  exact apply_eq_of_mem (pullbackUltFun hκM hlamM hlam₀M g).property.2.1 hmem

open Classical in
/-- The natural factor embedding `k : N_{U₀} → N_U` sending `ultCollapse_{U₀} ⟦g⟧` to
`ultCollapse_U ⟦g ∘ proj⟧`. -/
def factorEmb (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (x : ZFSet.{u}) : ZFSet.{u} :=
  let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
  if hx : x ∈ ultrapowerCarrier M hκM hWκ hlam₀M hU₀ then
    ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU)
        (pullbackUltFun hκM hlamM hlam₀M (Quotient.out (Classical.choose hx))))
  else ∅

theorem factorEmb_ultCollapse {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (g : UltFun M κ lam₀) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU
      (ultCollapse hκM hWκ hlam₀M hU₀ (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g)) =
    ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (pullbackUltFun hκM hlamM hlam₀M g)) := by
  classical
  intro hU₀
  set x := ultCollapse hκM hWκ hlam₀M hU₀ (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g)
  have hx : x ∈ ultrapowerCarrier M hκM hWκ hlam₀M hU₀ := ⟨_, rfl⟩
  simp only [factorEmb, hx, ↓reduceDIte]
  let g' := Quotient.out (Classical.choose hx)
  have hQEq : Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g' =
      Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g :=
    ultCollapse_injective hκM hWκ hlam₀M hU₀
      ((congrArg (ultCollapse hκM hWκ hlam₀M hU₀) (Quotient.out_eq _)).trans
        (Classical.choose_spec hx))
  have hEqU₀ : ultEqSet M κ lam₀ g'.val g.val ∈ restrictedUltrafilter M κ lam U lam₀ :=
    Quotient.exact hQEq
  have hPullU := (mem_restrictedUltrafilter.mp hEqU₀).2
  have hEqU : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M g').val
      (pullbackUltFun hκM hlamM hlam₀M g).val ∈ U := by
    have hSetEq : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M g').val
        (pullbackUltFun hκM hlamM hlam₀M g).val =
        ZFSet.sep (fun z => z ∩ lam₀ ∈ ultEqSet M κ lam₀ g'.val g.val)
          (pKappaLambdaIn M κ lam) := by
      ext z; simp only [ultEqSet, ZFSet.mem_sep]
      refine and_congr_right fun hzP => ?_
      have hz0 : z ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
        obtain ⟨hzM, _, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlamM).mp hzP
        have hIM := TransitiveModel.inter_mem hzM hlam₀M
        exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
          hasInjectionIn_trans hIM hzM (TransitiveModel.trans hκM hγκ)
            (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hzγ⟩
      rw [apply_pullbackUltFun hκM hlamM hlam₀M g' hzP,
        apply_pullbackUltFun hκM hlamM hlam₀M g hzP, and_iff_right hz0]
    rw [hSetEq]; exact hPullU
  exact congrArg (ultCollapse hκM hWκ hlamM hU) (Quotient.sound hEqU)

theorem factorEmb_mem_carrier {κ lam U lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hx : x ∈ ultrapowerCarrier M hκM hWκ hlam₀M
      (isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU)) :
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU x ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  obtain ⟨q, rfl⟩ := hx
  induction q using Quotient.inductionOn with
  | _ g =>
    rw [factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU g]
    exact ⟨_, rfl⟩

theorem factorEmb_elementary {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ ultrapowerCarrier M hκM hWκ hlam₀M
      (isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU)) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    Realize (ultrapowerCarrier M hκM hWκ hlam₀M hU₀) φ ρ ↔
      Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ
        (factorEmb M hκM hWκ hlamM hlam₀M hsub hU ∘ ρ) := by
  intro hU₀
  let gρ : ℕ → UltFun M κ lam₀ := fun i => Quotient.out (Classical.choose (hρ i))
  have hρEq : ρ = fun i =>
      ultCollapse hκM hWκ hlam₀M hU₀ (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) (gρ i)) := by
    funext i
    rw [Quotient.out_eq, Classical.choose_spec (hρ i)]
  have hkρEq : factorEmb M hκM hWκ hlamM hlam₀M hsub hU ∘ ρ = fun i => ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (pullbackUltFun hκM hlamM hlam₀M (gρ i))) := by
    funext i; rw [Function.comp_apply, hρEq]
    exact factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU (gρ i)
  rw [hkρEq, hρEq,
    realize_ultrapowerCarrier_iff_los hκM hWκ hlam₀M hU₀ φ gρ,
    realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU φ
      (fun i => pullbackUltFun hκM hlamM hlam₀M (gρ i))]
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  have hSepM : ZFSet.sep (fun y => Realize M φ (fun i => apply (gρ i).val y))
      (pKappaLambdaIn M κ lam₀) ∈ M := by
    have hD := definable_realize_apply (M := M) φ 0 (fun i => (gρ i).val)
      (fun i => (gρ i).property.1)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hP₀M
  rw [mem_restrictedUltrafilter,
    and_iff_right ((TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hSepM, ZFSet.sep_subset⟩)]
  have hSetEq : ZFSet.sep (fun x => x ∩ lam₀ ∈
        ZFSet.sep (fun y => Realize M φ (fun i => apply (gρ i).val y)) (pKappaLambdaIn M κ lam₀))
        (pKappaLambdaIn M κ lam) =
      ZFSet.sep (fun x => Realize M φ (fun i =>
        apply (pullbackUltFun hκM hlamM hlam₀M (gρ i)).val x)) (pKappaLambdaIn M κ lam) := by
    ext x; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hxP => ?_
    have hx0 : x ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
      obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
      have hIM := TransitiveModel.inter_mem hxM hlam₀M
      exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
        hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
          (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hxγ⟩
    rw [and_iff_right hx0]
    exact realize_congr fun i _ => (apply_pullbackUltFun hκM hlamM hlam₀M (gρ i) hxP).symm
  rw [hSetEq]

theorem factorEmb_comp_ultrapowerEmb {κ lam U lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hxM : x ∈ M) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU (ultrapowerEmb M hκM hWκ hlam₀M hU₀ x) =
      ultrapowerEmb M hκM hWκ hlamM hU x := by
  intro hU₀
  rw [ultrapowerEmb_eq hκM hWκ hlam₀M hU₀ hxM,
    factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU (constUltFun hκM hlam₀M hxM),
    ultrapowerEmb_eq hκM hWκ hlamM hU hxM]
  refine congrArg (ultCollapse hκM hWκ hlamM hU) (Quotient.sound ?_)
  have hEq : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (constUltFun hκM hlam₀M hxM)).val
      (constUltFun hκM hlamM hxM).val = pKappaLambdaIn M κ lam := by
    ext z; rw [ultEqSet, ZFSet.mem_sep, and_iff_left_iff_imp]; intro hzP
    have hz0 : z ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
      obtain ⟨hzM, _, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlamM).mp hzP
      have hIM := TransitiveModel.inter_mem hzM hlam₀M
      exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
        hasInjectionIn_trans hIM hzM (TransitiveModel.trans hκM hγκ)
          (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hzγ⟩
    rw [apply_pullbackUltFun hκM hlamM hlam₀M (constUltFun hκM hlam₀M hxM) hzP,
      constUltFun, constUltFun, apply_mkConstFunc hz0, apply_mkConstFunc hzP]
  change ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (constUltFun hκM hlam₀M hxM)).val
    (constUltFun hκM hlamM hxM).val ∈ U
  rw [hEq]; exact hU.top_mem

private theorem factorEmb_iso_proj {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
    let j₀ := ultrapowerEmb M hκM hWκ hlam₀M hU₀
    let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
    let S₀ := ultCollapse hκM hWκ hlam₀M hU₀
      (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) (idUltFun hκM hlam₀M))
    let S_proj := ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M))
    ∃ e₀ ∈ N₀, IsBijection lam₀ S₀ e₀ ∧ (∀ α ∈ lam₀, apply e₀ α = j₀ α) ∧
      ZFSet.IsOrdinal (k lam₀) ∧ IsBijection (k lam₀) S_proj (k e₀) ∧
      ∀ α ∈ k lam₀, ∀ β ∈ k lam₀, α ∈ β → apply (k e₀) α ∈ apply (k e₀) β := by
  intro hU₀ N₀ j₀ k S₀ S_proj
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N₀ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₀M hU₀
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hkMem : ∀ x ∈ N₀, k x ∈ N := fun x hx =>
    factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx
  have hkElem : ∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ)) := fun φ ρ hρ =>
    factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ
  have hkS₀ : k S₀ = S_proj := by
    change factorEmb M hκM hWκ hlamM hlam₀M hsub hU
      (ultCollapse hκM hWκ hlam₀M hU₀
        (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) (idUltFun hκM hlam₀M))) = S_proj
    rw [factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU (idUltFun hκM hlam₀M)]
    refine congrArg (ultCollapse hκM hWκ hlamM hU) (Quotient.sound ?_)
    have hEq : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (idUltFun hκM hlam₀M)).val
        (projUltFun hκM hlamM hlam₀M).val = pKappaLambdaIn M κ lam := by
      ext z; rw [ultEqSet, ZFSet.mem_sep, and_iff_left_iff_imp]; intro hzP
      have hz0 : z ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
        obtain ⟨hzM, _, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlamM).mp hzP
        have hIM := TransitiveModel.inter_mem hzM hlam₀M
        exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
          hasInjectionIn_trans hIM hzM (TransitiveModel.trans hκM hγκ)
            (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hzγ⟩
      rw [apply_pullbackUltFun hκM hlamM hlam₀M (idUltFun hκM hlam₀M) hzP,
        apply_idUltFun hκM hlam₀M hz0, apply_projUltFun hκM hlamM hlam₀M hzP]
    change ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (idUltFun hκM hlam₀M)).val
      (projUltFun hκM hlamM hlam₀M).val ∈ U
    rw [hEq]; exact hU.top_mem
  obtain ⟨_, _, ⟨e₀, he₀N₀, he₀Bij, he₀App⟩, _⟩ :=
    ultrapower_idCollapse_and_j_kappa_gt_lambda hκM hWκ hκCard hlam₀M hlam₀Ord hU₀
  have hlam₀N₀ : lam₀ ∈ N₀ := ord_mem_ultrapowerCarrier hκM hWκ hlam₀M hU₀ hlam₀M hlam₀Ord
  have hS₀N₀ : S₀ ∈ N₀ := ⟨_, rfl⟩
  let isoF : ZFFormula :=
    .and (isOrdinal 0)
      (.and (isInjectionF 0 1 2)
        (.and (ball 1 (bex 1 (pairMemF 0 1 4)))
          (ball 0 (ball 1 ((ZFFormula.mem 1 0).imp
            (bex 3 (bex 4 (.and (pairMemF 3 1 6) (.and (pairMemF 2 0 6) (.mem 1 0))))))))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => lam₀ | 1 => S₀ | _ => e₀
  have hρN₀ : ∀ i, ρ i ∈ N₀ := fun | 0 => hlam₀N₀ | 1 => hS₀N₀ | _ + 2 => he₀N₀
  have hN₀ : Realize N₀ isoF ρ := by
    have hT0 := TransitiveModel.trans (M := N₀)
    dsimp only [isoF]
    rw [realize_and, realize_and, realize_and,
      realize_isOrdinal hT0 hlam₀N₀, realize_isInjectionF hT0 hlam₀N₀ hS₀N₀ he₀N₀,
      realize_ball_of_transitive hT0 hS₀N₀, realize_ball_of_transitive hT0 hlam₀N₀]
    refine ⟨hlam₀Ord, he₀Bij.1, fun w hwS₀ => ?_, fun α hα => ?_⟩
    · rw [realize_bex_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hlam₀N₀)]
      obtain ⟨α, hα, hαw⟩ := he₀Bij.2.2 w hwS₀
      exact ⟨α, hα, (realize_pairMemF (M := N₀) (by simpa [ρ] using he₀N₀)).mpr hαw⟩
    · rw [realize_ball_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hlam₀N₀)]
      intro β hβ
      rw [realize_imp, realize_mem, realize_bex_of_transitive hT0 (by simpa [ρ] using hS₀N₀)]
      intro hαβ
      have hαM := TransitiveModel.trans hlam₀M hα
      have hβM := TransitiveModel.trans hlam₀M hβ
      refine ⟨j₀ α, (mem_ultCollapse_idUltFun hκM hWκ hlam₀M hU₀).mpr ⟨α, hα, rfl⟩, ?_⟩
      rw [realize_bex_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hS₀N₀)]
      refine ⟨j₀ β, (mem_ultCollapse_idUltFun hκM hWκ hlam₀M hU₀).mpr ⟨β, hβ, rfl⟩, ?_⟩
      rw [realize_and, realize_and,
        realize_pairMemF (M := N₀) (by simpa only [envCons_succ, ρ] using he₀N₀),
        realize_pairMemF (M := N₀) (by simpa only [envCons_succ, ρ] using he₀N₀), realize_mem]
      have hαp : ZFSet.pair α (j₀ α) ∈ e₀ := by
        dsimp only [j₀]; rw [← he₀App α hα]
        exact pair_apply_mem (isFunction_of_isFunc he₀Bij.1.1)
          ((dom_eq_of_isFunc he₀Bij.1.1).symm ▸ hα)
      have hβp : ZFSet.pair β (j₀ β) ∈ e₀ := by
        dsimp only [j₀]; rw [← he₀App β hβ]
        exact pair_apply_mem (isFunction_of_isFunc he₀Bij.1.1)
          ((dom_eq_of_isFunc he₀Bij.1.1).symm ▸ hβ)
      exact ⟨hαp, hβp, (ultrapowerEmb_mem_iff hκM hWκ hlam₀M hU₀ hαM hβM).mpr hαβ⟩
  have hN := (hkElem isoF ρ hρN₀).mp hN₀
  have hT := TransitiveModel.trans (M := N)
  have hklam₀N := hkMem lam₀ hlam₀N₀
  have hkS₀N := hkMem S₀ hS₀N₀
  have hke₀N := hkMem e₀ he₀N₀
  dsimp only [isoF] at hN
  rw [realize_and, realize_and, realize_and,
    realize_isOrdinal hT hklam₀N, realize_isInjectionF hT hklam₀N hkS₀N hke₀N,
    realize_ball_of_transitive hT hkS₀N, realize_ball_of_transitive hT hklam₀N] at hN
  simp only [Function.comp_apply, ρ, hkS₀] at hN
  refine ⟨e₀, he₀N₀, he₀Bij, he₀App, hN.1, ⟨hN.2.1, hN.2.1.1, fun w hw => ?_⟩,
    fun α hα β hβ hαβ => ?_⟩
  · have h := hN.2.2.1 w hw
    rw [realize_bex_of_transitive hT (by simpa [ρ] using hklam₀N)] at h
    obtain ⟨α, hα, hpair⟩ := h
    rw [realize_pairMemF (M := N) (by simpa [ρ] using hke₀N)] at hpair
    exact ⟨α, hα, hpair⟩
  · have h1 := hN.2.2.2 α hα
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hklam₀N)] at h1
    have h2 := h1 β hβ
    rw [realize_imp, realize_mem, realize_bex_of_transitive hT (by simpa [ρ] using hkS₀N)] at h2
    obtain ⟨u, _, hu⟩ := h2 hαβ
    rw [realize_bex_of_transitive hT (by simpa [ρ] using hkS₀N)] at hu
    obtain ⟨v, _, hv⟩ := hu
    rw [realize_and, realize_and,
      realize_pairMemF (M := N) (by simpa only [envCons_succ, Function.comp_apply] using hke₀N),
      realize_pairMemF (M := N) (by simpa [ρ] using hke₀N), realize_mem] at hv
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at hv
    rw [apply_eq_of_mem (isFunction_of_isFunc hN.2.1.1) hv.1,
      apply_eq_of_mem (isFunction_of_isFunc hN.2.1.1) hv.2.1]
    exact hv.2.2

private theorem factorEmb_eq_self_on_lam {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU lam₀ = lam₀ ∧
    ∀ α ∈ lam₀, factorEmb M hκM hWκ hlamM hlam₀M hsub hU α = α := by
  let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
  let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let j₀ := ultrapowerEmb M hκM hWκ hlam₀M hU₀
  let j := ultrapowerEmb M hκM hWκ hlamM hU
  let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
  let _ : TransitiveModel N₀ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₀M hU₀
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hkMem : ∀ x ∈ N₀, k x ∈ N := fun x hx =>
    factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx
  have hkElem : ∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ)) := fun φ ρ hρ =>
    factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ
  have hkComp : ∀ x ∈ M, k (j₀ x) = j x := fun x hxM =>
    factorEmb_comp_ultrapowerEmb hκM hWκ hlamM hlam₀M hsub hU hxM
  let S_proj := ultCollapse hκM hWκ hlamM hU
    (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M))
  obtain ⟨e₀, he₀N₀, he₀Bij, he₀App, hke₀Ord', hke₀Bij, hke₀Mono⟩ :=
    factorEmb_iso_proj hκM hWκ hκCard hlamM hlam₀M hlam₀Ord hsub hU
  have hlam₀N₀ : lam₀ ∈ N₀ := ord_mem_ultrapowerCarrier hκM hWκ hlam₀M hU₀ hlam₀M hlam₀Ord
  have hke₀Iso : ZFSet.IsOrdinal (k lam₀) ∧ IsBijection (k lam₀) S_proj (k e₀) ∧
      ∀ α ∈ k lam₀, ∀ β ∈ k lam₀, α ∈ β → apply (k e₀) α ∈ apply (k e₀) β :=
    ⟨hke₀Ord', hke₀Bij, hke₀Mono⟩
  have hkOrdEq : k lam₀ = lam₀ ∧ ∀ α ∈ lam₀, apply (k e₀) α = j α := by
    have hke₀Ord : ∀ α ∈ k lam₀, ZFSet.IsOrdinal (apply (k e₀) α) := fun α hα => by
      obtain ⟨β, hβ, hEq⟩ := (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mp
        (apply_mem_codomain hke₀Iso.2.1.1.1 hα)
      exact hEq ▸ ultrapowerEmb_isOrdinal hκM hWκ hlamM hU
        (TransitiveModel.trans hlam₀M hβ) (hlam₀Ord.mem hβ)
    have hStep : ∀ α, α ∈ lam₀ → α ∈ k lam₀ → apply (k e₀) α = j α := by
      intro α
      induction α using ZFSet.inductionOn with
      | h α ih =>
        intro hαl hαk
        have hαM := TransitiveModel.trans hlam₀M hαl
        have hjαOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM (hlam₀Ord.mem hαl)
        rcases ZFSet.IsOrdinal.mem_trichotomous (hke₀Ord α hαk) hjαOrd with hlt | heq | hgt
        · exfalso
          obtain ⟨β, hβl, hβEq⟩ := (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mp
            (apply_mem_codomain hke₀Iso.2.1.1.1 hαk)
          have hβα : β ∈ α := (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
            (TransitiveModel.trans hlam₀M hβl) hαM).mp (hβEq ▸ hlt)
          have hβk := hke₀Iso.1.isTransitive.mem_trans hβα hαk
          have hβEq' := ih β hβα hβl hβk
          have hlt' := hke₀Iso.2.2 β hβk α hαk hβα
          rw [hβEq', hβEq] at hlt'
          exact ZFSet.mem_irrefl _ hlt'
        · exact heq
        · exfalso
          have hjαS : j α ∈ S_proj :=
            (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mpr ⟨α, hαl, rfl⟩
          obtain ⟨β, hβk, hβp⟩ := hke₀Iso.2.1.2.2 (j α) hjαS
          have hβEq : apply (k e₀) β = j α :=
            apply_eq_of_mem (isFunction_of_isFunc hke₀Iso.2.1.1.1) hβp
          have hβα : β ∈ α := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hke₀Iso.1.mem hβk) (hlam₀Ord.mem hαl) with
              h | rfl | h
            · exact h
            · exact (ZFSet.mem_irrefl _ (hβEq ▸ hgt)).elim
            · have hlt' := hke₀Iso.2.2 α hαk β hβk h
              rw [hβEq] at hlt'
              exact (ZFSet.mem_irrefl _ (hjαOrd.isTransitive.mem_trans hgt hlt')).elim
          have hβl := hlam₀Ord.isTransitive.mem_trans hβα hαl
          have hβEq' := ih β hβα hβl hβk
          have hlt' : j β ∈ j α := (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
            (TransitiveModel.trans hlam₀M hβl) hαM).mpr hβα
          have hjEq : j β = j α := hβEq'.symm.trans hβEq
          rw [hjEq] at hlt'
          exact ZFSet.mem_irrefl _ hlt'
    have hlamEq : k lam₀ = lam₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hke₀Iso.1 hlam₀Ord with hlt | heq | hgt
      · exfalso
        have hS : j (k lam₀) ∈ S_proj :=
          (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mpr ⟨k lam₀, hlt, rfl⟩
        obtain ⟨β, hβk, hβp⟩ := hke₀Iso.2.1.2.2 _ hS
        have hβl := hlam₀Ord.isTransitive.mem_trans hβk hlt
        have hEq := (hStep β hβl hβk).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hke₀Iso.2.1.1.1) hβp)
        exact ZFSet.mem_irrefl _ (ultrapowerEmb_inj hκM hWκ hlamM hU
          (TransitiveModel.trans hlam₀M hβl) (TransitiveModel.trans hlam₀M hlt) hEq ▸ hβk)
      · exact heq
      · exfalso
        obtain ⟨β, hβl, hβEq⟩ := (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mp
          (apply_mem_codomain hke₀Iso.2.1.1.1 hgt)
        have hβk := hke₀Iso.1.isTransitive.mem_trans hβl hgt
        have hEq := (hStep β hβl hβk).trans hβEq.symm
        exact ZFSet.mem_irrefl _ (hke₀Iso.2.1.1.apply_inj hβk hgt hEq ▸ hβl)
    exact ⟨hlamEq, fun α hα => hStep α hα (hlamEq.symm ▸ hα)⟩
  refine ⟨hkOrdEq.1, fun α hα => ?_⟩
  have hαM := TransitiveModel.trans hlam₀M hα
  have hαN₀ : α ∈ N₀ := TransitiveModel.trans hlam₀N₀ hα
  let ρ₁ : ℕ → ZFSet.{u} := fun | 0 => α | 1 => j₀ α | _ => e₀
  have hρ₁ : ∀ i, ρ₁ i ∈ N₀ := fun
    | 0 => hαN₀
    | 1 => ultrapowerEmb_mem_carrier hκM hWκ hlam₀M hU₀ hαM
    | _ + 2 => he₀N₀
  have hN₀ : Realize N₀ (pairMemF 0 1 2) ρ₁ := by
    rw [realize_pairMemF (M := N₀) he₀N₀]
    change ZFSet.pair α (j₀ α) ∈ e₀
    dsimp only [j₀]; rw [← he₀App α hα]
    exact pair_apply_mem (isFunction_of_isFunc he₀Bij.1.1) ((dom_eq_of_isFunc he₀Bij.1.1).symm ▸ hα)
  have hN := (hkElem (pairMemF 0 1 2) ρ₁ hρ₁).mp hN₀
  rw [realize_pairMemF (M := N) (hkMem e₀ he₀N₀)] at hN
  simp only [Function.comp_apply, ρ₁, hkComp α hαM] at hN
  let ρ₂ : ℕ → ZFSet.{u} := fun | 0 => α | _ => lam₀
  have hρ₂ : ∀ i, ρ₂ i ∈ N₀ := fun | 0 => hαN₀ | _ + 1 => hlam₀N₀
  have hkαIn : k α ∈ k lam₀ := (hkElem (.mem 0 1) ρ₂ hρ₂).mp hα
  have happ : apply (k e₀) (k α) = j α :=
    apply_eq_of_mem (isFunction_of_isFunc hke₀Iso.2.1.1.1) hN
  exact hke₀Iso.2.1.1.apply_inj hkαIn (hkOrdEq.1.symm ▸ hα) (happ.trans (hkOrdEq.2 α hα).symm)

private theorem factorEmb_eq_self_of_mem_heredCardLtIn {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hkLam : factorEmb M hκM hWκ hlamM hlam₀M hsub hU lam₀ = lam₀)
    (hkAlpha : ∀ α ∈ lam₀, factorEmb M hκM hWκ hlamM hlam₀M hsub hU α = α) :
    ∀ x ∈ heredCardLtIn M (cardSuccIn M lam₀),
      factorEmb M hκM hWκ hlamM hlam₀M hsub hU x = x := by
  let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
  let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
  let _ : TransitiveModel N₀ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₀M hU₀
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hkMem : ∀ x ∈ N₀, k x ∈ N := fun x hx =>
    factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx
  have hkElem : ∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ)) := fun φ ρ hρ =>
    factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ
  have hlam₀N₀ : lam₀ ∈ N₀ := ord_mem_ultrapowerCarrier hκM hWκ hlam₀M hU₀ hlam₀M hlam₀Ord
  intro x
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hxH
    have hθM := cardSuccIn_mem (M := M) hlam₀M
    have hθCard := isCardinalIn_cardSuccIn (M := M) hlam₀M
    have hxN₀ : x ∈ N₀ := heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlam₀M hlam₀Ord hU₀ x hxH
    rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y₀, hy₀⟩
    · have h0 := (hkElem (isEmpty 0) (fun _ => ∅) (fun _ => hxN₀)).mp
        ((realize_isEmpty (M := N₀) TransitiveModel.trans hxN₀).mpr rfl)
      exact (realize_isEmpty (M := N) TransitiveModel.trans (hkMem ∅ hxN₀)).mp h0
    · obtain ⟨hxM, α, hαθ, htcInj⟩ := (mem_heredCardLtIn hθM hθCard).mp hxH
      have hxInj : HasInjectionIn M x lam₀ :=
        hasInjectionIn_trans hxM (tc_mem hxM) hlam₀M (hasInjectionIn_of_subset hxM (subset_tc x))
          (hasInjectionIn_trans (tc_mem hxM) (TransitiveModel.trans hθM hαθ) hlam₀M htcInj
            (hasInjectionIn_of_mem_cardSuccIn hlam₀M hαθ))
      obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hxM hlam₀M hy₀ hxInj
      have hsN₀ : s ∈ N₀ := ultrapower_lambda_closed hκM hWκ hκCard hlam₀M hlam₀Ord hU₀ hsM
        (isFunction_of_isFunc hsFunc) (dom_eq_of_isFunc hsFunc)
        (fun ξ hξ => heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlam₀M hlam₀Ord hU₀ _
          (heredCardLtIn_isTransitive hθM hθCard x hxH (apply_mem_codomain hsFunc hξ)))
      have hksSurj : IsSurjection lam₀ (k x) (k s) := by
        let surjF : ZFFormula := .and (isFunc 0 1 2) (ball 1 (bex 1 (pairMemF 0 1 4)))
        let ρ : ℕ → ZFSet.{u} := fun | 0 => lam₀ | 1 => x | _ => s
        have hρN₀ : ∀ i, ρ i ∈ N₀ := fun | 0 => hlam₀N₀ | 1 => hxN₀ | _ + 2 => hsN₀
        have hN₀ : Realize N₀ surjF ρ := by
          have hT0 := TransitiveModel.trans (M := N₀)
          dsimp only [surjF]
          rw [realize_and, realize_isFunc hT0 hlam₀N₀ hxN₀ hsN₀,
            realize_ball_of_transitive hT0 hxN₀]
          refine ⟨hsFunc, fun y hy => ?_⟩
          rw [realize_bex_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hlam₀N₀)]
          obtain ⟨ξ, hξ, hξy⟩ := hsSurj y hy
          exact ⟨ξ, hξ, (realize_pairMemF (M := N₀) (by simpa [ρ] using hsN₀)).mpr hξy⟩
        have hN := (hkElem surjF ρ hρN₀).mp hN₀
        have hT := TransitiveModel.trans (M := N)
        dsimp only [surjF] at hN
        rw [realize_and,
          realize_isFunc hT (hkMem lam₀ hlam₀N₀) (hkMem x hxN₀) (hkMem s hsN₀),
          realize_ball_of_transitive hT (hkMem x hxN₀)] at hN
        simp only [Function.comp_apply, ρ, k, hkLam] at hN
        refine ⟨hN.1, fun w hw => ?_⟩
        have h := hN.2 w hw
        rw [realize_bex_of_transitive hT (by simpa [ρ, k, hkLam] using hkMem lam₀ hlam₀N₀)] at h
        obtain ⟨ξ, hξ, hpair⟩ := h
        rw [realize_pairMemF (M := N) (by simpa [ρ] using hkMem s hsN₀)] at hpair
        simp only [envCons_zero, envCons_succ, Function.comp_apply, hkLam] at hξ hpair
        exact ⟨ξ, hξ, hpair⟩
      ext w
      constructor
      · intro hwkx
        obtain ⟨ξ, hξ, hξw⟩ := hksSurj.2 w hwkx
        let y := apply s ξ
        have hyx : y ∈ x := apply_mem_codomain hsFunc hξ
        have hyN₀ : y ∈ N₀ := TransitiveModel.trans hxN₀ hyx
        have hξN₀ : ξ ∈ N₀ := TransitiveModel.trans hlam₀N₀ hξ
        let ρp : ℕ → ZFSet.{u} := fun | 0 => ξ | 1 => y | _ => s
        have hρp : ∀ i, ρp i ∈ N₀ := fun | 0 => hξN₀ | 1 => hyN₀ | _ + 2 => hsN₀
        have hPairN₀ : Realize N₀ (pairMemF 0 1 2) ρp := by
          rw [realize_pairMemF (M := N₀) hsN₀]
          exact pair_apply_mem (isFunction_of_isFunc hsFunc) ((dom_eq_of_isFunc hsFunc).symm ▸ hξ)
        have hPairN := (hkElem (pairMemF 0 1 2) ρp hρp).mp hPairN₀
        rw [realize_pairMemF (M := N) (hkMem s hsN₀)] at hPairN
        simp only [Function.comp_apply, ρp, k, hkAlpha ξ hξ,
          ih y hyx (heredCardLtIn_isTransitive hθM hθCard x hxH hyx)] at hPairN
        have hwEq : w = y := (isFunction_of_isFunc hksSurj.1).2 ξ w y hξw hPairN
        exact hwEq ▸ hyx
      · intro hwx
        have hwN₀ : w ∈ N₀ := TransitiveModel.trans hxN₀ hwx
        let ρm : ℕ → ZFSet.{u} := fun | 0 => w | _ => x
        have hρm : ∀ i, ρm i ∈ N₀ := fun | 0 => hwN₀ | _ + 1 => hxN₀
        have hmem := (hkElem (.mem 0 1) ρm hρm).mp hwx
        simpa [Function.comp_apply, ρm, k,
          ih w hwx (heredCardLtIn_isTransitive hθM hθCard x hxH hwx)] using hmem

/-- **`ultrapower_factor_restriction`**: for `κ ⊆ λ₀ ⊆ λ`, the restricted ultrafilter `U₀` is a
normal fine `κ`-complete ultrafilter on `P_κ(λ₀)^M` in `M`, and the factor embedding
`k : N_{U₀} ≺ N_U` is elementary, satisfies `k ∘ j_{U₀} = j_U`, and fixes every element of
`H(λ₀^+)^M` (as well as `λ₀`). -/
theorem ultrapower_factor_restriction {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (_hlamOrd : ZFSet.IsOrdinal lam)
    (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
    let N := ultrapowerCarrier M hκM hWκ hlamM hU
    let j₀ := ultrapowerEmb M hκM hWκ hlam₀M hU₀
    let j := ultrapowerEmb M hκM hWκ hlamM hU
    let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
    (∀ x ∈ N₀, k x ∈ N) ∧
    (∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ))) ∧
    (∀ x ∈ M, k (j₀ x) = j x) ∧
    (∀ α ∈ lam₀, k α = α) ∧
    k lam₀ = lam₀ ∧
    (∀ x ∈ heredCardLtIn M (cardSuccIn M lam₀), k x = x) := by
  obtain ⟨hkLam, hkAlpha⟩ :=
    factorEmb_eq_self_on_lam hκM hWκ hκCard hlamM hlam₀M hlam₀Ord hsub hU
  exact ⟨fun _ hx => factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx,
    fun φ ρ hρ => factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ,
    fun _ hxM => factorEmb_comp_ultrapowerEmb hκM hWκ hlamM hlam₀M hsub hU hxM,
    hkAlpha, hkLam,
    factorEmb_eq_self_of_mem_heredCardLtIn hκM hWκ hκCard hlamM hlam₀M hlam₀Ord hsub hU
      hkLam hkAlpha⟩

end TopologyByExample.Forcing
