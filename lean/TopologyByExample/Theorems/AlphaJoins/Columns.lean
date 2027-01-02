/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Swaps
public import TopologyByExample.Theorems.AlphaBranch.Parameters
public import TopologyByExample.Theorems.AlphaRigidity.Pieces
import all TopologyByExample.Theorems.AlphaJoins.Swaps
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The exact profile of a common refinement of level swaps

The original columns are open. In either one, convergence to the
limit means meeting each swap set finitely. This identifies all
five local properties with their orthogonal-family tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Swaps

open _root_.OnePoint Orthogonal

variable {A : Set (Set ℕ)} {b : Bool} {k : Kind}

/-- Convergence on a column in the common refinement is exactly
finite intersection with every set of swapped levels. -/
theorem converges (A : Set (Set ℕ)) {S : Set Carrier} (hs : S ⊆ column b) :
    @Converges Carrier (refinement A) (b, ∞) S ↔
      Avoids A {n : ℕ | (b, (n : OnePoint ℕ)) ∈ S} := by
  rw [jointConvergence_iInf (b, ∞) (fun a : ↥(insert (∅ : Set ℕ) A) ↦ sheet a) S]
  constructor
  · exact fun h a ha ↦ (test a b hs).mp (h ⟨a, .inr ha⟩)
  rintro h ⟨a, ha⟩
  apply (test a b hs).mpr
  rcases ha with rfl | ha
  · simp
  exact h a ha

private theorem root (A : Set (Set ℕ)) (b : Bool) :
    @Selects Carrier (refinement A) k (b, ∞) ↔ @Selects ℕ (topology A) k 0 := by
  let := refinement A
  let j (n : ℕ) : column b := ⟨(b, ↑n), rfl⟩
  let y : column b := ⟨(b, ∞), rfl⟩
  have hj : Injective j := fun _ _ h ↦
    coe_injective (congrArg (fun z : column b ↦ z.val.2) h)
  have he (S : Set (column b)) : Converges y S ↔ @Converges ℕ (topology A) 0 (j ⁻¹' S) := by
    rw [← converges_image_iff IsEmbedding.subtypeVal (show y.val = (b, ∞) from rfl),
      converges A (image_subset_iff.mpr fun z _ ↦ z.property), converges_iff]
    have h : {n : ℕ | (b, (n : OnePoint ℕ)) ∈ Subtype.val '' S} = j ⁻¹' S := by
      ext n
      constructor
      · rintro ⟨z, hz, he⟩
        change j n ∈ S
        exact (show z = j n from Subtype.ext he) ▸ hz
      exact fun hn ↦ ⟨j n, hn, rfl⟩
    rw [h]
  have h := @selects_iff _ _ _ (topology A) k y 0 j hj he
  refine ⟨fun hs ↦ h.mp (hs.of_embedding IsEmbedding.subtypeVal rfl), fun hs ↦ ?_⟩
  exact Selects.of_neighbourhood ((open_refinement A (open_column b)).mem_nhds rfl) (h.mpr hs)

/-- All five properties of the common refinement agree with those
of the topology orthogonal to the family of swapped levels. -/
theorem profile (A : Set (Set ℕ)) :
    @Space k Carrier (refinement A) ↔ @Space k ℕ (topology A) := by
  let := refinement A
  rw [space_iff_zero]
  constructor
  · exact fun h ↦ (root A false).mp (h.out _)
  intro h
  constructor
  rintro ⟨b, z⟩
  induction z using _root_.OnePoint.rec with
  | infty => exact (root A b).mpr h
  | coe n =>
    have ho : @IsOpen Carrier (refinement A) {(b, (n : OnePoint ℕ))} := by
      apply open_refinement
      have h1 := isOpen_discrete ({b} : Set Bool)
      have h2 : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa only [image_singleton] using
          isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ))
      simpa only [singleton_prod_singleton] using h1.prod h2
    intro s hs _
    exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton _))).elim

end Swaps

end TopologyByExample.Alpha
