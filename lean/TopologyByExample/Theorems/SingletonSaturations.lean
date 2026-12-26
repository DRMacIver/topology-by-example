/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.DenseSetStructure
import Mathlib.Tactic.TypeStar

/-!
# Almost P and principal upper sets

For spaces with a sigma-locally finite π-base one can test the almost P
property on the saturations of singletons, even when those saturations
are not known to be Gδ sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A point at which every Gδ set has nonempty interior has a principal upper
set of nonempty interior, given a sigma-locally finite π-base. -/
theorem SigmaLocallyFinitePiBase.interior_saturation (h : SigmaLocallyFinitePiBase X)
    (x : X) (hx : ∀ A : Set X, IsGδ A → x ∈ A → (interior A).Nonempty) :
    (interior (saturation ({x} : Set X))).Nonempty := by
  obtain ⟨B, hb, hl⟩ := h
  by_contra hn
  have hchoose (n : ℕ) (b : B n) : ∃ y ∈ b.val, x ∉ closure ({y} : Set X) := by
    obtain ⟨ho, he⟩ := hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)
    by_contra! hh
    exact hn (he.mono (interior_maximal
      (fun y hy ↦ mem_saturation_iff.mpr ⟨x, rfl, hh y hy⟩) ho))
  choose p hp hpx using hchoose
  let F (n : ℕ) := ⋃ b : B n, closure ({p n b} : Set X)
  have hc (n : ℕ) : IsClosed (F n) :=
    ((hl n).subset (fun b ↦ singleton_subset_iff.mpr (hp n b))).closure.isClosed_iUnion
      (fun _ ↦ isClosed_closure)
  let G := ⋂ n, (F n)ᶜ
  have hg : IsGδ G := IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl
  have hxg : x ∈ G :=
    mem_iInter.mpr fun n hxf ↦ by
      obtain ⟨b, hxb⟩ := mem_iUnion.mp hxf
      exact hpx n b hxb
  obtain ⟨V, hv, hs⟩ := hb.2 _ isOpen_interior (hx _ hg hxg)
  obtain ⟨n, hv'⟩ := mem_iUnion.mp hv
  let b : B n := ⟨V, hv'⟩
  exact mem_iInter.mp (interior_subset (hs (hp n b))) n
    (mem_iUnion.mpr ⟨b, subset_closure (mem_singleton _)⟩)

/-- In the presence of a sigma-locally finite π-base, testing all principal
upper sets for nonempty interior characterises almost P. -/
theorem SigmaLocallyFinitePiBase.almostP_iff (h : SigmaLocallyFinitePiBase X) :
    AlmostPSpace X ↔ ∀ x : X, (interior (saturation ({x} : Set X))).Nonempty := by
  refine ⟨fun ha x ↦ h.interior_saturation x (fun A hg hx ↦ ha A hg ⟨x, hx⟩), ?_⟩
  rintro hp A hg ⟨x, hx⟩
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  refine (hp x).mono (interior_mono fun y hy ↦ mem_iInter.mpr fun n ↦ ?_)
  exact hy _ ⟨ho n, singleton_subset_iff.mpr (mem_iInter.mp hx n)⟩

/-- An R₀ almost P-space with a sigma-locally finite π-base has a partition topology. -/
theorem AlmostPSpace.partition_of_piBase [R0Space X] (h : AlmostPSpace X)
    (hp : SigmaLocallyFinitePiBase X) : PartitionTopologySpace X := by
  refine PartitionTopologySpace.of_no_nowhereDense_singletons fun x hx ↦ ?_
  have hs : saturation ({x} : Set X) ⊆ closure {x} := by
    intro y hy
    have he : SpecLE x y := by simpa only [saturation_singleton_eq, mem_ofPred_eq] using hy
    exact (specLE_iff_specializes.mp he).symm.mem_closure
  exact ((hp.almostP_iff.mp h x).mono (interior_mono hs)).ne_empty hx

/-- A T₁ almost P-space with a sigma-locally finite π-base is discrete. -/
theorem AlmostPSpace.discrete_of_piBase [T1Space X] (h : AlmostPSpace X)
    (hp : SigmaLocallyFinitePiBase X) : DiscreteTopology X := by
  have := h.partition_of_piBase hp
  exact discreteTopology_iff_isOpen_singleton.mpr fun _ ↦
    isClosed_compl_iff.mp (PartitionTopologySpace.closed _ isClosed_singleton.isOpen_compl)

/-- The half separation axiom suffices for density of the isolated points. -/
theorem AlmostPSpace.denseIsolated_of_piBase (ht : THalfSpace X)
    (h : AlmostPSpace X) (hp : SigmaLocallyFinitePiBase X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr ?_
  rintro U hu ⟨x, hx⟩
  let V := interior (saturation ({x} : Set X))
  have hs : V ⊆ U :=
    fun _ hy ↦ interior_subset hy U ⟨hu, singleton_subset_iff.mpr hx⟩
  by_cases hv : V ⊆ {x}
  · obtain ⟨y, hy⟩ := hp.almostP_iff.mp h x
    have he : y = x := hv hy
    exact ⟨x, hx, (Subset.antisymm hv (singleton_subset_iff.mpr (he ▸ hy))) ▸
      (show IsOpen V from isOpen_interior)⟩
  obtain ⟨y, hy, hne⟩ := not_subset.mp hv
  have he : SpecLE x y := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using
      (show y ∈ saturation ({x} : Set X) from interior_subset hy)
  exact ⟨y, hs hy, (ht y).resolve_right fun hc ↦
    hne (mem_singleton_iff.mp (hc.closure_subset he)).symm⟩

end TopologyByExample
