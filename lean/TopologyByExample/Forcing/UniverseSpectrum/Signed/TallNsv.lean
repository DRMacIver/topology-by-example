/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallHit
public import TopologyByExample.Forcing.Tall.Narrow
public import TopologyByExample.Forcing.UniformisingRows.SigmaCentredTower
import all TopologyByExample.Forcing.Examples.NSVGammaNModel

/-!
# A two-step recipe for the NSV ground

The second forcing uses the Cohen real, the original tower and the clubs
of the first ground. Keep the actual first filter available until that
step has been constructed. Both steps are strict for every generic.

The preservation argument follows `Tall.Nsv`, adapting the construction
by Claude (Anthropic's AI model) and Gemini (Google's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall

private theorem raise {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}}
    (hA : A ∈ N) (hi : HasInjectionIn N A (aleph2In N)) :
    HasInjectionIn N A (aleph3In N) :=
  hasInjectionIn_trans hA aleph2In_mem aleph3In_mem hi (hasInjectionIn_of_subset aleph2In_mem
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 2) (n := 3) (by decide))))

/-- Inputs shared by the two final iterations over the NSV product. -/
def NSVReady (M : CTM.{u}) : Prop :=
  TallPowers M ∧ ExistsBinarySouslinTreeIn M.carrier ∧ ExistsSigmaCentredNSVTowerIn M.carrier

theorem nsv_after_cohen (M₀ : CTM.{u}) (hg : Ground M₀)
    {B : ZFSet.{u}} (hB : B ∈ M₀.carrier) (hBt : IsIncOmega1TowerIn M₀.carrier B)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (trans omega_mem (zfNat_mem_omega 1))) G) :
    (M₀.extend _ hG).Next NSVReady := by
  obtain ⟨T, hT, hST⟩ := diamondIn_implies_existsBinarySouslinTreeIn hg.2
  have hn : zfNat.{u} 1 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset M₀.carrier (zfNat 1) hn
  have hP : HasCCC M₀.carrier P := cohenPoset_hasCCC hn
  have hPi : HasInjectionIn M₀.carrier P.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans P.P_mem omega_mem aleph2In_mem cohenPoset_one_isCountableIn
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  let M₁ := M₀.extend P hG
  have hs : M₀.carrier ⊆ M₁.carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ P hP hG
  have hp := (ccc_aleph2_poset_cardinal_bounds M₀ P hP hPi hg.1 hG).2.1
  have hp₂ := power hg.1 hP (raise P.P_mem hPi) hG
  obtain ⟨A, hA, hAt, hAe⟩ := exists_cohen_intersected_tower M₀ hB hBt hG
  have hc : cohenReal1 M₀ hG ∈ M₁.carrier := cohenReal1_mem M₀ hG
  let Q := nsvProdPoset M₀.carrier M₁.carrier hs hB hc
  have hQ : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hB hBt hG
  have hQi := hasInjectionIn_nsvProdPoset_aleph2 hs hg.1 (ccc_aleph2In_eq M₀ P hP hG) hB hc
  have hsplit : Q.Splits := product_splits_of_tower hs hB hc hAt hAe
  refine ⟨Q, fun H hH ↦ ⟨hsplit.strict hH, ?_⟩⟩
  let M₂ := M₁.extend Q hH
  have hs' : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1' := ccc_aleph1In_eq M₁ Q hQ hH
  refine ⟨⟨(ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hQ hQi hp hH).2,
    preserve_power hp₂ hQ (raise Q.P_mem hQi) hH⟩,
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

theorem nsv_recipe (M : CTM.{u}) (hg : Ground M) :
    Nonempty (CTM.Recipe NSVReady 2 M) := by
  obtain ⟨B, hB, hBt⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hg.1)
  have hn : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset M.carrier (zfNat 1) hn
  have hs : P.Splits := cohenPoset_splits hn (show (∅ : ZFSet.{u}) ∈ zfNat 1 from
    ZFSet.mem_insert _ _)
  have h (G) (hG : IsGeneric P G) : Nonempty (CTM.Recipe NSVReady 1 (M.extend P hG)) := by
    obtain ⟨Q, hQ⟩ := nsv_after_cohen M hg hB hBt hG
    exact ⟨.single Q hQ⟩
  exact ⟨.step P (fun _ hG ↦ hs.strict hG) (fun G hG ↦ (h G hG).some)⟩

theorem builds_nsv : CTM.Builds Ground.{u} NSVReady := ⟨1, nsv_recipe⟩

end TopologyByExample.Forcing.Signed
