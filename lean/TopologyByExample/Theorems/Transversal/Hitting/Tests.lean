/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Scales
public import TopologyByExample.Theorems.AlphaTriple.Raw
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Testing convergence on partial graphs

Require the sets in a designated family to converge. Each forbidden
graph must meet them finitely, and its domain must be orthogonal to
the sets of row labels assigned to its function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

/-- Point of the graph on row i. -/
def entry (f : ℕ → ℕ) (i : ℕ) : D := (i, f i)

variable {B : Set (Set ℕ)} {G : (ℕ → ℕ) → Set (Set ℕ)} {M : Set (Set D)}

/-- Each permissible test is a partial graph avoiding all designated sets. -/
def graphTests (G : (ℕ → ℕ) → Set (Set ℕ)) (M : Set (Set D)) : Set (Set D) :=
  {T | ∃ f Z, Z ∈ orth (G f) ∧ T = entry f '' Z ∧ T ∈ orth M}

/-- Each test contains at most one point of any given row. -/
theorem rows_avoid (G : (ℕ → ℕ) → Set (Set ℕ)) (M : Set (Set D)) (i : ℕ) :
    Avoids (graphTests G M) (row i) := by
  rintro _ ⟨f, Z, -, rfl, -⟩
  refine (finite_singleton (entry f i)).subset ?_
  rintro _ ⟨h, j, -, rfl⟩
  exact congrArg (entry f) (show j = i from h)

/-- The designated sets converge. -/
theorem converge {A : Set D} (h : A ∈ M) :
    Converges (Raw.origin (graphTests G M)) A := by
  apply (Raw.converges _ A).mpr
  rintro T ⟨_, _, -, -, ht⟩
  rw [inter_comm]
  exact ht A h

/-- A common bound modulo the double orthogonals gives cofinite capture. -/
theorem tails {E : Set ℕ} {g : ℕ → ℕ}
    (h : ∀ f, {n ∈ E | g n < f n} ∈ orth (orth (G f))) :
    E ∈ rowIdeal .cofinite (Raw.origin (graphTests G M)) row := by
  let A := {z : D | z.1 ∈ E ∧ g z.1 < z.2}
  refine ⟨A, (Raw.converges _ A).mpr ?_, fun n hn ↦ ?_⟩
  · rintro _ ⟨f, Z, hz, rfl, -⟩
    refine ((h f Z hz).image (entry f)).subset ?_
    rintro _ ⟨ha, i, hi, rfl⟩
    exact ⟨i, ⟨ha, hi⟩, rfl⟩
  refine ((finite_Iic (g n)).image (Prod.mk n)).subset ?_
  rintro ⟨i, k⟩ ⟨hi, ha⟩
  change i = n at hi
  subst i
  exact ⟨k, le_of_not_gt fun h ↦ ha ⟨hn, h⟩, rfl⟩

/-- A convergent set cannot include an infinite partial graph that passes
the two orthogonality tests. -/
theorem reject {A : Set D} (ha : Converges (Raw.origin (graphTests G M)) A)
    {f : ℕ → ℕ} {Z : Set ℕ} (hi : Z.Infinite) (hz : Z ∈ orth (G f))
    (hm : entry f '' Z ∈ orth M) (hs : ∀ i ∈ Z, entry f i ∈ A) : False := by
  have hf := (Raw.converges _ A).mp ha _ ⟨f, Z, hz, rfl, hm⟩
  have hj : Function.Injective (entry f) := fun _ _ h ↦ congrArg Prod.fst h
  exact hi.image hj.injOn (hf.subset (subset_inter (image_subset_iff.mpr hs) Subset.rfl))

/-- When a labelled set has at least one point in each of the indicated rows,
choose one as the value of a function. -/
theorem choose_graph {A : Set D} {E : Set ℕ} (h : ∀ i ∈ E, (row i ∩ A).Nonempty) :
    ∃ f, ∀ i ∈ E, entry f i ∈ A := by
  have he (i : ℕ) : ∃ k : ℕ, i ∈ E → (i, k) ∈ A := by
    by_cases hi : i ∈ E
    · obtain ⟨⟨j, k⟩, hj, hk⟩ := h i hi
      exact ⟨k, fun _ ↦ (show j = i from hj) ▸ hk⟩
    exact ⟨0, fun hm ↦ (hi hm).elim⟩
  exact Classical.skolem.mp he

end RowGraphs

end TopologyByExample.Alpha
