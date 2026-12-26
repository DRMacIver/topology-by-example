/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCellCompact
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# The Bernstein cell is sequential and KC

Each failure of a neighbourhood test gives a convergent sequence from the complement.
Every subset of that sequence's range becomes closed upon adjoining its limit. A compact
set containing the entire sequence must therefore contain the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.BernsteinCell

private theorem limit_mem {K : Set Space} (hk : IsSeqClosed K ∨ IsCompact K)
    {u : ℕ → Space} {x : Space} (hm : ∀ n, u n ∈ K) (ht : Tendsto u atTop (𝓝 x))
    (hc : ∀ B ⊆ range u, IsClosed (insert x B)) : x ∈ K := by
  rcases hk with hs | hs
  · exact hs hm ht
  have hu : range u ⊆ K := range_subset_iff.mpr hm
  by_cases hf : (range u).Finite
  · exact hu (hf.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  by_contra hx
  obtain ⟨y, hy, ha⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hf hs hu
  have hyu : y ∈ (insert x (range u \ {y}))ᶜ :=
    fun h ↦ h.elim (fun he ↦ hx (he ▸ hy)) fun h ↦ h.2 rfl
  obtain ⟨_, ⟨hz, hzu⟩, hne⟩ :=
    accPt_iff_nhds.mp ha _ ((hc _ sdiff_subset).isOpen_compl.mem_nhds hyu)
  exact hz (Or.inr ⟨hzu, hne⟩)

/-- A marker set is closed after adjoining the point needed for its tags. -/
private theorem closed_markers {x : Space} (hx : x ∉ range mark) {B : Set Space}
    (hb : B ⊆ range mark) (ht : top ≠ x → (tags B).Finite)
    (hl : ∀ d, leaf d ≠ x → {y | tag y = d ∧ mark y ∈ B}.Finite) :
    IsClosed (insert x B) := by
  have hm (y) (h : mark y ∈ insert x B) : mark y ∈ B :=
    h.resolve_left fun he ↦ hx ⟨y, he⟩
  refine isOpen_compl_iff.mp ⟨fun h ↦ ?_, fun d hd ↦ ?_, fun y _ ↦ ?_⟩
  · rw [compl_compl]
    exact (ht (fun he ↦ h (Or.inl he))).subset (image_mono fun _ h ↦ hm _ h)
  · exact (hl d (fun he ↦ hd (Or.inl he))).subset fun _ h ↦ ⟨h.1, hm _ (not_not.mp h.2)⟩
  · apply nhdsNE_le_cofinite
    refine ((finite_singleton x).preimage leaf_injective.injOn).subset fun d hd ↦ ?_
    exact (not_not.mp hd).resolve_right fun h ↦ by
      obtain ⟨_, he⟩ := hb h
      cases he

private theorem top_test {K : Set Space} (hk : IsSeqClosed K ∨ IsCompact K) (hx : top ∉ K) :
    (tags K).Finite := by
  by_contra h
  let e := Set.Infinite.natEmbedding _ h
  choose f hf he using fun n ↦ (e n).property
  have hi : Function.Injective (tag ∘ f) := fun i j hij ↦
    e.injective (Subtype.ext ((he i).symm.trans (hij.trans (he j))))
  apply hx
  refine limit_mem hk (u := mark ∘ f) hf ?_ ?_
  · rw [← Nat.cofinite_eq_atTop]
    refine tendsto_nhds.mpr fun U hu ht ↦ ?_
    exact ((hu.1 ht).preimage hi.injOn).subset fun n hn ↦ ⟨f n, hn, rfl⟩
  · intro B hb
    refine closed_markers (by rintro ⟨_, h⟩; cases h)
      (hb.trans (range_comp_subset_range _ _)) (fun h ↦ (h rfl).elim) fun d _ ↦ ?_
    apply Set.Subsingleton.finite
    rintro y ⟨hy, hyb⟩ z ⟨hz, hzb⟩
    obtain ⟨i, hi'⟩ := hb hyb
    obtain ⟨j, hj'⟩ := hb hzb
    obtain rfl : f i = y := mark_injective hi'
    obtain rfl : f j = z := mark_injective hj'
    exact congrArg f (hi (hy.trans hz.symm))

private theorem leaf_test {K : Set Space} (hk : IsSeqClosed K ∨ IsCompact K)
    {d : D} (hx : leaf d ∉ K) : {y | tag y = d ∧ mark y ∈ K}.Finite := by
  by_contra h
  let e := Set.Infinite.natEmbedding _ h
  let f (n) := (e n).val
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  apply hx
  refine limit_mem hk (u := mark ∘ f) (fun n ↦ (e n).property.2) ?_ ?_
  · rw [← Nat.cofinite_eq_atTop]
    refine tendsto_nhds.mpr fun U hu hd ↦ ?_
    exact ((hu.2.1 d hd).preimage hi.injOn).subset fun n hn ↦ ⟨(e n).property.1, hn⟩
  · intro B hb
    have htag (y) (hy : mark y ∈ B) : tag y = d := by
      obtain ⟨n, hn⟩ := hb hy
      exact (congrArg tag (mark_injective hn)).symm.trans (e n).property.1
    refine closed_markers (by rintro ⟨_, h⟩; cases h)
      (hb.trans (range_comp_subset_range _ _)) (fun _ ↦ ?_) fun a ha ↦ ?_
    · exact (finite_singleton d).subset (image_subset_iff.mpr htag)
    · exact finite_empty.subset fun _ h ↦ (ha (congrArg leaf
        (h.1.symm.trans (htag _ h.2)))).elim

/-- A sequence in the interval misses a punctured neighbourhood of every point
different from its limit. -/
private theorem avoid_range {f : ℕ → D} {y z : D} (ht : Tendsto f atTop (𝓝 y))
    (hne : z ≠ y) : (range f)ᶜ ∈ 𝓝[≠] z := by
  obtain ⟨V, W, hv, hw, hz, hy, hd⟩ := t2_separation hne
  have hf : {n | f n ∉ W}.Finite := by
    rw [← Nat.cofinite_eq_atTop] at ht
    exact ht (hw.mem_nhds hy)
  refine mem_of_superset (inter_mem (mem_nhdsWithin_of_mem_nhds (hv.mem_nhds hz))
    (nhdsNE_le_cofinite z (hf.image f).compl_mem_cofinite)) ?_
  rintro _ ⟨ha, hb⟩ ⟨n, rfl⟩
  exact hb ⟨n, fun h ↦ disjoint_left.mp hd ha h, rfl⟩

private theorem closed_leaves {f : ℕ → D} {y : D} (ht : Tendsto f atTop (𝓝 y))
    {B : Set Space} (hb : B ⊆ range (leaf ∘ f)) : IsClosed (insert (mark y) B) := by
  have hmark (z) (h : mark z ∈ insert (mark y) B) : z = y := by
    refine mark_injective (h.resolve_right fun hz ↦ ?_)
    obtain ⟨_, he⟩ := hb hz
    cases he
  refine isOpen_compl_iff.mp ⟨fun _ ↦ ?_, fun _ _ ↦ ?_, fun z hz ↦ ?_⟩
  · rw [compl_compl]
    exact (finite_singleton (tag y)).subset (image_subset_iff.mpr fun z h ↦
      congrArg tag (hmark z h))
  · exact (finite_singleton y).subset fun z h ↦ hmark z (not_not.mp h.2)
  · have hne : z ≠ y := fun he ↦ hz (Or.inl (congrArg mark he))
    refine mem_of_superset (avoid_range ht hne) ?_
    rintro a ha (h | h)
    · cases h
    · obtain ⟨n, hn⟩ := hb h
      exact ha ⟨n, leaf_injective hn⟩

private theorem closed_of_tests {K : Set Space} (hk : IsSeqClosed K ∨ IsCompact K) :
    IsClosed K := by
  refine isOpen_compl_iff.mp ⟨fun ht ↦ ?_, fun d hd ↦ ?_, fun y hy ↦ ?_⟩
  · rw [compl_compl]
    exact top_test hk ht
  · exact (leaf_test hk hd).subset fun _ h ↦ ⟨h.1, not_not.mp h.2⟩
  · by_contra h
    have he : ∃ᶠ d in 𝓝[≠] y, leaf d ∈ K := h
    obtain ⟨f, hf, hfm⟩ := exists_seq_forall_of_frequently he
    apply hy
    refine limit_mem hk (u := leaf ∘ f) hfm ?_
      fun _ hb ↦ closed_leaves (hf.mono_right nhdsWithin_le_nhds) hb
    exact tendsto_nhds.mpr fun U hu hm ↦ hf (hu.2.2 y hm)

instance : SequentialSpace Space :=
  ⟨fun _ hs ↦ closed_of_tests (Or.inl hs)⟩

instance : KCSpace Space :=
  ⟨fun _ hk ↦ closed_of_tests (Or.inr hk)⟩

end TopologyByExample.BernsteinCell
