/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Laver.Diamond
public import TopologyByExample.Forcing.ProperTreeAxiom.Reflect

/-!
# The forcing axiom for proper posets which keep a property

Let `φ` be an iterable property which holds at a small set `W`. From a supercompact cardinal we
obtain a generic extension with the same `ω₁` in which `φ` still holds at `W`, and in which every
proper poset keeping `φ` at `W` has filters meeting any `ℵ₁` dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- **The forcing axiom for proper posets which keep a property.** Every proper poset which forces
`φ` at `W` has filters meeting any `ℵ₁` dense sets. -/
def KeepingAxiomIn (φ : ZFFormula) (W : ZFSet.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] :
    Prop :=
  ∀ Q : ForcingPoset N, IsProperIn N Q → ForcesAt φ N Q.P Q.le Q.one W ∅ → HasFiltersIn N Q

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
