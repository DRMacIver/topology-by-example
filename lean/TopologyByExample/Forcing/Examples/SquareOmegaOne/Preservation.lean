/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Omega1Chain
public import TopologyByExample.Forcing.Generic

/-!
# Preservation of `ω₁` and `ω₂` by the poset of initial segments

The poset `sqPoset M` adds no new functions from `ω₁^M` to a set of `M` (the chain builder decides
all the values of a name along an `ω₁`-chain, and the canonical bound of the chain decides the
function). Consequently it preserves `ω₁` and `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Preservation

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem sqPoset_le_of_subset {q p : ZFSet.{u}} (hq : q ∈ sqCondSet M) (hp : p ∈ sqCondSet M)
    (h : p ⊆ q) : (sqPoset M).Le q p :=
  le_sqPoset_iff.mpr ⟨hq, hp, h⟩

theorem subset_of_sqPoset_le {q p : ZFSet.{u}} (h : (sqPoset M).Le q p) : p ⊆ q :=
  (le_sqPoset_iff.mp h).2.2

end Preservation

/-- **No new functions `ω₁ → A`.** The poset `sqPoset M` adds no new functions from `ω₁^M` to a
set `A ∈ M`. -/
theorem sqPoset_no_new_funs (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) {A f : ZFSet.{u}} (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend (sqPoset M.carrier) hG).carrier)
    (hfFunc : ZFSet.IsFunc (aleph1In M.carrier) A f) : f ∈ M.carrier := by
  let poset := sqPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  -- Find `p₀ ∈ G` forcing `IsFunc ω₁ A τ`.
  have hP0 : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc (aleph1In M.carrier) A (val G' τ) := by
    let φ : ZFFormula := isFunc 0 1 2
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one (aleph1In M.carrier)
      | 1 => check poset.one A
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hκM | exact check_mem poset.one_mem hAM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      have h0 : (val G ∘ σ) 0 = aleph1In M.carrier := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem _
      have h1 : (val G ∘ σ) 1 = A := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem A
      have h2 : (val G ∘ σ) 2 = f := by simp only [Function.comp_apply, σ, hvalτ]
      rw [realize_isFunc (TransitiveModel.trans (M := MG))
        (h0 ▸ hSub hκM) (h1 ▸ hSub hAM) (h2 ▸ hfMG'), h0, h1, h2]
      exact hfFunc
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    have h0' : (val G' ∘ σ) 0 = aleph1In M.carrier := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem _
    have h1' : (val G' ∘ σ) 1 = A := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem A
    have h2' : (val G' ∘ σ) 2 = val G' τ := rfl
    rw [realize_isFunc (TransitiveModel.trans (M := (M.extend poset hG').carrier))
      (h0' ▸ hSub' hκM) (h1' ▸ hSub' hAM) (h2' ▸ hτG'), h0', h1', h2'] at hEval'
    exact hEval'
  obtain ⟨p₀, hp₀G, hp₀Func⟩ := hP0
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  have hFPM := definable3_forcesCheckPairMem poset hτM
  -- Conditions `q` either incompatible with `p₀` or deciding all values of `τ`.
  let D := ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ))
    poset.P
  have hDM : D ∈ M.carrier := by
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
        (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hD1 : Definable1 M.carrier (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)) :=
      ((DefinablePred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
          (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
        (hLeP0.and
          (DefinablePred.ball_const hT hκM
            (DefinablePred.bex_const hT hAM
              (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hDDense : poset.IsDense D := by
    intro s hsP
    by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
    · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
      let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ξ q =>
        ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ
      have hGoodDef : Definable2 M.carrier Good :=
        (DefinablePred.bex_const hT hAM
          (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
      have hGoodEx : ∀ ξ ∈ aleph1In M.carrier, ∀ y₀ ∈ sqCondSet M.carrier, r ⊆ y₀ →
          ∃ y ∈ sqCondSet M.carrier, y₀ ⊆ y ∧ Good ξ y := by
        intro ξ hξ y₀ hy₀P hry₀
        have hpr : poset.Le y₀ r := sqPoset_le_of_subset hy₀P hrP hry₀
        obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hy₀P
        have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
        obtain ⟨y, hξy, _⟩ := (hp₀Func hG' hp₀G').2 ξ hξ
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp ((hp₀Func hG' hp₀G').1 hξy)).2
        have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hyA)
        have hValMem : val G' (check poset.one (ZFSet.pair ξ y)) ∈ val G' τ := by
          rw [val_check hG'.one_mem]; exact hξy
        obtain ⟨q₁, hq₁G', hq₁F⟩ := (truth_mem hG' (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mp hValMem
        obtain ⟨q, hqP, hqq₁, hqp⟩ := hG'.compat hq₁G' hpG'
        exact ⟨q, hqP, subset_of_sqPoset_le hqp, y, hyA, hq₁F.mono hqq₁⟩
      obtain ⟨c, t, hD, hpc, hcGood⟩ := exists_omega1_chain hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqsub, _⟩ := hD.exists_bound
      have h0κ : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
        omega_subset_aleph1In (zfNat_mem_omega 0)
      have hqr : poset.Le q r :=
        sqPoset_le_of_subset hqP hrP ((hpc ∅ h0κ).trans (hqsub ∅ h0κ))
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀, fun ξ hξ => ?_⟩⟩,
        poset.le_trans hqr hrs⟩
      obtain ⟨y, hyA, hF⟩ := hcGood ξ hξ
      exact ⟨y, hyA, hF.mono (sqPoset_le_of_subset hqP (apply_mem_codomain hD.c_func hξ)
        (hqsub ξ hξ))⟩
    · push Not at hCompat
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
  have hqDec : ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
      ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ := by
    rcases hqCase with hIncomp | ⟨_, hDec⟩
    · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
      exact (hIncomp r hrP hrq hrp₀).elim
    · exact hDec
  have hqM : q ∈ M.carrier := hT poset.P_mem hqP
  let g := ZFSet.sep (fun z =>
      ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)
    (ZFSet.prod (aleph1In M.carrier) A)
  have hgM : g ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) :=
      (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFPM.spec hqM).reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκM hAM)
  have hfg : f = g := by
    ext z; constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨y', hy'A, hFy'⟩ := hqDec ξ hξ
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy'A)
      have hInF : ZFSet.pair ξ y' ∈ f := by
        rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y')]
        exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy'⟩
      have hyEq : y = y' := (isFunction_of_isFunc hfFunc).2 ξ y y' hz hInF
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, ξ, hξ, y, hy, rfl, hyEq ▸ hFy'⟩
    · intro hz
      obtain ⟨_, ξ, hξ, y, hy, rfl, hFy⟩ := ZFSet.mem_sep.mp hz
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy)
      rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y)]
      exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy⟩
  exact hfg ▸ hgM

/-- The poset of initial segments preserves `ω₁`. -/
theorem sqPoset_aleph1In_eq (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    aleph1In (M.extend (sqPoset M.carrier) hG).carrier = aleph1In M.carrier :=
  sigmaClosed_aleph1In_eq M (sqPoset M.carrier) sqPoset_isSigmaClosed hG

/-- The poset of initial segments preserves `ω₂`. -/
theorem sqPoset_aleph2In_eq (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    aleph2In (M.extend (sqPoset M.carrier) hG).carrier = aleph2In M.carrier := by
  let poset := sqPoset M.carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1eq := sqPoset_aleph1In_eq M hG
  have hSub := subset_genericExtension poset hG.one_mem
  have h2Ord := isOrdinal_aleph2In (M := (M.extend poset hG).carrier)
  rcases ZFSet.IsOrdinal.mem_trichotomous h2Ord (isOrdinal_aleph2In (M := M.carrier)) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfinj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hlt
    have hno := not_hasInjectionIn_aleph2In_aleph1In (M := (M.extend poset hG).carrier)
    rw [h1eq] at hno
    exact hno ⟨f, hSub hfM, hfinj⟩
  · exact heq
  · exfalso
    have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
      (aleph1In_mem (M := (M.extend poset hG).carrier)) hgt
    rw [h1eq] at hinj
    have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := zero_mem_aleph2In
    obtain ⟨k, hkMG, hkSurj⟩ := hasSurjectionIn_of_hasInjectionIn
      (M := (M.extend poset hG).carrier) (hSub aleph2In_mem) (hSub aleph1In_mem) h0 hinj
    have hkM : k ∈ M.carrier :=
      sqPoset_no_new_funs M hG aleph2In_mem hkMG hkSurj.1
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)
      (hasInjectionIn_of_hasSurjectionIn aleph2In_mem aleph1In_mem ⟨k, hkM, hkSurj⟩)

end TopologyByExample.Forcing
