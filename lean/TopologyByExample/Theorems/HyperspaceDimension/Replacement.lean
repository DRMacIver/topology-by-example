/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Stage
import Mathlib.Tactic.TypeStar

/-!
# Replacing one height

Putting an allowed value at index `n` preserves all earlier constraints.
The three continuous choices serve on overlapping closed parts of
the parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open UniversalHI

namespace Fold

variable {X : Type*} [TopologicalSpace X]

/-- Insert a single prescribed height, leaving the first coordinate
and all other heights unchanged. -/
def put (n : ℕ) (z : Box X) (t : I) : Box X := (z.1, update z.2 n t)

theorem continuous_put (n : ℕ) {r : Box X → I} (hr : Continuous r) :
    Continuous (fun z ↦ put n z (r z)) :=
  continuous_fst.prodMk (continuous_snd.update n hr)

theorem truncate_put (n : ℕ) (z : Box X) (t : I) :
    truncate n (put n z t) = truncate n z :=
  prefix_eq.mpr ⟨rfl, fun _ hi ↦ update_of_ne hi.ne _ _⟩

variable [T2Space X] [CompactSpace X] [SecondCountableTopology X]

theorem stage_put {z : Box X} {n : ℕ} {t : I} (hz : z ∈ stage n)
    (ht : Allowed (score n z) t) : put n z t ∈ stage (n + 1) := by
  intro i hi
  rw [score_eq (prefix_mono (Nat.le_of_lt_succ hi) (truncate_put n z t))]
  rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | he
  · simpa only [put, update_self] using ht
  · simpa only [put, update_of_ne he.ne] using hz i he

/-- The part of the `n`th stage where the next test lies in `S`. -/
def region (n : ℕ) (S : Set ℝ) : Set (Box X) := stage n ∩ score n ⁻¹' S

theorem closed_region (n : ℕ) {S : Set ℝ} (h : IsClosed S) :
    IsClosed (region (X := X) n S) :=
  (closed_stage n).inter (h.preimage (score n).continuous)

theorem region_zero (n : ℕ) :
    MapsTo (fun z ↦ put n z 0) (region (X := X) n (Iic 3)) (stage (n + 1)) :=
  fun _ h ↦ stage_put h.1 (.inl ⟨h.2, rfl⟩)

theorem region_one (n : ℕ) :
    MapsTo (fun z ↦ put n z 1) (region (X := X) n (Ici (-3))) (stage (n + 1)) :=
  fun _ h ↦ stage_put h.1 (.inr (.inr ⟨h.2, rfl⟩))

theorem region_middle (n : ℕ) :
    MapsTo (fun z ↦ put n z (middle (score n z))) (region (X := X) n (Icc (-3) 3))
      (stage (n + 1)) :=
  fun _ h ↦ stage_put h.1 (.inr (.inl ⟨h.2, rfl⟩))

theorem region_cover (n : ℕ) : stage (X := X) n =
    region n (Iic (-3)) ∪ region n (Icc (-3) 3) ∪ region n (Ici 3) := by
  ext z
  simp only [region, mem_union, mem_inter_iff, mem_preimage, mem_Iic, mem_Ici, mem_Icc]
  refine ⟨fun hz ↦ ?_, fun h ↦ h.elim (fun h ↦ h.elim And.left And.left) And.left⟩
  rcases le_total (score n z) (-3) with h | h
  · exact .inl (.inl ⟨hz, h⟩)
  rcases le_total (score n z) 3 with e | e
  · exact .inl (.inr ⟨hz, h, e⟩)
  · exact .inr ⟨hz, e⟩

end Fold

end TopologyByExample.HyperspaceDimension
