/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceAssignment
public import TopologyByExample.Spaces.MooreTracePieces
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Hitting infinite sets in an integer trace extension

For a base of compact open sets, pseudocompactness amounts exactly to
meeting every infinite set of integers infinitely often on a single trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology CompactTraces

variable {X : Type} [TopologicalSpace X] {M : Data X}

theorem compact_patch {i : M.base} (h : IsCompact i.val) (k : ℕ) :
    IsCompact (M.patch i k) := by
  have hs : old '' i.val ⊆ M.patch i k := by
    rintro _ ⟨x, hx, rfl⟩
    exact old_patch.mpr hx
  simpa only [union_eq_right.mpr hs] using compact_piece h (i := i) Subset.rfl k

theorem hits_of_pseudocompact (hp : PseudocompactSpace M.Space) : Hits M.trace := by
  intro T ht
  by_contra! h
  have hc : IsClosed (added (M := M) '' T) := by
    rw [← isOpen_compl_iff]
    exact isOpen_iff.mpr fun x _ ↦ by
      obtain ⟨U, hu, hx, -⟩ := M.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
      let i : M.base := ⟨U, hu⟩
      obtain ⟨k, hk⟩ := (h i).bddAbove
      refine ⟨i, k + 1, hx, ?_⟩
      rintro _ hn ⟨n, hnt, rfl⟩
      exact (Nat.not_succ_le_self k) (hn.2.trans (hk ⟨hnt, hn.1⟩))
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (ht.image (f := added) (fun _ _ _ _ he ↦ Space.added.inj he)) hc ?_ hp
  rintro _ ⟨n, -, rfl⟩
  exact M.singleton_open n

theorem bddAbove_of_hits (hc : ∀ i : M.base, IsCompact i.val) (h : Hits M.trace)
    (f : C(M.Space, ℝ)) : BddAbove (range f) := by
  by_contra hn
  have hu (n : ℕ) : ∃ k : ℕ, (n : ℝ) < f (added k) := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp hn (n : ℝ)
    obtain ⟨_, he, k, rfl⟩ := M.integers_dense.inter_open_nonempty {x | (n : ℝ) < f x}
      (isOpen_lt continuous_const f.continuous) ⟨x, hx⟩
    exact ⟨k, he⟩
  choose k hk using hu
  have hi : (range k).Infinite := by
    intro he
    obtain ⟨b, hb⟩ := (he.image (fun j ↦ f (added j))).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt b
    exact (hn.trans (hk n)).not_ge (hb ⟨_, mem_range_self n, rfl⟩)
  obtain ⟨i, ht⟩ := h _ hi
  obtain ⟨b, hb⟩ := ((compact_patch (hc i) 0).image f.continuous).bddAbove
  obtain ⟨N, hN⟩ := exists_nat_gt b
  apply ht
  refine ((finite_Iio N).image k).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  have hh := hb ⟨added (k n), added_patch.mpr ⟨hn, Nat.zero_le _⟩, rfl⟩
  exact ⟨n, Nat.cast_lt.mp ((hk n).trans_le hh |>.trans hN), rfl⟩

theorem pseudocompact_iff_hits (hc : ∀ i : M.base, IsCompact i.val) :
    PseudocompactSpace M.Space ↔ Hits M.trace := by
  refine ⟨hits_of_pseudocompact, fun h ↦ ⟨fun f ↦ ⟨bddAbove_of_hits hc h f, ?_⟩⟩⟩
  obtain ⟨b, hb⟩ := bddAbove_of_hits hc h (-f)
  refine ⟨-b, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (hb (mem_range_self x))

end TopologyByExample.MooreTraces.Data
