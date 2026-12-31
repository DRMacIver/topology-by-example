/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelation
import TopologyByExample.Forcing.Tracked.Selections.Shrinking

/-!
# Thinning a splitting sequence in a completely normal compactum

Consider a family of points in the closure of the sequence, each with a label.
The labels are covered by sets such that some one set catches infinitely many
terms of every sequence of labels. On an infinite set of indices we can thin
the sequence either to avoid the family or to have all cluster points in the
closure of the part of the family caught by a single set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Forcing.Tracked.Selections

variable {Y : Type*} [TopologicalSpace Y] {s : ℕ → Y} {q : Set ℕ}

/-- Shrinking a splitting sequence away from a finite family of points. -/
private theorem avoid (hs : IsSplittingFar (closureFar s)) (hq : q.Infinite)
    {F : Set Y} (hF : F.Finite) :
    ∃ r ⊆ q, r.Infinite ∧ Disjoint (closure (s '' r)) F := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨q, Subset.rfl, hq, disjoint_empty _⟩
  | @insert x F _ _ ih =>
    obtain ⟨r, hr, hi, hd⟩ := ih
    obtain ⟨A, B, h, ha, hb⟩ := hs r hi
    have hh (U : Set ℕ) (hu : (r ∩ U).Infinite) (hx : x ∉ closure (s '' U)) :
        ∃ t ⊆ q, t.Infinite ∧ Disjoint (closure (s '' t)) (insert x F) := by
      refine ⟨_, inter_subset_left.trans hr, hu, disjoint_left.mpr fun y hy hy' ↦ ?_⟩
      rcases hy' with rfl | hy'
      · exact hx (closure_mono (image_mono inter_subset_right) hy)
      exact disjoint_left.mp hd (closure_mono (image_mono inter_subset_left) hy) hy'
    by_cases hx : x ∈ closure (s '' A)
    · exact hh _ hb fun hy ↦ disjoint_left.mp h hx hy
    exact hh _ ha hx

variable [CompactSpace Y]

private theorem clusters_meet {f : ℕ → Y} (hf : Function.Injective f)
    (h : ∀ i, f i ∈ s '' q) :
    ∃ r ⊆ q, r.Infinite ∧ ∀ W : Set ℕ, (r ∩ W).Infinite →
      ∃ y ∈ closure (s '' W), MapClusterPt y atTop f := by
  choose g hg he using h
  have hgi : Function.Injective g := fun i j hij ↦ hf (by rw [← he i, hij, he])
  refine ⟨range g, range_subset_iff.mpr hg, infinite_range_of_injective hgi, fun W hi ↦ ?_⟩
  have ht : ∃ᶠ i in atTop, f i ∈ closure (s '' W) := by
    refine Nat.frequently_atTop_iff_infinite.mpr (.of_image g (hi.mono ?_))
    rintro _ ⟨⟨i, rfl⟩, hw⟩
    exact ⟨i, subset_closure ⟨_, hw, he i⟩, rfl⟩
  exact isClosed_closure.isCompact.exists_mapClusterPt_of_frequently ht

variable [T2Space Y] [CompletelyNormalSpace Y]

/-- The cluster set of any injective sequence taken from the closure of the
splitting sequence is infinite. -/
theorem clusters_infinite (hs : IsSplittingFar (closureFar s)) {f : ℕ → Y}
    (hf : Function.Injective f) (h : ∀ i, f i ∈ closure (range s)) :
    {y | MapClusterPt y atTop f}.Infinite := by
  obtain ⟨g, hg, hr, hcl⟩ := shrink (infinite_range_of_injective hf)
    (range_subset_iff.mpr h) (fun _ ↦ diff_subset_clusters)
  obtain ⟨q, -, hq, hq'⟩ := clusters_meet (s := s) (q := univ) hg
    (by simpa only [image_univ] using hr)
  intro hn
  obtain ⟨r, he, hi, hd⟩ := avoid hs hq hn
  obtain ⟨y, hy, hc⟩ := hq' r (by rwa [inter_eq_self_of_subset_right he])
  exact disjoint_left.mp hd hy (hcl y hc)

/-- On some infinite subset the closure misses a prescribed family, or all
cluster points lie in the closure of the part selected by one set of labels. -/
theorem thin (hs : IsSplittingFar (closureFar s)) (hq : q.Infinite)
    {ι κ : Type*} (k : ι → Y) (hk : ∀ i, k i ∈ closure (range s))
    (B : κ → Set ι) (hc : ∀ f : ℕ → ι, ∃ b, ∃ᶠ i in atTop, f i ∈ B b) :
    ∃ r ⊆ q, r.Infinite ∧
      (Disjoint (closure (s '' r)) (closure (range k)) ∨
        ∃ b, ∀ W : Set ℕ, Disjoint (closure (s '' W)) (closure (k '' B b)) →
          (r ∩ W).Finite) := by
  let L := closure (s '' q) ∩ closure (range k)
  have hl : IsClosed L := isClosed_closure.inter isClosed_closure
  rcases L.finite_or_infinite with h | h
  · obtain ⟨r, hr, hi, hd⟩ := avoid hs hq h
    exact ⟨r, hr, hi, .inl (disjoint_left.mpr fun _ hx hy ↦
      disjoint_left.mp hd hx ⟨closure_mono (image_mono hr) hx, hy⟩)⟩
  obtain ⟨g, hg, hgk, hgl⟩ := shrink (L := L) h (show L ⊆ closure (range k) from inter_subset_right)
    (fun _ h ↦ sdiff_subset.trans (closure_minimal h hl))
  choose f hf using hgk
  obtain ⟨b, hb⟩ := hc f
  obtain ⟨φ, hφ, hp⟩ := extraction_of_frequently_atTop hb
  let C := closure (s '' q) ∩ closure (k '' B b)
  have hi : C.Infinite := by
    refine (clusters_infinite hs (hg.comp hφ.injective) ?_).mono ?_
    · intro i
      rw [Function.comp_apply, ← hf]
      exact hk _
    · intro y hy
      exact ⟨(hgl y (MapClusterPt.of_comp hφ.tendsto_atTop hy)).1,
        isClosed_closure.mem_of_mapClusterPt hy
          (.of_forall fun i ↦ subset_closure ⟨_, hp i, hf _⟩)⟩
  have hc' : IsClosed C := isClosed_closure.inter isClosed_closure
  obtain ⟨t, ht, hq', hh⟩ := shrink (L := C) hi (show C ⊆ closure (s '' q) from inter_subset_left)
    (fun _ h ↦ sdiff_subset.trans (closure_minimal h hc'))
  obtain ⟨r, hr, hi, hm⟩ := clusters_meet ht hq'
  refine ⟨r, hr, hi, .inr ⟨b, fun W hd ↦ ?_⟩⟩
  by_contra hn
  obtain ⟨y, hy, he⟩ := hm W hn
  exact disjoint_left.mp hd hy (hh y he).2

end TopologyByExample.Forcing.Tracked.Selections
