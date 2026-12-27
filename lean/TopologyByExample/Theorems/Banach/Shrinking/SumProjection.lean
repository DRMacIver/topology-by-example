/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.DiskProjection
public import TopologyByExample.Theorems.Banach.Shrinking.UniversalSum
public import TopologyByExample.Theorems.Banach.HalfSpace.SquarePair

/-!
# A common countable sum as a topological factor

For a nonzero Banach space E the ball and sphere of its countable c₀
sum are a model for the square and its first factor. Compressing this
disk gives the same result for the sum itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

open scoped ZeroAtInfty
open Cardinals

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] [Nontrivial E]

omit [CompleteSpace X] in
/-- Nontriviality follows from infinite dimensionality. -/
theorem nontrivial_of_infinite (hi : ¬ FiniteDimensional ℝ X) : Nontrivial X := by
  by_contra! hs
  exact hi inferInstance

/-- Compress a countable c₀ sum into the base by a homeomorphism
close to projection. -/
theorem near_fst_c0 (hi : ¬ FiniteDimensional ℝ X)
    (hw : weight (X × C₀(ℕ, E)) ≤ density X)
    (e : (X × C₀(ℕ, E)) ≃L[ℝ] C₀(ℕ, E)) :
    IsNearHomeomorphism (@Prod.fst X C₀(ℕ, E)) := by
  have : Nontrivial C₀(ℕ, E) := nontrivial_of_infinite (infiniteDimensional_c0 E)
  obtain ⟨i, j, hij⟩ := exists_retraction_of_absorb e
  obtain ⟨b, hb⟩ := c0_closedBall_pair E
  have h := near_fst_disk (ProjectionData.of_banach hi hw) i.continuous j.continuous hij b hb
  let d := b.trans (BanachCK.C0.doubleEquiv (𝕜 := ℝ)).toHomeomorph
  let a := (Homeomorph.refl X).prodCongr d.symm
  intro U ho hd
  obtain ⟨g, hg⟩ := h U ho hd
  exact ⟨a.trans g, fun p ↦ hg (a p)⟩

/-- If the sum also absorbs the base linearly then the base is
homeomorphic to the sum. -/
theorem homeomorph_c0 (hi : ¬ FiniteDimensional ℝ X)
    (hw : weight (X × C₀(ℕ, E)) ≤ density X)
    (e : (X × C₀(ℕ, E)) ≃L[ℝ] C₀(ℕ, E)) : Nonempty (X ≃ₜ C₀(ℕ, E)) := by
  obtain ⟨h, -⟩ := near_fst_c0 hi hw e univ isOpen_univ fun _ ↦ mem_univ _
  exact ⟨h.symm.trans e.toHomeomorph⟩

end TopologyByExample.Banach.Shrinking
