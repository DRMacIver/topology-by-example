/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import all TopologyByExample.Forcing.Examples.PFAModelCore

/-!
# Cardinals in the model of the forcing axiom for posets keeping a property

Suppose that countably closed posets keep the property. Then the iteration of length `κ` collapses
all ordinals below `κ` to `ω₁`, so that `κ` becomes `ω₂`, and `2^ℵ₁ ≤ ℵ₂` holds in the extension.

The proof of `collapse_of_reflection` is taken from `pfaIter_collapses_lt_kappa`, and the bound for
the power set of `ω₁` from `pfaIter_powerset_aleph1_le_kappa`, in
`TopologyByExample.Forcing.Examples.PFAModelCore`, which was written by Gemini (Google's AI model)
and refactored by Antigravity (Google's AI model) working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- If an embedding of a model maps some generic filter for the collapse of `μ` to `ω₁` onto a set
of the target model, then `μ` has size at most `ℵ₁`. -/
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
  -- `g := ⋃₀ H' ∈ N_ext` is a partial function `ω₁ ⇀ μ` whose range covers `μ`!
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
  -- Extend `g` to a total surjection `gTot : ω₁ ↠ μ` in `N_ext`!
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
  -- Reflect `∃ e, IsInjection μ ω₁ e` back to `MG` via `hLiftElem`!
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

/-- A poset of size `κ` with the `κ`-chain condition forces `2^ℵ₁ ≤ κ` if `κ` is supercompact. -/
theorem powersetIn_aleph1_le_of_hasKappaCC (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (P : ForcingPoset M.carrier)
    (hcc : HasKappaCC M.carrier P κ) (hsize : HasInjectionIn M.carrier P.P κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hω₁Eq : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier)) κ := by
  have hκM := hSC.1
  let MG := (M.extend P hG).carrier
  have hSub : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  rw [hω₁Eq]
  have h1 := ccc_powersetIn_injects_funsIn_antichains M P hG aleph1In_mem
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier P) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC P
      hcc
      hsize
  have hFunsκ : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (antichainsIn M.carrier P)) κ :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P))
      (TransitiveModel.funsIn_mem aleph1In_mem hκM) hκM
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem P) hκM hAntκ)
      (hasInjectionIn_funsIn_aleph1_kappa hSC)
  obtain ⟨e, heM, heInj⟩ := hFunsκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub aleph1In_mem))
    (hSub (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P))) (hSub hκM) h1
    ⟨e, hSub heM, heInj⟩

