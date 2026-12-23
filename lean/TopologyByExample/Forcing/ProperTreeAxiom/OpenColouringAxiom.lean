/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.NamedPoset
public import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep

/-!
# The proper forcing axiom for a Souslin tree implies the open colouring axiom

Todorčević derives the open colouring axiom from the proper forcing axiom by a two-step iteration:
collapse the continuum to `ω₁` by countable conditions, and then force with a ccc poset of finite
homogeneous sets. This iteration keeps every Souslin tree of the ground model. So the proper forcing
axiom for the posets which keep a Souslin tree `W` implies the open colouring axiom as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- Filters for the two-step iteration give an uncountable homogeneous set. -/
theorem exists_homogeneous_of_hasFiltersIn (M : CTM.{u}) {X B E : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hEM : E ∈ M.carrier) (hEN : IsName (collapsePoset M.carrier).P E)
    (Q : ForcedPosetData M (collapsePoset M.carrier))
    (hQProps : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
          ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier,
          ∀ δ₂ ∈ aleph1In M.carrier,
            ZFSet.pair x δ₁ ∈ val G E → ZFSet.pair x δ₂ ∈ val G E → δ₁ = δ₂))
    (hF : HasFiltersIn M.carrier (twoStepPoset M (collapsePoset M.carrier) Q)) :
    ∃ HX ∈ M.carrier, HX ⊆ X ∧ ¬ IsCountableIn M.carrier HX ∧
      ∀ x ∈ HX, ∀ y ∈ HX, x ≠ y → OCAOpenPair B x y := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R := twoStepPoset M P Q
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, hEIn𝒟, h𝒟Dense⟩ :=
    oca_twoStep_named_dense_family M hXM hEM hEN Q fun G hG =>
      ⟨(hQProps G hG).2.1, (hQProps G hG).2.2.2.2.1, (hQProps G hG).2.2.2.2.2.1⟩
  have hFMemCheckDef := definable3_forcesMem_check M P hXM
  have hFPairDef := definable3_forcesMem_check_pair M P hXM hEM
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeets⟩ := hF 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let HX := ZFSet.sep (fun x => ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair p τ ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ) X
  have hHXM : HX ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
      (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hFMemCheckDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hXM
  -- Two members of `H` cannot force different values of `Ė` at the same point.
  have hCommon : ∀ pr₁ ∈ H, ∀ pr₂ ∈ H, ∃ r ∈ P.P, ∃ σ ∈ Q.B, ZFSet.pair r σ ∈ H ∧
      ∀ p₁ τ₁ p₂ τ₂, pr₁ = ZFSet.pair p₁ τ₁ → pr₂ = ZFSet.pair p₂ τ₂ →
        P.Le r p₁ ∧ P.Le r p₂ ∧ ForcesMem P r σ Q.qP ∧
        ForcesMem P r (opairName P.one σ τ₁) Q.qLe ∧
        ForcesMem P r (opairName P.one σ τ₂) Q.qLe := by
    intro pr₁ hpr₁H pr₂ hpr₂H
    obtain ⟨pr₃, hpr₃H, h31, h32⟩ := hHDir _ hpr₁H _ hpr₂H
    obtain ⟨_, r, hrP, σ, hσB, rfl, hσMem⟩ :=
      ZFSet.mem_sep.mp (show pr₃ ∈ twoStepP M P Q from hHSub hpr₃H)
    refine ⟨r, hrP, σ, hσB, hpr₃H, fun p₁ τ₁ p₂ τ₂ h₁ h₂ => ?_⟩
    subst h₁ h₂
    obtain ⟨_, _, hrp₁, hσLe₁⟩ := twoStepPoset_le_iff.mp h31
    obtain ⟨_, _, hrp₂, hσLe₂⟩ := twoStepPoset_le_iff.mp h32
    exact ⟨hrp₁, hrp₂, hσMem, hσLe₁, hσLe₂⟩
  refine ⟨HX, hHXM, ZFSet.sep_subset, ?_, ?_⟩
  · intro hHXCnt
    let Wit (x δ : ZFSet.{u}) : Prop := ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
      (x ∈ X ∧ δ ∈ aleph1In M.carrier ∧ ForcesMem P p (check P.one (ZFSet.pair x δ)) E)
    have hWitDef : Definable2 M.carrier Wit :=
      (DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.bex_const hTrans Q.B_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hFPairDef.reindex (fun | 0 => 1 | 1 => 3 | 2 => 4 | n => n)))))).of_iff
        fun _ _ => by simp only [Wit, Function.comp_apply, envCons_zero, envCons_succ]
    have hWitUniq : ∀ x δ₁ δ₂, Wit x δ₁ → Wit x δ₂ → δ₁ = δ₂ := by
      rintro x δ₁ δ₂ ⟨pr₁, hpr₁H, p₁, hp₁P, τ₁, _, rfl, hxX, hδ₁, hF₁⟩
        ⟨pr₂, hpr₂H, p₂, hp₂P, τ₂, _, rfl, _, hδ₂, hF₂⟩
      obtain ⟨r, hrP, σ, _, _, hr⟩ := hCommon _ hpr₁H _ hpr₂H
      obtain ⟨hrp₁, hrp₂, _⟩ := hr p₁ τ₁ p₂ τ₂ rfl rfl
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hxM := hTrans hXM hxX
      have hMemOf : ∀ {p δ}, p ∈ G → δ ∈ aleph1In M.carrier →
          ForcesMem P p (check P.one (ZFSet.pair x δ)) E → ZFSet.pair x δ ∈ val G E :=
        fun {p δ} hpG hδ hF => by
          have := (truth_mem hG (check_mem P.one_mem
            (TransitiveModel.pair_mem hxM (hTrans h1M hδ))) hEM
            (isName_check P.one_mem_P _) hEN).mpr ⟨p, hpG, hF⟩
          rwa [val_check hG.one_mem] at this
      exact (hQProps G hG).2.2.2.2.2.2 {x} (singleton_mem_ocaFinSubsetsIn hXM hxX) x
        (ZFSet.mem_singleton.mpr rfl) δ₁ hδ₁ δ₂ hδ₂
        (hMemOf (hG.upward hrG hp₁P hrp₁) hδ₁ hF₁) (hMemOf (hG.upward hrG hp₂P hrp₂) hδ₂ hF₂)
    let img := ZFSet.sep (fun δ => ∃ x ∈ HX, Wit x δ) (aleph1In M.carrier)
    have himgM : img ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hHXM hWitDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) h1M
    let D := ZFSet.sep (fun x => ∃ δ ∈ img, Wit x δ) HX
    have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans himgM
        (hWitDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hHXM
    let gE := ZFSet.sep (fun pr => ∃ x ∈ D, ∃ δ ∈ img, pr = ZFSet.pair x δ ∧ Wit x δ)
      (ZFSet.prod D img)
    have hgEM : gE ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hDM (DefinablePred.bex_const hTrans himgM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hWitDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hDM himgM)
    have hSurj : HasSurjectionIn M.carrier D img := by
      refine ⟨gE, hgEM, ⟨ZFSet.sep_subset, fun x hxD => ?_⟩, fun δ hδ => ?_⟩
      · obtain ⟨_, δ, hδ, hW⟩ := ZFSet.mem_sep.mp hxD
        refine ⟨δ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxD, hδ⟩, x, hxD, δ, hδ, rfl, hW⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hW'⟩ := ZFSet.mem_sep.mp hδ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hWitUniq _ _ _ hW' hW
      · obtain ⟨_, x, hxHX, hW⟩ := ZFSet.mem_sep.mp hδ
        have hxD : x ∈ D := ZFSet.mem_sep.mpr ⟨hxHX, δ, hδ, hW⟩
        exact ⟨x, hxD, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxD, hδ⟩, x, hxD, δ, hδ, rfl, hW⟩⟩
    have himgCnt : IsCountableIn M.carrier img := isCountableIn_of_hasSurjectionIn himgM hDM hSurj
      (isCountableIn_of_subset hDM hHXM ZFSet.sep_subset hHXCnt)
    obtain ⟨γ, hγ1, hγGt⟩ :=
      exists_mem_aleph1In_forall_mem_of_isCountableIn himgM ZFSet.sep_subset himgCnt
    obtain ⟨pr, hprH, hprE⟩ := hHMeets _ (hEIn𝒟 γ hγ1)
    obtain ⟨_, p, hpP, τ, hτB, hEq, x, hxX, hxF, δ, hδ1, hδγ, hpF⟩ := ZFSet.mem_sep.mp hprE
    have hxHX : x ∈ HX := ZFSet.mem_sep.mpr ⟨hxX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hxF⟩
    exact hδγ (hγGt δ (ZFSet.mem_sep.mpr
      ⟨hδ1, x, hxHX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hδ1, hpF⟩))
  · intro x hxHX y hyHX hxy
    obtain ⟨hxX, pr₁, hpr₁H, p₁, hp₁P, τ₁, hτ₁B, rfl, _, hxF⟩ := ZFSet.mem_sep.mp hxHX
    obtain ⟨hyX, pr₂, hpr₂H, p₂, hp₂P, τ₂, hτ₂B, rfl, _, hyF⟩ := ZFSet.mem_sep.mp hyHX
    obtain ⟨r, hrP, σ, hσB, _, hr⟩ := hCommon _ hpr₁H _ hpr₂H
    obtain ⟨hrp₁, hrp₂, hσMem, hσLe₁, hσLe₂⟩ := hr p₁ τ₁ p₂ τ₂ rfl rfl
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hp₁G : p₁ ∈ G := hG.upward hrG hp₁P hrp₁
    have hp₂G : p₂ ∈ G := hG.upward hrG hp₂P hrp₂
    obtain ⟨_, _, hOpen, hLeIff, _⟩ := hQProps G hG
    have hValP : ∀ {s τ}, s ∈ G → τ ∈ Q.B → ForcesMem P s τ Q.qP → val G τ ∈ (Q.eval hG).P :=
      fun {s τ} hsG hτB hF => by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
          ⟨s, hsG, hF⟩
    have hσValP := hValP hrG hσB hσMem
    have hSub : ∀ {τ}, τ ∈ Q.B → ForcesMem P r (opairName P.one σ τ) Q.qLe →
        val G τ ∈ (Q.eval hG).P → val G τ ⊆ val G σ := fun {τ} hτB hLe hτP =>
      (hLeIff _ hσValP _ hτP).mp (by
        change ZFSet.pair (val G σ) (val G τ) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ hτB))
          Q.Q_le_name).mpr ⟨r, hrG, hLe⟩)
    have hSub₁ := hSub hτ₁B hσLe₁ (hValP hp₁G hτ₁B (mem_twoStepP.mp (hHSub hpr₁H)).2.2)
    have hSub₂ := hSub hτ₂B hσLe₂ (hValP hp₂G hτ₂B (mem_twoStepP.mp (hHSub hpr₂H)).2.2)
    have hxτ₁ : x ∈ val G τ₁ := by
      have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hxX)) (hTrans Q.B_mem hτ₁B)
        (isName_check P.one_mem_P x) (Q.B_names τ₁ hτ₁B)).mpr ⟨p₁, hp₁G, hxF⟩
      rwa [val_check hG.one_mem] at this
    have hyτ₂ : y ∈ val G τ₂ := by
      have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hyX)) (hTrans Q.B_mem hτ₂B)
        (isName_check P.one_mem_P y) (Q.B_names τ₂ hτ₂B)).mpr ⟨p₂, hp₂G, hyF⟩
      rwa [val_check hG.one_mem] at this
    exact hOpen (val G σ) hσValP x (hSub₁ hxτ₁) y (hSub₂ hyτ₂) hxy

/-- **The proper forcing axiom for a Souslin tree implies the open colouring axiom.** -/
theorem ProperTreeAxiomIn.ocaIn {N : CTM.{u}} {W : ZFSet.{u}}
    (h : ProperTreeAxiomIn W N.carrier) : OCAIn N.carrier := by
  intro X hX hXs B hB _ hBs
  by_cases hσ : OCASigmaK1HomIn N.carrier X B
  · exact Or.inr hσ
  obtain ⟨Q, E, hE, hEn, hQ⟩ :=
    collapsePoset_exists_keeping_poset N hX hXs hB hBs hσ h.1 h.2.1
  have hP := isProperIn_of_isSigmaClosed (collapsePoset N.carrier) collapsePoset_isSigmaClosed
  exact Or.inl (exists_homogeneous_of_hasFiltersIn N hX hE hEn Q (fun G hG ↦ (hQ G hG).1)
    (h.hasFiltersIn _ (twoStep_isProper N _ Q hP fun G hG ↦ (hQ G hG).1.1) fun H hH ↦
      twoStep_isBinarySouslinTreeIn h.1 hP (fun G hG ↦ (hQ G hG).1.1)
        (fun G hG ↦ (hQ G hG).2) hH))

end TopologyByExample.Forcing
