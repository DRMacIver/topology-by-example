/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Spaces.MichaelEnlargement
public import TopologyByExample.Spaces.SpecialLuzinSpace

/-!
# Two disjoint countable dense sets of integer sequences

Use eventually zero sequences as the retained subset and add the
eventually one sequences to the isolated part. This forces the
isolated part to be dense without affecting the Luzin property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

/-- Extend a finite initial segment by the constant value b. -/
def fill (b : ℤ) (s : Σ n : ℕ, Fin n → ℤ) (i : ℕ) : ℤ :=
  if h : i < s.1 then s.2 ⟨i, h⟩ else b

/-- The set of integer sequences eventually equal to the given constant. -/
def seed (b : ℤ) := range (fill b)

/-- Every such set is countable. -/
theorem countable_seed (b : ℤ) : (seed b).Countable := countable_range _

/-- These subsets are dense in the space of integer sequences. -/
theorem dense_seed (b : ℤ) : Dense (seed b) := by
  intro x
  let s (n : ℕ) := fill b ⟨n, fun i ↦ x i⟩
  have ht : Tendsto s atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    intro i
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [s, fill, hn]
  exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ ⟨_, rfl⟩)

/-- Sequences eventually one are not eventually zero. -/
theorem disjoint_seeds : Disjoint (seed 1) (seed 0) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨s, rfl⟩ ⟨t, he⟩
  have h := congrFun he (max s.1 t.1)
  simp only [fill, not_lt_of_ge (le_max_left _ _), not_lt_of_ge (le_max_right _ _),
    ↓reduceDIte] at h
  exact zero_ne_one h

/-- The added eventually one sequences give a dense isolated part. -/
theorem dense_difference (L : Set (ℕ → ℤ)) : Dense ((L ∪ seed 1) \ seed 0) :=
  (dense_seed 1).mono fun _ h ↦ ⟨.inr h, fun he ↦ disjoint_left.mp disjoint_seeds h he⟩

/-- The ordinary integer sequence space has a clopen basis. -/
theorem integer_zeroDimensional : ZeroDimensionalSpace (ℕ → ℤ) := by
  infer_instance

/-- Enlarge the special Luzin set to have dense isolated points. -/
noncomputable def special : Set (ℕ → ℤ) := specialLuzinSet ∪ seed 1

/-- The enlarged set is Luzin. -/
theorem special_luzin (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    IsLuzinSet special :=
  luzin_union (SpecialLuzinSpace.isLuzinSet hCH) (countable_seed _)

/-- Every integer sequence is the sum of two points from the enlarged set. -/
theorem special_sum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (z : ℕ → ℤ) :
    ∃ x ∈ special, ∃ y ∈ special, x + y = z := by
  obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH z
  exact ⟨x, .inl hx, y, .inl hy, he⟩

end TopologyByExample.MichaelModification
