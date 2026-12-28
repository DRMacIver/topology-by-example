/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Limit
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Iterations which keep systems with hits

A proper countable support iteration keeps the hits of a system of neighbourhoods if each iterand
keeps them over the extension at its stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PartitionForcing

variable {w : ℕ∞} {M : CTM.{u}} {κ T : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Iterations.** A proper countable support iteration keeps the hits of a system if each iterand
does so over the extension at its stage. -/
theorem isHitIn_iteration (hw1 : 1 ≤ w) (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn w M.carrier T)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      IsHitIn w (M.extend _ hK).carrier T → ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        IsHitIn w ((M.extend _ hK).extend _ hH).carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsHitIn w (M.extend _ hG).carrier T :=
  ProperPreservation.extension_induction (C := fun N ↦ IsHitIn w N.carrier T) hf hS
    fun _ _ hne hl ih _ hG ↦ isHitIn_limit hw1 hprop hT h hne hl ih hG

/-- The theorem on iterations for full systems. -/
theorem isFullIn_iteration (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T)
    (hf : IsFullIn M.carrier T)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      IsFullIn (M.extend _ hK).carrier T → ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        IsFullIn ((M.extend _ hK).extend _ hH).carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsFullIn (M.extend _ hG).carrier T := by
  simp only [← isHitIn_top] at hf hS ⊢
  exact isHitIn_iteration le_top hprop hT h hf hS

end TopologyByExample.Forcing.SubOstaszewski
