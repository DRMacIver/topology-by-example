/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# A common ground for the iterations of length ω₃

Use GCH and diamond in one ground. The narrow iterations only require two
upper bounds on power sets. The first of these already bounds the old
continuum by ℵ₂, so raising the continuum above ℵ₂ proves strictness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

/-- The old upper bounds needed for the listing of names and tests. -/
def TallPowers (M : CTM.{u}) : Prop :=
  HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) ∧
  HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier)

variable {M : CTM.{u}}

theorem Ground.powers (h : Ground M) : TallPowers M :=
  ⟨h.1 _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In,
    h.1 _ aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)⟩

theorem TallPowers.small (h : TallPowers M) : ¬ ContinuumGtAleph2In M.carrier :=
  fun hn ↦ hn (hasInjectionIn_trans (powersetIn_mem omega_mem) (powersetIn_mem aleph1In_mem)
    aleph2In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem aleph1In_mem
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) h.1)

theorem strict_change {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (φ : CTM.{u} → Prop) (h : ¬ φ M) (h' : φ (M.extend P hG)) :
    M.carrier ⊂ (M.extend P hG).carrier := by
  have hs := subset_genericExtension P hG.one_mem
  refine ⟨hs, fun hr ↦ h ?_⟩
  have he : M.extend P hG = M := CTM.eq_of_carrier_eq (Set.Subset.antisymm hr hs)
  exact he ▸ h'

theorem TallPowers.strict {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (h : TallPowers M) (hG : IsGeneric P G) (hc : ContinuumGtAleph2In (M.extend P hG).carrier) :
    M.carrier ⊂ (M.extend P hG).carrier :=
  strict_change hG (fun N ↦ ContinuumGtAleph2In N.carrier) h.small hc

end TopologyByExample.Forcing.Signed
