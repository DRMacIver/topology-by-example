/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

/-!
# Selections at infinity in a sum of compact spaces

A neighborhood of the extra point contains all sufficiently late
levels. A lower hemicontinuous field on each level therefore extends
by a singleton if every sufficiently late fiber intersects every
given neighborhood of that point in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.Banach

variable {K : ℕ → Type*} [∀ n, TopologicalSpace (K n)]

/-- A single level of the compactified disjoint sum. -/
def sumLevel (K : ℕ → Type*) (n : ℕ) (x : K n) : OnePoint (Σ n, K n) :=
  (⟨n, x⟩ : Σ n, K n)

theorem isOpenEmbedding_sumLevel (n : ℕ) : IsOpenEmbedding (sumLevel K n) :=
  OnePoint.isOpenEmbedding_coe.comp IsOpenEmbedding.sigmaMk

theorem eventually_levels_of_mem_nhds_infty {U : Set (OnePoint (Σ n, K n))}
    (h : U ∈ 𝓝 ∞) : ∀ᶠ n in atTop, ∀ x, sumLevel K n x ∈ U := by
  obtain ⟨C, ⟨_, hc⟩, hs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp h
  obtain ⟨s, t, hf, _, rfl⟩ := hc.sigma_exists_finite_sigma_eq C
  obtain ⟨N, hn⟩ := hf.bddAbove
  filter_upwards [eventually_gt_atTop N] with n hgt x
  exact hs (Or.inl ⟨⟨n, x⟩, fun h ↦ hgt.not_ge (hn (mem_sigma_iff.mp h).1), rfl⟩)

variable [∀ n, CompactSpace (K n)] [∀ n, T2Space (K n)]

/-- The converse neighborhood criterion for compact Hausdorff levels. -/
theorem mem_nhds_infty_of_eventually_levels {U : Set (OnePoint (Σ n, K n))}
    (hi : ∞ ∈ U) (h : ∀ᶠ n in atTop, ∀ x, sumLevel K n x ∈ U) : U ∈ 𝓝 ∞ := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp h
  have hc : IsCompact ((Iio N).sigma (fun n ↦ (univ : Set (K n)))) :=
    isCompact_sigma (finite_Iio _) (fun _ _ ↦ isCompact_univ)
  refine OnePoint.hasBasis_nhds_infty.mem_iff.mpr ⟨_, ⟨hc.isClosed, hc⟩, ?_⟩
  rintro _ (⟨⟨n, x⟩, hx, rfl⟩ | (rfl : _ = ∞))
  · exact hn n (le_of_not_gt fun h ↦ hx ⟨h, mem_univ _⟩) x
  · exact hi

/-- Lower hemicontinuity on the compactification from the levelwise
condition and an eventual hitting condition at the extra point. -/
theorem lowerHemicontinuous_of_levels {Y : Type*} [TopologicalSpace Y]
    {F : OnePoint (Σ n, K n) → Set Y}
    (hl : ∀ n, LowerHemicontinuous (F ∘ sumLevel K n))
    (hi : ∀ V, IsOpen V → (F ∞ ∩ V).Nonempty →
      ∀ᶠ n in atTop, ∀ x, (F (sumLevel K n x) ∩ V).Nonempty) : LowerHemicontinuous F := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro V hv
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  rcases eq_or_ne x ∞ with rfl | h
  · exact mem_nhds_infty_of_eventually_levels hx (hi V hv hx)
  obtain ⟨⟨n, y⟩, rfl⟩ := OnePoint.ne_infty_iff_exists.mp h
  have ho := lowerHemicontinuous_iff_isOpen_inter_nonempty.mp (hl n) _ hv
  exact mem_of_superset (((isOpenEmbedding_sumLevel n).isOpenMap _ ho).mem_nhds
    ⟨y, hx, rfl⟩) (by rintro _ ⟨z, hz, rfl⟩; exact hz)

end TopologyByExample.Banach
