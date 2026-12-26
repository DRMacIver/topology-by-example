/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnGap
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Pseudocompactness after adjoining column limits

Every continuous real function is bounded if every infinite subset of
a dense set meets some compact set infinitely often. The old compact
patches together with the convergent columns give an exact test here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A space is pseudocompact if every infinite subset of a dense set meets
some compact set in infinitely many points. -/
theorem pseudocompactSpace_of_dense_compact_intersections {X : Type*} [TopologicalSpace X]
    {S : Set X} (hs : Dense S)
    (hk : ∀ D ⊆ S, D.Infinite → ∃ K : Set X, IsCompact K ∧ (K ∩ D).Infinite) :
    PseudocompactSpace X := by
  have upper (f : C(X, ℝ)) : BddAbove (range f) := by
    by_contra h
    have hseq (n : ℕ) : ∃ x ∈ S, (n : ℝ) < f x := by
      obtain ⟨_, ⟨p, rfl⟩, hp⟩ := not_bddAbove_iff.mp h (n : ℝ)
      obtain ⟨x, hx, hxS⟩ := dense_iff_inter_open.mp hs _
        (isOpen_Ioi.preimage f.continuous) ⟨p, hp⟩
      exact ⟨x, hxS, hx⟩
    choose v hv hlt using hseq
    have hi : (range v).Infinite := by
      intro hf
      obtain ⟨M, hM⟩ := (hf.image f).bddAbove
      obtain ⟨n, hn⟩ := exists_nat_gt M
      exact hn.not_ge ((hlt n).le.trans (hM (mem_image_of_mem f (mem_range_self n))))
    obtain ⟨K, hc, hK⟩ := hk (range v) (range_subset_iff.mpr hv) hi
    obtain ⟨M, hM⟩ := (hc.image f.continuous).bddAbove
    obtain ⟨N, hN⟩ := exists_nat_gt M
    apply hK
    apply ((finite_Iio N).image v).subset
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, Nat.cast_lt.mp (((hlt n).trans_le (hM (mem_image_of_mem _ hx))).trans hN), rfl⟩
  refine ⟨fun f ↦ ⟨upper f, ?_⟩⟩
  obtain ⟨M, hM⟩ := upper ⟨fun x ↦ -f x, f.continuous.neg⟩
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  simpa only [neg_neg] using neg_le_neg (show -f x ≤ M from hM (mem_range_self x))

namespace ColumnGap
namespace Data

variable (C : Data)

/-- The compact sets needed for the coverage test are columns and old patches. -/
theorem compact_intersections (h : C.Covers) (E : Set C.Space)
    (he : E ⊆ range C.pt ∪ range (fun s ↦ C.old (C.gap.edge s ⊥))) (hi : E.Infinite) :
    ∃ K : Set C.Space, IsCompact K ∧ (K ∩ E).Infinite := by
  let D := C.pt ⁻¹' E
  have hd : D.Infinite := by
    intro hf
    apply hi
    apply ((hf.image C.pt).union (finite_range fun s ↦ C.old (C.gap.edge s ⊥))).subset
    intro x hx
    rcases he hx with (⟨n, rfl⟩ | hy)
    · exact .inl ⟨n, hx, rfl⟩
    exact .inr hy
  rcases h D hd with ⟨n, hn⟩ | ⟨s, a, ha⟩
  · refine ⟨_, C.isCompact_column n, ?_⟩
    have hinj : Function.Injective (C.col n) := fun _ _ e ↦
      (Nat.pair_eq_pair.mp (TwoSidedGap.Data.Space.point.inj (Space.base.inj e))).2
    apply (hn.image hinj.injOn).mono
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨C.col_mem_tail.mpr ⟨rfl, Nat.zero_le _⟩, hm⟩
  refine ⟨_, (C.gap.isCompact_patch s a).image C.isOpenEmbedding_old.continuous, ?_⟩
  have hinj : Function.Injective C.pt :=
    fun _ _ e ↦ TwoSidedGap.Data.Space.point.inj (Space.base.inj e)
  apply (ha.image hinj.injOn).mono
  rintro _ ⟨k, ⟨hk, hk', hk0⟩, rfl⟩
  exact ⟨mem_image_of_mem _ (C.gap.pt_mem_block.mpr ⟨hk', hk0, Finset.notMem_empty _⟩), hk⟩

/-- Pseudocompactness implies coverage. An infinite set missed modulo finite sets by all columns
and increments would be closed and consist of isolated points. -/
theorem covers_of_pseudocompactSpace (hp : PseudocompactSpace C.Space) : C.Covers := by
  intro D hi
  by_contra h
  push Not at h
  obtain ⟨hn, ha⟩ := h
  have hinj : Function.Injective C.pt :=
    fun _ _ e ↦ TwoSidedGap.Data.Space.point.inj (Space.base.inj e)
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton (hi.image hinj.injOn) ?_
    (by rintro _ ⟨k, _, rfl⟩; exact C.isOpen_pt k) hp
  change IsClosed ((C.old ∘ C.gap.pt) '' D)
  rw [image_comp]
  apply C.isClosed_old_image
  · apply isOpen_compl_iff.mp
    intro s a hx _
    refine ⟨⊥, hx, (ha s a).toFinset, ?_⟩
    rintro _ hy ⟨k, hk, rfl⟩
    obtain ⟨h₁, h₂, hf⟩ := C.gap.pt_mem_block.mp hy
    exact hf ((ha s a).mem_toFinset.mpr ⟨hk, h₁, h₂⟩)
  have hpt : Function.Injective C.gap.pt := fun _ _ e ↦ TwoSidedGap.Data.Space.point.inj e
  rwa [preimage_image_eq _ hpt]

/-- Pseudocompactness is equivalent to coverage by the columns and layer increments. -/
theorem pseudocompactSpace_iff : PseudocompactSpace C.Space ↔ C.Covers :=
  ⟨C.covers_of_pseudocompactSpace, fun h ↦
    pseudocompactSpace_of_dense_compact_intersections C.dense_isolated
      (C.compact_intersections h)⟩

/-- An infinite first layer is missed modulo finite sets by every column and increment. -/
theorem not_pseudocompactSpace_of_bottom_infinite (h : (C.gap.layer false ⊥).Infinite) :
    ¬ PseudocompactSpace C.Space := by
  intro hp
  rcases C.covers_of_pseudocompactSpace hp _ h with ⟨n, hn⟩ | ⟨s, a, ha⟩
  · exact hn (C.finite false ⊥ n)
  cases s
  · exact ha (finite_empty.subset fun _ hx ↦ (hx.2.2 hx.1).elim)
  exact ha ((C.gap.cross Bool.false_ne_true ⊥ a).subset fun _ hx ↦ ⟨hx.1, hx.2.1⟩)

end Data
end ColumnGap
end TopologyByExample
