/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ExtraModel
public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Forcing projections and ccc for two-step iterations

We connect `Iteration.CountableSupport.twoStepPoset` with
`CaptureTheta.HasProjection`, providing the clean two-step building blocks
needed for successor steps (`L` fan and Case 1 `S` tree) on the extra-vertex
tower `Θ_{i, n}`:

1. `twoStepFstGraph`, `hasProjection_twoStep_fst`: projecting
   `twoStepPoset M P Q` onto its first factor `P` is a `HasProjection`.
2. `twoStep_ccc`: if `P` has `HasCCC M.carrier` and every `P`-generic
   extension satisfies `HasCCC M[G] (Q.eval hG)`, then `twoStepPoset M P Q`
   satisfies `HasCCC M.carrier`.
3. `twoStep_projection_of_names`: given `HasProjection P₁ P₂ g`, if
   `Q₂.eval hH` projects onto `Q₁.eval (projImage_generic hπ hH)` via a
   name `πQ` preserved monotonically by `g`, then `twoStepPoset M P₂ Q₂`
   projects onto `twoStepPoset M P₁ Q₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel

variable {M : CTM.{u}} {G H : Set ZFSet.{u}}

/-- The internal graph of the first-coordinate projection
`twoStepPoset M P Q → P`. -/
def twoStepFstGraph (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) : ZFSet.{u} :=
  ZFSet.pairSep (fun pr p ↦ ∃ τ ∈ Q.B, pr = ZFSet.pair p τ) (twoStepP M P Q) P.P

/-- First-coordinate projection `twoStepPoset M P Q → P` is a `HasProjection`. -/
theorem hasProjection_twoStep_fst (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) :
    HasProjection P (twoStepPoset M P Q) (twoStepFstGraph M P Q) := by
  have hBm := Q.B_mem
  have hmem : twoStepFstGraph M P Q ∈ M.carrier :=
    pairSep_mem (by zfdef) (twoStepP_mem M P Q) P.P_mem
  have hfunc : ZFSet.IsFunc (twoStepP M P Q) P.P (twoStepFstGraph M P Q) := by
    refine ⟨Filling.pairSep_subset, fun pr hpr ↦ ?_⟩
    obtain ⟨p, hp, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
    refine ⟨p, Filling.pair_mem_pairSep.mpr ⟨hpr, hp, τ, hτ, rfl⟩, fun p' hp' ↦ ?_⟩
    obtain ⟨-, -, τ', -, heq⟩ := Filling.pair_mem_pairSep.mp hp'
    exact (ZFSet.pair_inj.mp heq).1.symm
  have happ {p τ : ZFSet.{u}} (hpr : ZFSet.pair p τ ∈ twoStepP M P Q) :
      apply (twoStepFstGraph M P Q) (ZFSet.pair p τ) = p := by
    obtain ⟨hp, hτ, -⟩ := mem_twoStepP.mp hpr
    exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨hpr, hp, τ, hτ, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · exact happ (twoStepPoset M P Q).one_mem_P
  · intro x hx y hy hle
    obtain ⟨p₁, hp₁, τ₁, -, rfl⟩ := ZFSet.mem_prod.mp (by
      change x ∈ twoStepP M P Q at hx; unfold twoStepP at hx; exact ZFSet.sep_subset hx)
    obtain ⟨p₂, hp₂, τ₂, -, rfl⟩ := ZFSet.mem_prod.mp (by
      change y ∈ twoStepP M P Q at hy; unfold twoStepP at hy; exact ZFSet.sep_subset hy)
    rw [happ hx, happ hy]
    exact (twoStepPoset_le_iff.mp hle).2.2.1
  · intro p hp
    have hone : ZFSet.pair p Q.qOne ∈ twoStepP M P Q :=
      mem_twoStepP.mpr ⟨hp, Q.Q_one_mem_B, by
        rw [forcesMem_iff_forall_generic M P hp Q.Q_one_mem Q.Q_P_mem Q.Q_one_name Q.Q_P_name]
        intro G hG _
        rw [← Q.eval_one hG, ← Q.eval_P hG]
        exact (Q.eval hG).one_mem_P⟩
    exact ⟨ZFSet.pair p Q.qOne, hone, happ hone⟩
  · intro x hx p hp hle
    obtain ⟨p₀, hp₀, τ₀, hτ₀, rfl⟩ := ZFSet.mem_prod.mp (by
      change x ∈ twoStepP M P Q at hx; unfold twoStepP at hx; exact ZFSet.sep_subset hx)
    rw [happ hx] at hle
    have hτ₀M := TransitiveModel.trans Q.B_mem hτ₀
    have hτ₀N := Q.B_names τ₀ hτ₀
    have hfm : ForcesMem P p τ₀ Q.qP := (mem_twoStepP.mp hx).2.2.mono hle
    have hx' : ZFSet.pair p τ₀ ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hp, hτ₀, hfm⟩
    refine ⟨ZFSet.pair p τ₀, hx', ?_, ?_⟩
    · refine twoStepPoset_le_iff.mpr ⟨hx', hx, hle, ?_⟩
      rw [forcesMem_iff_forall_generic M P hp (opairName_mem P.one_mem hτ₀M hτ₀M) Q.Q_le_mem
        (isName_opairName P.one_mem_P hτ₀N hτ₀N) Q.Q_le_name]
      intro G hG hpG
      rw [val_opairName hG.one_mem, ← Q.eval_le hG]
      refine (Q.eval hG).le_refl _ ?_
      rw [Q.eval_P hG]
      exact (forcesMem_iff_forall_generic M P hp hτ₀M Q.Q_P_mem hτ₀N Q.Q_P_name).mp hfm G hG hpG
    · rw [happ hx']
      exact P.le_refl p hp

/-- Helper: `ForcesMem P p τ₁ Q.qP` transfers along `ForcesEq P p τ₁ τ₂`. -/
private theorem forcesMem_of_forcesEq {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {p τ₁ τ₂ σ : ZFSet.{u}} (hp : p ∈ P.P)
    (hτ₁ : τ₁ ∈ M.carrier) (hτ₁N : IsName P.P τ₁)
    (hτ₂ : τ₂ ∈ M.carrier) (hτ₂N : IsName P.P τ₂)
    (hσ : σ ∈ M.carrier) (hσN : IsName P.P σ)
    (heq : ForcesEq P p τ₁ τ₂) (hmem : ForcesMem P p τ₂ σ) :
    ForcesMem P p τ₁ σ := by
  rw [forcesMem_iff_forall_generic M P hp hτ₁ hσ hτ₁N hσN]
  intro G hG hpG
  have h1 := (forcesEq_iff_forall_generic M P hp hτ₁ hτ₂ hτ₁N hτ₂N).mp heq G hG hpG
  have h2 := (forcesMem_iff_forall_generic M P hp hτ₂ hσ hτ₂N hσN).mp hmem G hG hpG
  rwa [h1]

/-- Helper: `ForcesMem P p (opairName P.one τ₁ τ₂) Q.qLe` transfers along
`ForcesEq P p τ₁ τ₁'`. -/
private theorem forcesLe_of_forcesEq {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {Q : ForcedPosetData M P} {p τ₁ τ₁' τ₂ : ZFSet.{u}} (hp : p ∈ P.P)
    (hτ₁ : τ₁ ∈ M.carrier) (hτ₁N : IsName P.P τ₁)
    (hτ₁' : τ₁' ∈ M.carrier) (hτ₁'N : IsName P.P τ₁')
    (hτ₂ : τ₂ ∈ M.carrier) (hτ₂N : IsName P.P τ₂)
    (heq : ForcesEq P p τ₁ τ₁')
    (hle : ForcesMem P p (opairName P.one τ₁' τ₂) Q.qLe) :
    ForcesMem P p (opairName P.one τ₁ τ₂) Q.qLe := by
  have ho₁ : opairName P.one τ₁ τ₂ ∈ M.carrier := opairName_mem P.one_mem hτ₁ hτ₂
  have ho₂ : opairName P.one τ₁' τ₂ ∈ M.carrier := opairName_mem P.one_mem hτ₁' hτ₂
  have ho₁N : IsName P.P (opairName P.one τ₁ τ₂) := isName_opairName P.one_mem_P hτ₁N hτ₂N
  have ho₂N : IsName P.P (opairName P.one τ₁' τ₂) := isName_opairName P.one_mem_P hτ₁'N hτ₂N
  rw [forcesMem_iff_forall_generic M P hp ho₁ Q.Q_le_mem ho₁N Q.Q_le_name]
  intro G hG hpG
  have h1 := (forcesEq_iff_forall_generic M P hp hτ₁ hτ₁' hτ₁N hτ₁'N).mp heq G hG hpG
  have h2 := (forcesMem_iff_forall_generic M P hp ho₂ Q.Q_le_mem ho₂N Q.Q_le_name).mp hle G hG hpG
  rw [val_opairName hG.one_mem, h1, ← val_opairName hG.one_mem]
  exact h2

/-- Two-step iteration of ccc forcings is ccc (via `CaptureWide.possible`). -/
theorem twoStep_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P)
    (hP : HasCCC M.carrier P)
    (hQ : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC (M.extend P hG).carrier (Q.eval hG)) :
    HasCCC M.carrier (twoStepPoset M P Q) := by
  intro A hAm hanti
  let R (u pr : ZFSet.{u}) : Prop :=
    ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧ P.Le u p
  have hBm := Q.B_mem
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hNM := TransitiveModel.nonempty (M := M.carrier)
  have hR : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTM P.P_mem (DefinablePred.bex_const hTM Q.B_mem
      ((Delta0Pred.isPair hTM hNM 1 0 3).toDefinable.and
        ((CapturePatterns.le_def P).reindex (fun | 0 => 2 | _ => 1))))).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨E, hEm, hEName, hEVal⟩ := exists_evalGraph_name P Q.B_mem
  obtain ⟨S, hSm, -, hSc, hh⟩ := CaptureWide.possible hP hAm hR
    (fun _ _ hle _ ⟨p, hp, τ, hτ, heq, hup⟩ ↦ ⟨p, hp, τ, hτ, heq, hle.trans hup⟩)
    (by
      intro G hG
      let W := (M.extend P hG).carrier
      have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
      have hGm : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
      have hEGM : val G E ∈ W := ⟨E, hEm, hEName, rfl⟩
      have hTW := TransitiveModel.trans (M := W)
      have hNW := TransitiveModel.nonempty (M := W)
      let B := ZFSet.sep (fun pr ↦ ∃ p ∈ genericSet P G, ∃ τ ∈ Q.B,
          pr = ZFSet.pair p τ) A
      have hBdef : Definable1 W fun pr ↦
          ∃ p ∈ genericSet P G, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ :=
        (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsub hBm)
          (Delta0Pred.isPair hTW hNW 1 0 2).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
      have hBmem : B ∈ W := sep_mem_of_definable hBdef (hsub hAm)
      have hcompat_pair : ∀ {p₁ τ₁ p₂ τ₂}, ZFSet.pair p₁ τ₁ ∈ B → ZFSet.pair p₂ τ₂ ∈ B →
          (Q.eval hG).Compat (val G τ₁) (val G τ₂) →
          ZFSet.pair p₁ τ₁ = ZFSet.pair p₂ τ₂ := by
        intro p₁ τ₁ p₂ τ₂ hB₁ hB₂ ⟨r, hr, hrx, hry⟩
        by_contra hne_pr
        obtain ⟨hA₁, p₁', hp₁', τ₁', hτ₁', heq₁⟩ := ZFSet.mem_sep.mp hB₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq₁
        obtain ⟨hA₂, p₂', hp₂', τ₂', hτ₂', heq₂⟩ := ZFSet.mem_sep.mp hB₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq₂
        have hp₁G := (mem_genericSet hG.subset).mp hp₁'
        have hp₂G := (mem_genericSet hG.subset).mp hp₂'
        have hτ₁M := TransitiveModel.trans Q.B_mem hτ₁'
        have hτ₂M := TransitiveModel.trans Q.B_mem hτ₂'
        have hτ₁N := Q.B_names τ₁ hτ₁'
        have hτ₂N := Q.B_names τ₂ hτ₂'
        obtain ⟨σ, hσM, hσN, rfl⟩ := TransitiveModel.trans (Q.eval hG).P_mem hr
        have hrel_le : ∀ {τ}, τ ∈ M.carrier → IsName P.P τ →
            (Q.eval hG).Le (val G σ) (val G τ) →
            ∃ q ∈ G, ForcesMem P q (opairName P.one σ τ) Q.qLe := by
          intro τ hτM hτN hle
          have hmem : ZFSet.pair (val G σ) (val G τ) ∈ val G Q.qLe := by
            rw [← Q.eval_le hG]; exact hle
          rw [← val_opairName hG.one_mem (σ := σ) (τ := τ)] at hmem
          exact (truth_mem hG (opairName_mem P.one_mem hσM hτM) Q.Q_le_mem
            (isName_opairName P.one_mem_P hσN hτN) Q.Q_le_name).mp hmem
        have hσP : val G σ ∈ val G Q.qP := by rw [← Q.eval_P hG]; exact hr
        obtain ⟨q₀, hq₀G, hfσ⟩ :=
          (truth_mem hG hσM Q.Q_P_mem hσN Q.Q_P_name).mp hσP
        obtain ⟨q₁, hq₁G, hf₁⟩ := hrel_le hτ₁M hτ₁N hrx
        obtain ⟨q₂, hq₂G, hf₂⟩ := hrel_le hτ₂M hτ₂N hry
        obtain ⟨p₀, hp₀G, hp₀1, hp₀2⟩ := hG.directed hp₁G hp₂G
        obtain ⟨u₁, hu₁G, hu₁p, hu₁q⟩ := hG.directed hp₀G hq₀G
        obtain ⟨u₂, hu₂G, hu₂1, hu₂2⟩ := hG.directed hq₁G hq₂G
        obtain ⟨u, huG, hu1, hu2⟩ := hG.directed hu₁G hu₂G
        have huP := hG.subset huG
        have hufσ : ForcesMem P u σ Q.qP := hfσ.mono (hu1.trans hu₁q)
        obtain ⟨σ', hσ'B, hσ'eq⟩ := Q.B_full u huP σ hσM hσN hufσ
        have hσ'M := TransitiveModel.trans Q.B_mem hσ'B
        have hσ'N := Q.B_names σ' hσ'B
        have hufσ' : ForcesMem P u σ' Q.qP :=
          forcesMem_of_forcesEq huP hσ'M hσ'N hσM hσN Q.Q_P_mem Q.Q_P_name hσ'eq hufσ
        have hle₁ : ForcesMem P u (opairName P.one σ' τ₁) Q.qLe :=
          forcesLe_of_forcesEq huP hσ'M hσ'N hσM hσN hτ₁M hτ₁N hσ'eq
            (hf₁.mono (hu2.trans hu₂1))
        have hle₂ : ForcesMem P u (opairName P.one σ' τ₂) Q.qLe :=
          forcesLe_of_forcesEq huP hσ'M hσ'N hσM hσN hτ₂M hτ₂N hσ'eq
            (hf₂.mono (hu2.trans hu₂2))
        have hu_mem : ZFSet.pair u σ' ∈ twoStepP M P Q :=
          mem_twoStepP.mpr ⟨huP, hσ'B, hufσ'⟩
        exact hanti.2 _ hA₁ _ hA₂ hne_pr ⟨ZFSet.pair u σ', hu_mem,
          twoStepPoset_le_iff.mpr ⟨hu_mem, hanti.1 hA₁,
            hu1.trans (hu₁p.trans hp₀1), hle₁⟩,
          twoStepPoset_le_iff.mpr ⟨hu_mem, hanti.1 hA₂,
            hu1.trans (hu₁p.trans hp₀2), hle₂⟩⟩
      let T := ZFSet.sep (fun x ↦ ∃ p ∈ genericSet P G, ∃ τ ∈ Q.B,
          ZFSet.pair p τ ∈ B ∧ ZFSet.pair τ x ∈ val G E) (Q.eval hG).P
      have hTdef : Definable1 W fun x ↦
          ∃ p ∈ genericSet P G, ∃ τ ∈ Q.B,
            ZFSet.pair p τ ∈ B ∧ ZFSet.pair τ x ∈ val G E :=
        (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsub hBm)
          ((Delta0Pred.pair_mem_const hTW hNW hBmem 1 0).and
            (Delta0Pred.pair_mem_const hTW hNW hEGM 0 2)).toDefinable)).of_iff
          fun _ _ ↦ Iff.rfl
      have hTmem : T ∈ W := sep_mem_of_definable hTdef (Q.eval hG).P_mem
      have hT_anti : (Q.eval hG).IsAntichain T := by
        refine ⟨fun _ hx ↦ (ZFSet.mem_sep.mp hx).1, ?_⟩
        intro x hx y hy hne hc
        obtain ⟨-, p₁, -, τ₁, hτ₁, hB₁, hE₁⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨-, p₂, -, τ₂, hτ₂, hB₂, hE₂⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨σ₁, -, -, he₁⟩ := (hEVal hG.one_mem _).mp hE₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨σ₂, -, -, he₂⟩ := (hEVal hG.one_mem _).mp hE₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        have heq := hcompat_pair hB₁ hB₂ hc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact hne rfl
      have hTc : IsCountableIn W T := hQ G hG T hTmem hT_anti
      have hB_count : IsCountableIn W B := by
        let Rel (pr x : ZFSet.{u}) : Prop :=
          ∃ p ∈ genericSet P G, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧ ZFSet.pair τ x ∈ val G E
        have hRel : Definable2 W Rel :=
          (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsub hBm)
            ((Delta0Pred.isPair hTW hNW 1 0 2).and
              (Delta0Pred.pair_mem_const hTW hNW hEGM 0 3)).toDefinable)).of_iff
            fun _ _ ↦ Iff.rfl
        refine SouslinPair.countable_of_relation hBmem hTmem hTc hRel ?_ ?_
        · intro pr hpr
          obtain ⟨hprA, p, hp, τ, hτ, rfl⟩ := ZFSet.mem_sep.mp hpr
          have hmem := mem_twoStepP.mp (hanti.1 hprA)
          have hpG := (mem_genericSet hG.subset).mp hp
          have hxP : val G τ ∈ (Q.eval hG).P := by
            rw [Q.eval_P hG]
            exact (forcesMem_iff_forall_generic M P hmem.1
              (TransitiveModel.trans Q.B_mem hτ) Q.Q_P_mem
              (Q.B_names τ hτ) Q.Q_P_name).mp hmem.2.2 G hG hpG
          have hxE : ZFSet.pair τ (val G τ) ∈ val G E :=
            (hEVal hG.one_mem _).mpr ⟨τ, hτ, Q.B_names τ hτ, rfl⟩
          exact ⟨val G τ, ZFSet.mem_sep.mpr ⟨hxP, p, hp, τ, hτ, hpr, hxE⟩,
            p, hp, τ, hτ, rfl, hxE⟩
        · rintro pr₁ hpr₁ pr₂ hpr₂ x hx ⟨p₁, -, τ₁, hτ₁, rfl, hE₁⟩
            ⟨p₂, -, τ₂, hτ₂, rfl, hE₂⟩
          obtain ⟨σ₁, -, -, he₁⟩ := (hEVal hG.one_mem _).mp hE₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
          obtain ⟨σ₂, -, -, he₂⟩ := (hEVal hG.one_mem _).mp hE₂
          obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp he₂
          have hxP := (ZFSet.mem_sep.mp hx).1
          exact hcompat_pair hpr₁ hpr₂ ⟨val G τ₁, hxP,
            (Q.eval hG).le_refl _ hxP,
            hval ▸ (Q.eval hG).le_refl _ hxP⟩
      exact ⟨B, hBmem, ZFSet.sep_subset, hB_count, fun u hu pr hpr ⟨p, hp, τ, hτ, heq, hup⟩ ↦
        ZFSet.mem_sep.mpr ⟨hpr, p, (mem_genericSet hG.subset).mpr (hG.upward hu hp hup),
          τ, hτ, heq⟩⟩)
  refine isCountableIn_of_subset hAm hSm ?_ hSc
  intro pr hpr
  obtain ⟨p, hp, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp (by
    have := hanti.1 hpr
    change pr ∈ twoStepP M P Q at this; unfold twoStepP at this; exact ZFSet.sep_subset this)
  exact hh p hp (ZFSet.pair p τ) hpr ⟨p, hp, τ, hτ, rfl, P.le_refl p hp⟩

end TopologyByExample.Forcing.CaptureTheta
