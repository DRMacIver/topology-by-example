/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Reflection
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Size
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# The iteration forces the proper forcing axiom

Let `κ` be supercompact in `M`. Every extension of `M` by the iteration of length `κ` guided by a
Laver function satisfies the proper forcing axiom.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- First-order formula expressing "there exists a filter `F` on `(v_0, v_1, v_2)` meeting every
member of `v_3`". -/
private def ZFFormula.existsMeetingFilterF : ZFFormula :=
  .ex (.and (subset 0 1)
    (.and (ZFFormula.mem 3 0)
      (.and (ball 0 (ball 2 (imp (pairMemF 1 0 4) (ZFFormula.mem 0 2))))
        (.and (ball 0 (ball 1 (bex 2 (.and (pairMemF 0 2 5) (pairMemF 0 1 5)))))
          (ball 4 (bex 1 (ZFFormula.mem 0 1)))))))

private theorem realize_existsMeetingFilterF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hPM : ρ 0 ∈ M) (hLeM : ρ 1 ∈ M) (hDM : ρ 3 ∈ M) :
    Realize M ZFFormula.existsMeetingFilterF ρ ↔
      ∃ F ∈ M, F ⊆ ρ 0 ∧ ρ 2 ∈ F ∧
        (∀ p ∈ F, ∀ q ∈ ρ 0, ZFSet.pair p q ∈ ρ 1 → q ∈ F) ∧
        (∀ p₁ ∈ F, ∀ p₂ ∈ F, ∃ r ∈ F, ZFSet.pair r p₁ ∈ ρ 1 ∧ ZFSet.pair r p₂ ∈ ρ 1) ∧
        (∀ D ∈ ρ 3, ∃ r ∈ F, r ∈ D) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.existsMeetingFilterF
  rw [realize_ex]
  refine exists_congr fun F => and_congr_right fun hFM => ?_
  rw [realize_and, realize_subset hT (by simpa using hFM), realize_and, realize_mem,
    realize_and, realize_ball_of_transitive hT (by simpa only [envCons_zero] using hFM),
    realize_and, realize_ball_of_transitive hT (by simpa only [envCons_zero] using hFM),
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hDM)]
  simp only [envCons_zero, envCons_succ]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    and_congr (forall_congr' fun p => imp_congr_right fun _ => ?_)
      (and_congr (forall_congr' fun p₁ => imp_congr_right fun _ => ?_)
        (forall_congr' fun D => imp_congr_right fun _ => ?_))
  · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM), realize_mem]; rfl
  · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]
    refine forall_congr' fun p₂ => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hLeM), realize_pairMemF (by simpa using hLeM)]
    rfl
  · rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]; rfl

