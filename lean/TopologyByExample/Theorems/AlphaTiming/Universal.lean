/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Bound
public import TopologyByExample.Theorems.AlphaTiming.Transfer
public import TopologyByExample.Theorems.AlphaTiming.Infinite
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# A least infinite-intersection ideal

In the model with the Fubini bound I ⊗ Fin the standard fibres realize I
for both cofinite and infinite intersections. On every other array the
infinite-intersection ideal lies above I in the Katětov order. Thus one
array and its repetitions determine all the infinite-hit timing rules.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

variable {I : Set (Set ℕ)}

/-- A disjoint array realizes I as a least infinite-intersection ideal.
We also require the same ideal for cofinite intersections on that array. -/
structure Universal {X : Type*} [TopologicalSpace X] (x : X) (I : Set (Set ℕ)) : Prop where
  /-- Equality on a single disjoint array. -/
  witness : ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧
    rowIdeal .cofinite x s = I ∧ rowIdeal .infinite x s = I
  /-- Every infinite-intersection ideal admits a reduction from I. -/
  least : ∀ s, Rows x s → Below I (rowIdeal .infinite x s)

namespace Bound

variable {m : Data}

private theorem standard (hi : Law I) (hp : m.plan = plan hi) (hm : Amalgamates m) :
    rowIdeal .cofinite (corner m) row = I ∧ rowIdeal .infinite (corner m) row = I := by
  have lo : I ⊆ rowIdeal .cofinite (corner m) row := by
    intro H hh
    apply hm.fibres
    rw [hp]
    apply hi.lower _ hh
    intro i he
    obtain ⟨x, hx, hm⟩ := (label.mp he).nonempty
    exact (show x.1 = i from hx) ▸ (show x.1 ∈ H from hm)
  have up : rowIdeal .infinite (corner m) row ⊆ I := by
    rintro H ⟨A, ha, ht⟩
    have he := m.bound _ ((converges_iff _ _).mp ha)
    rw [hp] at he
    exact hi.lower (fun i h ↦ label.mpr (ht i h)) he
  have h := rowIdeal.cofinite_subset (rows m)
  exact ⟨Subset.antisymm (h.trans up) lo, Subset.antisymm up (lo.trans h)⟩

private theorem least (hi : Law I) (hp : m.plan = plan hi) (hm : Amalgamates m)
    (s) (hs : Rows (corner m) s) : Below I (rowIdeal .infinite (corner m) s) := by
  obtain ⟨g, t, ht, ht', hw⟩ := thin_sections (Prod.fst : D → ℕ) s fun n ↦ (hs n).2.1
  refine ⟨g, fun H hh ↦ (hm.row_iff hs (by simp)).mpr ?_⟩
  refine ⟨⋃ n ∈ g ⁻¹' H, t n, ?_, fun n he ↦ ?_⟩
  · rw [hp]
    exact hi.lower ((hw _).trans (image_preimage_subset _ _)) hh
  apply (ht' n).mono
  exact fun x hx ↦ ⟨ht n hx, mem_iUnion₂.mpr ⟨n, he, hx⟩⟩

end Bound

/-- Simultaneously realize all the infinite-intersection timing rules
determined by an arbitrary ideal, with α₄ and strongly Fréchet countable
power even when that ideal is not tall. -/
theorem universal (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Space .four X ∧ Universal x I := by
  obtain ⟨m, hp, hm⟩ := Bound.exists_matrix h hi
  exact ⟨PowerMatrices.Point m, inferInstance, corner m, model m, positive_of_plan m hp,
    ⟨row, rows m, disjoint_rows, Bound.standard hi hp hm⟩, Bound.least hi hp hm⟩

end TopologyByExample.Alpha.Timing
