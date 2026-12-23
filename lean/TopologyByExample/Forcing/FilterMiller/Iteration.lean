/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Souslin
public import TopologyByExample.Forcing.FilterMiller.Spec
public import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import all TopologyByExample.Forcing.PartitionForcing.SouslinLimit

/-!
# The iteration of the forcing with big families

The countable support iteration of length `ω₂` is proper, has the `ℵ₂`-chain condition over a model
of CH, and preserves Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

variable (M : CTM.{u})

/-- All iterands are proper. -/
theorem iterSpec_allProper : CSIterAllProper M (iterSpec M) := by
  intro γ hγ K hK
  rw [iterStageQ_eval M hγ hK]
  exact fmPoset_isProper

/-- The iteration is proper. -/
theorem iterPoset_isProper : IsProperIn M.carrier (iterPoset M) :=
  csIter_isProper _ (iterSpec_allProper M)

/-- Over a model of CH, the iteration has the `ℵ₂`-chain condition. -/
theorem iterPoset_hasAleph2CC (hCH : CHIn M.carrier) : HasAleph2CC M.carrier (iterPoset M) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (iterSpec_allProper M) (iterSpec_isoFixed M))

/-- **Souslin trees in iterations.** If all iterands of a proper countable support iteration
preserve a given Souslin tree, then so does the iteration. -/
theorem souslin_of_steps {M : CTM.{u}} {κ T : ZFSet.{u}} {S : CSIterSpec M κ}
    (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine stage_induction (fun _ _ hG ↦ souslin_zero hprop hT hTS hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ souslin_limit hprop hT hTS hne hl
      (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  have hs := hS γ hγ K hK (ih K hK) H hH
  revert hs
  generalize M.extend _ hJ = A at he ⊢
  generalize (M.extend _ hK).extend _ hH = B at he ⊢
  obtain ⟨A, hA, hA'⟩ := A
  obtain ⟨B, hB, hB'⟩ := B
  obtain rfl : A = B := he
  exact id

/-- The iteration of the forcing with big families preserves Souslin trees. -/
theorem iter_souslin {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (iterPoset M) G) : IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine souslin_of_steps (iterSpec_allProper M) hT hTS (fun γ hγ K hK h H ↦ ?_) _
    (ZFSet.mem_insert _ _) G hG
  rw [iterStageQ_eval M hγ hK]
  exact fun hH ↦ fmPoset_souslin _ (subset_genericExtension _ hK.one_mem hT) h hH

end TopologyByExample.Forcing.FilterMiller
