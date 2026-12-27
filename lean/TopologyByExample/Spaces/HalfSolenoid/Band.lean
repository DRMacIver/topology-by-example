/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Fibres

/-!
# Saturation of continua disjoint from the seam

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

variable {K : Set Space}

theorem connected_lift (hk : IsCompact K) (hp : IsPreconnected K)
    (hs : ∀ x ∈ K, charAt 0 (proj x) ≠ 1) : IsPreconnected (collapse ⁻¹' K) := by
  let A := collapse ⁻¹' K
  let f := fun p : A ↦ collapse p.val
  have hf : Continuous f := continuous_collapse.comp continuous_subtypeVal
  have hi : Injective f :=
    fun p _ he ↦ Subtype.ext (unique_pair he (hs (collapse p.val) p.property))
  have he : f '' univ = K := by
    ext x
    constructor
    · rintro ⟨p, -, rfl⟩
      exact p.property
    · obtain ⟨p, rfl⟩ := collapse_onto x
      exact fun h ↦ ⟨⟨p, h⟩, trivial, rfl⟩
  let _ : CompactSpace A :=
    isCompact_iff_compactSpace.mp (hk.isClosed.preimage continuous_collapse).isCompact
  rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_univ,
    ← (hf.isClosedEmbedding hi).isEmbedding.isInducing.isPreconnected_image, he]
  exact hp

theorem band (hk : IsCompact K) (hp : IsPreconnected K)
    (hs : ∀ x ∈ K, charAt 0 (proj x) ≠ 1) {x y : Space} (hx : x ∈ K) (hy : y ∈ K)
    (hne : proj x ≠ proj y) : proj ⁻¹' {proj x} ⊆ K := by
  have hi : InjOn (charAt 0) (proj '' K) := by
    apply char_zero_inj (hp.image _ continuous_proj.continuousOn)
    rintro ⟨_, ⟨z, hz, rfl⟩, he⟩
    exact hs z hz he
  obtain ⟨p, rfl⟩ := collapse_onto x
  obtain ⟨q, rfl⟩ := collapse_onto y
  have h := ArcFibres.terminal ((hk.isClosed.preimage continuous_collapse).isCompact.image
    continuous_point) ((connected_lift hk hp hs).image _ continuous_point.continuousOn)
    (t := ht p) ⟨point p, ⟨p, hx, rfl⟩, rfl⟩
  rcases h with h | h
  · have e : ht q = ht p := h ⟨q, hy, rfl⟩
    exact (hne (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
      (by rw [proj_collapse, proj_collapse, compatible, compatible, e]))).elim
  · intro z hz
    obtain ⟨r, rfl⟩ := collapse_onto z
    change base r = base p at hz
    obtain ⟨u, hu, he⟩ := h (show point r ∈ ArcFibres.level (ht p) from
      (eq_height hz.symm (hs _ hx)).symm)
    have heb : base u = base p := by
      apply hi (mem_image_of_mem _ (show collapse u ∈ K from hu)) (mem_image_of_mem _ hx)
      change charAt 0 (base u) = charAt 0 (base p)
      rw [← hz, compatible, compatible, ht, ht, he]
    rw [← pair_ext (heb.trans hz.symm) he]
    exact hu

end TopologyByExample.HalfSolenoid
