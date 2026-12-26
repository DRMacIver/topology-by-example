/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
import TopologyByExample.Forcing.ProperTreeAxiom.ChainSequence
import TopologyByExample.Forcing.ProperTreeAxiom.FreeFilter
import TopologyByExample.Forcing.ProperTreeAxiom.NamedKeeping
import all TopologyByExample.Forcing.SequentialModels.FarRelationIn

/-!
# Free sequences from the proper forcing axiom for a Souslin tree

Let the proper forcing axiom for posets which keep the Souslin tree `W` hold in a countable
transitive model. Then no tower has length `ω₁`, and every splitting relation of being far has a
free sequence of length `ω₁`: the poset of infinite sets modulo finite sets followed by the forcing
with finite chains of models is proper, keeps `W` and adds a free sequence.

* `ProperTreeAxiomIn.not_towerNumberEqAleph1In`.
* `ProperTreeAxiomIn.splittingFarHasFreeSequenceIn`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula CoherentTree SymmetricSystems FiniteChains

variable {N : CTM.{u}} {W : ZFSet.{u}}

/-- The axiom implies that no tower has length `ω₁`. -/
theorem ProperTreeAxiomIn.not_towerNumberEqAleph1In (h : ProperTreeAxiomIn W N.carrier) :
    ¬ TowerNumberEqAleph1In N.carrier := by
  have hT := b3SouslinTreePoset_hasCCC W h.1 h.2.1
  refine MartinAxiomFor.not_towerNumberEqAleph1In hT fun Q hQ _ ↦ ?_
  refine h.hasFiltersIn Q (isProperIn_of_hasCCC Q fun A hA ha ↦ ?_) fun H hH ↦
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N Q h.1 h.2.1 hQ hH
  obtain ⟨G, hG, -⟩ := exists_generic N _ (b3SouslinTreePoset W h.1 h.2.1).one_mem_P
  exact isCountableIn_of_subset_model (N' := (N.extend _ hG).carrier)
    (subset_genericExtension _ hG.one_mem)
    (proper_preserves_aleph1 N _ (isProperIn_of_hasCCC _ hT) hG) hA
    (thinIn_of_prod_hasCCC hT hQ hG A (subset_genericExtension _ hG.one_mem hA) ha.1 ha.2)

/-- One formula says of a tuple that its first entry is a Souslin tree and that there is a free
sequence for the other entries. -/
private theorem exists_formula_free : ∃ φ : ZFFormula, ∀ (T : Set ZFSet.{u}) [TransitiveModel T],
    ∀ S ∈ T, ∀ o ∈ T, ∀ p ∈ T, ∀ w ∈ T, ∀ R ∈ T,
      Holds φ T (ZFSet.pair S (ZFSet.pair (ZFSet.pair o p) (ZFSet.pair w R))) ↔
        IsBinarySouslinTreeIn T S ∧ ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p w R A B := by
  have hd : PureFormula.{u} fun T ρ ↦ ∃ S ∈ T, ∃ e ∈ T, ∃ f ∈ T, ∃ g ∈ T, ∃ o ∈ T, ∃ p ∈ T,
      ∃ w ∈ T, ∃ R ∈ T, ρ 0 = ZFSet.pair S e ∧ e = ZFSet.pair f g ∧ f = ZFSet.pair o p ∧
        g = ZFSet.pair w R ∧ Realize T souslinF (envCons S fun _ ↦ ρ 1) ∧
          ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p w R A B := by
    refine PureFormula.of_iff ((PureDelta0.isPair 7 6 8).toPureFormula.and
      ((PureDelta0.isPair 5 4 6).toPureFormula.and ((PureDelta0.isPair 3 2 5).toPureFormula.and
        ((PureDelta0.isPair 1 0 4).toPureFormula.and
          ((PureFormula.realize souslinF (fun | 0 => 7 | _ => 9)).and
            (isFreeSequenceOn_def 5 4 3 2 1 0).ex.ex))))).ex.ex.ex.ex.ex.ex.ex.ex
      fun T _ ρ _ ↦ ?_
    have he (S e f g o p w R : ZFSet.{u}) : (envCons R (envCons w (envCons p (envCons o
        (envCons g (envCons f (envCons e (envCons S ρ)))))))) ∘ (fun | 0 => 7 | _ => 9) =
          envCons S fun _ ↦ ρ 1 := by
      funext i
      cases i <;> rfl
    iterate 8 refine exists_congr fun _ ↦ and_congr_right fun _ ↦ ?_
    exact and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl
      (and_congr (iff_of_eq (congrArg _ (he _ _ _ _ _ _ _ _))) Iff.rfl))))
  obtain ⟨φ, hφ⟩ := hd.exists_formula
  refine ⟨φ, fun T _ S hS o ho p hp w hw R hR ↦ ?_⟩
  have h0 := TransitiveModel.empty_mem T
  have hm := pair_mem hS (pair_mem (pair_mem ho hp) (pair_mem hw hR))
  refine (hφ T TransitiveModel.trans _ fun i ↦ ?_).trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨S, hS, _,
    pair_mem (pair_mem ho hp) (pair_mem hw hR), _, pair_mem ho hp, _, pair_mem hw hR, o, ho, p, hp,
    w, hw, R, hR, rfl, rfl, rfl, rfl, (holds_souslinF_iff hS).mpr h, h'⟩⟩
  · cases i <;> [exact hm; exact h0]
  · rintro ⟨S', -, e, -, f, -, g, -, o', -, p', -, w', -, R', -, h₁, h₂, h₃, h₄, h, h'⟩
    obtain ⟨rfl, h₀⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨h₅, h₆⟩ := ZFSet.pair_inj.mp (h₀.trans h₂)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₅.trans h₃)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₆.trans h₄)
    exact ⟨(holds_souslinF_iff hS).mp h, h'⟩

