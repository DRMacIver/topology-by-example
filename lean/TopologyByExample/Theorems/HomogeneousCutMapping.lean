/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousBaire

/-!
# Open mapping via one nonmeagre Polish image

We adapt the argument of `isOpenMap_of_homogeneous_bijective`. The source need
only be regular. It suffices to test the map on one continuous family indexed
by a Polish space. No countability or completeness is assumed of the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

open OpenProblems.Solutions.UniformlyPathConnected

/-- A regular source and a single Polish family with nonmeagre image suffice
for openness of a continuous bijection equivariant for transitive actions. -/
theorem isOpenMap_of_nonmeagre_image {Y P : Type*} [RegularSpace X]
    [TopologicalSpace Y] [T2Space Y] [SecondCountableTopology Y] [BaireSpace Y]
    [TopologicalSpace P] [PolishSpace P] (f : X → Y) (hf : Continuous f)
    (hb : Function.Bijective f)
    (h : ∀ x x' : X, ∃ (e : X ≃ₜ X) (d : Y ≃ₜ Y), e x = x' ∧ ∀ z, f (e z) = d (f z))
    (g : P → X) (hg : Continuous g) (hne : ¬ IsMeagre (range (f ∘ g))) : IsOpenMap f := by
  obtain ⟨M, hm, hbad⟩ := exists_isMeagre_of_not_isQIWithin
    (fun _ hu ↦ baireMeasurableSet_image_inter (hf.comp hg) hu isClosed_univ)
  obtain ⟨p, hp⟩ : ∃ p, (f ∘ g) p ∉ M := by
    by_contra! hn
    exact hne (hm.mono (range_subset_iff.mpr hn))
  have hqg : IsQIWithin f univ (g p) :=
    IsQIWithin.transport hg.continuousOn (fun _ _ ↦ mem_univ _) (Homeomorph.refl Y)
      (fun _ _ ↦ rfl) (mem_univ p) (by_contra fun h' ↦ hp (hbad p (mem_univ _) h'))
  have hq (z : X) : IsQIWithin f univ z := by
    obtain ⟨e, d, he, hd⟩ := h (g p) z
    rw [← he]
    exact IsQIWithin.transport e.continuous.continuousOn (fun _ _ ↦ mem_univ _) d
      (fun w _ ↦ hd w) (mem_univ _) hqg
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨C, hc, hclosed, hcu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  obtain ⟨V, hv, hmV, hxV⟩ := mem_qInt.mp
    (hq x (interior C) isOpen_interior (mem_interior_iff_mem_nhds.mpr hc))
  refine Filter.mem_of_superset (hv.mem_nhds hxV) ?_
  intro y hy
  obtain ⟨z, rfl⟩ := hb.surjective y
  refine ⟨z, hcu ?_, rfl⟩
  by_contra hz
  obtain ⟨W, hw, hmW, hzW⟩ := mem_qInt.mp (hq z Cᶜ hclosed.isOpen_compl hz)
  apply not_isMeagre_of_isOpen (hv.inter hw) ⟨f z, hy, hzW⟩
  refine (hmV.union hmW).mono ?_
  rintro w ⟨hwV, hwW⟩
  by_cases hmem : w ∈ f '' (interior C ∩ univ)
  · obtain ⟨u, hu', rfl⟩ := hmem
    refine Or.inr ⟨hwW, ?_⟩
    rintro ⟨v, hv', heq⟩
    exact hv'.1 ((hb.injective heq).symm ▸ interior_subset hu'.1)
  exact Or.inl ⟨hwV, hmem⟩

end TopologyByExample.HomogeneousCut
