/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# The continuum after small ccc forcing over CH

There are at most `ℵ₂` nice names for reals. In particular, once an application
shows the failure of CH it does not need a separate lower bound for the continuum.

The proof was extracted from a file by Claude (Anthropic's AI model) and refactored
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} (hCH : CHIn M.carrier) {P : ForcingPoset M.carrier}
  (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hCH hccc hP

/-- A ccc forcing of size at most `ℵ₂` over CH forces `𝔠 ≤ ℵ₂`. -/
theorem continuum_le_aleph2_of_ccc :
    HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier ZFSet.omega)
      (aleph2In (M.extend P hG).carrier) :=
  (ccc_aleph2In_eq M P hccc hG).symm ▸
    ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hP hG

/-- A small ccc extension of a model of CH in which CH fails satisfies `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_of_ccc (h : ¬ CHIn (M.extend P hG).carrier) :
    ContinuumEqAleph2In (M.extend P hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem h,
    continuum_le_aleph2_of_ccc hCH hccc hP hG⟩

end TopologyByExample.Forcing
