/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Stability
public import TopologyByExample.Forcing.Internal.Reals.OpenPreservation
public import TopologyByExample.Forcing.Internal.Reals.TrPreservation

/-!
# Real statements in models without Choice

Bound the reals once to control every binary relation on them. At
continuum ℵ₂ the same bound controls ω₁ and its successor. This
applies to both truth values of each statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]

/-- If either continuum has size ℵ₂, then ω₁ embeds in that continuum.
No well-ordering of the reals is needed when both assertions fail. -/
theorem Agreement.continuum_eq_aleph2 (e : Agreement M N)
    (hr : e.Bounded (powersetIn M ZFSet.omega)) :
    ContinuumEqAleph2In N ↔ ContinuumEqAleph2In M := by
  have he (ha : e.Bounded (aleph1In M)) : ContinuumEqAleph2In N ↔ ContinuumEqAleph2In M := by
    rw [ContinuumEqAleph2In, ContinuumEqAleph2In, e.reals, e.aleph2 ha,
      hr.injection_into aleph2In_mem, hr.injection aleph2In_mem]
  constructor
  · intro h
    have hi := hasInjectionIn_trans aleph1In_mem aleph2In_mem (powersetIn_mem omega_mem)
      (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)) h.1
    rw [e.reals, e.aleph1] at hi
    exact (he (hr.of_injection_up aleph1In_mem hi)).mp h
  · intro h
    have hb := hr.of_injection aleph2In_mem h.1
    exact (he (hb.of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))).mpr h

theorem ContinuumEqAleph2In.stable (h : ContinuumEqAleph2In M) :
    StableAbove M ContinuumEqAleph2In :=
  ⟨ZFSet.omega, omega_mem, fun e he ↦ (e.continuum_eq_aleph2 he.parts).mpr h⟩

namespace Internal

/-- All statements absolute for sets of reals have stable signs. -/
theorem SameRealSets.stable {P : ZFProperty.{u}} {p : Prop}
    (abs : ∀ {N : Set ZFSet.{u}} [TransitiveZF N], SameRealSets M N → (P N ↔ P M))
    (hp : P M ↔ p) : StableAbove M (fun N _ ↦ P N ↔ p) :=
  ⟨ZFSet.omega, omega_mem, fun _ he ↦ (abs (.of_agreement he.parts)).trans hp⟩

theorem Mp.stable {p : Prop} (hp : Mp M ↔ p) : StableAbove M (fun N _ ↦ Mp N ↔ p) :=
  SameRealSets.stable (P := Mp) sameRealSets_iff hp

theorem Tr.stable {p : Prop} (hp : Tr M ↔ p) : StableAbove M (fun N _ ↦ Tr N ↔ p) :=
  SameRealSets.stable (P := Tr) sameRealSets_iff hp

end Internal

end TopologyByExample.Forcing
