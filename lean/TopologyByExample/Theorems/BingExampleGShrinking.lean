/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Theorems.Refinements

/-!
# Normal spaces whose non-isolated points form a closed discrete set are shrinking

If `N` is a closed discrete set containing every non-isolated point of a normal space, every open
cover has a shrinking.  Apply this to Bing's Example G, where `N` is the set of principal points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatV2

variable {X : Type*} [TopologicalSpace X]

/-- A normal space with a closed discrete set containing all non-isolated points is shrinking. -/
theorem shrinkingSpace_of_normal_of_isolated [NormalSpace X] (N : Set X)
    (hNd : ∀ T ⊆ N, IsClosed T) (hiso : ∀ x ∉ N, IsOpen ({x} : Set X)) : ShrinkingSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcov : ∀ x : X, ∃ u ∈ U, x ∈ u := fun x ↦
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
  choose f hfU hxf using hcov
  -- the points of `N` assigned to each member
  have hV : ∀ u ∈ U, ∃ V : Set X, IsOpen V ∧ {x ∈ N | f x = u} ⊆ V ∧ closure V ⊆ u := fun u hu ↦
    normal_exists_closure_subset (hNd _ fun x hx ↦ hx.1) (hUo u hu) fun x hx ↦ hx.2 ▸ hxf x
  choose! V hVo hNV hVcl using hV
  let R : Set X := (⋃ u ∈ U, V u)ᶜ
  have hRN : ∀ r ∈ R, r ∉ N := fun r hr hrN ↦
    hr (mem_iUnion₂.mpr ⟨f r, hfU r, hNV (f r) (hfU r) ⟨hrN, rfl⟩⟩)
  let T : Set X → Set X := fun u ↦ {r ∈ R | f r = u}
  have hTo : ∀ u, IsOpen (T u) := fun u ↦ by
    refine isOpen_iff_forall_mem_open.mpr fun r hr ↦ ⟨{r}, ?_, hiso r (hRN r hr.1), rfl⟩
    rintro _ rfl
    exact hr
  have hTc : ∀ u, closure (T u) ⊆ T u := by
    intro u y hy
    by_cases hyN : y ∈ N
    · exfalso
      have hyV : y ∈ V (f y) := hNV (f y) (hfU y) ⟨hyN, rfl⟩
      obtain ⟨r, hrV, hrT⟩ := mem_closure_iff.mp hy (V (f y)) (hVo (f y) (hfU y)) hyV
      exact hrT.1 (mem_iUnion₂.mpr ⟨f y, hfU y, hrV⟩)
    · obtain ⟨r, hr, hrT⟩ := mem_closure_iff.mp hy {y} (hiso y hyN) rfl
      obtain rfl : r = y := hr
      exact hrT
  refine ⟨fun u ↦ V u ∪ T u, fun u hu ↦ ⟨(hVo u hu).union (hTo u), ?_⟩, fun x ↦ ?_⟩
  · rw [closure_union]
    refine union_subset (hVcl u hu) ((hTc u).trans ?_)
    rintro r ⟨-, rfl⟩
    exact hxf r
  · by_cases hx : x ∈ R
    · exact ⟨f x, hfU x, Or.inr ⟨hx, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (not_not.mp hx)
      exact ⟨u, hu, Or.inl hxu⟩

end TopologyByExample.SatV2

namespace TopologyByExample.BingExampleG

/-- **Bing's Example G is shrinking**: it is normal and its non-isolated points form a closed
discrete set. -/
theorem shrinkingSpace : ShrinkingSpace Space := by
  have hd : DiscreteTopology (range point) :=
    isDiscrete_iff_discreteTopology.mp isDiscrete_principals
  have hc := isClosed_principals
  refine SatV2.shrinkingSpace_of_normal_of_isolated (range point) (fun T hT ↦ ?_)
    (fun x hx ↦ isOpen_singleton_of_not_principal hx)
  have h1 : IsClosed ((↑) ⁻¹' T : Set (range point)) := isClosed_discrete _
  have h2 := hc.isClosedEmbedding_subtypeVal.isClosedMap _ h1
  rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hT] at h2

end TopologyByExample.BingExampleG
