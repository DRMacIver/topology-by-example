/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Realize
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Computing row ideals using the bounding ideal

Within a converging array one can replace any allowed set by an actual
converging set at the cost of finitely many points in each row. This
preserves both cofinite and infinite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Timing

open TopologyByExample.Alpha.Matrix PowerMatrices

variable {m : Data} {s : ℕ → Set (PowerMatrices.Point m)}

/-- Approximate the trace of an allowed set in every row. Add one
fixed fibre to keep all the traces infinite while applying amalgamation. -/
theorem Amalgamates.approximate (hm : Amalgamates m) (hs : Rows (corner m) s)
    {A : Set D} (ha : m.plan.small A) :
    ∃ B, Converges (corner m) B ∧ ∀ n, ((s n ∩ A) \ B).Finite := by
  let t (n : ℕ) := s n ∩ A ∪ row 0
  have ht : Rows (corner m) t := fun n ↦ ⟨to_countable _,
    (row_infinite 0).mono subset_union_right,
    ((hs n).2.2.subset inter_subset_left).union ((rows m 0).2.2)⟩
  have he : m.plan.small (⋃ n, t n) :=
    m.plan.mono (iUnion_subset fun _ ↦ union_subset_union inter_subset_right Subset.rfl)
      (m.plan.union ha (m.plan.rows 0))
  obtain ⟨B, hb, hx⟩ := hm t ht he
  exact ⟨B, hb, fun n ↦ (hx n).subset (sdiff_subset_sdiff subset_union_left Subset.rfl)⟩

/-- For cofinite or infinite intersection, the bounding ideal computes
the entire row ideal of every converging array. -/
theorem Amalgamates.row_iff (hm : Amalgamates m) (hs : Rows (corner m) s)
    {q : Portion} (hq : q ≠ .hit) {H : Set ℕ} :
    H ∈ rowIdeal q (corner m) s ↔ ∃ A : Set D, m.plan.small A ∧ ∀ n ∈ H, q.Takes (s n) A := by
  constructor
  · rintro ⟨A, ha, ht⟩
    exact ⟨A, m.bound _ ((converges_iff _ _).mp ha), ht⟩
  rintro ⟨A, ha, ht⟩
  obtain ⟨B, hb, hx⟩ := hm.approximate hs ha
  refine ⟨B, hb, fun n hn ↦ ?_⟩
  cases q with
  | hit => exact (hq rfl).elim
  | cofinite =>
    have h : (s n \ A).Finite := ht n hn
    apply (h.union (hx n)).subset
    intro x he
    by_cases he' : x ∈ A
    · exact .inr ⟨⟨he.1, he'⟩, he.2⟩
    exact .inl ⟨he.1, he'⟩
  | infinite =>
    have h : (s n ∩ A).Infinite := ht n hn
    apply (h.sdiff (hx n)).mono
    intro x he
    exact ⟨he.1.1, by_contra fun h ↦ he.2 ⟨he.1, h⟩⟩

/-- An allowed union of fibres yields cofinite capture of all of
those fibres. -/
theorem Amalgamates.fibres (hm : Amalgamates m) {H : Set ℕ}
    (h : m.plan.small (Prod.fst ⁻¹' H)) : H ∈ rowIdeal .cofinite (corner m) row := by
  apply (hm.row_iff (rows m) (by simp)).mpr
  refine ⟨_, h, fun n he ↦ ?_⟩
  apply finite_empty.subset
  rintro z ⟨hz, hn⟩
  exact hn (show z.1 ∈ H from (show z.1 = n from hz).symm ▸ he)

end TopologyByExample.Alpha.Timing
