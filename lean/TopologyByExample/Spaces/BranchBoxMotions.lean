/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchBoxTail
public import TopologyByExample.Spaces.BranchBoxBaire
public import TopologyByExample.Spaces.BranchBoxLevels
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.StabilizerTransfers
public import TopologyByExample.Theorems.ExchangedArguments
public import TopologyByExample.Theorems.TinyBundle062

/-!
# Motions on the first coordinate and on a clopen Baire space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open HomeoGroups

variable (A : Set Branch)

theorem many : ¬CountableHomeomorphismGroup (Space A) := by
  intro h
  have : Nonempty (Space A) := ⟨base A 0⟩
  have := (Homeomorph.countableHomeomorphismGroup_iff (headTail (Letter A))).mp h
  have := (prod_countableHomeo_reflects (X := Letter A) (Y := Space A)).1
  exact Infinite.not_finite (α := Letter A) discrete_countableHomeo_finite

theorem noncommutative : ¬AbelianHomeomorphismGroup (Space A) := by
  intro h
  have : Nonempty (Space A) := ⟨base A 0⟩
  have := (Homeomorph.abelianHomeomorphismGroup_iff (headTail (Letter A))).mp h
  have := (prod_abelian_reflects (X := Letter A) (Y := Space A)).1
  exact Infinite.not_finite (α := Letter A) discrete_abelianHomeo_finite

theorem shift : ¬TorsionHomeomorphismGroup (Space A) := by
  intro h
  have : Nonempty (Space A) := ⟨base A 0⟩
  have := (Homeomorph.torsionHomeomorphismGroup_iff (headTail (Letter A))).mp h
  have := (prod_torsion_reflects (X := Letter A) (Y := Space A)).1
  exact Infinite.not_finite (α := Letter A) discrete_torsionHomeo_finite

theorem no_fixed : ¬HomeomorphismFixedPointProperty (Space A) := by
  intro h
  have := (Homeomorph.homeomorphismFixedPointProperty_iff (headTail (Letter A))).mp h
  have := (prod_hfpp_reflects (X := Letter A) (Y := Space A)).1
  exact not_subsingleton (Letter A) discrete_hfpp_subsingleton

/-- Swap two letters distinct from the prescribed first letter. -/
theorem stabilizers : ∀ x : Space A, ∃ e : Space A ≃ₜ Space A,
    e x = x ∧ e ≠ Homeomorph.refl _ := by
  classical
  apply (headTail (Letter A)).nontrivialPointStabilizers_iff.mpr
  apply prod_stabilizer_left
  intro x
  let y : Letter A := ⟨x.level + 1, 0, 0⟩
  let z : Letter A := ⟨x.level + 2, 0, 0⟩
  have xy : x ≠ y := fun h ↦ (Nat.lt_succ_self _).ne (congrArg Letter.level h)
  have xz : x ≠ z := fun h ↦ (show x.level < x.level + 2 by omega).ne (congrArg Letter.level h)
  have yz : y ≠ z := fun h ↦ (Nat.lt_succ_self _).ne (congrArg Letter.level h)
  refine ⟨discreteHomeomorph (Equiv.swap y z), Equiv.swap_apply_of_ne_of_ne xy xz, fun h ↦ ?_⟩
  exact yz ((DFunLike.congr_fun h y).symm.trans (Equiv.swap_apply_left _ _))

/-- The compact-open group property fails on the clopen Baire subspace. -/
theorem not_compact_open (h : A.Nonempty) : ¬CompactOpenHomeoGroup (Space A) := by
  intro _
  obtain ⟨a, ha⟩ := h
  exact baire_not_compactOpenHomeoGroup
    ((Homeomorph.compactOpenHomeoGroup_iff (closed_pack A (word a)).isEmbedding.toHomeomorph).mpr
      (compactOpenHomeoGroup_of_isClopen (clopen_pack (⟨a, ha⟩ : A))))

end TopologyByExample.BranchBox
