/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelof.SelectReverse
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.CoordinateFamilies

/-!
# Closing the coordinate families under the selected switches

At every stage, include switches for all pairs of original functions whose compressed
extensions have already appeared. Every pair in the limit is present at a common finite
stage, so all of its switches belong to the limiting compactified coordinate family.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.PairedFamilies0015
open Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_inj : Injective (lift (X := Y)) := by
  intro f g h
  apply Subtype.ext
  funext y
  apply strictMono_compress.injective
  simpa only [lift_unit] using congrArg (fun a : CpSpace (StoneCech Y) ↦ a.val (stoneCechUnit y)) h

private noncomputable def growWitness
    (W : CpSpace Y → CpSpace Y → Family (CpSpace (StoneCech Y)))
    (K : Family (CpSpace (StoneCech Y))) : Family (CpSpace (StoneCech Y)) := by
  let U := lift ⁻¹' K.val
  have hU : U.Countable := K.prop.preimage lift_inj
  letI : Countable U := hU.to_subtype
  exact ⟨⋃ u : U, ⋃ v : U, (W u.val v.val).val,
    countable_iUnion fun u ↦ countable_iUnion fun v ↦ (W u.val v.val).prop⟩

/-- Countably many switches can be chosen simultaneously for every label formed
from the two final original-coordinate families. -/
theorem witness_families [LindelofSpace X] (e : CpSpace X ≃ₜ CpSpace Y)
    (P : Set (StoneCech Y)) (hc : IsClosed P) (disj : ∀ y, stoneCechUnit y ∉ P) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      D.Countable ∧ Compatible A C ∧ Compatible B D ∧ e '' A = B ∧
      ∀ u ∈ B, ∀ v ∈ B, ∀ (k : ℕ) (δ b : ℚ),
        extras P hc disj e.symm e.symm.continuous (u, v, k, δ, b) ⊆ D := by
  classical
  let W (u v : CpSpace Y) : Family (CpSpace (StoneCech Y)) :=
    ⟨⋃ (k : ℕ), ⋃ (δ : ℚ), ⋃ (b : ℚ), extras P hc disj e.symm e.symm.continuous (u, v, k, δ, b),
      countable_iUnion fun k ↦ countable_iUnion fun δ ↦ countable_iUnion fun b ↦
        extras_countable ..⟩
  let closedW (D : Set (CpSpace (StoneCech Y))) := ∀ (u v : CpSpace Y),
    lift u ∈ D → lift v ∈ D → (W u v).val ⊆ D
  have enforce (K : ℕ → Family (CpSpace (StoneCech Y))) (hm : Monotone fun i ↦ (K i).val)
      (hi : ∀ i, (growWitness W (K i)).val ⊆ (K (i + 1)).val) : closedW (⋃ i, (K i).val) := by
    intro u v hu hv w hw
    obtain ⟨i, hui⟩ := mem_iUnion.mp hu
    obtain ⟨j, hvj⟩ := mem_iUnion.mp hv
    let m := max i j
    exact mem_iUnion.mpr ⟨m + 1, hi m (mem_iUnion.mpr
      ⟨⟨u, hm (le_max_left i j) hui⟩, mem_iUnion.mpr ⟨⟨v, hm (le_max_right i j) hvj⟩, hw⟩⟩)⟩
  obtain ⟨B, A, D, C, _, _, cnt, _, bd, ac, _, he, cl⟩ :=
    compatible_extra e.symm ⟨∅, countable_empty⟩ (growWitness W) closedW enforce
  refine ⟨A, B, C, D, cnt, ac, bd, ?_, ?_⟩
  · rw [← he, image_image]
    simp
  · intro u hu v hv k δ b w hw
    apply cl u v (bd.lift_mem u hu) (bd.lift_mem v hv)
    exact mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨δ, mem_iUnion.mpr ⟨b, hw⟩⟩⟩
end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
