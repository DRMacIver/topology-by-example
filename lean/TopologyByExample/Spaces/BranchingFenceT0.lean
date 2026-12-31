/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchingLuzinFences
public import TopologyByExample.Spaces.OpenFence
import Mathlib.Tactic.TypeStar

/-!
# Distinguishing points of a branching fence

Mutual specialization of vertices forces the words to be suffixes of one
another. The separation property also passes to a product with a T₀ space
and survives the addition of the isolated apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace BranchingFence

open Space

instance t0Space : T0Space Space where
  t0 := by
    intro x y h
    have hy : y ∈ basic x 0 :=
      (inseparable_iff_forall_isOpen.mp h _ (isOpen_basic x 0)).mp (mem_basic x 0)
    have hx : x ∈ basic y 0 :=
      (inseparable_iff_forall_isOpen.mp h _ (isOpen_basic y 0)).mpr (mem_basic y 0)
    cases x with
    | edge n => exact (show y = edge n from hy).symm
    | vertex n w =>
      cases y with
      | edge i => cases hx
      | vertex i v =>
        obtain ⟨rfl, hv⟩ : i = n ∧ v <:+ w := hy
        obtain ⟨-, hw⟩ : i = i ∧ w <:+ v := hx
        exact congrArg (vertex i) (hw.eq_of_length_le hv.length_le)
      | endpoint => exact False.elim hy
    | endpoint =>
      cases y with
      | edge i => cases hx
      | vertex i v => exact False.elim hx
      | endpoint => rfl

theorem OpenFence.t0Space : T0Space OpenFence := inferInstance

end BranchingFence

namespace FenceApex

open Point

/-- The original space is embedded and the added point is isolated. -/
instance t0Space {Y : Type*} [TopologicalSpace Y] [T0Space Y] {D : Set Y} :
    T0Space (Point Y D) where
  t0 := by
    intro x y h
    have e := inseparable_iff_forall_isOpen.mp h _ isOpen_apex
    cases x <;> cases y
    · rfl
    · cases e.mp rfl
    · cases e.mpr rfl
    exact congrArg old (isClosedEmbedding_old.isEmbedding.isInducing.inseparable_iff.mp h).eq

end FenceApex

theorem LuzinBranches.t0Space : T0Space LuzinBranches.Space := by
  have : T2Space LuzinTraces.Space := LuzinTraces.exampleFamily.data.t2Space
  infer_instance

theorem ColumnBranches.t0Space : T0Space ColumnBranches.Space := inferInstance

end TopologyByExample
