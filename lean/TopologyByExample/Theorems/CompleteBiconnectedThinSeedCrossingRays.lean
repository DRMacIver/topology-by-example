/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossingLocal

/-!
# Constancy on generic upper rays

Every continuous binary coloring of the thin seed, even after a finite
deletion, is constant on each generic vertical fiber. The proof combines
Baire localization with the retained-midpoint contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- A seed point whose coordinate is generic belongs to the generic actual set. -/
theorem mem_genericPoints_of_mem_thin {F : Set Ambient} {p : Ambient}
    (hp : p ∈ d.thin) (hc : p.1 ∈ d.genericCoordinates F) : p ∈ d.genericPoints F := by
  refine ⟨d.thin_subset_strip hp, ?_, hc⟩
  rcases hp with ⟨k, rfl⟩ | hp
  · exact False.elim (hc (Or.inl ⟨(0, k), rfl⟩))
  · exact hp.1.2

/-- Continuous binary colorings remain constant on generic upper rays after
an arbitrary finite deletion from the seed. -/
theorem generic_ray_constant {F : Set Ambient} (hF : F.Finite)
    (f : ↥(d.thin \ F) → Bool) (hf : Continuous f) (x y : ↥(d.thin \ F))
    (hx : x.val.1 ∈ d.genericCoordinates F) (hxy : x.val.1 = y.val.1) : f x = f y := by
  by_contra hne
  have hxp := d.mem_genericPoints_of_mem_thin x.property.1 hx
  have hyp := d.mem_genericPoints_of_mem_thin y.property.1 (hxy ▸ hx)
  have hH := d.genericInterface_nonempty_of_ne hF.countable f hxp hyp hxy hne
  obtain ⟨n, hn, p, hp, U, α, β, hU, hpU, hpI, hupper, hlocal⟩ :=
    d.exists_interface_rectangle hF.countable f hf hH
  have hrow := hlocal p ⟨hpU, hpI⟩ hp.2.2 hp.1
  apply d.no_localized_generic_interface hF isClosed_closure isClosed_closure
    (d.upperDomain_subset_colorClosure_union hF.countable f)
    (d.colorClosure_inter_avoids f hf).symm hn hp.2.2 hrow hU hpU hpI.1 hpI.2 hupper hlocal
  · exact d.generic_colorClosure_regular f hf false
      (show d.genericEmbedding F (⟨p.1, hp.2.2⟩, p.2) ∈ d.colorClosure f false from hp.1.1)
  · exact d.generic_colorClosure_regular f hf true
      (show d.genericEmbedding F (⟨p.1, hp.2.2⟩, p.2) ∈ d.colorClosure f true from hp.1.2)

/-- The undeleted seed has constant binary color on each generic upper ray. -/
theorem generic_ray_constant_empty (f : d.Space → Bool) (hf : Continuous f) (x y : d.Space)
    (hx : d.projection x ∈ d.genericCoordinates ∅) (hxy : d.projection x = d.projection y) :
    f x = f y := by
  let into : ↥(d.thin \ (∅ : Set Ambient)) → d.Space := fun z ↦ ⟨z.val, z.property.1⟩
  have hi : Continuous into := continuous_subtypeVal.subtype_mk _
  exact d.generic_ray_constant finite_empty (f ∘ into) (hf.comp hi)
    ⟨x.val, x.property, notMem_empty _⟩ ⟨y.val, y.property, notMem_empty _⟩ hx hxy

end TopologyByExample.Conj5ThinSeed.StripData
