/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.SplittingCompacta.Random

/-!
# Adding `ℵ₂` random reals

If the continuum is `ℵ₂` in the extension by `ℵ₂` random reals, the extension splits with supports
over the ground model. So it satisfies the assumption on splitting reals with supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

variable (M : CTM.{u})

/-- Adding `ℵ₂` random reals gives an extension which splits with supports over the ground model
if its continuum is `ℵ₂`. -/
theorem randomPoset_aleph2_splittingOver {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  obtain ⟨π, hπ, hπi, hπω⟩ := exists_digits (M := M.carrier) aleph2In_mem
    isCardinalIn_aleph2In fun _ h ↦ h
  refine randomPoset_splittingOver M aleph2In_mem _ hπ hπi hπω hG ?_
  have h := hc.2
  rwa [ccc_aleph2In_eq M _ (randomPoset_hasCCC _ _) hG] at h

/-- Adding `ℵ₂` random reals gives the assumption on supports if the continuum of the extension
is at most `ℵ₂`. -/
theorem randomPoset_aleph2_supportedSplittingIn {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SupportedSplittingIn (M.extend _ hG).carrier :=
  (randomPoset_aleph2_splittingOver M hG hc).supportedSplittingIn

end TopologyByExample.Forcing.SplittingCompacta
