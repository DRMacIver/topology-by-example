/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Cutoffs
public import TopologyByExample.Theorems.AlphaMultiplicity
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Products of good choices

The three ideals have a common interpretation. On a point-finite
array they measure which subarrays admit a product of allowed
sets of choices such that every choice converges to x. Only the
required sizes of the factors differ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} {s : ℕ → Set X} {I : Set ℕ} {q : Portion}

/-- Pairwise disjoint families are point-finite. -/
theorem pointFinite_of_disjoint (hd : Pairwise (Disjoint on s)) : PointFinite s :=
  fun _ ↦ Set.Subsingleton.finite fun _ hi _ hj ↦
    by_contra fun hn ↦ disjoint_left.mp (hd hn) hi hj

/-- On an infinite row every size requirement includes at least one point. -/
theorem Portion.Takes.nonempty {S D : Set X} (h : q.Takes S D) (hi : S.Infinite) :
    (S ∩ D).Nonempty := by
  cases q
  · obtain ⟨a, ha, he⟩ := hi.exists_notMem_finite h
    exact ⟨a, ha, by_contra fun hn ↦ he ⟨ha, hn⟩⟩
  · exact (show (S ∩ D).Infinite from h).nonempty
  · exact h

variable [TopologicalSpace X] {x : X}

/-- There is a Cartesian product of the indicated size on I inside
the set of partial diagonals converging to x. -/
def GoodBox (q : Portion) (x : X) (s : ℕ → Set X) (I : Set ℕ) : Prop :=
  ∃ D : ℕ → Set X, (∀ i ∈ I, D i ⊆ s i ∧ q.Takes (s i) (D i)) ∧
    ∀ g : ℕ → X, (∀ i ∈ I, g i ∈ D i) →
      ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, i ∈ I → g i ∈ U

/-- An ideal member supplies the factors by intersecting one converging
set with the rows. Only point-finiteness is needed. -/
theorem rowIdeal.goodBox (hf : PointFinite s) (h : I ∈ rowIdeal q x s) :
    GoodBox q x s I := by
  obtain ⟨A, ha, ht⟩ := h
  refine ⟨fun i ↦ s i ∩ A, fun i hi ↦ ⟨inter_subset_left, ?_⟩, fun g hg U hu ↦ ?_⟩
  · have h := ht i hi
    cases q <;> simpa only [Portion.Takes, sdiff_self_inter, ← inter_assoc, inter_self] using h
  have he := (ha U hu).biUnion fun z _ ↦ hf z
  obtain ⟨N, hn⟩ := he.bddAbove
  filter_upwards [eventually_gt_atTop N] with i hi hm
  refine by_contra fun h ↦ hi.not_ge (hn ?_)
  exact mem_iUnion₂.mpr ⟨g i, ⟨(hg i hm).2, h⟩, (hg i hm).1⟩

/-- All choices converge only if the union of the factors converges.
This direction works even when a point belongs to infinitely many rows. -/
theorem GoodBox.mem_rowIdeal (h : GoodBox q x s I) (hs : Rows x s) :
    I ∈ rowIdeal q x s := by
  obtain ⟨D, hd, hg⟩ := h
  have hne (i) (hi : i ∈ I) : (D i).Nonempty :=
    ((hd i hi).2.nonempty (hs i).2.1).mono inter_subset_right
  have : Nonempty X := ⟨x⟩
  have he := (all_diagonals_iff (x := x) (s := fun _ ↦ id) hne).mp hg
  refine ⟨⋃ i ∈ I, D i, fun U hu ↦ ?_, fun i hi ↦
    (hd i hi).2.mono (subset_iUnion₂_of_subset i hi Subset.rfl)⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (he U hu)
  refine (hs.finite_union (finite_Iio N) U hu).subset ?_
  rintro z ⟨hz, hm⟩
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz
  have hi' : i < N := lt_of_not_ge fun hle ↦ hm (hn i hle hi z hzi)
  exact ⟨mem_iUnion₂.mpr ⟨i, hi', (hd i hi).1 hzi⟩, hm⟩

/-- Exact interpretation of the three row ideals by products of choices. -/
theorem goodBox_iff (hs : Rows x s) (hf : PointFinite s) :
    GoodBox q x s I ↔ I ∈ rowIdeal q x s :=
  ⟨fun h ↦ h.mem_rowIdeal hs, rowIdeal.goodBox hf⟩

end TopologyByExample.Alpha
