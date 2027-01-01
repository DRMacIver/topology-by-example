/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Patterns
public import TopologyByExample.Theorems.AlphaOverlap.Sums
public import TopologyByExample.Theorems.AlphaOverlap.Spaces

/-!
# Two strict separations for α₁.₅ with overlapping rows

The first example fails cofinite selection even under any one
positive row bound tending to infinity. The second satisfies it
for all compact incidences while still failing α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

/-- One countable Hausdorff almost discrete α₁.₅ space with strongly
Fréchet countable power defeats every positive divergent row bound
at the same point. -/
theorem lower_separation (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧ ∃ x : X,
      ∀ g : ℕ → ℕ, (∀ n, 0 < g n) → Tendsto g atTop atTop → ¬ HalfFor x (RowBound g) := by
  obtain ⟨u, hu, hb⟩ := exists_blocking
  obtain ⟨m, hm⟩ := exists_data hu.plan h
  refine ⟨PowerMatrices.Point m, inferInstance, witness hu hm, (0, 0), ?_⟩
  intro g hp hg
  obtain ⟨s, hs, hi, hc, hd⟩ := hb g hp hg
  exact obstruction hu hm hs hi hc hd

/-- A countable Hausdorff almost discrete space with strongly Fréchet
countable power admits cofinite selection on all compact-incidence
arrays, yet fails α₁. -/
theorem upper_separation (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧ ∀ x : X, HalfFor x CompactIncidence := by
  obtain ⟨u, hu, ht⟩ := exists_thin h
  have hd (s : ℕ → Set D) (hs : Pairwise (Disjoint on s)) : CompactIncidence s := by
    intro v
    apply Set.Subsingleton.finite
    intro i hi j hj
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem hi hj)
    exact by_contra fun hne ↦ disjoint_left.mp (hs hne) hx hy
  obtain ⟨m, hm, hp⟩ := realize h hu CompactIncidence hd (fun _ ↦ ht.subunion)
  exact ⟨PowerMatrices.Point m, inferInstance, witness hu hm, hp⟩

end TopologyByExample.Alpha.Overlap
