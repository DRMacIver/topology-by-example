/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Narrow
public import TopologyByExample.Forcing.UniformisingRows.SigmaCentredTower
import all TopologyByExample.Forcing.Examples.NSVGammaNModel

/-!
# The first two steps of Model 6b with two power bounds

The construction of `exists_ctm_sigmaCentredNSVTower` over the constructible universe also
preserves a normal binary Souslin tree and the bound on the power of ℵ₂. We record these
together to allow further iterations of length ω₃ over this ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
adapting a construction by Claude (Anthropic's AI model) and Gemini (Google's AI model).
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

private theorem raise {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}}
    (hA : A ∈ N) (hi : HasInjectionIn N A (aleph2In N)) :
    HasInjectionIn N A (aleph3In N) :=
  hasInjectionIn_trans hA aleph2In_mem aleph3In_mem hi (hasInjectionIn_of_subset aleph2In_mem
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 2) (n := 3) (by decide))))

/-- A ground for both the full Martin iteration and the σ-centred iteration. -/
theorem exists_nsv_ground : ∃ M : CTM.{u},
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) ∧
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier) ∧
    ExistsBinarySouslinTreeIn M.carrier ∧ ExistsSigmaCentredNSVTowerIn M.carrier := by
  obtain ⟨M₀, -, hGCH, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hST⟩ := diamondIn_implies_existsBinarySouslinTreeIn hd.2
  obtain ⟨B, hB, hBt⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH)
  -- one Cohen real
  have hn : zfNat.{u} 1 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset M₀.carrier (zfNat 1) hn
  have hP : HasCCC M₀.carrier P := cohenPoset_hasCCC hn
  have hPi : HasInjectionIn M₀.carrier P.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans P.P_mem omega_mem aleph2In_mem cohenPoset_one_isCountableIn
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨G, hG, -⟩ := exists_generic M₀ P P.one_mem_P
  let M₁ := M₀.extend P hG
  have hs : M₀.carrier ⊆ M₁.carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ P hP hG
  have hp := (ccc_aleph2_poset_cardinal_bounds M₀ P hP hPi hGCH hG).2.1
  have hp₂ := power hGCH hP (raise P.P_mem hPi) hG
  obtain ⟨A, hA, hAt, hAe⟩ := exists_cohen_intersected_tower M₀ hB hBt hG
  have hc : cohenReal1 M₀ hG ∈ M₁.carrier := cohenReal1_mem M₀ hG
  -- the product of the posets for all clubs
  let Q := nsvProdPoset M₀.carrier M₁.carrier hs hB hc
  have hQ : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hB hBt hG
  have hQi := hasInjectionIn_nsvProdPoset_aleph2 hs hGCH (ccc_aleph2In_eq M₀ P hP hG) hB hc
  obtain ⟨H, hH, -⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have hs' : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1' : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hQ hH
  refine ⟨M₂, (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hQ hQi hp hH).2,
    preserve_power hp₂ hQ (raise Q.P_mem hQi) hH,
    ⟨T, hs' (hs hT), nsvProdPoset_preserves_binarySouslinTree M₀ hB hBt hT hST hG hH⟩,
    A, hs' hA, hAt.mono hs' h1', fun C hC hCc ↦ ?_⟩
  obtain ⟨C₁, hC₁, hC₁c, hC₁C⟩ := ccc_club_contains_ground_club M₁ Q hQ hH hC hCc
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := ccc_club_contains_ground_club M₀ P hP hG hC₁ hC₁c
  obtain ⟨X, hX, hXs⟩ := nsvProdPoset_generic_separates M₁ hs h1 hB hc
    (fun n hn ↦ ((mem_cohenReal1_iff M₀ hG).mp hn).1) hA hAe hH (mem_clubsIn.mpr ⟨hC₀, hC₀c⟩)
  refine nsvPoset_isSigmaCentredIn_of_separating_seq (hs' hA) hC hX fun F₀ F₁ hF ↦
    hXs F₀ F₁ ?_
  rw [← nsvPosetP_eq_of_aleph1_eq hs' h1' (hs hC₀)]
  exact nsvPosetP_anti (hs' hA) hC (hs' (hs hC₀)) (fun _ h ↦ hC₁C (hC₀C h)) hF

assert_standard_axioms exists_nsv_ground

end TopologyByExample.Forcing.Tall
