/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseSize
public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree
public import TopologyByExample.Theorems.ArtinianAttachmentCuts

/-!
# Keeping a closed point of a space with a generic or focal point

Retain a singleton fibre at one closed point and at no other closed
point. This forces a fixed point. If the space has a generic point
or a focal point, both pseudonormality and the existence of closed
discrete kernels reduce to the existence of a focal point.
Only the fibre of the generic or focal point matters for cuts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {A : Prop} {d : X}

/-- The tests for a single retained closed point. -/
structure EndpointTests (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (A : Prop) :
    Prop where
  /-- Isolated points correspond to the isolated marks. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- There is a closed point. -/
  closed : HasClosedPoint Y
  /-- The lone closed point suffices for collectionwise Hausdorffness. -/
  cwh : CollectionwiseHausdorffSpace Y
  /-- Every point must specialise to the lone closed point. -/
  kernel : VanDouwenDSpace Y ↔ HasFocalPoint X
  /-- Failure of focality gives an unseparated closed pair. -/
  pseudo : PseudonormalSpace Y ↔ HasFocalPoint X
  /-- A cut at a generic point survives if it stays isolated. -/
  cut : HasCutPoint Y ↔ HasCutPoint X ∧ (A ∨ HasFocalPoint X)
  /-- Every homeomorphism fixes the lone closed point. -/
  fixed : HomeomorphismFixedPointProperty Y

private theorem focal (hd : IsClosed ({d} : Set X)) (hf : HasFocalPoint X) (x : X) :
    x ⤳ d := by
  obtain ⟨u, hu⟩ := hf.out
  have he : u = d := (hu d).mem_closed hd (mem_singleton _)
  exact he ▸ hu x

private theorem focal_cut (hd : IsClosed ({d} : Set X)) (hf : HasFocalPoint X)
    {x : X} (hx : ¬IsPreconnected ({x}ᶜ : Set X)) : x = d := by
  by_contra h
  exact hx (ChainAttachment.preconnected_of_links
    (singleton_subset_iff.mpr (show d ∈ ({x} : Set X)ᶜ from Ne.symm h))
    isPreconnected_singleton fun z hz ↦ ⟨z, hz, d, mem_singleton _, specializes_rfl,
      focal hd hf _⟩)

variable [T0Space X] [ArtinianSpace X]

private theorem generic_cut (hg : HasGenericPoint X)
    {x : X} (hx : ¬IsPreconnected ({x}ᶜ : Set X)) : IsOpen ({x} : Set X) := by
  obtain ⟨u, hu⟩ := hg.out
  have he : x = u := by
    by_contra h
    exact hx (ChainAttachment.preconnected_of_links
      (singleton_subset_iff.mpr (show u ∈ ({x} : Set X)ᶜ from Ne.symm h))
      isPreconnected_singleton fun z _ ↦ ⟨u, Ne.symm h, u, mem_singleton _, hu z, specializes_rfl⟩)
  obtain ⟨a, ha, h⟩ := isolated u
  rw [he, ← (h.antisymm (hu a)).eq]
  exact ha

/-- The singleton and cut tests depend only on the sizes at the endpoints. -/
theorem endpoint_tests (h : IndiscreteFibres m p)
    (he : HasGenericPoint X ∨ HasFocalPoint X) (hd : IsClosed ({d} : Set X))
    (hc : ∀ x : X, IsClosed ({x} : Set X) → (m x = 1 ↔ x = d))
    (ho : ∀ x : X, IsOpen ({x} : Set X) → (m x = 1 ↔ A)) :
    EndpointTests X Y A := by
  have hm := (hc d hd).mpr rfl
  refine ⟨?_, h.endpoints.2.mpr ⟨d, hd, hm⟩, h.collectionwiseHausdorff_iff.mpr ?_,
    ?_, ?_, ?_, h.hfpp_iff.mpr ?_⟩
  · rw [h.endpoints.1]
    obtain ⟨a, ha, -⟩ := isolated d
    exact ⟨fun ⟨x, hx, h'⟩ ↦ (ho x hx).mp h', fun h' ↦ ⟨a, ha, (ho a ha).mpr h'⟩⟩
  · intro _ y z _ _ hy h₁ hz h₂
    exact ((hc y hy).mp h₁).trans ((hc z hz).mp h₂).symm
  · rw [h.dSpace_iff]
    constructor
    · intro hk
      refine ⟨d, fun x ↦ ?_⟩
      obtain ⟨y, hy, hcl, hm'⟩ := hk x
      exact ((hc y hcl).mp hm') ▸ hy
    exact fun hf x ↦ ⟨d, focal hd hf x, hd, hm⟩
  · rw [h.pseudonormal_iff]
    constructor
    · intro hp
      rcases he with hg | hf
      · obtain ⟨u, hu⟩ := hg.out
        refine ⟨d, fun x ↦ ?_⟩
        obtain ⟨z, hz, hx⟩ := hp u d x (hu _) (hu _) (by
          rw [hd.closure_eq]; exact countable_singleton _) (fun a ha ↦ by
            have ha' : a = d := ha.mem_closed hd (mem_singleton _)
            rw [ha', hm]
            exact one_le_aleph0)
        exact (show z = d from hz.mem_closed hd (mem_singleton _)) ▸ hx
      exact hf
    exact fun hf _ _ _ _ _ _ _ ↦ ⟨d, focal hd hf _, focal hd hf _⟩
  · rw [h.cut_iff]
    constructor
    · rintro ⟨_, x, hx, hm'⟩
      refine ⟨⟨x, hx⟩, ?_⟩
      exact he.imp (fun hg ↦ (ho x (generic_cut hg hx)).mp hm') id
    rintro ⟨hc', ha⟩
    obtain ⟨x, hx⟩ := hc'.exists_point
    refine ⟨inferInstance, x, hx, ?_⟩
    by_cases hf : HasFocalPoint X
    · rw [focal_cut hd hf hx, hm]
    exact (ho x (generic_cut (he.resolve_right hf) hx)).mpr (ha.resolve_right hf)
  intro f hsize
  exact ⟨d, (hc (f d) (by simpa using f.isClosedMap _ hd)).mp ((hsize d).symm.trans hm), hm⟩

end TopologyByExample.MarkedFibres.InfiniteBase
