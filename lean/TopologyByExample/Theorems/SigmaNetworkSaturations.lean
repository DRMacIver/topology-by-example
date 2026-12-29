/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# Singleton saturations and σ-locally finite networks

A network member not contained in a given singleton saturation can be marked by a
point whose closure misses the singleton. Local finiteness of each layer
then gives a Gδ set through the singleton with interior in the saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If all singleton saturations have nonempty interior and each nonempty open
set contains the closure of a point, all open sets are closed. -/
theorem PartitionTopologySpace.of_saturations
    (hs : ∀ x : X, (interior (saturation ({x} : Set X))).Nonempty)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ y, closure {y} ⊆ U) :
    PartitionTopologySpace X := by
  have aux (x : X) {W : Set X} (hw : IsOpen W) (hn : W.Nonempty)
      (hsub : W ⊆ saturation {x}) : x ∈ W := by
    obtain ⟨y, hy⟩ := hp W hw hn
    obtain ⟨_, rfl, hxy⟩ := mem_saturation_iff.mp (hsub (hy (subset_closure rfl)))
    exact hy hxy
  constructor
  intro U hu
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  have hxv := aux x isOpen_interior (hs x) interior_subset
  exact (aux x (isOpen_interior.inter hu) (mem_closure_iff.mp hx _ isOpen_interior hxv)
    (inter_subset_left.trans interior_subset)).2

variable [SigmaLocallyFiniteNetwork X]

namespace SigmaLocallyFiniteNetwork

/-- If every Gδ through a point has nonempty interior, so does the
intersection of all its neighbourhoods. -/
theorem interior_saturation (x : X)
    (hx : ∀ A : Set X, IsGδ A → x ∈ A → (interior A).Nonempty) :
    (interior (saturation ({x} : Set X))).Nonempty := by
  obtain ⟨B, hn, hl⟩ := out (X := X)
  have mark (A : Set X) : ∃ T ⊆ A, x ∉ closure T ∧ (A ⊆ saturation {x} ∨ T.Nonempty) := by
    by_cases hs : A ⊆ saturation {x}
    · exact ⟨∅, empty_subset _, by simp, .inl hs⟩
    obtain ⟨y, hy, hy'⟩ := not_subset.mp hs
    exact ⟨{y}, singleton_subset_iff.mpr hy, fun h ↦ hy' (mem_saturation_iff.mpr ⟨x, rfl, h⟩),
      .inr (singleton_nonempty y)⟩
  choose T ht hm hh using mark
  let F (n : ℕ) := ⋃ A : B n, closure (T A.val)
  have hc (n : ℕ) : IsClosed (F n) :=
    ((hl n).subset (fun A ↦ ht A.val)).closure.isClosed_iUnion (fun _ ↦ isClosed_closure)
  have hg := IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl
  have hxg : x ∈ ⋂ n, (F n)ᶜ := mem_iInter.mpr fun n h ↦ by
    obtain ⟨A, ha⟩ := mem_iUnion.mp h
    exact hm A.val ha
  refine (hx _ hg hxg).mono (interior_maximal ?_ isOpen_interior)
  intro y hy
  obtain ⟨A, ha, hya, hs⟩ := hn y _ isOpen_interior hy
  obtain ⟨n, han⟩ := mem_iUnion.mp ha
  rcases hh A with h | ⟨z, hz⟩
  · exact h hya
  exact (mem_iInter.mp (interior_subset (hs (ht A hz))) n
    (mem_iUnion.mpr ⟨⟨A, han⟩, subset_closure hz⟩)).elim

/-- A space with a σ-locally finite network is almost P precisely when every
singleton saturation has nonempty interior. -/
theorem almostP_iff :
    AlmostPSpace X ↔ ∀ x : X, (interior (saturation ({x} : Set X))).Nonempty := by
  refine ⟨fun h x ↦ interior_saturation x (fun A hg hx ↦ h A hg ⟨x, hx⟩), ?_⟩
  rintro h A hg ⟨x, hx⟩
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  refine (h x).mono (interior_mono fun _ hy ↦ mem_iInter.mpr fun n ↦ ?_)
  exact hy _ ⟨hu n, singleton_subset_iff.mpr (mem_iInter.mp hx n)⟩

end SigmaLocallyFiniteNetwork

namespace AlmostPSpace

/-- The interior of the saturation gives a one-element local π-base. -/
theorem countablePiCharacter_of_sigmaNetwork (h : AlmostPSpace X) : CountablePiCharacter X := by
  refine ⟨fun x ↦ ⟨{interior (saturation {x})}, ⟨?_, ?_⟩, countable_singleton _⟩⟩
  · rintro _ rfl
    exact ⟨isOpen_interior, SigmaLocallyFiniteNetwork.almostP_iff.mp h x⟩
  exact fun U hu hx ↦ ⟨_, rfl, fun _ hy ↦
    interior_subset hy U ⟨hu, singleton_subset_iff.mpr hx⟩⟩

/-- In an R₀ almost P-space a σ-locally finite network forces a partition topology. -/
theorem partition_of_r0_sigmaNetwork [R0Space X] (h : AlmostPSpace X) :
    PartitionTopologySpace X := by
  apply PartitionTopologySpace.of_saturations (SigmaLocallyFiniteNetwork.almostP_iff.mp h)
  rintro U hu ⟨x, hx⟩
  exact ⟨x, fun _ hy ↦ (specializes_iff_mem_closure.mpr hy).symm.mem_open hu hx⟩

/-- The same conclusion holds under quasi-regularity. -/
theorem partition_of_quasiRegular_sigmaNetwork (h : AlmostPSpace X) (hq : QuasiRegularSpace X) :
    PartitionTopologySpace X := by
  apply PartitionTopologySpace.of_saturations (SigmaLocallyFiniteNetwork.almostP_iff.mp h)
  intro U hu hn
  obtain ⟨_, -, ⟨x, hx⟩, hs⟩ := hq U hu hn
  exact ⟨x, (closure_mono (singleton_subset_iff.mpr hx)).trans hs⟩

/-- If each singleton is open or closed, isolated points are dense. -/
theorem denseIsolated_of_sigmaNetwork (h : AlmostPSpace X) (ht : THalfSpace X) :
    DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr ?_
  rintro U hu ⟨x, hx⟩
  let V := interior (saturation ({x} : Set X))
  have hs : V ⊆ U := fun _ hy ↦ interior_subset hy U ⟨hu, singleton_subset_iff.mpr hx⟩
  by_cases hv : V ⊆ {x}
  · obtain ⟨y, hy⟩ := SigmaLocallyFiniteNetwork.almostP_iff.mp h x
    have he : V = {x} := Subset.antisymm hv (singleton_subset_iff.mpr ((hv hy : y = x) ▸ hy))
    exact ⟨x, hx, he ▸ (show IsOpen V from isOpen_interior)⟩
  obtain ⟨y, hy, hyx⟩ := not_subset.mp hv
  obtain ⟨_, rfl, hxy⟩ := mem_saturation_iff.mp (interior_subset hy)
  exact ⟨y, hs hy, (ht y).resolve_right fun hc ↦
    hyx (mem_singleton_iff.mp (hc.closure_subset hxy)).symm⟩

end AlmostPSpace

end TopologyByExample
