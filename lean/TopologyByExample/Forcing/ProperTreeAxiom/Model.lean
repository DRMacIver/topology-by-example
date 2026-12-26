/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Combinatorial
public import TopologyByExample.Forcing.ProperTreeAxiom.Cardinals
public import TopologyByExample.Forcing.ProperTreeAxiom.Ground
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# The model of the proper forcing axiom for a coherent Souslin tree

`σ`-centred posets keep Souslin trees. So the proper forcing axiom for posets keeping a Souslin tree
implies Martin's axiom at `ℵ₁` for `σ`-centred posets, and `CH` fails. In the extension of a
countable transitive model with a supercompact cardinal, the axiom holds for a coherent Souslin
tree, `𝔠 = 2^ℵ₁ = ℵ₂`, Martin's axiom for `σ`-centred posets holds in full, and all the values of
the profile of the universe are determined.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

variable {N : CTM.{u}} {W : ZFSet.{u}}

/-- The axiom gives filters for `σ`-centred posets, since these keep Souslin trees. -/
theorem ProperTreeAxiomIn.hasFiltersIn_of_isSigmaCentredIn (h : ProperTreeAxiomIn W N.carrier)
    {Q : ForcingPoset N.carrier} (hQ : IsSigmaCentredIn N.carrier Q) : HasFiltersIn N.carrier Q :=
  h.hasFiltersIn Q (isProperIn_of_hasCCC Q (isSigmaCentredIn_implies_hasCCC Q hQ)) fun _ hH ↦
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N Q h.1 h.2.1
      (b3_prod_hasCCC_of_sigmaCentred _ _ hQ (b3SouslinTreePoset_hasCCC W h.1 h.2.1)) hH

/-- The continuum hypothesis fails under the axiom. -/
theorem ProperTreeAxiomIn.not_chIn (h : ProperTreeAxiomIn W N.carrier) : ¬ CHIn N.carrier :=
  m6b_ma_aleph1_sigmaCentred_implies_not_chIn fun _ hQ _ ↦ h.hasFiltersIn_of_isSigmaCentredIn hQ

/-- If `𝔠 = ℵ₂`, the axiom implies Martin's axiom for `σ`-centred posets. -/
theorem ProperTreeAxiomIn.martinAxiomSigmaCentredIn (h : ProperTreeAxiomIn W N.carrier)
    (hc : ContinuumEqAleph2In N.carrier) : MartinAxiomSigmaCentredIn N.carrier :=
  b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn
    (fun _ hQ _ ↦ h.hasFiltersIn_of_isSigmaCentredIn hQ) hc

/-- If `𝔠 = ℵ₂`, the axiom determines the profile of the universe. -/
theorem ProperTreeAxiomIn.holds (h : ProperTreeAxiomIn W N.carrier)
    (hc : ContinuumEqAleph2In N.carrier) :
    (UniverseProfile.largeTowerNumber false).Holds N.carrier := by
  have hSC := h.martinAxiomSigmaCentredIn hc
  have hT : ExistsBinarySouslinTreeIn N.carrier := ⟨W, h.1, h.2.1⟩
  exact UniverseProfile.holds_largeTowerNumber (fun ht ↦
      not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn h.not_chIn ht
        (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
          (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC)))
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC h.not_chIn)
    (fun hMA ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA hT) false
    (iff_of_false Bool.false_ne_true (not_not_intro hT))

/-- **The model of the axiom.** From a countable transitive model with a supercompact cardinal one
obtains a countable transitive model with a coherent Souslin tree `W` for which the proper forcing
axiom for posets keeping `W` holds, together with `𝔠 = 2^ℵ₁ = ℵ₂` and Martin's axiom for
`σ`-centred posets. The profile of the model is that of a large tower number with a Souslin tree. -/
theorem exists_ctm_properTreeAxiom (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) :
    ∃ (N : CTM.{u}) (W : ZFSet.{u}), Coherent W ∧ ProperTreeAxiomIn W N.carrier ∧
      ProperTreePrincipleIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ MartinAxiomSigmaCentredIn N.carrier ∧
      (UniverseProfile.largeTowerNumber false).Holds N.carrier := by
  obtain ⟨P₀, G₀, hG₀, -, hSC', -, W, hW, hT, hco⟩ := exists_supercompact_coherent_souslin M hSC
  obtain ⟨P, G, hG, -, -, -, h, -, hp⟩ :=
    exists_properTreeAxiom_cardinals (M.extend P₀ hG₀) hSC' hW hT
  let N := (M.extend P₀ hG₀).extend P hG
  have hω : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hω aleph1In_mem h.not_chIn
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨h2, hasInjectionIn_trans hω (powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_of_subset hω fun s hs ↦ by
        obtain ⟨hsN, hsω⟩ := (mem_powersetIn omega_mem).mp hs
        exact (mem_powersetIn aleph1In_mem).mpr ⟨hsN, fun x hx ↦ omega_subset_aleph1In (hsω hx)⟩)
      hp⟩
  exact ⟨N, W, hco, h, properTreePrincipleIn_iff.mpr ⟨W, h⟩, hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hω hp h2,
    h.martinAxiomSigmaCentredIn hc, h.holds hc⟩

end TopologyByExample.Forcing
