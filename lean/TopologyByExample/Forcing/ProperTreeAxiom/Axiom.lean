/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Reflect
import all TopologyByExample.Forcing.Examples.PFAModelCore

/-!
# The forcing axiom for proper posets which keep a property

Let `φ` be an iterable property which holds at a small set `W`. From a supercompact cardinal we
obtain a generic extension with the same `ω₁` in which `φ` still holds at `W`, and in which every
proper poset keeping `φ` at `W` has filters meeting any `ℵ₁` dense sets.

The proof of `filter_of_reflection` is adapted from that of `pfaIter_satisfies_PFAIn` in
`TopologyByExample.Forcing.Examples.PFAModelCore`, which was written by Gemini (Google's AI model)
and refactored by Antigravity (Google's AI model) working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- There are filters of `Q` in `N` which meet all members of a family of `ℵ₁` dense sets. -/
def HasFiltersIn (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N) : Prop :=
  ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) → (∀ D ∈ 𝒟, Q.IsDense D) →
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

/-- **The forcing axiom for proper posets which keep a property.** Every proper poset which forces
`φ` at `W` has filters meeting any `ℵ₁` dense sets. -/
def KeepingAxiomIn (φ : ZFFormula) (W : ZFSet.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] :
    Prop :=
  ∀ Q : ForcingPoset N, IsProperIn N Q → ForcesAt φ N Q.P Q.le Q.one W ∅ → HasFiltersIn N Q

/-- If an embedding of a model maps some generic filter for `Q` onto a set of the target model, then
`Q` has filters meeting any `ℵ₁` dense sets. -/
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

/-- **The model.** A supercompact cardinal gives a generic extension by a proper poset in which a
given iterable property of a small set still holds and the forcing axiom for proper posets keeping
the property holds. -/
theorem IsIterable.exists_keepingAxiom {φ : ZFFormula} (hφ : IsIterable.{u} φ) (M : CTM.{u})
    {κ W : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ) (hW : W ∈ vStageIn M.carrier κ)
    (h : Holds φ M.carrier W) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsProperIn M.carrier P ∧ HasKappaCC M.carrier P κ ∧
      Holds φ (M.extend P hG).carrier W ∧ KeepingAxiomIn φ W (M.extend P hG).carrier := by
  have hκo := hSC.2.2.1.1.1
  have hWM := ((mem_vStageIn_iff hSC.1 hκo).mp hW).1
  obtain ⟨f, -, hf⟩ := exists_laverFunction_of_supercompact hSC
  have h0 := TransitiveModel.empty_mem M.carrier
  obtain ⟨g, hg, hgV, hclosed, hvals⟩ := exists_guide (keepF.{u} φ) hSC.1 hκo hf.1 hf.2.1
    (empty_mem_vStageIn hSC.1 hSC.2.1 hκo) (check_mem h0 hWM)
  have hall (K) (hK : IsGeneric (pfaIterPoset M hSC.1 hκo hg) K) :
      Holds φ (M.extend _ hK).carrier W :=
    hφ.holds_guided hSC.1 hκo hf.1 (isFunction_of_isFunc hf.2.1) hg hWM h hvals
      (ZFSet.mem_insert κ κ) hK
  let P := pfaIterPoset M hSC.1 hκo hg
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  refine ⟨P, G, hG, pfaIterPoset_isProper M hSC.1 hκo hg, pfaIterPoset_hasKappaCC M hSC hg hgV,
    hall G hG, fun Q hQ hQk ↦ ?_⟩
  obtain ⟨N, i, H, H', hi, he, hfix, hH, hH', hiff⟩ := reflection_of_keeps hφ hSC hf hg hgV hW
    hclosed hall hG Q hQ
      ((forcesAt_iff _ Q (subset_genericExtension _ hG.one_mem hWM)).mp hQk)
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    pfaIterPoset_preserves_aleph1 M hSC.1 hκo hg hG
  have hV := mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC)
  exact filter_of_reflection _ Q N i H H' hi he (h1 ▸ hfix _ hV)
    (fun ξ hξ ↦ hfix ξ (vStageIn_trans hSC.1 hκo hV (h1 ▸ hξ))) hH hH' hiff

end TopologyByExample.Forcing
