/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.LowerBound
public import TopologyByExample.Forcing.Internal.Cube.Threshold
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Combinatorics.TowerOfCH

/-!
# Positive and negative tests for T inside one model

The tower lower bound on compacta with a bad sequence proves T if the power of
the first uncountable cardinal exceeds the continuum, or if the tower number is
the continuum. When the splitting number is the first uncountable cardinal,
the first test is exact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- An ordinal through which we can keep splitting, whose power set is too large,
suffices for the small compacta principle. -/
theorem T_of_belowTower (hκ : κ ∈ M) (hk : κ.IsOrdinal) (hne : ∃ α, α ∈ κ)
    (ht : BelowTower M κ) (hb : ¬ Internal.Small M (powersetIn M κ)) : Internal.T M := by
  intro X hX τ hτ ho hc hh hs
  by_contra hn
  exact hb (hasInjectionIn_trans (powersetIn_mem hκ) hX (powersetIn_mem omega_mem)
    (injection_of_not_seqCompact hκ hk hne ht hX hτ ho hc hh hn) hs)

/-- All shorter towers are ruled out by countability. -/
theorem belowTower_alephOne (M : Set ZFSet.{u}) [TransitiveModel M] :
    BelowTower M (aleph1In M) :=
  fun _ hα _ hr ht ↦ not_isCountableIn_of_isTowerIn (trans aleph1In_mem hα) hr ht
    (isCountableIn_of_mem_aleph1In hα)

/-- If `2^ℵ₁ > 𝔠`, every small compact Hausdorff space is sequentially compact. -/
theorem T_of_large_power (hp : ¬ PowerAleph1EqContinuumIn M) : Internal.T M :=
  T_of_belowTower aleph1In_mem isOrdinal_aleph1In ⟨_, omega_mem_aleph1In⟩ (belowTower_alephOne M) hp

/-- With splitting number `ℵ₁`, the size of `2^ℵ₁` decides T. -/
theorem T_iff_large_power_of_splitting (hs : SplittingNumberEqAleph1In M) :
    Internal.T M ↔ ¬ PowerAleph1EqContinuumIn M :=
  ⟨fun ht hp ↦ not_T_of_power_splitting hp hs ht, T_of_large_power⟩

/-- If the tower number is the continuum, no shorter ordinal carries a tower. -/
theorem belowTower_continuum (ht : TowerNumberEqContinuumIn M) :
    BelowTower M (cardIn M (powersetIn M ZFSet.omega)) := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hc := cardIn_mem hR
  intro α hα r hr h
  have ha := trans hc hα
  exact (isCardinalIn_cardIn hR).2 α hα (hasInjectionIn_trans hc hR ha
    (hasInjectionIn_cardIn_rev hR) (ht α ha ((isOrdinal_cardIn hR).mem hα) ⟨r, hr, h⟩))

/-- Cantor's theorem at the cardinal of the reals. -/
theorem not_small_power_continuum (M : Set ZFSet.{u}) [TransitiveModel M] :
    ¬ Internal.Small M (powersetIn M (cardIn M (powersetIn M ZFSet.omega))) := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hc := cardIn_mem hR
  intro hi
  exact not_hasInjectionIn_powersetIn hc (hasInjectionIn_trans (powersetIn_mem hc) hR hc
    hi (hasInjectionIn_cardIn hR))

/-- If the tower number is the continuum, every small compact Hausdorff space is
sequentially compact. Here the cardinal of the reals supplies the tree height. -/
theorem T_of_tower_eq_continuum (ht : TowerNumberEqContinuumIn M) : Internal.T M := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hc := cardIn_mem hR
  have ho := isOrdinal_cardIn hR
  have hw := omega_subset_cardIn hR (hasInjectionIn_self_powersetIn omega_mem)
  exact T_of_belowTower hc ho ⟨_, hw ZFSet.omega_zero⟩ (belowTower_continuum ht)
    (not_small_power_continuum M)

end TopologyByExample.Forcing.InternalCube
