/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.ComponentCozero
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Commuting homeomorphisms and quasicomponents

A clopen swap cannot move one point of an orbit and fix another if
all homeomorphisms commute. Consequently an orbit meets at most two
quasicomponents. This makes the components open when the orbits are
open or when there are only finitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.AbelianClopens

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

/-- The quasicomponent of a point is the intersection of its clopen neighbourhoods. -/
def quasi (x : X) : Set X := {y | ∀ U : Set X, IsClopen U → x ∈ U → y ∈ U}

private theorem self (x : X) : x ∈ quasi x := fun _ _ h ↦ h

private theorem quasi_subset {x y : X} (hy : y ∈ quasi x) : quasi y ⊆ quasi x :=
  fun _ hz U hu hx ↦ hz U hu (hy U hu hx)

private theorem closed (x : X) : IsClosed (quasi x) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨U, hu, hx, hn⟩ : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∉ U := by
    simpa [quasi] using hy
  exact ⟨Uᶜ, fun z hz h ↦ hz (h U hu hx), hu.compl.isOpen, hn⟩

private theorem quasi_open (h : ∀ x : X, ∃ s : Set X, s.Finite ∧ (⋃ y ∈ s, quasi y) ∈ 𝓝 x)
    (x : X) : IsOpen (quasi x) := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨s, hs, hcov⟩ := h z
  let t := {y ∈ s | z ∉ quasi y}
  have hc : IsClosed (⋃ y ∈ t, quasi y) :=
    (hs.subset (show t ⊆ s from fun _ hy ↦ hy.1)).isClosed_biUnion fun y _ ↦ closed y
  have hm : z ∉ ⋃ y ∈ t, quasi y := by
    intro hm
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hm
    exact hy.2 hzy
  refine mem_of_superset (inter_mem hcov (hc.isOpen_compl.mem_nhds hm)) ?_
  rintro w ⟨hw, hn⟩
  obtain ⟨y, hy, hwy⟩ := mem_iUnion₂.mp hw
  have hzy : z ∈ quasi y := by_contra fun h ↦ hn (mem_iUnion₂.mpr ⟨y, ⟨hy, h⟩, hwy⟩)
  have hyz : y ∈ quasi z := fun U hu hzu ↦ by_contra fun h ↦ hzy Uᶜ hu.compl h hzu
  exact quasi_subset hz (quasi_subset hyz hwy)

