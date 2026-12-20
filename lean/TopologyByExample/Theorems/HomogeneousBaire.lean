/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.UniformlyPathConnected

/-!
# An open mapping theorem for homogeneous continuous bijections

A continuous bijection from a Polish space onto a metrizable Baire space
is open if commuting pairs of homeomorphisms act transitively on the domain.
The Baire property of images of open sets gives one point where all such
images are locally comeagre. Homogeneity transports this to every point,
and injectivity upgrades local comeagreness to a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open OpenProblems.Solutions.UniformlyPathConnected

/-- A continuous bijection from a Polish space to a metrizable Baire space is
open when each point can be moved to every other by a homeomorphism inducing
a homeomorphism of the target. -/
theorem isOpenMap_of_homogeneous_bijective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [PolishSpace X] [MetrizableSpace Y] [BaireSpace Y]
    (f : X → Y) (hf : Continuous f) (hb : Function.Bijective f)
    (h : ∀ x x' : X, ∃ (e : X ≃ₜ X) (d : Y ≃ₜ Y), e x = x' ∧ ∀ z, f (e z) = d (f z)) :
    IsOpenMap f := by
  let := metrizableSpaceMetric Y
  have : SeparableSpace Y := hb.surjective.denseRange.separableSpace hf
  have hbp (U : Set X) (hu : IsOpen U) : BaireMeasurableSet (f '' (U ∩ univ)) :=
    baireMeasurableSet_image_inter hf hu isClosed_univ
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  have hfull : qInt (f '' (univ ∩ univ)) = univ := by
    rw [inter_univ, image_univ, hb.surjective.range_eq, qInt_univ]
  obtain ⟨a, ha, _, _, _, hqa, _⟩ :=
    exists_isQIWithin_pair hbp hbp isOpen_univ isOpen_univ
      ⟨f x, by rw [hfull]; exact ⟨mem_univ _, mem_univ _⟩⟩
  have hq (z : X) : IsQIWithin f univ z := by
    obtain ⟨e, d, he, hd⟩ := h a z
    rw [← he]
    exact IsQIWithin.transport e.continuous.continuousOn (fun _ _ ↦ mem_univ _) d
      (fun w _ ↦ hd w) ha.2 hqa
  obtain ⟨C, hc, hclosed, hcu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  have hxq := hq x (interior C) isOpen_interior (mem_interior_iff_mem_nhds.mpr hc)
  refine mem_of_superset ((isOpen_qInt _).mem_nhds hxq) ?_
  intro y hy
  obtain ⟨z, rfl⟩ := hb.surjective y
  refine ⟨z, hcu ?_, rfl⟩
  by_contra hz
  have hzq := hq z Cᶜ hclosed.isOpen_compl hz
  obtain ⟨u, hu', v, hv, huv, _, _⟩ := exists_isQIWithin_pair hbp hbp
    isOpen_interior hclosed.isOpen_compl ⟨f z, hy, hzq⟩
  exact hv.1 (hb.injective huv ▸ interior_subset hu'.1)

end TopologyByExample