/-- **The model with its cardinals.** Let `κ` be supercompact and let `φ` be an iterable property
which countably closed posets keep. Then some generic extension by a proper poset satisfies `φ` at
`W`, the forcing axiom for proper posets keeping `φ` at `W`, `ℵ₂ = κ` and `2^ℵ₁ ≤ ℵ₂`. -/
theorem IsIterable.exists_keepingAxiom_cardinals {φ : ZFFormula} (hφ : IsIterable.{u} φ)
    (hclosed : ∀ (N : CTM.{u}) (Q : ForcingPoset N.carrier) (W : ZFSet.{u}), W ∈ N.carrier →
      Holds φ N.carrier W → IsCountablyClosedIn N.carrier Q → Keeps φ W N Q)
    (M : CTM.{u}) {κ W : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hW : W ∈ vStageIn M.carrier κ) (h : Holds φ M.carrier W) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsProperIn M.carrier P ∧ HasKappaCC M.carrier P κ ∧
      Holds φ (M.extend P hG).carrier W ∧ KeepingAxiomIn φ W (M.extend P hG).carrier ∧
      aleph2In (M.extend P hG).carrier = κ ∧
      HasInjectionIn (M.extend P hG).carrier
        (powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
        (aleph2In (M.extend P hG).carrier) := by
  have hκo := hSC.2.2.1.1.1
  have hWM := ((mem_vStageIn_iff hSC.1 hκo).mp hW).1
  obtain ⟨f, -, hf⟩ := exists_laverFunction_of_supercompact hSC
  have h0 := TransitiveModel.empty_mem M.carrier
  obtain ⟨g, hg, hgV, hcl, hvals⟩ := exists_guide (keepF.{u} φ) hSC.1 hκo hf.1 hf.2.1
    (empty_mem_vStageIn hSC.1 hSC.2.1 hκo) (check_mem h0 hWM)
  have hall (K) (hK : IsGeneric (pfaIterPoset M hSC.1 hκo hg) K) :
      Holds φ (M.extend _ hK).carrier W :=
    hφ.holds_guided hSC.1 hκo hf.1 (isFunction_of_isFunc hf.2.1) hg hWM h hvals
      (ZFSet.mem_insert κ κ) hK
  let P := pfaIterPoset M hSC.1 hκo hg
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hcc : HasKappaCC M.carrier P κ := pfaIterPoset_hasKappaCC M hSC hg hgV
  have h1 : aleph1In N = aleph1In M.carrier := pfaIterPoset_preserves_aleph1 M hSC.1 hκo hg hG
  have h1κ : aleph1In N ∈ κ := h1 ▸ aleph1In_mem_of_isSupercompactIn hSC
  have hV {x} (hx : x ∈ κ) : x ∈ vStageIn M.carrier κ := mem_vStageIn_of_mem hSC hx
  have refl (Q : ForcingPoset N) (hQ : IsProperIn N Q) (hk : Keeps φ W (M.extend P hG) Q) :=
    reflection_of_keeps hφ hSC hf hg hgV hW hcl hall hG Q hQ hk
  have hcoll (μ) (hμ : μ ∈ κ) : HasInjectionIn N μ (aleph1In N) := by
    rcases ZFSet.eq_empty_or_nonempty μ with rfl | ⟨y₀, hy₀⟩
    · exact hasInjectionIn_of_subset (TransitiveModel.empty_mem N) (ZFSet.empty_subset _)
    · have hμN : μ ∈ N := hs (trans hSC.1 hμ)
      have hσ := collOmega1Poset_isSigmaClosed hμN
      obtain ⟨N', i, H, H', hi, he, hfix, hH, hH', hiff⟩ := refl (collOmega1Poset N μ hμN)
        (isProperIn_of_isSigmaClosed _ hσ)
        (hclosed (M.extend P hG) _ W (hs hWM) (hall G hG)
          ((isCountablyClosedIn_iff_isSigmaClosed _).mpr hσ))
      exact collapse_of_reflection (M.extend P hG) hμN hy₀ N' i H H' hi he (hfix _ (hV h1κ))
        (hfix _ (hV hμ)) (fun ξ hξ ↦ hfix ξ (hV (hκo.isTransitive.mem_trans hξ h1κ)))
        (fun ξ hξ ↦ hfix ξ (hV (hκo.isTransitive.mem_trans hξ hμ))) hH hH' hiff
  have hκN : IsCardinalIn N κ :=
    hasKappaCC_preserves_cardinals_ge M P hSC.1 hSC.2.2.1 hSC.2.1 hcc hG hSC.1 hSC.2.2.1.1
      fun _ h ↦ h
  have h2 : aleph2In N = κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := N)) hκo with h | h | h
    · exact (not_hasInjectionIn_cardSuccIn (M := N) aleph1In_mem (hcoll _ h)).elim
    · exact h
    · exact (hκN.2 _ h1κ (hasInjectionIn_of_mem_cardSuccIn (M := N) aleph1In_mem h)).elim
  refine ⟨P, G, hG, pfaIterPoset_isProper M hSC.1 hκo hg, hcc, hall G hG, fun Q hQ hQk ↦ ?_, h2, ?_⟩
  · obtain ⟨N', i, H, H', hi, he, hfix, hH, hH', hiff⟩ := refl Q hQ
      ((forcesAt_iff _ Q (hs hWM)).mp hQk)
    exact filter_of_reflection _ Q N' i H H' hi he (hfix _ (hV h1κ))
      (fun ξ hξ ↦ hfix ξ (hV (hκo.isTransitive.mem_trans hξ h1κ))) hH hH' hiff
  · exact h2.symm ▸ powersetIn_aleph1_le_of_hasKappaCC M hSC P hcc
      (hasInjectionIn_pfaIterPoset_kappa M hSC hg hgV) hG h1

/-- Countably closed posets keep Souslin trees. -/
theorem keeps_souslinF_of_isCountablyClosedIn (N : CTM.{u}) (Q : ForcingPoset N.carrier)
    (W : ZFSet.{u}) (hW : W ∈ N.carrier) (h : Holds souslinF N.carrier W)
    (hQ : IsCountablyClosedIn N.carrier Q) : Keeps souslinF W N Q := fun _ hH ↦
  (holds_souslinF_iff (N := (N.extend Q hH).carrier) (subset_genericExtension Q hH.one_mem hW)).mpr
    (countablyClosed_preserves_souslin_tree N Q hQ hH hW ((holds_souslinF_iff hW).mp h))

/-- **A model of the axiom with its cardinals.** A countable transitive model with a supercompact
cardinal `κ` and a Souslin tree `W` has a generic extension by a proper poset in which the proper
forcing axiom for posets keeping `W` holds, `ℵ₂ = κ` and `2^ℵ₁ ≤ ℵ₂`. -/
theorem exists_properTreeAxiom_cardinals (M : CTM.{u}) {κ W : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hW : W ∈ M.carrier)
    (h : IsBinarySouslinTreeIn M.carrier W) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsProperIn M.carrier P ∧ HasKappaCC M.carrier P κ ∧
      aleph1In (M.extend P hG).carrier = aleph1In M.carrier ∧
      ProperTreeAxiomIn W (M.extend P hG).carrier ∧
      aleph2In (M.extend P hG).carrier = κ ∧
      HasInjectionIn (M.extend P hG).carrier
        (powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
        (aleph2In (M.extend P hG).carrier) := by
  obtain ⟨P, G, hG, hP, hcc, hs, ha, h2, hp⟩ :=
    isIterable_souslinF.exists_keepingAxiom_cardinals keeps_souslinF_of_isCountablyClosedIn M hSC
      (h.mem_vStageIn hSC hW) ((holds_souslinF_iff hW).mpr h)
  have hWG : W ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hW
  exact ⟨P, G, hG, hP, hcc, proper_preserves_aleph1 M P hP hG,
    ⟨hWG, (holds_souslinF_iff hWG).mp hs, ha⟩, h2, hp⟩

end TopologyByExample.Forcing
