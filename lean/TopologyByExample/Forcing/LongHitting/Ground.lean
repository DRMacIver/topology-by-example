/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallNsv
public import TopologyByExample.Forcing.LongMixedTower.CohenSplitting
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.NSVTower.Extension

/-!
# Adding the splitting sequence to the tower ground

Add `ω₁` Cohen reals before the long iteration. They form an eventually splitting family.
The tree, the σ-centred NSV tower and both ground bounds on power sets are retained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Forcing.Signed

/-- Ground assumptions for the iteration of length `ω₃`. -/
def Ready (M : CTM.{u}) : Prop :=
  NSVReady M ∧ ∃ A ∈ M.carrier, Hechler.EventuallySplits M.carrier A (aleph1In M.carrier)

/-- The σ-centred NSV tower remains available after adding the splitting sequence. -/
theorem ready : CTM.Builds Ground.{u} Ready := by
  refine builds_nsv.step fun M ⟨⟨hp, hp'⟩, ⟨S, hS, hST⟩, hNS⟩ ↦ ?_
  have h₁ := aleph1In_mem (M := M.carrier)
  let P := cohenPoset M.carrier (aleph1In M.carrier) h₁
  have hP : HasCCC M.carrier P := cohenPoset_hasCCC h₁
  have hsplit : P.Splits := cohenPoset_splits h₁ (omega_subset_aleph1In ZFSet.omega_zero)
  have h₂ := aleph2In_mem (M := M.carrier)
  have hP₂ : HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
    hasInjectionIn_trans P.P_mem h₁ h₂
      (hasInjectionIn_cohenPoset_card h₁ isCardinalIn_aleph1In omega_subset_aleph1In)
      (hasInjectionIn_of_subset h₁ (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  have hP₃ := hasInjectionIn_trans P.P_mem h₂ aleph3In_mem hP₂ (hasInjectionIn_of_subset h₂
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 2) (n := 3) (by decide))))
  refine ⟨P, fun G hG ↦ ⟨hsplit.strict hG, ?_⟩⟩
  obtain ⟨A, hA, hs⟩ := SplittingCompacta.cohenPoset_exists_eventuallySplits M hG
  have h1 := ccc_aleph1In_eq M P hP hG
  exact ⟨⟨⟨(ccc_aleph2_poset_pow1To2_of_pow1To2 M P hP hP₂ hp hG).2,
    Tall.preserve_power hp' hP hP₃ hG⟩, ⟨S, subset_genericExtension _ hG.one_mem hS,
      cohenPoset_preserves_binarySouslinTree M h₁ hG hS hST⟩, hNS.extend M P hP hG⟩, A, hA,
    h1.symm ▸ hs⟩

end TopologyByExample.LongHitting
