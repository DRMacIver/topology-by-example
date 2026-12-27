/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Collapse.ToAlephOne
public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Holds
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
# The iteration makes `κ` the second uncountable cardinal

Let `κ` be supercompact in `M`, and consider an extension of `M` by the iteration of length `κ`
guided by a Laver function. Every ordinal below `κ` has size at most `ℵ₁` in the extension, and `κ`
is `ω₂` of the extension.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Let `liftEmb` be an elementary embedding of a model `V` into a model `N_ext` which fixes `ω₁`,
`μ` and their elements. If it maps some generic filter for the collapse of `μ` to `ω₁` onto a set of
`N_ext`, then `μ` has size at most `ℵ₁` in `V`. -/
theorem collapse_of_reflection (V : CTM.{u}) {μ y₀ : ZFSet.{u}} (hμMG : μ ∈ V.carrier)
    (hy₀ : y₀ ∈ μ) (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u})
    (H' : ZFSet.{u}) (hLiftMem : ∀ x ∈ V.carrier, liftEmb x ∈ N_ext.carrier)
    (hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ V.carrier) →
      (Realize V.carrier φ ρ ↔ Realize N_ext.carrier φ (liftEmb ∘ ρ)))
    (hLiftω₁ : liftEmb (aleph1In V.carrier) = aleph1In V.carrier) (hLiftμ : liftEmb μ = μ)
    (hLiftξ : ∀ ξ ∈ aleph1In V.carrier, liftEmb ξ = ξ) (hLiftμ' : ∀ ξ ∈ μ, liftEmb ξ = ξ)
    (hH : IsGeneric (collOmega1Poset V.carrier μ hμMG) H) (hH'N : H' ∈ N_ext.carrier)
    (hH'Iff : ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) :
    HasInjectionIn V.carrier μ (aleph1In V.carrier) := by
  let MG := V.carrier
  have : TransitiveModel MG := V.model
  have : TransitiveModel N_ext.carrier := N_ext.model
  have hTransMG := TransitiveModel.trans (M := MG)
  let Q := collOmega1Poset MG μ hμMG
  have hLiftω₁ : liftEmb (aleph1In MG) = aleph1In MG := hLiftω₁
  have hTransN := TransitiveModel.trans (M := N_ext.carrier)
  have hLiftMemIff : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb a ∈ liftEmb b ↔ a ∈ b := fun a ha b hb =>
    (hLiftElem (.mem 0 1) (envCons a (envCons b (fun _ => ∅)))
      (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).symm
  have hLiftPair : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb (ZFSet.pair a b) =
      ZFSet.pair (liftEmb a) (liftEmb b) := fun a ha b hb =>
    (ZFFormula.realize_isPair hTransN (hLiftMem _ (TransitiveModel.pair_mem ha hb))).mp
      ((hLiftElem (ZFFormula.isPair 0 1 2)
        (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
        (fun | 0 => ha | 1 => hb | 2 => TransitiveModel.pair_mem ha hb
             | _ + 3 => TransitiveModel.empty_mem MG)).mp
        ((ZFFormula.realize_isPair hTransMG (TransitiveModel.pair_mem ha hb)).mpr rfl))
  have hLiftSub : ∀ a ∈ MG, ∀ b ∈ MG, a ⊆ b → liftEmb a ⊆ liftEmb b := fun a ha b hb hab => by
    have hR := (hLiftElem (ZFFormula.ball 0 (.mem 0 2)) (envCons a (envCons b (fun _ => ∅)))
      (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).mp (by
        rw [realize_ball_of_transitive hTransMG ha]; exact fun z hz => hab hz)
    rw [realize_ball_of_transitive hTransN (hLiftMem _ ha)] at hR; exact hR
  have hω₁N : aleph1In MG ∈ N_ext.carrier := hLiftω₁ ▸ hLiftMem _ aleph1In_mem
  have hμN : μ ∈ N_ext.carrier := hLiftμ ▸ hLiftMem _ hμMG
  -- `g := ⋃₀ H' ∈ N_ext` is a partial function `ω₁ ⇀ μ` whose range covers `μ`.
  let g := ZFSet.sUnion H'
  have hgN : g ∈ N_ext.carrier := TransitiveModel.sUnion_mem hH'N
  have hLiftQFunc : ∀ q ∈ H, IsFunction (liftEmb q) ∧
      liftEmb q ⊆ ZFSet.prod (aleph1In MG) μ := fun q hqH => by
    obtain ⟨hqMG, hqSub, hqFn, _⟩ := (mem_collOmega1Poset_P hμMG).mp (hH.subset hqH)
    have hqDomSub : dom q ⊆ aleph1In MG := fun α hα => by
      obtain ⟨y, hαy⟩ := mem_dom.mp hα; exact (ZFSet.pair_mem_prod.mp (hqSub hαy)).1
    have hqFunc : ZFSet.IsFunc (dom q) μ q :=
      ⟨fun pr hpr => by
        obtain ⟨α, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hqSub hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hpr⟩, hy⟩,
       fun α hα => by
        obtain ⟨y, hαy⟩ := mem_dom.mp hα
        exact ⟨y, hαy, fun y' hαy' => hqFn.2 α y' y hαy' hαy⟩⟩
    have hjFunc : ZFSet.IsFunc (liftEmb (dom q)) μ (liftEmb q) := by
      have hR := (hLiftElem (ZFFormula.isFunc 0 1 2)
        (envCons (dom q) (envCons μ (envCons q (fun _ => ∅))))
        (fun | 0 => dom_mem hqMG | 1 => hμMG | 2 => hqMG
             | _ + 3 => TransitiveModel.empty_mem MG)).mp
        ((ZFFormula.realize_isFunc hTransMG (dom_mem hqMG) hμMG hqMG).mpr hqFunc)
      rw [ZFFormula.realize_isFunc hTransN (hLiftMem _ (dom_mem hqMG))
        (hLiftMem _ hμMG) (hLiftMem _ hqMG)] at hR
      simpa only [Function.comp_apply, envCons_zero, envCons_succ, hLiftμ] using hR
    have hjDomSub : liftEmb (dom q) ⊆ aleph1In MG :=
      hLiftω₁ ▸ hLiftSub _ (dom_mem hqMG) _ aleph1In_mem hqDomSub
    exact ⟨isFunction_of_isFunc hjFunc, fun z hz => by
      obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hjFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hjDomSub hα, hy⟩⟩
  have hgSub : g ⊆ ZFSet.prod (aleph1In MG) μ := fun z hz => by
    obtain ⟨s, hsH', hzs⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨q, hqH, rfl⟩ := (hH'Iff s).mp hsH'
    exact (hLiftQFunc q hqH).2 hzs
  have hgFn : IsFunction g := by
    refine ⟨fun z hz => by
      obtain ⟨α, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hgSub hz); exact ⟨α, y, rfl⟩,
     fun α y₁ y₂ h1 h2 => ?_⟩
    obtain ⟨s₁, hs₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨s₂, hs₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨q₁, hq₁H, rfl⟩ := (hH'Iff s₁).mp hs₁
    obtain ⟨q₂, hq₂H, rfl⟩ := (hH'Iff s₂).mp hs₂
    obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁H hq₂H
    have hq₁q := ((collOmega1Poset_le_iff hμMG).mp hqq₁).2.2
    have hq₂q := ((collOmega1Poset_le_iff hμMG).mp hqq₂).2.2
    have hqMG := hTransMG Q.P_mem (hH.subset hqH)
    exact (hLiftQFunc q hqH).1.2 α y₁ y₂
      (hLiftSub q₁ (hTransMG Q.P_mem (hH.subset hq₁H)) q hqMG hq₁q h1')
      (hLiftSub q₂ (hTransMG Q.P_mem (hH.subset hq₂H)) q hqMG hq₂q h2')
  have hgSurj : ∀ y ∈ μ, ∃ α ∈ aleph1In MG, ZFSet.pair α y ∈ g := fun y hy => by
    obtain ⟨hDyMG, hDyDense⟩ := collOmega1Poset_dense_ran hμMG hy
    obtain ⟨q, hqH, hqDy⟩ := hH.meets_dense _ hDyMG hDyDense
    obtain ⟨_, α, hα1, hαyq⟩ := ZFSet.mem_sep.mp hqDy
    have hαMG := hTransMG aleph1In_mem hα1; have hyMG := hTransMG hμMG hy
    have hLiftα : liftEmb α = α := hLiftξ α hα1
    have hLifty : liftEmb y = y := hLiftμ' y hy
    have hInLift : ZFSet.pair α y ∈ liftEmb q := by
      have h1 := (hLiftMemIff _ (TransitiveModel.pair_mem hαMG hyMG) q
        (hTransMG Q.P_mem (hH.subset hqH))).mpr hαyq
      rwa [hLiftPair α hαMG y hyMG, hLiftα, hLifty] at h1
    exact ⟨α, hα1, ZFSet.mem_sUnion.mpr ⟨liftEmb q, (hH'Iff _).mpr ⟨q, hqH, rfl⟩, hInLift⟩⟩
  -- Extend `g` to a total surjection `gTot : ω₁ ↠ μ` in `N_ext`.
  let pad := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG,
      (¬ ∃ y ∈ μ, ZFSet.pair α y ∈ g) ∧ pr = ZFSet.pair α y₀) (ZFSet.prod (aleph1In MG) μ)
  have hpadN : pad ∈ N_ext.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ α ∈ ρ 1,
        (¬ ∃ y ∈ ρ 2, ZFSet.pair α y ∈ ρ 3) ∧ ρ 0 = ZFSet.pair α (ρ 4)) :=
      PureDelta0.bex 1
        (((PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 5)).not).and (PureDelta0.isPair 0 5 1))
    have hD := hRaw.toDefinable1 (M := N_ext.carrier) [aleph1In MG, μ, g, y₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω₁N
      · exact hμN
      · exact hgN
      · exact hTransN hμN hy₀)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hω₁N hμN)
  let gTot := g ∪ pad
  have hgTotN : gTot ∈ N_ext.carrier := TransitiveModel.union_mem hgN hpadN
  have hgTotFunc : ZFSet.IsFunc (aleph1In MG) μ gTot := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hgSub h)
      (fun h => (ZFSet.mem_sep.mp h).1), fun α hα => ?_⟩
    by_cases hIn : ∃ y ∈ μ, ZFSet.pair α y ∈ g
    · obtain ⟨y, hy, hαy⟩ := hIn
      refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hαy' => ?_⟩
      rcases ZFSet.mem_union.mp hαy' with h1 | h2
      · exact hgFn.2 α y' y h1 hαy
      · obtain ⟨_, α', _, hNot, hEq⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        exact (hNot ⟨y, hy, hαy⟩).elim
    · refine ⟨y₀, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy₀⟩, α, hα, hIn, rfl⟩)), fun y' hαy' => ?_⟩
      rcases ZFSet.mem_union.mp hαy' with h1 | h2
      · exact (hIn ⟨y', (ZFSet.pair_mem_prod.mp (hgSub h1)).2, h1⟩).elim
      · obtain ⟨_, α', _, _, hEq⟩ := ZFSet.mem_sep.mp h2
        exact (ZFSet.pair_inj.mp hEq).2
  have hInjN : HasInjectionIn N_ext.carrier μ (aleph1In MG) :=
    hasInjectionIn_of_hasSurjectionIn hμN hω₁N ⟨gTot, hgTotN, hgTotFunc,
      fun y hy => let ⟨α, hα, hαy⟩ := hgSurj y hy; ⟨α, hα, ZFSet.mem_union.mpr (Or.inl hαy)⟩⟩
  -- Reflect `∃ e, IsInjection μ ω₁ e` back to `MG` via `hLiftElem`.
  obtain ⟨eN, heNN, heNInj⟩ := hInjN
  have hRealN : Realize N_ext.carrier (.ex (ZFFormula.isInjectionF 1 2 0))
      (liftEmb ∘ envCons μ (envCons (aleph1In MG) (fun _ => ∅))) := by
    rw [realize_ex]
    refine ⟨eN, heNN, (realize_isInjectionF hTransN
      (by simpa [hLiftμ] using hμN) (by simpa [hLiftω₁] using hω₁N) heNN).mpr ?_⟩
    simpa only [envCons_succ, Function.comp_apply, envCons_zero, hLiftμ, hLiftω₁] using heNInj
  have hRealMG := (hLiftElem (.ex (ZFFormula.isInjectionF 1 2 0))
    (envCons μ (envCons (aleph1In MG) (fun _ => ∅)))
    (fun | 0 => hμMG | 1 => aleph1In_mem | _ + 2 => TransitiveModel.empty_mem MG)).mpr hRealN
  rw [realize_ex] at hRealMG
  obtain ⟨eMG, heMG, hInjMG⟩ := hRealMG
  exact ⟨eMG, heMG, (realize_isInjectionF hTransMG hμMG aleph1In_mem heMG).mp hInjMG⟩

/-- If `κ` is supercompact in `M` and `f` is a Laver function, then every `μ ∈ κ` injects into
`ω₁^{M[G_κ]}` inside `M[G_κ]`. -/
theorem pfaIter_collapses_lt_kappa (M : CTM.{u}) {κ f μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (hμκ : μ ∈ κ) :
    HasInjectionIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
      μ (aleph1In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier) := by
  rcases ZFSet.eq_empty_or_nonempty μ with rfl | ⟨y₀, hy₀⟩
  · exact hasInjectionIn_of_subset (TransitiveModel.empty_mem _) (ZFSet.empty_subset _)
  have hμM : μ ∈ (M.extend _ hG_κ).carrier :=
    subset_genericExtension _ hG_κ.one_mem (TransitiveModel.trans hSC.1 hμκ)
  have h1 := pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ
  have hV := mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC)
  have hμV := mem_vStageIn_of_mem hSC hμκ
  have htr {x y} := vStageIn_trans hSC.1 hSC.2.2.1.1.1 (x := x) (y := y)
  obtain ⟨N, i, H, H', hi, he, hfix, hH, hH', hiff⟩ := pfa_reflection_lemma M hSC hfLaver hG_κ
    (collOmega1Poset _ μ hμM) (isProperIn_of_isSigmaClosed _ (collOmega1Poset_isSigmaClosed hμM))
  exact collapse_of_reflection _ hμM hy₀ N i H H' hi he (h1 ▸ hfix _ hV) (hfix _ hμV)
    (fun ξ hξ ↦ hfix ξ (htr hV (h1 ▸ hξ))) (fun ξ hξ ↦ hfix ξ (htr hμV hξ)) hH hH' hiff

/-- If `κ` is supercompact in `M` and `f` is a Laver function, then `κ` is `ω₂^{M[G_κ]}`. -/
theorem pfaIter_aleph2_eq_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    aleph2In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier = κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hω₁Eq : aleph1In MG = aleph1In M.carrier :=
    pfaIterPoset_preserves_aleph1 M hκM hκOrd hfLaver.1 hG_κ
  have hω₁κ : aleph1In MG ∈ κ := hω₁Eq ▸ aleph1In_mem_of_isSupercompactIn hSC
  have hκCardMG : IsCardinalIn MG κ :=
    hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1) hG_κ hκM hκReg.1 (fun _ h => h)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := MG)) hκOrd with hlt | heq | hgt
  · exact (not_hasInjectionIn_cardSuccIn (M := MG) aleph1In_mem
      (pfaIter_collapses_lt_kappa M hSC hfLaver hG_κ hlt)).elim
  · exact heq
  · exact (hκCardMG.2 (aleph1In MG) hω₁κ
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) aleph1In_mem hgt)).elim

end

end TopologyByExample.Forcing
