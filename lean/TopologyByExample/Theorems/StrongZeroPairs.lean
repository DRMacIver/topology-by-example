/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Strong zero-dimensionality and separation

Door spaces have few real-valued functions on their nonisolated points.
In functionally Hausdorff spaces zero sets distinguish points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real-valued function on a door space is constant on the nonisolated points. -/
theorem DoorSpace.stronglyZeroDimensional [DoorSpace X] : StronglyZeroDimensionalSpace X := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  apply Set.Subsingleton.countable
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  by_contra hn
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hn
  exact DoorSpace.not_separated hx hy (hu.preimage hf) (hv.preimage hf) hxu hyv (hd.preimage f)

/-- In a functionally Hausdorff space, clopen separators of zero sets separate points. -/
theorem StronglyZeroDimensionalSpace.totallySeparated [FunctionallyHausdorffSpace X]
    [StronglyZeroDimensionalSpace X] : TotallySeparatedSpace X := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  obtain ⟨f, hn⟩ := functionallyHausdorffSpace_iff_real.mp
    (inferInstance : FunctionallyHausdorffSpace X) x y hxy
  let F (t : ℝ) := (fun z ↦ f z - t) ⁻¹' {0}
  have hz (t : ℝ) : ZeroSets.IsZeroSet (F t) := ⟨_, f.continuous.sub continuous_const, rfl⟩
  have hd : Disjoint (F (f x)) (F (f y)) :=
    disjoint_left.mpr fun _ h h' ↦ hn ((sub_eq_zero.mp h).symm.trans (sub_eq_zero.mp h'))
  obtain ⟨U, hu, ha, hb⟩ := StronglyZeroDimensionalSpace.out _ _ (hz _) (hz _) hd
  exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, ha (sub_self _), hb (sub_self _),
    fun z _ ↦ Classical.em (z ∈ U), disjoint_compl_right⟩

end TopologyByExample
