/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CompactCodes
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.MetricSpace.PiNat

/-!
# The Baire category bound for arbitrary unions

If all unions of a sequence of disjoint sets belong to the coset ring,
then all finite unions sufficiently far out in the sequence have a
common bound on their number of subspace indicators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Function

open Classical in
/-- Binary indicator on the nonzero coordinates. -/
def mark (U : Set Coordinate) : Bits := fun x ↦ if x ∈ U then 1 else 0

open Classical in
theorem mark_apply (U : Set Coordinate) (x : Coordinate) :
    mark U x = if x ∈ U then 1 else 0 := rfl

/-- The indicator of the union prescribed by a binary sequence. -/
def assemble (A : ℕ → Set Coordinate) (c : ℕ → Bool) : Bits :=
  mark (⋃ n ∈ {n | c n = true}, A n)

variable {A : ℕ → Set Coordinate} {n : ℕ} {x : Coordinate}

theorem assemble_at (hA : Pairwise (Disjoint on A)) (hx : x ∈ A n) (c : ℕ → Bool) :
    assemble A c x = if c n then 1 else 0 := by
  classical
  have he : x ∈ (⋃ i ∈ {i | c i = true}, A i) ↔ c n = true := by
    constructor
    · intro h
      obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
      have h' : i = n := Classical.byContradiction fun g ↦ Set.disjoint_left.mp (hA g) hm hx
      exact h' ▸ (show c i = true from hi)
    · exact fun h ↦ mem_iUnion₂.mpr ⟨n, h, hx⟩
  rw [assemble, mark_apply]
  simp only [he]

theorem assemble_outside (hx : ∀ n, x ∉ A n) (c : ℕ → Bool) : assemble A c x = 0 := by
  rw [assemble, mark_apply, ite_eq_right]
  intro h
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp h
  exact hx i hi

theorem assemble_continuous (hA : Pairwise (Disjoint on A)) : Continuous (assemble A) := by
  refine continuous_pi fun x ↦ ?_
  by_cases h : ∃ i, x ∈ A i
  · obtain ⟨i, hi⟩ := h
    simp_rw [assemble_at hA hi]
    have hbit : Continuous (fun b : Bool ↦ if b then (1 : Scalar) else 0) :=
      continuous_of_discreteTopology
    exact hbit.comp (continuous_apply i)
  · push Not at h
    simp_rw [assemble_outside h]
    exact continuous_const

/-- A continuous family in the coset ring has bounded complexity on a cylinder. -/
theorem cylinder_bound {F : (ℕ → Bool) → Bits} (hc : Continuous F)
    (hh : ∀ c, F c ∈ ring) :
    ∃ r k : ℕ, ∃ c : ℕ → Bool, ∀ d : ℕ → Bool, (∀ i < k, d i = c i) → F d ∈ pieces r := by
  have hu : ⋃ n, F ⁻¹' pieces n = univ :=
    eq_univ_of_forall fun c ↦ mem_iUnion.mpr (mem_ring_iff.mp (hh c))
  obtain ⟨r, d, hd⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (pieces_compact n).isClosed.preimage hc) hu
  obtain ⟨_, ⟨c, k, rfl⟩, _, hs⟩ := (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool))
    |>.exists_subset_of_mem_open hd isOpen_interior
  exact ⟨r, k, c, fun d hd ↦ (hs.trans interior_subset) (PiNat.mem_cylinder_iff.mpr hd)⟩

/-- Toggle the choices on finitely many atoms. -/
def toggle (s : Finset ℕ) (c : ℕ → Bool) (n : ℕ) := if n ∈ s then !(c n) else c n

theorem tail_bound (hA : Pairwise (Disjoint on A))
    (hR : ∀ J : Set ℕ, mark (⋃ i ∈ J, A i) ∈ ring) :
    ∃ r k : ℕ, ∃ c : ℕ → Bool, ∀ s : Finset ℕ, (∀ i ∈ s, k ≤ i) →
      assemble A c + assemble A (toggle s c) ∈ pieces r := by
  obtain ⟨r, k, c, hc⟩ := cylinder_bound (assemble_continuous hA)
    (fun c ↦ hR {n | c n = true})
  refine ⟨r + r, k, c, fun s hs ↦ add_piece (hc c fun _ _ ↦ rfl) (hc _ ?_)⟩
  intro i hi
  exact ite_eq_right (show i ∉ s from fun h ↦ hi.not_ge (hs i h))

end TopologyByExample.ConnectedCuts.Boolean
