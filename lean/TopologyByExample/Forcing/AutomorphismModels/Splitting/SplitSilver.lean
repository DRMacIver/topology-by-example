/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.SilverModels.Described
public import TopologyByExample.Forcing.SplittingTrees.Preserving
public import TopologyByExample.Forcing.SplittingTrees.Branch
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.SilverModels.FreeStages

/-!
# Splitting trees and Silver reals at the stages without a task

We define the iteration of forcing with splitting trees again with nice names, so that its
conditions are small. Together with Silver forcing it can be used at the stages without a task of an
iteration which adds an uncountable `Q`-set. Both posets are row preserving and preserve Souslin
trees.

* `niceSplit`: the iteration of forcing with splitting trees with nice names.
* `splitSilver`, `isBackdrop_splitSilver`: splitting trees at the stages of a set and Silver forcing
  at the others.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.BoundedQSet
open Forcing.FilterMiller Forcing.PartitionForcing Forcing.PartitionForcing.Different
open Forcing.RowHitting
open Forcing.Silver TrivialGluing

/-- The parameters in the formula for splitting trees. -/
@[expose] noncomputable def splitParameters : ℕ → ZFSet.{u}
  | 2 => base
  | 3 => ZFSet.omega
  | 4 => pre
  | 5 => ext
  | 6 => len
  | _ => en ([] : List Bool)

/-- With the parameters, the formula expresses the order of the splitting trees. -/
theorem splitTest_iff (M : CTM.{u}) (c g σ τ : ZFSet.{u}) :
    (splitBounded M).Test (assign splitParameters c g σ τ ∘ fun i ↦ min i 7) ↔
      (splitBounded M).Order σ τ := by
  have h : (fun i ↦ (assign splitParameters c g σ τ ∘ fun i ↦ min i 7) (i + 3)) =
      (splitBounded M).env := by
    funext i
    rcases i with _ | _ | _ | _ | i
    · rfl
    · rfl
    · rfl
    · rfl
    · have : min (i + 4 + 3) 7 = 7 := by omega
      simp only [Function.comp_apply, this]
      rfl
  unfold BoundedPoset.Test
  rw [h]
  exact Iff.rfl

/-- Forcing with splitting trees is given by one formula in all models. -/
@[expose] noncomputable def splitDescribed (M : CTM.{u}) : Described M.carrier where
  form := fun _ ρ ↦ (splitBounded M).Test (ρ ∘ fun i ↦ min i 7)
  par := splitParameters
  X := ZFSet.omega
  one := ∅
  pure := ((splitBounded M).test_def.reindex fun i ↦ min i 7).toPureFormula
  par_mem := fun i ↦ by
    unfold splitParameters
    split
    exacts [base_mem, omega_mem, pre_mem, ext_mem, len_mem, trans omega_mem (en_mem_omega _)]
  X_mem := omega_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset := fun _ _ hN _ _ _ _ ↦ split hN
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ _ hp ↦ ((mem_split hN).mp hp).2.1
  form_iff := fun _ _ hN c g _ _ σ hσ τ hτ ↦ (splitTest_iff M c g σ τ).trans
    ((BoundedPoset.poset_le hN).trans ((and_iff_right hσ).trans (and_iff_right hτ))).symm

/-- The iteration of forcing with splitting trees with nice names. -/
@[expose] noncomputable def niceSplit (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  (splitDescribed M).spec (empty_mem M.carrier)

variable {M : CTM.{u}} {T : ZFSet.{u}}

/-- The iterand is forcing with splitting trees. -/
theorem supplies_niceSplit : Supplies (niceSplit M) fun N Q ↦
    ∃ h : M.carrier ⊆ N.carrier, Q = split h :=
  (splitDescribed M).supplies_spec _ fun _ hN _ _ _ _ ↦ ⟨hN, rfl⟩

/-- The names of the conditions are small. -/
theorem niceSplit_small (γ : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (niceSplit M).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier :=
  (splitDescribed M).names_small hcc hs (fun _ hz ↦ small_trans omega_small hz)
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))

/-- The iteration which uses splitting trees at the stages in `T` and Silver forcing at the
others. -/
noncomputable abbrev splitSilver (hT : T ∈ M.carrier) : CSIterSpec M (aleph2In M.carrier) :=
  mix (niceSplit M) (niceSilver M) hT

/-- Splitting trees and Silver forcing can be used at the stages without a task. -/
theorem isBackdrop_splitSilver (hT : T ∈ M.carrier) : IsBackdrop (splitSilver hT) where
  pic := CreatureTower.supplies_mix hT
    (supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_split h)
    (supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h)
  bounding := CreatureTower.supplies_mix hT
    (supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ givesBounding_split h)
    supplies_niceSilver_givesBounding
  small γ R hcc hs := by
    by_cases h : γ ∈ T
    · simp only [splitSilver, mix, ite_eq_left h]
      exact niceSplit_small γ R hcc hs
    · simp only [splitSilver, mix, ite_eq_right h]
      exact niceSilver_small γ R hcc hs

/-- Splitting trees and Silver forcing are row preserving. -/
theorem splitSilver_rowPreserving (hT : T ∈ M.carrier) :
    Supplies (splitSilver hT) fun N Q ↦ RowPreserving N.carrier Q :=
  CreatureTower.supplies_mix hT
    (supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ rowPreserving_split h)
    (supplies_niceSilver_finitelyDecisive.mono fun _ _ h ↦
      PartitionPromise.rowPreserving_of_finitelyDecisive h)

/-- Splitting trees and Silver forcing preserve Souslin trees. -/
theorem splitSilver_preservesSouslin (hT : T ∈ M.carrier) :
    Supplies (splitSilver hT) PreservesSouslin :=
  CreatureTower.supplies_mix hT
    (supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ preservesSouslin_split h)
    supplies_niceSilver_preservesSouslin

/-- The iterand at the stages in `T` catches the values of an automorphism. -/
theorem supplies_niceSplit_catching : Supplies (niceSplit M) Catching :=
  supplies_niceSplit.mono fun _ _ ⟨h, he⟩ ↦ he ▸ catching_split h

end TopologyByExample.SplittingTrees
