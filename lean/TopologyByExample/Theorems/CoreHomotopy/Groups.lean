/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import Mathlib.GroupTheory.Finiteness
import TopologyByExample.Theorems.FiniteT0
import Mathlib.Tactic.TypeStar

/-!
# Finite generation of the fundamental group of an open wedge

The images of the factors in a nonempty finite family of finitely
generated groups supply a finite generating set for their amalgam,
regardless of the size of the common group. Van Kampen applies this
to a wedge of two Alexandrov T₀ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open Monoid Wedge Wedge.IsOpenWedge

/-- Finite generation of a finite amalgam needs no condition on the common group. -/
theorem fg_pushout {ι : Type*} [Finite ι] [Nonempty ι] {G : ι → Type*} {H : Type*}
    [∀ i, Group (G i)] [Group H] (φ : ∀ i, H →* G i)
    (h : ∀ i, Group.FG (G i)) : Group.FG (PushoutI φ) := by
  choose S hs hf using fun i ↦ Group.fg_iff.mp (h i)
  let T : Set (PushoutI φ) := ⋃ i, PushoutI.of i '' S i
  refine Group.fg_iff.mpr ⟨T, ?_, finite_iUnion fun i ↦ (hf i).image _⟩
  let K := Subgroup.closure T
  have cover (i : ι) (g : G i) : PushoutI.of i g ∈ K := by
    have hk : Subgroup.closure (S i) ≤ K.comap (PushoutI.of i) := by
      rw [Subgroup.closure_le]
      exact fun x hx ↦ Subgroup.subset_closure (mem_iUnion.mpr ⟨i, x, hx, rfl⟩)
    rw [hs i] at hk
    exact hk (Subgroup.mem_top g)
  refine eq_top_iff.mpr fun x _ ↦ PushoutI.induction_on x cover ?_ ?_
  · intro y
    obtain ⟨i⟩ := ‹Nonempty ι›
    rw [← PushoutI.of_apply_eq_base φ i]
    exact cover i _
  · exact fun _ _ ↦ K.mul_mem

variable {W : Type} [TopologicalSpace W] {A B : Set W} {p : W}

/-- A summand is a retract, so its fundamental groups inherit finite generation. -/
theorem fg_group_left (h : IsOpenWedge A B p) (hw : FinitelyGeneratedFundamentalGroupSpace W) :
    FinitelyGeneratedFundamentalGroupSpace A := by
  refine ⟨fun a ↦ ?_⟩
  have := hw.out (incl A a)
  exact Group.fg_of_surjective (h.leftInverse_incl a).surjective

variable [PathConnectedSpace A] [PathConnectedSpace B] [PathConnectedSpace W]
    [T0Space W] [AlexandrovDiscrete W]

/-- The fundamental group is finitely generated exactly when both factors are. -/
theorem fg_group_iff (h : IsOpenWedge A B p) :
    FinitelyGeneratedFundamentalGroupSpace W ↔
      FinitelyGeneratedFundamentalGroupSpace A ∧ FinitelyGeneratedFundamentalGroupSpace B := by
  refine ⟨fun hw ↦ ⟨fg_group_left h hw, fg_group_left h.symm hw⟩, ?_⟩
  rintro ⟨ha, hb⟩
  let _ := specializationOrder W
  let _ := FiniteT0.isUpperSet_specializationOrder W
  have : Group.FG (PushoutI h.trivialBase) := by
    apply fg_pushout
    rintro (_ | _)
    · exact ha.out _
    · exact hb.out _
  obtain ⟨e⟩ := h.wedgeGroup
  refine ⟨fun w ↦ ?_⟩
  let f := e.symm.trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p w)
  exact Group.fg_of_surjective (f := f.toMonoidHom) f.surjective

/-- The free product of the two fundamental groups is torsion-free exactly when
each fundamental group is torsion-free. -/
theorem tf_group_iff (h : IsOpenWedge A B p) :
    TorsionFreeFundamentalGroupSpace W ↔
      TorsionFreeFundamentalGroupSpace A ∧ TorsionFreeFundamentalGroupSpace B := by
  let _ := specializationOrder W
  let _ := FiniteT0.isUpperSet_specializationOrder W
  exact h.torsionFree_iff

end TopologyByExample.CoreHomotopy
