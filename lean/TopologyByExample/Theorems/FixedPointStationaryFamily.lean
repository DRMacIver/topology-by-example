/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStationaryPatch

/-!
# Making tracks stationary on disjoint open pieces

Use one coordinate chart for each piece. The whole coincidence set
is closed, so cutting it by a disjoint open cover gives closed subsets.
The local replacements leave all other pieces unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

private theorem closed_piece {ι : Type} {F : Set X} (hF : IsClosed F)
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hs : F ⊆ ⋃ i, U i)
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) (i : ι) :
    IsClosed (F ∩ U i) := by
  have he : F ∩ U i = F ∩ (⋃ j, ⋃ (_ : j ≠ i), U j)ᶜ := by
    ext x
    constructor
    · rintro ⟨hx, hi⟩
      refine ⟨hx, fun h ↦ ?_⟩
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd j i hj) hj' hi
    · rintro ⟨hx, hn⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hs hx)
      have : j = i := Classical.byContradiction fun h ↦ hn (mem_iUnion₂.mpr ⟨j, h, hj⟩)
      exact ⟨hx, this ▸ hj⟩
  rw [he]
  exact hF.inter (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j).isClosed_compl

/-- Make the tracks stationary on F by changing them separately on
the members of a disjoint finite cover, each having its tracks in
a single chart. -/
theorem stationary_on_pieces {ι : Type} [Finite ι] {F : Set X} (hF : IsClosed F)
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hs : F ⊆ ⋃ i, U i)
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j))
    {H : I × X → X} (hh : Continuous H)
    (hc : ∀ i, ∃ e : V → X, IsOpenEmbedding e ∧
      ∀ x ∈ U i, ∀ t, H (t, x) ∈ e '' closedBall 0 1)
    (hfix : ∀ x ∈ F, H (1, x) = H (0, x)) :
    ∃ L : I × X → X, Continuous L ∧ (∀ x, L (0, x) = H (0, x)) ∧
      (∀ x, L (1, x) = H (1, x)) ∧ ∀ x ∈ F, ∀ t, L (t, x) = H (0, x) := by
  classical
  let := Fintype.ofFinite ι
  have aux (S : Finset ι) :
      ∃ L : I × X → X, Continuous L ∧ (∀ x, L (0, x) = H (0, x)) ∧
        (∀ x, L (1, x) = H (1, x)) ∧
        (∀ i ∈ S, ∀ x ∈ F ∩ U i, ∀ t, L (t, x) = H (0, x)) ∧
        ∀ x, (∀ i ∈ S, x ∉ U i) → ∀ t, L (t, x) = H (t, x) := by
    induction S using Finset.induction_on with
    | empty => exact ⟨H, hh, fun _ ↦ rfl, fun _ ↦ rfl, by simp, fun _ _ _ ↦ rfl⟩
    | @insert i S hi ih =>
      obtain ⟨G, hg, hg₀, hg₁, hg', hg''⟩ := ih
      obtain ⟨e, he, hu⟩ := hc i
      have he' (x) (hx : x ∈ U i) (t) : G (t, x) ∈ e '' closedBall 0 1 := by
        have hn (j) (hj : j ∈ S) : x ∉ U j :=
          fun h ↦ disjoint_left.mp (hd j i (by rintro rfl; exact hi hj)) h hx
        rw [hg'' x hn]
        exact hu x hx t
      obtain ⟨L, hl, hl₀, hl₁, hnew, hout⟩ := stationary_chart_tracks
        (closed_piece hF ho hs hd i) (ho i) inter_subset_right he hg he'
        (fun x hx ↦ (hg₁ x).trans ((hfix x hx.1).trans (hg₀ x).symm))
      refine ⟨L, hl, fun x ↦ (hl₀ x).trans (hg₀ x), fun x ↦ (hl₁ x).trans (hg₁ x),
        fun j hj x hx t ↦ ?_, fun x hx t ↦ ?_⟩
      · rcases Finset.mem_insert.mp hj with rfl | hjs
        · exact (hnew x hx t).trans (hg₀ x)
        have hn : x ∉ U i := fun h ↦ disjoint_left.mp
          (hd j i (by rintro rfl; exact hi hjs)) hx.2 h
        exact (hout x hn t).trans (hg' j hjs x hx t)
      · exact (hout x (hx _ (Finset.mem_insert_self ..)) t).trans
          (hg'' x (fun j hj ↦ hx j (Finset.mem_insert_of_mem hj)) t)
  obtain ⟨L, hl, hl₀, hl₁, hl', -⟩ := aux Finset.univ
  refine ⟨L, hl, hl₀, hl₁, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  exact hl' i (Finset.mem_univ _) x ⟨hx, hi⟩

end TopologyByExample.FixedPointIndex
