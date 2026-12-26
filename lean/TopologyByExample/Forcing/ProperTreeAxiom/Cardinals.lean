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

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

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
