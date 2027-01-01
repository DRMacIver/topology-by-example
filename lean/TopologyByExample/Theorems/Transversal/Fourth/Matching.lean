/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Fourth.Plan

/-!
# Eliminating full transversals on distinct generators

A sequence of finite sets with infinite union contains infinitely many
distinct representatives in distinct positions. Apply this to the sets
of generators on which the individual rows have infinite trace. The
escape property then defeats full transversals in the generated ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse.Fourth

open TopologyByExample.Alpha.Matrix

private theorem matching {ι : Type*} {s : ℕ → Set ι} (hs : ∀ n, (s n).Finite)
    (hu : (⋃ n, s n).Infinite) :
    ∃ (j : ℕ → ℕ) (b : ℕ → ι), Injective j ∧ Injective b ∧ ∀ n, b n ∈ s (j n) := by
  let e := hu.natEmbedding _
  let g : ℕ → ι := fun n ↦ (e n).val
  have hg : Injective g := Subtype.val_injective.comp e.injective
  choose r hr using fun n ↦ mem_iUnion.mp (show g n ∈ ⋃ n, s n from (e n).property)
  have hin : (range r).Infinite := by
    intro hf
    apply infinite_range_of_injective hg
    exact (hf.biUnion (t := s) fun i _ ↦ hs i).subset
      (range_subset_iff.mpr fun n ↦ mem_iUnion₂.mpr ⟨r n, mem_range_self n, hr n⟩)
  let f := hin.natEmbedding _
  let j : ℕ → ℕ := fun n ↦ (f n).val
  have hj : Injective j := Subtype.val_injective.comp f.injective
  choose u hu using fun n ↦ (show j n ∈ range r from (f n).property)
  have hi : Injective u := fun i n h ↦ hj ((hu i).symm.trans ((congrArg r h).trans (hu n)))
  exact ⟨j, g ∘ u, hj, hg.comp hi, fun n ↦ (hu n) ▸ hr (u n)⟩

variable {F : Set (Set D)} {s : ℕ → Set D}

/-- If every thinning of every subsequence admits a full transversal
in the ideal, only finitely many generators have infinite trace on
any of the rows. -/
theorem finite_traces_of_hits (h : ThinFamily F) (hs : ∀ i, Covered F (s i))
    (hit : ∀ j : ℕ → ℕ, Injective j → ∀ t : ℕ → Set D,
      (∀ n, t n ⊆ s (j n) ∧ (t n).Infinite) →
      ∃ A, Covered F A ∧ ∀ n, (t n ∩ A).Nonempty) :
    (⋃ i, traces F (s i)).Finite := by
  by_contra hi
  obtain ⟨j, b, hj, hb, hm⟩ := matching (fun n ↦ (hs n).finite_traces h) hi
  obtain ⟨t, ht, he⟩ := h.escape b hb (fun n ↦ (hm n).1) (fun n ↦ s (j n) ∩ b n)
    (fun n ↦ ⟨inter_subset_right, (hm n).2⟩)
  obtain ⟨A, ⟨C, hc, hf, ha⟩, hh⟩ := hit j hj t fun n ↦
    ⟨(ht n).1.trans inter_subset_left, (ht n).2⟩
  obtain ⟨n, hn⟩ := he C hc hf
  obtain ⟨a, hat, haA⟩ := hh n
  exact disjoint_left.mp hn hat (ha haA)

/-- Almost containment preserves all infinite traces. -/
theorem traces_mono {A B : Set D} (hf : (A \ B).Finite) : traces F A ⊆ traces F B := by
  rintro C ⟨hc, hi⟩
  refine ⟨hc, (hi.sdiff hf).mono ?_⟩
  rintro a ⟨⟨ha, hm⟩, hn⟩
  exact ⟨by_contra fun h ↦ hn ⟨ha, h⟩, hm⟩

end TopologyByExample.Alpha.Transversal.Sparse.Fourth
