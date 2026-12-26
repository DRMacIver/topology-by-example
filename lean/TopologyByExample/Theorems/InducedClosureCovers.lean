/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiRegular
import Mathlib.Tactic.TypeStar

/-!
# Invariance under inducing surjections

Closures of open sets, density and the choice of a neighbourhood
inside an open set are determined by the lattice of open sets.
In particular the four properties here pass in both directions
between a space and its Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem dense_section (hf : IsInducing f) {g : Y → X} (hg : Function.RightInverse g f) :
    IsInducing g ∧ DenseRange g := by
  refine ⟨hf.of_comp_iff.mp ?_, fun x ↦ ?_⟩
  · rw [show f ∘ g = id from funext hg]
    exact IsInducing.id
  rw [hf.closure_eq_preimage_closure_image]
  exact subset_closure (show f x ∈ f '' range g from ⟨g (f x), mem_range_self _, hg _⟩)

/-- Closure selections are invariant under inducing surjections. -/
theorem ClosureCover.induced_iff {b : ClosureCoverSize} (hf : IsInducing f)
    (hs : Function.Surjective f) : ClosureCover b X ↔ ClosureCover b Y := by
  refine ⟨fun h ↦ h.image hf.continuous hs, fun h 𝒰 ho hc ↦ ?_⟩
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  obtain ⟨s, hsub, hsize, hcov⟩ :=
    h.on_image (dense_section hf hg).1.continuous 𝒰 ho hc
  refine ⟨s, hsub, hsize, fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := hcov (f x)
  refine ⟨U, hu, ?_⟩
  rw [hf.closure_eq_preimage_closure_image, mem_preimage, hg] at hx
  rw [hf.closure_eq_preimage_closure_image]
  exact hx

/-- Quasi-H-closedness is invariant under inducing surjections. -/
theorem QuasiHClosedSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    QuasiHClosedSpace X ↔ QuasiHClosedSpace Y :=
  ClosureCover.induced_iff (b := .finite) hf hs

/-- Almost Lindelöfness is invariant under inducing surjections. -/
theorem AlmostLindelofSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    AlmostLindelofSpace X ↔ AlmostLindelofSpace Y :=
  ClosureCover.induced_iff (b := .countable) hf hs

/-- Feeble compactness is invariant under inducing surjections. -/
theorem FeeblyCompactSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    FeeblyCompactSpace X ↔ FeeblyCompactSpace Y := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  obtain ⟨hi, hd⟩ := dense_section hf hg
  exact ⟨fun h ↦ h.dense_image hf.continuous hs.denseRange,
    fun h ↦ h.dense_image hi.continuous hd⟩

/-- Quasi-regularity is invariant under inducing surjections. -/
theorem QuasiRegularSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    QuasiRegularSpace X ↔ QuasiRegularSpace Y := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  obtain ⟨hi, hd⟩ := dense_section hf hg
  exact ⟨fun h ↦ h.of_denseEmbedding hi hd, fun h ↦ h.of_denseEmbedding hf hs.denseRange⟩

namespace KolmogorovQuotient

/-- The Kolmogorov quotient preserves and reflects quasi-H-closedness. -/
theorem quasiHClosed_iff : QuasiHClosedSpace (SeparationQuotient X) ↔ QuasiHClosedSpace X :=
  (QuasiHClosedSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects almost Lindelöfness. -/
theorem almostLindelof_iff : AlmostLindelofSpace (SeparationQuotient X) ↔ AlmostLindelofSpace X :=
  (AlmostLindelofSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects feeble compactness. -/
theorem feeblyCompact_iff : FeeblyCompactSpace (SeparationQuotient X) ↔ FeeblyCompactSpace X :=
  (FeeblyCompactSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient preserves and reflects quasi-regularity. -/
theorem quasiRegular_iff : QuasiRegularSpace (SeparationQuotient X) ↔ QuasiRegularSpace X :=
  (QuasiRegularSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

end KolmogorovQuotient

end TopologyByExample
