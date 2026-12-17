/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle029

/-!
# Dispersion sets in connected σ-compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Away from a dispersion set a closed neighbourhood is zero-dimensional. A clopen
piece inside its interior would disconnect the space. -/
theorem separable_of_sigmaCompact_connected_dispersion {X : Type*} [TopologicalSpace X]
    [NormalSpace X] [T2Space X] [SigmaCompactSpace X] [PreconnectedSpace X]
    [HasCountableDispersionSet X] : SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := ‹HasCountableDispersionSet X›
  obtain h | h := isEmpty_or_nonempty X
  · infer_instance
  obtain ⟨a⟩ := h
  refine ⟨⟨insert a D, hc.insert a, dense_iff_inter_open.mpr ?_⟩⟩
  rintro U ho ⟨x, hx⟩
  by_contra he
  obtain ⟨K, hk, hK, hKU⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  have : SigmaCompactSpace K := hK.sigmaCompactSpace
  have : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr
    (fun t ht ↦ hd t fun y hy hyD ↦ he ⟨y, hKU (ht hy), Or.inr hyD⟩)
  have : NormalSpace K := hK.isClosedEmbedding_subtypeVal.normalSpace
  have : ZeroDimensionalSpace K :=
    SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  let z : K := ⟨x, mem_of_mem_nhds hk⟩
  obtain ⟨V, hv, hz, hsub⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior (s := K) |>.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ K)))
    (x := z) (show x ∈ interior K from mem_interior_iff_mem_nhds.mpr hk)
  have hcl := hK.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hv.isClosed
  obtain ⟨W, hw, hwv⟩ := isOpen_induced_iff.mp hv.isOpen
  have eq : Subtype.val '' V = W ∩ interior K := by
    refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦ ⟨?_, hsub hy⟩) ?_
    · exact show y ∈ Subtype.val ⁻¹' W from hwv.symm ▸ hy
    · exact fun y hy ↦ ⟨⟨y, interior_subset hy.2⟩, hwv ▸ hy.1, rfl⟩
  have hop : IsOpen (Subtype.val '' V) := eq.symm ▸ hw.inter isOpen_interior
  have hu := IsClopen.eq_univ ⟨hcl, hop⟩ ⟨x, z, hz, rfl⟩
  obtain ⟨y, _, hya⟩ := show a ∈ Subtype.val '' V from hu.symm ▸ mem_univ _
  exact he ⟨a, hya ▸ hKU y.property, Or.inl rfl⟩

end TopologyByExample
