/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreClusters

/-!
# Pseudocompactness of regular closed subspaces

An unbounded real function on a closure of an open set would
produce decreasing open tests without a common closure point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem regular_closed {U : Set Y} (hu : IsOpen U) : PseudocompactSpace (closure U) := by
  constructor
  intro f
  have h : ∃ n : ℕ, ∀ x, |f x| ≤ n := by
    by_contra! hn
    choose V hv he using fun n : ℕ ↦ isOpen_induced_iff.mp
      (isOpen_lt (continuous_const (y := (n : ℝ))) f.continuous.abs)
    have he' (n : ℕ) (x : closure U) : x.val ∈ V n ↔ (n : ℝ) < |f x| :=
      Set.ext_iff.mp (he n) x
    let W (n : ℕ) := V n ∩ U
    have hw (n) : (W n).Nonempty := by
      obtain ⟨x, hx⟩ := hn n
      exact mem_closure_iff.mp x.property (V n) (hv n) ((he' n x).mpr hx)
    have hm : Antitone W := by
      intro m n hmn x hx
      let z : closure U := ⟨x, subset_closure hx.2⟩
      exact ⟨(he' m z).mpr ((Nat.cast_le.mpr hmn).trans_lt ((he' n z).mp hx.1)), hx.2⟩
    obtain ⟨x, hx⟩ := decreasing (fun n ↦ (hv n).inter hu) hw hm
    let z : closure U := ⟨x, closure_mono inter_subset_right (hx 0)⟩
    obtain ⟨n, he⟩ := exists_nat_gt |f z|
    have hc : IsClosed (Subtype.val '' {a : closure U | (n : ℝ) ≤ |f a|}) :=
      isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _
        (isClosed_le continuous_const f.continuous.abs)
    have hs : W n ⊆ Subtype.val '' {a : closure U | (n : ℝ) ≤ |f a|} := by
      intro y hy
      let a : closure U := ⟨y, subset_closure hy.2⟩
      exact ⟨a, ((he' n a).mp hy.1).le, rfl⟩
    obtain ⟨a, ha, haz⟩ := closure_minimal hs hc (hx n)
    have : a = z := Subtype.ext haz
    exact he.not_ge (this ▸ show (n : ℝ) ≤ |f a| from ha)
  obtain ⟨n, hn⟩ := h
  refine ⟨⟨n, ?_⟩, ⟨-(n : ℝ), ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact (abs_le.mp (hn x)).2
  rintro _ ⟨x, rfl⟩
  exact (abs_le.mp (hn x)).1

end TopologyByExample.OpenClusters
