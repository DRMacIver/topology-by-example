/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAvoidance
import Mathlib.Data.Finset.Max

/-!
# Separating the fixed set of a small isotopy

Move the boundaries of a finite cover, then assign each fixed point to
the first open set containing it. These assignments are locally constant
on the fixed set, giving compact pieces in disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {ι X : Type*} [Finite ι] [LinearOrder ι] [MetricSpace X] [CompactSpace X]

/-- An isotopy avoiding the boundaries of a finite cover separates its fixed set
into compact pieces in pairwise disjoint open subsets of the given cover. -/
theorem separate_by_avoidance {U V : ι → Set X} (hu : ∀ i, IsOpen (U i))
    (hv : ∀ i, IsCompact (V i)) (hsub : ∀ i, U i ⊆ V i)
    (hcov : ∀ x, ∃ i, x ∈ U i) (ha : ∀ i, IsotopyAvoidable (V i \ U i))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∃ W : ι → Set X, (∀ i, IsOpen (W i) ∧ W i ⊆ U i) ∧
        (∀ i j, i ≠ j → Disjoint (W i) (W j)) ∧
        (∀ x, H.map 1 x = x → ∃ i, x ∈ W i) ∧
        ∀ i, IsCompact ({x | H.map 1 x = x} ∩ W i) := by
  classical
  let := Fintype.ofFinite ι
  have hc (i) : IsCompact (V i \ U i) := (hv i).inter_right (hu i).isClosed_compl
  have hab := IsotopyAvoidable.biUnion Finset.univ (fun i _ ↦ hc i) (fun i _ ↦ ha i)
  obtain ⟨H, -, hd, hm⟩ := hab isOpen_univ (subset_univ _) continuous_id hε
  let W (i : ι) := U i \ ⋃ j ∈ Iio i, V j
  have hW (i) : IsOpen (W i) := (hu i).sdiff
    ((Set.toFinite (Iio i)).isClosed_biUnion fun j _ ↦ (hv j).isClosed)
  have hmiss (x) (hx : H.map 1 x = x) (i) (hxi : x ∈ V i) : x ∈ U i := by
    by_contra hn
    exact hm x (mem_iUnion₂.mpr ⟨i, Finset.mem_univ _, hxi, hn⟩) hx
  have hlt (i j : ι) (hij : i < j) : Disjoint (W i) (W j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2
      (mem_iUnion₂.mpr ⟨i, hij, hsub i hi.1⟩)
  have hp (i j : ι) (hij : i ≠ j) : Disjoint (W i) (W j) :=
    (lt_or_gt_of_ne hij).elim (hlt i j) (fun h ↦ (hlt j i h).symm)
  have hcover (x) (hx : H.map 1 x = x) : ∃ i, x ∈ W i := by
    let s := Finset.univ.filter (fun i ↦ x ∈ U i)
    obtain ⟨a, ha⟩ := hcov x
    have hs : s.Nonempty := ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha⟩⟩
    refine ⟨s.min' hs, (Finset.mem_filter.mp (s.min'_mem hs)).2, fun h ↦ ?_⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact (mem_Iio.mp hj).not_ge
      (s.min'_le j (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hmiss x hx j hxj⟩))
  refine ⟨H, hd, W, fun i ↦ ⟨hW i, sdiff_subset⟩, hp, hcover, fun i ↦ ?_⟩
  let F := {x | H.map 1 x = x}
  have hF : IsClosed F := isClosed_eq (H.map 1).continuous continuous_id
  have he : F ∩ W i = F \ ⋃ j ∈ ({i} : Set ι)ᶜ, W j := by
    ext x
    constructor
    · rintro ⟨hx, hw⟩
      refine ⟨hx, fun h ↦ ?_⟩
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hp j i hj) hxj hw
    · rintro ⟨hx, hn⟩
      obtain ⟨j, hj⟩ := hcover x hx
      have hji : j = i := by
        by_contra h
        exact hn (mem_iUnion₂.mpr ⟨j, h, hj⟩)
      exact ⟨hx, hji ▸ hj⟩
  rw [he]
  exact (hF.sdiff (isOpen_biUnion fun j _ ↦ hW j)).isCompact

end TopologyByExample.FixedPointIndex