/-- **Free sequences.** The proper forcing axiom for posets which keep a Souslin tree implies that
every splitting relation of being far has a free sequence of length `ω₁`. -/
theorem ProperTreeAxiomIn.splittingFarHasFreeSequenceIn (h : ProperTreeAxiomIn W N.carrier) :
    SplittingFarHasFreeSequenceIn N.carrier := by
  intro R hR hf hs
  have h1 := aleph1In_mem (M := N.carrier)
  have hω := omega_mem (M := N.carrier)
  have hp := powersetIn_mem hω
  obtain ⟨φ, hφ⟩ := exists_formula_free.{u}
  let P := infPoset N.carrier
  have hsub {G} (hG : IsGeneric P G) : N.carrier ⊆ (N.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem
  have hW := pair_mem h.1 (pair_mem (pair_mem h1 hp) (pair_mem hω hR))
  obtain ⟨Q, hQ⟩ := exists_forcedPosetData_keeping (φ := φ) hW P fun G hG ↦ by
    obtain ⟨Q, hQ, hk⟩ := exists_poset_of_far h.not_towerNumberEqAleph1In hR hf hs h.1 h.2.1
      (SplittingColumns.souslinTree_small h.1 h.2.1) hG
    refine ⟨Q, hQ, fun K hK ↦ ?_⟩
    have hs : N.carrier ⊆ ((N.extend P hG).extend Q hK).carrier :=
      (hsub hG).trans (subset_genericExtension Q hK.one_mem)
    exact (hφ ((N.extend P hG).extend Q hK).carrier W (hs h.1) _ (hs h1) _ (hs hp) _ (hs hω) R
      (hs hR)).mpr (hk K hK)
  have hk := twoStep_keeps fun G hG ↦ (hQ G hG).2
  have hk' {K} (hK : IsGeneric (twoStepPoset N P Q) K) :=
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    (hφ (N.extend _ hK).carrier W (hs h.1) _ (hs h1) _ (hs hp) _ (hs hω) R (hs hR)).mp (hk K hK)
  exact exists_freeSequence_of_hasFiltersIn hR (h.hasFiltersIn _
    (twoStep_isProper N P Q isPicIn_infPoset.proper fun G hG ↦ (hQ G hG).1)
      fun K hK ↦ (hk' hK).1) fun K hK ↦ (hk' hK).2

end TopologyByExample.Forcing
