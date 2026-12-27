/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCharts
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# Compact subsets of ray spaces

Above each positive height a compact set occupies only finitely many rays
and has compact intersection with each. Near zero, finitely many points
of the compact set account for the accumulation on lower rays. Together
these conditions characterise compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P] {K : Set (Space P)} {r : ℝ}

/-- The part of a set at or above a given height. -/
def high (K : Set (Space P)) (r : ℝ) := {y ∈ K | r ≤ y.height}

omit [PartialOrder P] in
theorem high_subset (K : Set (Space P)) (r : ℝ) : high K r ⊆ K := fun _ hy ↦ hy.1

/-- Points at or above any positive height form a closed set. -/
theorem isClosed_height_ge (hr : 0 < r) : IsClosed {x : Space P | r ≤ x.height} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x hx
  refine ⟨Iio r, r, isOpen_Iio, lt_of_not_ge hx, hr, ?_⟩
  rintro y (⟨-, hy⟩ | ⟨-, hy⟩)
  · exact not_le_of_gt hy
  exact hy.not_ge

/-- Truncation from below preserves compactness. -/
theorem isCompact_high (hk : IsCompact K) (hr : 0 < r) : IsCompact (high K r) :=
  hk.inter_right (isClosed_height_ge hr)

/-- A compact set meets only finitely many rays at or above a fixed positive height. -/
theorem finite_labels_high (hk : IsCompact K) (hr : 0 < r) :
    (label '' high K r).Finite := by
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun p ↦ region p univ r)
    (fun _ ↦ isOpen_region isOpen_univ hr)
    (fun y _ ↦ mem_iUnion.mpr ⟨y.label, .inl ⟨rfl, trivial⟩⟩)
  apply F.finite_toSet.subset
  rintro _ ⟨y, ⟨hy, ht⟩, rfl⟩
  obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp (hf hy)
  exact (hm.resolve_right (fun h ↦ ht.not_gt h.2)).1.symm ▸ hp

/-- A high part is compact precisely when it occupies finitely many labels,
with a compact part of each ray. -/
theorem isCompact_high_iff (hr : 0 < r) : IsCompact (high K r) ↔
    (label '' high K r).Finite ∧ ∀ p : P, IsCompact (ray p ⁻¹' high K r) := by
  constructor
  · intro hc
    constructor
    · have he : high (high K r) r = high K r :=
        Subset.antisymm (high_subset _ _) (fun _ hy ↦ ⟨hy, hy.2⟩)
      exact he ▸ finite_labels_high hc hr
    intro p
    have he : ray p '' (ray p ⁻¹' high K r) =
        high K r ∩ (⋃ q, ⋃ (_ : q ≠ p), region q univ r)ᶜ := by
      ext y
      constructor
      · rintro ⟨t, ht, rfl⟩
        refine ⟨ht, fun h ↦ ?_⟩
        obtain ⟨q, hq, h⟩ := mem_iUnion₂.mp h
        exact h.elim (fun he ↦ hq he.1.symm) (fun hl ↦ ht.2.not_gt hl.2)
      rintro ⟨hy, hn⟩
      have he : y.label = p := by
        by_contra h
        exact hn (mem_iUnion₂.mpr ⟨y.label, h, .inl ⟨rfl, trivial⟩⟩)
      subst p
      exact ⟨⟨y.height, y.pos⟩, hy, rfl⟩
    rw [(isEmbedding_ray p).isCompact_iff, he]
    exact hc.inter_right (isOpen_iUnion fun _ ↦
      isOpen_iUnion fun _ ↦ isOpen_region isOpen_univ hr).isClosed_compl
  rintro ⟨hf, hc⟩
  have he : high K r = ⋃ p ∈ label '' high K r, ray p '' (ray p ⁻¹' high K r) := by
    refine Subset.antisymm ?_ (iUnion₂_subset fun _ _ ↦ image_preimage_subset _ _)
    intro y hy
    exact mem_iUnion₂.mpr ⟨y.label, mem_image_of_mem _ hy, ⟨y.height, y.pos⟩, hy, rfl⟩
  rw [he]
  exact hf.isCompact_biUnion fun p _ ↦ (hc p).image (isEmbedding_ray _).continuous

private theorem common_bound {ι : Type*} [Finite ι] {d : ι → ℝ} (hd : ∀ i, 0 < d i) :
    ∃ r > 0, ∀ i, r < d i := by
  obtain ⟨n, hn⟩ := (eventually_all.mpr
    (fun i ↦ tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (hd i))).exists
  exact ⟨1 / (n + 1 : ℝ), by positivity, hn⟩

/-- Compactness amounts to compactness above each positive height and
finitely many lower points controlling all sufficiently small heights. -/
theorem isCompact_iff : IsCompact K ↔ (∀ r > 0, IsCompact (high K r)) ∧
    ∃ (A : Finset K) (b : ℝ), 0 < b ∧
      ∀ y ∈ K, y.height < b → ∃ x ∈ A, x.val.label < y.label := by
  classical
  constructor
  · intro hk
    refine ⟨fun _ ↦ isCompact_high hk, ?_⟩
    let U (x : K) := region x.val.label (Ioi (x.val.height / 2)) 1
    obtain ⟨A, ha⟩ := hk.elim_finite_subcover U (fun _ ↦ isOpen_region isOpen_Ioi zero_lt_one)
      (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, .inl ⟨rfl, half_lt_self y.pos⟩⟩)
    obtain ⟨b, hb, ht⟩ := common_bound (fun x : A ↦ half_pos x.val.val.pos)
    refine ⟨A, b, hb, fun y hy hl ↦ ?_⟩
    obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (ha hy)
    exact ⟨x, hx, (hm.resolve_left fun h ↦ (hl.trans (ht ⟨x, hx⟩)).not_gt h.2).1⟩
  rintro ⟨hk, A, b, hb, ht⟩
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  choose i hi using fun x : A ↦ mem_iUnion.mp (hu x.val.property)
  choose V d _ _ hd hs using fun x : A ↦ isOpen_iff.mp (ho (i x)) x.val.val (hi x)
  obtain ⟨r, hr, hr'⟩ := common_bound hd
  obtain ⟨F, hf⟩ := (hk (min r b) (lt_min hr hb)).elim_finite_subcover U ho
    ((high_subset _ _).trans hu)
  refine ⟨F ∪ Finset.univ.image i, fun y hy ↦ ?_⟩
  rcases le_or_gt (min r b) y.height with hh | hh
  · obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hf ⟨hy, hh⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_union_left _ hj, hm⟩
  obtain ⟨x, hx, hl⟩ := ht y hy (lt_min_iff.mp hh).2
  let a : A := ⟨x, hx⟩
  exact mem_iUnion₂.mpr ⟨i a, Finset.mem_union_right _
    (Finset.mem_image_of_mem i (Finset.mem_univ a)),
    hs a (.inr ⟨hl, (lt_min_iff.mp hh).1.trans (hr' a)⟩)⟩

end TopologyByExample.RayResolution
