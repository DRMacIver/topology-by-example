/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Spec
public import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import all TopologyByExample.Forcing.PartitionForcing.SouslinLimit

/-!
# Slaloms and Souslin trees in iterations of proper forcings

A countable support iteration of proper forcings which have the slalom property has the slalom
property, and if its iterands preserve a Souslin tree, then so does the iteration. These are the
theorems on iterations of finitely decisive forcings, with only the hypotheses used in the proofs.
They are applied to the iteration with two kinds of tasks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

variable {M : CTM.{u}} {κ T : ZFSet.{u}} {S : CSIterSpec M κ}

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

/-- Iterations of proper forcings which preserve Souslin trees preserve Souslin trees. -/
theorem souslin_iteration_of_proper (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H), T ∈ (M.extend _ hK).carrier →
      IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
      IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S hβ) G),
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine stage_induction (fun _ _ hG ↦ souslin_zero hprop hT hTS hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ souslin_limit hprop hT hTS hne hl
      (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  have hs := hS γ hγ K hK H hH (subset_genericExtension _ hK.one_mem hT) (ih K hK)
  revert hs
  generalize M.extend _ hJ = A at he ⊢
  generalize (M.extend _ hK).extend _ hH = B at he ⊢
  obtain ⟨A, hA, hA'⟩ := A
  obtain ⟨B, hB, hB'⟩ := B
  obtain rfl : A = B := he
  exact id

variable (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration with two kinds of tasks has the slalom property. -/
theorem iter_slalom {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (spec M D hb) hβ) G) :
    Slalom M.carrier (M.extend _ hG).carrier :=
  slalom_iteration_of_proper (spec_proper M D hb) (fun _ hγ _ hK _ hH ↦
    mixPoset_slalom (isIndex_extend M hK) (stage_eval M D hb hγ hK) hH) β hβ G hG

/-- The iteration with two kinds of tasks preserves Souslin trees. -/
theorem iter_souslin (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (iter M D hb) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  souslin_iteration_of_proper (spec_proper M D hb) (fun _ hγ _ hK _ hH hT hTS ↦
    mixPoset_souslin (M.extend _ hK) (isIndex_extend M hK) (stage_eval M D hb hγ hK) hT hTS hH)
    hT hTS _ (ZFSet.mem_insert _ _) G hG

end TopologyByExample.Forcing.BoundedQSet