private theorem preconnected {x : X} (ho : IsOpen (quasi x)) : IsPreconnected (quasi x) := by
  apply (show IsClopen (quasi x) from ⟨closed x, ho⟩).isPreconnected_iff.mpr
  rintro A B ha hb ⟨a, hA⟩ ⟨b, hB⟩ hd he
  have ha' : a ∈ quasi x := by rw [he]; exact Or.inl hA
  have hb' : b ∈ quasi x := by rw [he]; exact Or.inr hB
  have hx := self x
  rw [he] at hx
  exact hx.elim (fun h ↦ disjoint_left.mp hd (hb' A ha h) hB)
    (fun h ↦ disjoint_left.mp hd hA (ha' B hb h))

private theorem open_component {x : X} (ho : IsOpen (quasi x)) :
    IsOpen (connectedComponent x) := by
  have he : quasi x = connectedComponent x :=
    ((preconnected ho).subset_connectedComponent (self x)).antisymm
      (IsClopen.connectedComponent_subset ⟨closed x, ho⟩ (self x))
  exact he ▸ ho

variable [AbelianHomeomorphismGroup X]

/-- Each orbit meets at most two quasicomponents. -/
theorem orbit_subset_union (x : X) : ∃ y : X, ∀ f : X ≃ₜ X, f x ∈ quasi x ∪ quasi y := by
  by_cases h : ∀ g : X ≃ₜ X, g x ∈ quasi x
  · exact ⟨x, fun g ↦ Or.inl (h g)⟩
  obtain ⟨g, U, hu, hx, hg⟩ : ∃ (g : X ≃ₜ X) (U : Set X), IsClopen U ∧ x ∈ U ∧ g x ∉ U := by
    simpa [quasi] using h
  refine ⟨g x, fun f ↦ ?_⟩
  by_contra hn
  obtain ⟨⟨S, hs, hxs, hfs⟩, ⟨T, ht, hgt, hft⟩⟩ :
      (∃ S : Set X, IsClopen S ∧ x ∈ S ∧ f x ∉ S) ∧
      (∃ T : Set X, IsClopen T ∧ g x ∈ T ∧ f x ∉ T) := by
    simpa [quasi] using hn
  let A := (U ∩ S) ∩ g ⁻¹' (Uᶜ ∩ T)
  have ha : IsClopen A := (hu.inter hs).inter ((hu.compl.inter ht).preimage g.continuous)
  have hd : ∀ z ∈ A, g z ∉ A := fun _ hz h ↦ hz.2.1 h.1.1
  let k := clopenSwap g A ha hd
  have hm : k x = g x := clopenSwap_apply_of_mem _ _ _ _ ⟨⟨hx, hxs⟩, hg, hgt⟩
  have hf : k (f x) = f x := clopenSwap_apply_of_not_mem _ _ _ _
    (fun h ↦ hfs h.1.2) (fun h ↦ hft (by simpa using h.2.2))
  have he : k (f x) = f (k x) :=
    congrArg (fun e : X ≃ₜ X ↦ e x) (AbelianHomeomorphismGroup.out f k)
  rw [hf, hm] at he
  exact hg (f.injective he ▸ hx)

/-- When the orbits are open, each quasicomponent contains a neighbourhood of
each of its points, and hence is a component. -/
theorem openComponents_of_openOrbits [OpenOrbitsSpace X] : LocalHomotopy.OpenComponents X := by
  have ho : ∀ x : X, IsOpen (quasi x) := by
    apply quasi_open
    intro x
    obtain ⟨y, hy⟩ := orbit_subset_union x
    refine ⟨{x, y}, (finite_singleton y).insert x, mem_of_superset
      ((OpenOrbitsSpace.out x).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_⟩
    rintro _ ⟨f, rfl⟩
    exact (hy f).elim (fun h ↦ mem_iUnion₂.mpr ⟨x, mem_insert _ _, h⟩)
      fun h ↦ mem_iUnion₂.mpr ⟨y, mem_insert_of_mem _ rfl, h⟩
  exact LocalHomotopy.components_iff.mpr fun x ↦ open_component (ho x)

variable [FinitelyManyOrbitsSpace X]

/-- Finitely many orbits give a finite cover by quasicomponents. -/
theorem finite_cover : ∃ s : Set X, s.Finite ∧ ∀ x : X, ∃ y ∈ s, x ∈ quasi y := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let p : Quotient (homeoOrbitSetoid X) → X := Quotient.out
  choose q hq using fun i ↦ orbit_subset_union (p i)
  refine ⟨range p ∪ range q, (finite_range p).union (finite_range q), fun x ↦ ?_⟩
  let i := Quotient.mk (homeoOrbitSetoid X) x
  obtain ⟨f, hf⟩ := Quotient.exact (Quotient.out_eq i)
  have h : x ∈ quasi (p i) ∪ quasi (q i) := hf ▸ hq i f
  exact h.elim (fun h ↦ ⟨p i, Or.inl (mem_range_self _), h⟩)
    fun h ↦ ⟨q i, Or.inr (mem_range_self _), h⟩

private theorem open_quasi (x : X) : IsOpen (quasi x) := by
  obtain ⟨s, hs, hc⟩ := finite_cover (X := X)
  refine quasi_open (fun _ ↦ ⟨s, hs, mem_of_superset univ_mem fun z _ ↦ ?_⟩) x
  obtain ⟨y, hy, hz⟩ := hc z
  exact mem_iUnion₂.mpr ⟨y, hy, hz⟩

/-- A space with finitely many orbits and commuting homeomorphisms has open components. -/
theorem openComponents : LocalHomotopy.OpenComponents X :=
  LocalHomotopy.components_iff.mpr fun x ↦ open_component (open_quasi x)

/-- Under strong zero-dimensionality every continuous real function has finite image. -/
theorem pseudocompact [StronglyZeroDimensionalSpace X] : PseudocompactSpace X := by
  constructor
  intro f
  obtain ⟨s, hs, hc⟩ := finite_cover (X := X)
  have hf : (range f).Finite := by
    refine (hs.image f).subset ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy, hx⟩ := hc x
    exact ⟨y, hy, eq_on_preconnected_of_stronglyZeroDimensional f.continuous
      (preconnected (open_quasi y)) (self y) hx⟩
  exact ⟨hf.bddAbove, hf.bddBelow⟩

end TopologyByExample.AbelianClopens