/-- Elements of `κ` belong to `V_κ`. -/
theorem mem_vStageIn_of_mem {M : CTM.{u}} {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) {x : ZFSet.{u}} (hx : x ∈ κ) :
    x ∈ vStageIn M.carrier κ :=
  (mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mpr
    ⟨TransitiveModel.trans hSC.1 hx, ZFSet.rank_lt_of_mem hx⟩

/-- Let `liftEmb` be an elementary embedding of a model `V` into a model `N_ext` which fixes `ω₁`
and its elements. If it maps some generic filter for `Q` onto a set of `N_ext`, then for every
family in `V` of at most `ℵ₁` dense sets of `Q` there is a filter of `Q` in `V` which meets all its
members. -/
theorem filter_of_reflection (V : CTM.{u}) (Q : ForcingPoset V.carrier)
    (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u})
    (hLiftMem : ∀ x ∈ V.carrier, liftEmb x ∈ N_ext.carrier)
    (hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ V.carrier) →
      (Realize V.carrier φ ρ ↔ Realize N_ext.carrier φ (liftEmb ∘ ρ)))
    (hLiftAleph1 : liftEmb (aleph1In V.carrier) = aleph1In V.carrier)
    (hLiftξ : ∀ ξ ∈ aleph1In V.carrier, liftEmb ξ = ξ)
    (hH : IsGeneric Q H) (hH'N : H' ∈ N_ext.carrier)
    (hH'Iff : ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) :
    HasFiltersIn V.carrier Q := by
  let MG := V.carrier
  have : TransitiveModel MG := V.model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hLiftAleph1 : liftEmb (aleph1In MG) = aleph1In MG := hLiftAleph1
  intro 𝒟 h𝒟MG h𝒟Size h𝒟Dense
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with rfl | ⟨D₀, hD₀⟩
  · let F₀ := ZFSet.sep (fun r => Q.Le Q.one r) Q.P
    have hF₀MG : F₀ ∈ MG := TransitiveModel.sep_mem_of_definable
      (((Q.delta0_le 0 1).spec Q.one_mem).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Q.P_mem
    refine ⟨F₀, hF₀MG, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_refl Q.one Q.one_mem_P⟩,
      fun p hp q hqP hLe => ZFSet.mem_sep.mpr ⟨hqP, (ZFSet.mem_sep.mp hp).2.trans hLe⟩,
      fun p₁ hp₁ p₂ hp₂ => ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_refl Q.one Q.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp₁).2, (ZFSet.mem_sep.mp hp₂).2⟩,
      fun D hD => (ZFSet.notMem_empty D hD).elim⟩
  · -- Nonempty `𝒟`: get surjection `g : ℵ₁^{MG} ↠ 𝒟`.
    obtain ⟨g, hgMG, hgFunc, hgSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟MG aleph1In_mem hD₀ h𝒟Size
    have : TransitiveModel N_ext.carrier := N_ext.model
    have hTransN := TransitiveModel.trans (M := N_ext.carrier)
    -- Show `liftEmb` preserves `∈`, `⊆`, pairs.
    have hLiftMemIff : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb a ∈ liftEmb b ↔ a ∈ b := fun a ha b hb =>
      (hLiftElem (.mem 0 1) (envCons a (envCons b (fun _ => ∅)))
        (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).symm
    have hLiftPair : ∀ a ∈ MG, ∀ b ∈ MG,
        liftEmb (ZFSet.pair a b) = ZFSet.pair (liftEmb a) (liftEmb b) := fun a ha b hb =>
      (realize_isPair hTransN (hLiftMem _ (TransitiveModel.pair_mem ha hb))).mp
        ((hLiftElem (ZFFormula.isPair 0 1 2)
          (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
          (fun | 0 => ha | 1 => hb | 2 => TransitiveModel.pair_mem ha hb
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((realize_isPair hTransMG (TransitiveModel.pair_mem ha hb)).mpr rfl))
    -- In `N_ext`, `liftEmb g` is a surjection `ℵ₁^{MG} ↠ liftEmb 𝒟`.
    have hjgSurj : IsSurjection (aleph1In MG) (liftEmb 𝒟) (liftEmb g) := by
      have hR := (hLiftElem (.and (ZFFormula.isFunc 0 1 2)
          (ZFFormula.ball 1 (ZFFormula.bex 1 (ZFFormula.pairMemF 0 1 4))))
        (envCons (aleph1In MG) (envCons 𝒟 (envCons g (fun _ => ∅))))
        (fun | 0 => aleph1In_mem | 1 => h𝒟MG | 2 => hgMG
             | _ + 3 => TransitiveModel.empty_mem MG)).mp (by
          rw [realize_and, ZFFormula.realize_isFunc hTransMG aleph1In_mem h𝒟MG hgMG,
            realize_ball_of_transitive hTransMG h𝒟MG]
          exact ⟨hgFunc, fun D hD => by
            rw [realize_bex_of_transitive hTransMG aleph1In_mem]
            obtain ⟨ξ, hξ, hξD⟩ := hgSurj D hD
            exact ⟨ξ, hξ, (realize_pairMemF hgMG).mpr hξD⟩⟩)
      rw [realize_and, ZFFormula.realize_isFunc hTransN (hLiftMem _ aleph1In_mem)
        (hLiftMem _ h𝒟MG) (hLiftMem _ hgMG),
        realize_ball_of_transitive hTransN (hLiftMem _ h𝒟MG)] at hR
      refine ⟨by simpa [hLiftAleph1] using hR.1, fun D' hD' => ?_⟩
      have h1 := hR.2 D' hD'
      rw [realize_bex_of_transitive hTransN (hLiftMem _ aleph1In_mem)] at h1
      obtain ⟨ξ, hξ, hξD'⟩ := h1
      exact ⟨ξ, hLiftAleph1 ▸ hξ, (realize_pairMemF (hLiftMem _ hgMG)).mp hξD'⟩
    -- Build the upward closure `F := { r ∈ liftEmb Q.P | ∃ y ∈ H', (y, r) ∈ liftEmb Q.le }`:
    let QP' := liftEmb Q.P; let Qle' := liftEmb Q.le; let Qone' := liftEmb Q.one
    have hQP'N := hLiftMem _ Q.P_mem; have hQle'N := hLiftMem _ Q.le_mem
    have hQone'N := hLiftMem _ Q.one_mem
    let F := ZFSet.sep (fun r => ∃ y ∈ H', ZFSet.pair y r ∈ Qle') QP'
    have hFN : F ∈ N_ext.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair y (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD := hRaw.toDefinable1 (M := N_ext.carrier) [H', Qle'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hQP'N
    -- Check `Q'` is a raw forcing poset in `N_ext` (by elementarity of `liftEmb`):
    have hRawQ' : IsRawForcingPoset QP' Qle' Qone' :=
      (realize_isRawForcingPosetF hQP'N hQle'N hQone'N).mp
        ((hLiftElem (ZFFormula.isRawForcingPosetF 0 1 2)
          (envCons Q.P (envCons Q.le (envCons Q.one (fun _ => ∅))))
          (fun | 0 => Q.P_mem | 1 => Q.le_mem | 2 => Q.one_mem
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((realize_isRawForcingPosetF Q.P_mem Q.le_mem Q.one_mem).mpr
            ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
             fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2, Q.le_one⟩))
    -- Verify `N_ext` realizes `existsMeetingFilterF` at `(QP', Qle', Qone', liftEmb 𝒟)`.
    have hRealN : Realize N_ext.carrier ZFFormula.existsMeetingFilterF
        (liftEmb ∘ envCons Q.P (envCons Q.le (envCons Q.one (envCons 𝒟 (fun _ => ∅))))) := by
      rw [realize_existsMeetingFilterF hQP'N hQle'N (hLiftMem _ h𝒟MG)]
      refine ⟨F, hFN, ZFSet.sep_subset, ?_, ?_, ?_, ?_⟩
      · exact ZFSet.mem_sep.mpr ⟨hRawQ'.1, Qone', (hH'Iff Qone').mpr ⟨Q.one, hH.one_mem, rfl⟩,
          hRawQ'.2.2.1 Qone' hRawQ'.1⟩
      · intro p hpF q hqQP' hpq
        obtain ⟨hpQP', y, hyH', hyp⟩ := ZFSet.mem_sep.mp hpF
        have hyQP' : y ∈ QP' := by
          obtain ⟨q₀, hq₀H, rfl⟩ := (hH'Iff y).mp hyH'
          exact (hLiftMemIff q₀ (hTransMG Q.P_mem (hH.subset hq₀H)) Q.P Q.P_mem).mpr
            (hH.subset hq₀H)
        exact ZFSet.mem_sep.mpr
          ⟨hqQP', y, hyH', hRawQ'.2.2.2.1 y hyQP' p hpQP' q hqQP' hyp hpq⟩
      · intro p₁ hp₁ p₂ hp₂
        obtain ⟨hp₁P, y₁, hy₁H', hy₁p₁⟩ := ZFSet.mem_sep.mp hp₁
        obtain ⟨hp₂P, y₂, hy₂H', hy₂p₂⟩ := ZFSet.mem_sep.mp hp₂
        obtain ⟨q₁, hq₁H, rfl⟩ := (hH'Iff y₁).mp hy₁H'
        obtain ⟨q₂, hq₂H, rfl⟩ := (hH'Iff y₂).mp hy₂H'
        obtain ⟨r, hrH, hrq₁, hrq₂⟩ := hH.directed hq₁H hq₂H
        have hrMG := hTransMG Q.P_mem (hH.subset hrH)
        have hq₁MG := hTransMG Q.P_mem (hH.subset hq₁H)
        have hq₂MG := hTransMG Q.P_mem (hH.subset hq₂H)
        have hrP' : liftEmb r ∈ QP' :=
          (hLiftMemIff r hrMG Q.P Q.P_mem).mpr (hH.subset hrH)
        have hrq₁' : ZFSet.pair (liftEmb r) (liftEmb q₁) ∈ Qle' :=
          hLiftPair r hrMG q₁ hq₁MG ▸
            (hLiftMemIff _ (TransitiveModel.pair_mem hrMG hq₁MG) Q.le Q.le_mem).mpr hrq₁
        have hrq₂' : ZFSet.pair (liftEmb r) (liftEmb q₂) ∈ Qle' :=
          hLiftPair r hrMG q₂ hq₂MG ▸
            (hLiftMemIff _ (TransitiveModel.pair_mem hrMG hq₂MG) Q.le Q.le_mem).mpr hrq₂
        have hq₁P' : liftEmb q₁ ∈ QP' := (hLiftMemIff q₁ hq₁MG Q.P Q.P_mem).mpr (hH.subset hq₁H)
        have hq₂P' : liftEmb q₂ ∈ QP' := (hLiftMemIff q₂ hq₂MG Q.P Q.P_mem).mpr (hH.subset hq₂H)
        have hrF : liftEmb r ∈ F := ZFSet.mem_sep.mpr ⟨hrP', liftEmb r,
          (hH'Iff _).mpr ⟨r, hrH, rfl⟩, hRawQ'.2.2.1 _ hrP'⟩
        exact ⟨liftEmb r, hrF, hRawQ'.2.2.2.1 _ hrP' _ hq₁P' _ hp₁P hrq₁' hy₁p₁,
          hRawQ'.2.2.2.1 _ hrP' _ hq₂P' _ hp₂P hrq₂' hy₂p₂⟩
      · intro D' hD'
        obtain ⟨ξ, hξ, hξD'⟩ := hjgSurj.2 D' hD'
        have hξMG := hTransMG aleph1In_mem hξ
        have hDMG' : apply g ξ ∈ 𝒟 := apply_mem_codomain hgFunc hξ
        have hDMemMG := hTransMG h𝒟MG hDMG'
        have hD'Eq : D' = liftEmb (apply g ξ) := by
          have hgApp := pair_apply_mem (isFunction_of_isFunc hgFunc)
            ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
          have hjApp : ZFSet.pair ξ (liftEmb (apply g ξ)) ∈ liftEmb g := by
            have h1 := (hLiftMemIff _ (TransitiveModel.pair_mem hξMG hDMemMG) g hgMG).mpr hgApp
            rwa [hLiftPair ξ hξMG (apply g ξ) hDMemMG, hLiftξ ξ hξ] at h1
          exact (isFunction_of_isFunc hjgSurj.1).2 ξ D' (liftEmb (apply g ξ)) hξD' hjApp
        obtain ⟨q, hqH, hqD⟩ :=
          hH.meets_dense (apply g ξ) hDMemMG (h𝒟Dense (apply g ξ) hDMG')
        have hqMG := hTransMG Q.P_mem (hH.subset hqH)
        have hqP' : liftEmb q ∈ QP' := (hLiftMemIff q hqMG Q.P Q.P_mem).mpr (hH.subset hqH)
        have hqF : liftEmb q ∈ F := ZFSet.mem_sep.mpr ⟨hqP', liftEmb q,
          (hH'Iff _).mpr ⟨q, hqH, rfl⟩, hRawQ'.2.2.1 _ hqP'⟩
        exact ⟨liftEmb q, hqF, hD'Eq.symm ▸ (hLiftMemIff q hqMG (apply g ξ) hDMemMG).mpr hqD⟩
    -- Reflect `existsMeetingFilterF` back to `MG` by elementarity of `liftEmb`.
    have hRealMG := (hLiftElem ZFFormula.existsMeetingFilterF
      (envCons Q.P (envCons Q.le (envCons Q.one (envCons 𝒟 (fun _ => ∅)))))
      (fun | 0 => Q.P_mem | 1 => Q.le_mem | 2 => Q.one_mem | 3 => h𝒟MG
           | _ + 4 => TransitiveModel.empty_mem MG)).mpr hRealN
    exact (realize_existsMeetingFilterF Q.P_mem Q.le_mem h𝒟MG).mp hRealMG

/-- For any `M : CTM`, supercompact `κ ∈ M`, Laver function `f`, and generic `G_κ` for
`pfaIterPoset`, the generic extension `M[G_κ]` satisfies `PFAIn (M.extend P_κ hG_κ).carrier`. -/
theorem pfaIter_satisfies_PFAIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    PFAIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  intro Q hQ
  have h1 := pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ
  have hV := mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC)
  obtain ⟨N, i, H, H', hi, he, hfix, hH, hH', hiff⟩ := pfa_reflection_lemma M hSC hfLaver hG_κ Q hQ
  exact filter_of_reflection _ Q N i H H' hi he (h1 ▸ hfix _ hV)
    (fun ξ hξ ↦ hfix ξ (vStageIn_trans hSC.1 hSC.2.2.1.1.1 hV (h1 ▸ hξ))) hH hH' hiff

end

end TopologyByExample.Forcing
