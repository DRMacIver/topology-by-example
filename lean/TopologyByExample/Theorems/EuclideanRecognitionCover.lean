/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
import all TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Partitions for the Menger–Nöbeling embedding theorem

Take inverse images of balls covering the closure of the bounded range, and
intersect each with the complements of two disjoint closed sets. Shrinking
this finite cover using the dimension bound gives a partition of unity in
which every function vanishes on at least one of the two closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample.EuclideanRecognition

/-- A partition of unity of multiplicity at most `n + 1` subordinate to the inverse
images of small balls, with each function vanishing on one of two closed sets. -/
theorem cover {X : Type*} [TopologicalSpace X] [NormalSpace X] {n d : ℕ}
    (hn : CoveringDimLe X n) {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hab : Disjoint A B) (f : X →ᵇ (Fin d → ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (m : ℕ) (u : Fin m → C(X, ℝ)) (v : Fin m → Fin d → ℝ),
      (∀ i x, 0 ≤ u i x) ∧ (∀ x, ∑ i, u i x = 1) ∧
      (∀ x, (Finset.univ.filter (fun i ↦ u i x ≠ 0)).card ≤ n + 1) ∧
      (∀ i, (∀ x ∈ A, u i x = 0) ∨ (∀ x ∈ B, u i x = 0)) ∧
      ∀ i x, u i x ≠ 0 → dist (f x) (v i) < ε := by
  classical
  obtain ⟨S, -, hS, hcov⟩ := f.isBounded_range.isCompact_closure.finite_cover_balls hε
  let := hS.fintype
  let m := Fintype.card (S × Bool)
  let e : Fin m ≃ S × Bool := (Fintype.equivFin _).symm
  let v (i : Fin m) := (e i).1.val
  let side (b : Bool) := if b then Aᶜ else Bᶜ
  have ho (b : Bool) : IsOpen (side b) := by
    cases b
    · exact hb.isOpen_compl
    · exact ha.isOpen_compl
  let U (i : Fin m) := f ⁻¹' ball (v i) ε ∩ side (e i).2
  have hU (i) : IsOpen (U i) := (isOpen_ball.preimage f.continuous).inter (ho _)
  have hX : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, haS, hax⟩ := mem_iUnion₂.mp (hcov (subset_closure (mem_range_self x)))
    obtain ⟨b, hx⟩ : ∃ b, x ∈ side b := by
      by_cases h : x ∈ A
      · exact ⟨false, disjoint_left.mp hab h⟩
      exact ⟨true, h⟩
    obtain ⟨i, hi⟩ := e.surjective (⟨a, haS⟩, b)
    exact mem_iUnion.mpr ⟨i, by unfold U v; rw [hi]; exact ⟨hax, hx⟩⟩
  obtain ⟨V, hV, hsub, hfull, horder⟩ := hn m U hU hX
  obtain ⟨w, hw, hpos, hsum, hsupp⟩ :=
    PolishSpaces.exists_finite_partition_of_unity V hV hfull
  have hmem (i x) (hx : w i x ≠ 0) : x ∈ U i := hsub i (hsupp i x hx)
  refine ⟨m, fun i ↦ ⟨w i, hw i⟩, v, hpos, hsum, ?_, ?_, fun i x hx ↦ (hmem i x hx).1⟩
  · intro x
    rw [← Set.ncard_coe_finset]
    refine (ncard_le_ncard ?_ (toFinite _)).trans (horder x)
    exact fun i hi ↦ hsupp i x (Finset.mem_filter.mp hi).2
  · intro i
    have hzero (x : X) (hx : x ∉ side (e i).2) : w i x = 0 :=
      by_contra fun h ↦ hx (hmem i x h).2
    cases he : (e i).2
    · right
      exact fun x hx ↦ hzero x (by rw [he]; exact fun h ↦ h hx)
    · left
      exact fun x hx ↦ hzero x (by rw [he]; exact fun h ↦ h hx)

end TopologyByExample.EuclideanRecognition
