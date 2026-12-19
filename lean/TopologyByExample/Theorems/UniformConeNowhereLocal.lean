/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Topology.Order.IsLocallyClosed

/-!
# Compact neighbourhoods in the uniform-height cone

Every positive height gives a closed copy of the base. When the base is inhabited,
every nonempty open set meets such a copy, even if the open set contains the apex.
Conversely, a compact neighbourhood in the base yields one in the open cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- At any positive height the horizontal slice is a closed copy of the base. -/
public theorem isClosedEmbedding_slice (t : ConeHeight) :
    IsClosedEmbedding (fun x : X ↦ of (x, t)) := by
  refine ⟨isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _), ?_⟩
  have he : range (fun x : X ↦ of (x, t)) = height ⁻¹' {t.val} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    intro hz
    cases z with
    | none => exact absurd (show (0 : ℝ) = t.val from hz) t.property.1.ne
    | some p =>
      obtain ⟨x, s⟩ := p
      have hs : s = t := Subtype.ext hz
      subst s
      exact ⟨x, rfl⟩
  rw [he]
  exact isClosed_singleton.preimage continuous_height

/-- The uniform cone over a nonempty nowhere locally compact space is nowhere locally
compact. -/
public theorem nowhereLocallyCompactSpace [Nonempty X] [NowhereLocallyCompactSpace X] :
    NowhereLocallyCompactSpace (UniformCone X) := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr ?_⟩
  intro z hz
  have hpos : ∃ p : X × ConeHeight, of p ∈ interior K := by
    cases z with
    | some p => exact ⟨p, hz⟩
    | none =>
      obtain ⟨ε, hε, hstrip⟩ := ((isOpen_iff _).mp isOpen_interior).2 hz
      obtain ⟨t, ht, ht'⟩ := exists_between (lt_min hε zero_lt_one)
      obtain ⟨htε, ht₁⟩ := lt_min_iff.mp ht'
      exact ⟨(Classical.arbitrary X, ⟨t, ht, ht₁.le⟩), hstrip _ htε⟩
  obtain ⟨⟨x, t⟩, hx⟩ := hpos
  have hf := isClosedEmbedding_slice (X := X) t
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) x
    ⟨_, hf.continuous.continuousAt (mem_interior_iff_mem_nhds.mp hx), hf.isCompact_preimage hK⟩

/-- Nowhere local compactness passes from the uniform cone to its base. -/
public theorem nowhereLocallyCompactSpace_of [NowhereLocallyCompactSpace (UniformCone X)] :
    NowhereLocallyCompactSpace X := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro x ⟨K, hx, hK⟩
  have : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  let t : ConeHeight := ⟨1, zero_lt_one, le_rfl⟩
  obtain ⟨H, hH, ht⟩ := exists_compact_mem_nhds t
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) (of (x, t))
    ⟨_, isOpenEmbedding_of.isOpenMap.image_mem_nhds (prod_mem_nhds hx ht),
      (hK.prod hH).image continuous_of⟩

end TopologyByExample.UniformCone
