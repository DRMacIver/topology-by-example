/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.TinyBundle063
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Baire.Lemmas

/-!
# Nonclosed points in spaces with open homeomorphism orbits

A countable dispersion set ensures that the nonclosed points form a countable
clopen subspace. In a Baire space each point with a countable neighbourhood
lies in the interior of its own closure, which gives symmetric specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OrbitDispersion

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

/-- At a point with a countable neighbourhood, the closure of the singleton is
a neighbourhood as soon as the space is Baire and the orbits are open. -/
theorem mem_interior_closure [BaireSpace X] {x : X} {S : Set X} (hs : S ∈ 𝓝 x)
    (hc : S.Countable) : x ∈ interior (closure ({x} : Set X)) := by
  let U := interior S ∩ {y : X | ∃ e : X ≃ₜ X, e x = y}
  have hu : IsOpen U := isOpen_interior.inter (OpenOrbitsSpace.out x)
  have hx : x ∈ U := ⟨mem_interior_iff_mem_nhds.mpr hs, Homeomorph.refl X, rfl⟩
  have : Countable U :=
    (hc.mono (show U ⊆ S from inter_subset_left.trans interior_subset)).to_subtype
  by_contra hn
  apply not_isMeagre_of_isOpen hu ⟨x, hx⟩
  have hd (y : U) : IsNowhereDense ({y.val} : Set X) := by
    refine eq_empty_of_forall_notMem fun z hz ↦ ?_
    have hy := (specializes_iff_mem_closure.mpr (interior_subset hz)).mem_open isOpen_interior hz
    obtain ⟨e, he⟩ := y.property.2
    apply hn
    have he' : e.symm y.val = x := e.symm_apply_eq.mpr he.symm
    have h := mem_image_of_mem e.symm hy
    rwa [e.symm.image_interior, e.symm.image_closure, image_singleton, he'] at h
  exact (isMeagre_iUnion fun y : U ↦ (hd y).isMeagre).mono
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩

/-- The subspace of nonclosed points is clopen because it is invariant. -/
theorem isClopen_nonclosed : IsClopen {x : X | ¬IsClosed ({x} : Set X)} := by
  refine CdhOrbits.isClopen_of_invariant fun e x ↦ ?_
  change ¬IsClosed ({x} : Set X) ↔ ¬IsClosed ({e x} : Set X)
  rw [← image_singleton, e.isClosed_image]

variable [HasCountableDispersionSet X]

/-- The nonclosed points form a countable clopen subspace. -/
theorem nonclosed : {x : X | ¬IsClosed ({x} : Set X)}.Countable ∧
    IsClopen {x : X | ¬IsClosed ({x} : Set X)} := by
  refine ⟨?_, isClopen_nonclosed⟩
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : TotallyDisconnectedSpace (Dᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr hd
  have eq {x y : X} (h : x ⤳ y) (hx : x ∉ D) (hy : y ∉ D) : x = y := by
    have hs : (⟨x, hx⟩ : (Dᶜ : Set X)) ⤳ ⟨y, hy⟩ := (subtype_specializes_iff _ _).mpr h
    exact congrArg Subtype.val hs.eq
  have choice (z : X) : ∃ e : X ≃ₜ X, (∃ g : X ≃ₜ X, g z ∉ D) → e z ∉ D := by
    by_cases h : ∃ g : X ≃ₜ X, g z ∉ D
    · obtain ⟨g, hg⟩ := h
      exact ⟨g, fun _ ↦ hg⟩
    exact ⟨Homeomorph.refl X, fun he ↦ (h he).elim⟩
  choose e he using choice
  refine (hc.union (hc.biUnion fun z _ ↦ hc.image (e z).symm)).mono fun y hy ↦ ?_
  by_cases hyD : y ∈ D
  · exact Or.inl hyD
  obtain ⟨z, hz, hne⟩ := not_subset.mp (mt isClosed_of_closure_subset hy)
  have hyz := specializes_iff_mem_closure.mpr hz
  have hzD : z ∈ D := by
    by_contra hn
    exact hne (eq hyz hyD hn).symm
  have hmove : (e z) z ∉ D := he z (by
    obtain ⟨g, hg⟩ := hyz.mem_open (OpenOrbitsSpace.out z) ⟨Homeomorph.refl X, rfl⟩
    exact ⟨g, hg ▸ hyD⟩)
  refine Or.inr (mem_iUnion₂.mpr ⟨z, hzD, e z y, ?_, (e z).symm_apply_apply _⟩)
  by_contra hn
  exact hne ((e z).injective (eq (hyz.map (e z).continuous) hn hmove)).symm

/-- In the absence of closed points the entire space is countable. -/
theorem countable (h : ¬HasClosedPoint X) : Countable X := by
  refine countable_univ_iff.mp ((nonclosed (X := X)).1.mono ?_)
  intro x _
  exact fun hx ↦ h ⟨x, hx⟩

/-- Baire spaces with open orbits and countable dispersion are R₀. -/
theorem r0 [BaireSpace X] : R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  by_cases hx : IsClosed ({x} : Set X)
  · have he : y = x := h.mem_closed hx (mem_singleton x)
    exact he ▸ specializes_rfl
  obtain ⟨hc, ho⟩ := nonclosed (X := X)
  have hy := h.mem_closed ho.isClosed hx
  have hi := mem_interior_closure (ho.isOpen.mem_nhds hy) hc
  exact specializes_iff_mem_closure.mpr (interior_subset (h.mem_open isOpen_interior hi))

end TopologyByExample.OrbitDispersion
