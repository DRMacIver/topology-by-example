/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.SmallCompacta
public import TopologyByExample.Forcing.Internal.Cube.TowerSize
import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyConstruction
import TopologyByExample.Forcing.Cardinals.Successor

/-!
# Negative tests for V and their transfer to larger models

For any limit height with no shorter tower, V bounds the size of the power set at
that height by the continuum. Even in an extension adding new reals and new short
towers, V must bound the size of the old power set by the new continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open TowerFamily

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {κ : ZFSet.{u}}

/-- A large old power set suffices, with no preservation hypothesis on the tower
number or the cardinals of the two models. -/
theorem not_V_of_belowTower_extension (h : M ⊆ N) (hκ : κ ∈ M) (hk : IsLimitOrdinal κ)
    (ht : BelowTower M κ) (hb : ¬ Internal.Small N (powersetIn M κ)) : ¬ Internal.V N := by
  obtain ⟨A, hA, B, hB, hT, hP⟩ := exists_isTowerFamilyIn_of_no_tower hκ hk.1 hk.2.2 ht
  refine not_V_of_largeTowerFamily ⟨A, h hA, B, h hB, hT N, fun hs ↦ hb ?_⟩
  obtain ⟨f, hf, hfi⟩ := hP
  exact hasInjectionIn_trans (h (powersetIn_mem hκ)) (h hB) (powersetIn_mem omega_mem)
    ⟨f, h hf, hfi⟩ hs

/-- The single-model version of the same test. -/
theorem not_V_of_belowTower (hκ : κ ∈ M) (hk : IsLimitOrdinal κ) (ht : BelowTower M κ)
    (hb : ¬ Internal.Small M (powersetIn M κ)) : ¬ Internal.V M :=
  not_V_of_belowTower_extension subset_rfl hκ hk ht hb

/-- In particular `2^ℵ₁ > 𝔠` rules out V. -/
theorem not_V_of_large_power (hp : ¬ PowerAleph1EqContinuumIn M) : ¬ Internal.V M :=
  not_V_of_belowTower aleph1In_mem isLimitOrdinal_aleph1In (belowTower_alephOne M) hp

/-- At the continuum, Cantor's theorem gives the size obstruction. -/
theorem not_V_of_tower_eq_continuum (ht : TowerNumberEqContinuumIn M) : ¬ Internal.V M := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hc := cardIn_mem hR
  have hw := omega_subset_cardIn hR (hasInjectionIn_self_powersetIn omega_mem)
  exact not_V_of_belowTower hc (isLimitOrdinal_of_isCardinalIn hc (isCardinalIn_cardIn hR) hw)
    (belowTower_continuum ht) (not_small_power_continuum M)

/-- Splitting number `ℵ₁` precludes the simultaneous validity of T and V. -/
theorem not_T_of_V_of_splitting (hv : Internal.V M) (hs : SplittingNumberEqAleph1In M) :
    ¬ Internal.T M := fun ht ↦ not_V_of_large_power ((T_iff_large_power_of_splitting hs).mp ht) hv

end TopologyByExample.Forcing.InternalCube
