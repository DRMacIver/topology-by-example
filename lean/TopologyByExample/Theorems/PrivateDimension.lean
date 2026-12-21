/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Sober

/-!
# Covering dimension and generic points of a private extension

Expanding a shrinking on the original space preserves its multiplicity bound.
An irreducible closed set either has a leaf as a generic point or lies entirely
in the original copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Restriction and expansion preserve each bound on covering dimension. -/
theorem coveringDimLe_iff {n : ℕ} :
    CoveringDimLe (PrivateExtension X) n ↔ CoveringDimLe X n := by
  constructor
  · intro h m U ho hc
    have hu : (⋃ i, expand (U i)) = univ := by
      unfold expand
      rw [← preimage_iUnion, hc, preimage_univ]
    obtain ⟨V, hv, hs, he, hm⟩ := h m _ (fun i ↦ open_expand (ho i)) hu
    refine ⟨fun i ↦ base ⁻¹' V i, fun i ↦ (hv i).1, fun i ↦ preimage_mono (hs i),
      ?_, fun x ↦ hm (base x)⟩
    rw [← preimage_iUnion, he, preimage_univ]
  · intro h m U ho hc
    have hu : (⋃ i, base ⁻¹' U i) = univ := by rw [← preimage_iUnion, hc, preimage_univ]
    obtain ⟨V, hv, hs, he, hm⟩ := h m _ (fun i ↦ (ho i).1) hu
    refine ⟨fun i ↦ expand (V i), fun i ↦ open_expand (hv i),
      fun i ↦ (preimage_mono (hs i)).trans (expand_subset (ho i)), ?_, fun x ↦ hm (proj x)⟩
    unfold expand
    rw [← preimage_iUnion, he, preimage_univ]

/-- A private extension is finite-dimensional exactly when its base is. -/
theorem finiteDimensional_iff :
    FiniteDimensionalSpace (PrivateExtension X) ↔ FiniteDimensionalSpace X :=
  ⟨fun h ↦ ⟨h.out.imp fun _ ↦ coveringDimLe_iff.mp⟩,
    fun h ↦ ⟨h.out.imp fun _ ↦ coveringDimLe_iff.mpr⟩⟩

/-- Quasi-sobriety is preserved and reflected by the private extension. -/
theorem quasiSober_iff : QuasiSober (PrivateExtension X) ↔ QuasiSober X := by
  refine ⟨fun _ ↦ embedding.quasiSober, fun _ ↦ ⟨fun {F} hi hc ↦ ?_⟩⟩
  by_cases h : ∃ x i, leaf x i ∈ F
  · obtain ⟨x, i, hx⟩ := h
    have hs := subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 (open_leaf x i)
      ⟨_, hx, rfl⟩
    exact ⟨leaf x i, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc)
      (hs.trans (closure_mono inter_subset_right))⟩
  have hf : EqOn (fun x ↦ base (proj x)) id F := by
    rintro (x | ⟨x, i⟩) hx
    · rfl
    exact (h ⟨x, i, hx⟩).elim
  have hr := hi.image proj continuous_proj.continuousOn
  obtain ⟨z, hz⟩ := QuasiSober.sober hr.closure isClosed_closure
  have hg := hz.image embedding.continuous
  rw [closure_image_closure embedding.continuous, image_image, hf.image_eq_self,
    hc.closure_eq] at hg
  exact ⟨base z, hg⟩

end TopologyByExample.PrivateExtension
