/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactlyAnalyticGroupable

/-!
# Lifting compact resolutions along surjective inducing maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactlyAnalytic

noncomputable section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The compact sets in an upper semicontinuous resolution may be pulled
back along an inducing surjection. -/
theorem of_inducing_surjection {p : X → Y} (hp : IsInducing p) (hs : Function.Surjective p)
    (hy : CompactlyAnalytic Y) : CompactlyAnalytic X := by
  obtain ⟨K, hk, hu, hc⟩ := hy
  have hr : IsClosed (range p) := by rw [hs.range_eq]; exact isClosed_univ
  refine ⟨fun f ↦ p ⁻¹' K f, fun f ↦ hp.isCompact_preimage hr (hk f), ?_, fun x ↦ hc (p x)⟩
  intro f U ho hf
  obtain ⟨V, hv, rfl⟩ := hp.isOpen_iff.mp ho
  filter_upwards [hu f V hv (hs.preimage_subset_preimage_iff.mp hf)] with g hg
  exact preimage_mono hg

/-- A space is K-analytic exactly when its Kolmogorov quotient is. -/
theorem quotient_iff : CompactlyAnalytic (SeparationQuotient X) ↔ CompactlyAnalytic X :=
  ⟨of_inducing_surjection SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk,
    fun h ↦ h.image SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk⟩

end

end TopologyByExample.CompactlyAnalytic
