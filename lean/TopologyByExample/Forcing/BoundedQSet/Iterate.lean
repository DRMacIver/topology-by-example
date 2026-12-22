/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Iterate
import all TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Slaloms in iterations of proper forcings

A countable support iteration of proper forcings which have the slalom property has the slalom
property. The proof is that for iterations of finitely decisive forcings.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- Iterations of proper forcings with the slalom property have the slalom property. -/
theorem slalom_iteration_of_proper (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (_ : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
      Slalom (M.extend _ hK).carrier
        (genericExtension (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK).P H)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S hβ) G),
      Slalom M.carrier (M.extend _ hG).carrier := by
  refine stage_induction (fun _ _ hG ↦ slalom_zero hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ slalom_limit hprop hne hl (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  rw [he]
  have := (M.extend _ hK).model
  exact Slalom.trans (W := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) (ih K hK)
    (hS γ hγ K hK H hH)

end TopologyByExample.Forcing.BoundedQSet
