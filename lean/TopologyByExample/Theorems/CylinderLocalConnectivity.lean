/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CylinderDeformation
public import TopologyByExample.Theorems.ConnectedBasesDeformation
public import Mathlib.Topology.Perfect
import TopologyByExample.Theorems.QuotientCharts

/-!
# Local connectedness on and off the base of a mapping cylinder

A strong deformation transfers connected neighbourhood bases
at every point of the bottom. Away from it a product chart detects
totally disconnected labels. No point of the base is interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  {q : I × K → X} (h : IsMappingCylinder q)

/-- At the base the connected neighbourhood condition is equivalent
to the same condition in the base itself. -/
theorem hasConnectedBasisAt_base_iff (h : IsMappingCylinder q) (x : cylinderBase q) :
    HasConnectedBasisAt x.val ↔ HasConnectedBasisAt x := by
  refine ⟨fun ht ↦ ht.of_section continuous_subtypeVal h.projection.continuous h.projection_val,
    fun ht ↦ ?_⟩
  have hx : HasConnectedBasisAt (h.projection x.val) := by rwa [h.projection_val]
  exact hx.of_deformation h.projection.continuous continuous_subtypeVal h.continuous_slide
    (a := 0) (b := 1) (fun _ ↦ rfl) h.slide_one (fun t ↦ h.slide_of_mem t x.property)

/-- The positive part of the cylinder has an open product chart. -/
theorem isOpenEmbedding_positive (h : IsMappingCylinder q) :
    IsOpenEmbedding (fun p : {p : I × K | p.1 ≠ 0} ↦ q p.val) :=
  isOpenEmbedding_of_unique_preimages h.quotient
    (isOpen_ne_fun continuous_fst continuous_const) (fun p hp r ↦ h.unique p r hp)

/-- At positive height a connected neighbourhood basis would
give one at the label of the interval. -/
theorem hasConnectedBasisAt_label (h : IsMappingCylinder q) {t : I} {s : K} (ht : t ≠ 0)
    (hp : HasConnectedBasisAt (q (t, s))) : HasConnectedBasisAt s := by
  let U := {p : I × K | p.1 ≠ 0}
  let p : U := ⟨(t, s), ht⟩
  have hu : IsOpen U := isOpen_ne_fun continuous_fst continuous_const
  have h₁ : HasConnectedBasisAt p :=
    (hasConnectedBasisAt_iff_of_isOpenEmbedding h.isOpenEmbedding_positive).mp hp
  have h₂ : HasConnectedBasisAt (t, s) :=
    (hasConnectedBasisAt_iff_of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal).mpr h₁
  exact (hasConnectedBasisAt_prod_iff.mp h₂).2

/-- The base is approached by the positive part at each point. -/
theorem interior_cylinderBase (h : IsMappingCylinder q) : interior (cylinderBase q) = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨s, rfl⟩ := interior_subset hx
  let f : I → X := fun t ↦ q (t, s)
  have hf : Continuous f := h.quotient.continuous.comp (continuous_id.prodMk continuous_const)
  have he : f ⁻¹' interior (cylinderBase q) = {0} := by
    ext t
    constructor
    · intro ht
      obtain ⟨u, hu⟩ := interior_subset ht
      by_contra hn
      exact hn (congrArg Prod.fst (h.unique (t, s) (0, u) hn hu.symm))
    · rintro (rfl : t = 0)
      exact hx
  have ho : IsOpen ({0} : Set I) := he ▸ isOpen_interior.preimage hf
  have hc : IsClopen ({0} : Set I) := ⟨isClosed_singleton, ho⟩
  exact one_ne_zero (show (1 : I) ∈ ({0} : Set I) by
    rw [hc.eq_univ (singleton_nonempty _)]; trivial)

/-- With perfect totally disconnected labels and locally connected
base, the points with connected neighbourhood bases are exactly
the bottom of the cylinder. -/
theorem hasConnectedBasisAt_iff (h : IsMappingCylinder q)
    [PerfectSpace K] [TotallyDisconnectedSpace K] [LocallyConnectedSpace (cylinderBase q)]
    (x : X) : HasConnectedBasisAt x ↔ x ∈ cylinderBase q := by
  constructor
  · intro hx
    obtain ⟨⟨t, s⟩, rfl⟩ := h.quotient.surjective x
    by_cases ht : t = 0
    · exact ⟨s, by rw [ht]⟩
    exact (not_hasConnectedBasisAt_of_totallyDisconnectedSpace inferInstance
      (h.hasConnectedBasisAt_label ht hx)).elim
  · intro hx
    exact (h.hasConnectedBasisAt_base_iff ⟨x, hx⟩).mpr
      (locallyConnectedSpace_iff_hasConnectedBasisAt.mp inferInstance _)

end TopologyByExample.IsMappingCylinder
