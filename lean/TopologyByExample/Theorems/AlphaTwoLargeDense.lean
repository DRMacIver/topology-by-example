/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoLargeCube
public import TopologyByExample.Theorems.AlphaTwoLargeProjection
public import TopologyByExample.Theorems.AlphaTwoLargeSectors
import Mathlib.Topology.Sequences

/-!
# Countably compact dense subspaces of countable tightness

Above the first uncountable cardinal the pseudo-intersection number lets a
separable countably compact space lift projected points locally. Countable
tightness propagates membership in a projected union of compact pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LargeTower

open CardinalCharacteristics


variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  [SeparableSpace X] [CountablyCompactSpace X] {e : X → K}

/-- Every point of a dense set can be matched in the projection with
a point of the subspace in an arbitrarily small neighbourhood. -/
theorem dense_match [RegularSpace K] (h : ℵ₁ < pseudoIntersectionNumber)
    (he : IsInducing e) (hd : DenseRange e) {p : K → Target} (hp : Continuous p)
    {D : Set K} (hD : Dense D) : Dense ((p ∘ e) ⁻¹' (p '' D)) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨W, hw, rfl⟩ := he.isOpen_iff.mp hu
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hw.mem_nhds hx)
  obtain ⟨d, hvd, hD'⟩ := hD.inter_open_nonempty _ isOpen_interior
    ⟨e x, mem_interior_iff_mem_nhds.mpr hv⟩
  have hm := hd.subset_closure_image_preimage_of_isOpen isOpen_interior hvd
  have hl : p d ∈ closure ((p ∘ e) '' (e ⁻¹' interior V)) := by
    rw [image_comp]
    exact mem_closure_image hp.continuousAt hm
  obtain ⟨z, hz, heq⟩ := lift_open (small_tests h) (hp.comp he.continuous)
    (isOpen_interior.preimage he.continuous) hl
  have hz' : z ∈ e ⁻¹' V :=
    closure_minimal (preimage_mono interior_subset) (hc.preimage he.continuous) hz
  exact ⟨z, hs hz', d, hD', heq.symm⟩

variable [CountablyTightSpace X] [hK : DyadicSpace K]

/-- Under ℵ₁ < 𝔭 a dyadic compactification of a separable countably
compact space of countable tightness must be metrizable. -/
theorem metrizable (h : ℵ₁ < pseudoIntersectionNumber) (he : IsInducing e)
    (hd : DenseRange e) : MetrizableSpace K := by
  have : CompactSpace K := hK.out.1
  have : T2Space K := hK.out.2.1
  by_contra hn
  obtain ⟨p, hp, hbits⟩ := cube_projection hn
  have : Nonempty K := by
    obtain ⟨x, _⟩ := hbits (mem_range_self (fun _ ↦ false))
    exact ⟨x⟩
  obtain ⟨D, hD, hpiece⟩ := pieces hp
  let E := (p ∘ e) ⁻¹' (p '' D)
  have hE : Dense E := dense_match h he hd hp hD
  have hall (x : X) : p (e x) ∈ p '' D := by
    obtain ⟨A, ha, hc, hx⟩ := CountablyTightSpace.out E x (hE x)
    obtain ⟨C, hsub, hC, hcc, -⟩ := hpiece ((p ∘ e) '' A) (image_subset_iff.mpr ha)
      (hc.image _)
    exact hC (hcc.isClosed.closure_subset (closure_mono hsub
      (mem_closure_image (hp.comp he.continuous).continuousAt hx)))
  obtain ⟨S, hs, hdS⟩ := exists_countable_dense X
  obtain ⟨C, hsub, -, hc, hsc⟩ := hpiece ((p ∘ e) '' S)
    (image_subset_iff.mpr fun x _ ↦ hall x) (hs.image _)
  refine not_small (A := C) (hbits.trans ?_) hsc
  rw [image_comp] at hsub
  exact (hp.range_subset_closure_image_dense (hd.dense_image he.continuous hdS)).trans
    (closure_minimal hsub hc.isClosed)

/-- The dense image is the entire compactum. -/
theorem full (h : ℵ₁ < pseudoIntersectionNumber) (he : IsInducing e)
    (hd : DenseRange e) : Surjective e := by
  have := metrizable h he hd
  let := metrizableSpaceMetric K
  have hc :=
    (CountablyCompactSpace.isCountablyCompact_univ.image he.continuous).isSeqCompact.isCompact
  rw [image_univ] at hc
  exact fun y ↦ hc.isClosed.closure_subset (hd y)

/-- The compactification is trivial and metrizable. -/
theorem dense_result (h : ℵ₁ < pseudoIntersectionNumber) (he : IsInducing e)
    (hd : DenseRange e) : MetrizableSpace K ∧ Surjective e :=
  ⟨metrizable h he hd, full h he hd⟩

end TopologyByExample.Alpha.LargeTower
