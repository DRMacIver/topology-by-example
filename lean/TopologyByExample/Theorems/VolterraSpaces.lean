/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Almost P-spaces and the Volterra properties

The Volterra properties test pairs of dense Gδ sets. In an almost P-space
each dense Gδ set has dense interior. No separation assumptions are made
in any of the definitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every nonempty Gδ set has nonempty interior. -/
def AlmostPSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsGδ A → A.Nonempty → (interior A).Nonempty

/-- Any two dense Gδ sets have dense intersection. -/
def VolterraSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, Dense A → IsGδ A → Dense B → IsGδ B → Dense (A ∩ B)

/-- Any two dense Gδ sets meet. In particular, the space must be nonempty. -/
def WeaklyVolterraSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, Dense A → IsGδ A → Dense B → IsGδ B → (A ∩ B).Nonempty

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace AlmostPSpace

/-- A Gδ set meeting an open image has interior if the source is almost P. -/
theorem interior_of_mem_image {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f)
    (h : AlmostPSpace X) {A : Set Y} (ha : IsGδ A) {x : X} (hx : f x ∈ A) :
    (interior A).Nonempty := by
  have hn := h _ (ha.preimage hc) ⟨x, hx⟩
  rw [← ho.preimage_interior_eq_interior_preimage hc] at hn
  obtain ⟨z, hz⟩ := hn
  exact ⟨f z, hz⟩

/-- A continuous open surjection preserves the almost P property. -/
theorem map {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f) (hs : Function.Surjective f)
    (h : AlmostPSpace X) : AlmostPSpace Y := by
  intro A ha hn
  obtain ⟨y, hy⟩ := hn
  obtain ⟨x, rfl⟩ := hs y
  exact h.interior_of_mem_image hc ho ha hy

/-- The almost P property is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : AlmostPSpace X ↔ AlmostPSpace Y :=
  ⟨map e.continuous e.isOpenMap e.surjective, map e.symm.continuous e.symm.isOpenMap
    e.symm.surjective⟩

/-- Every P-space is an almost P-space. -/
theorem of_pSpace [PSpace X] : AlmostPSpace X := fun _ ha hn ↦ by
  rwa [(isOpen_of_isGδ ha).interior_eq]

/-- Each Gδ set is contained in the closure of its interior. -/
theorem subset_closure_interior (h : AlmostPSpace X) {A : Set X} (ha : IsGδ A) :
    A ⊆ closure (interior A) := by
  intro x hx
  refine mem_closure_iff.mpr fun U hu hux ↦ ?_
  have hn := h _ (hu.isGδ.inter ha) ⟨x, hux, hx⟩
  rwa [interior_inter, hu.interior_eq] at hn

/-- Every dense Gδ contains a dense open subset in an almost P-space. -/
theorem dense_interior (h : AlmostPSpace X) {A : Set X} (ha : IsGδ A) (hd : Dense A) :
    Dense (interior A) :=
  fun x ↦ closure_minimal (h.subset_closure_interior ha) isClosed_closure (hd x)

/-- The almost P property implies the Volterra property. -/
theorem volterra (h : AlmostPSpace X) : VolterraSpace X := fun _ _ da ga db _ ↦
  ((h.dense_interior ga da).inter_of_isOpen_left db isOpen_interior).mono
    (inter_subset_inter_left _ interior_subset)

/-- All Gδ points are isolated. -/
theorem discrete (h : AlmostPSpace X) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨y, hy⟩ := h _ (hg x) (singleton_nonempty x)
  obtain rfl : y = x := interior_subset hy
  exact subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hy)

/-- A dense set whose complement is Gδ cannot omit a point. -/
theorem eq_univ_of_dense (h : AlmostPSpace X) {A : Set X} (ha : Dense A) (hg : IsGδ Aᶜ) :
    A = univ := by
  by_contra he
  exact (h _ hg (nonempty_compl.mpr he)).ne_empty ha.interior_compl

/-- A separable T₁ almost P-space is countable. -/
theorem countable [T1Space X] [TopologicalSpace.SeparableSpace X] (h : AlmostPSpace X) :
    Countable X := by
  obtain ⟨D, hc, hd⟩ := TopologicalSpace.exists_countable_dense X
  have hg : IsGδ Dᶜ := by
    rw [show Dᶜ = ⋂ x ∈ D, ({x} : Set X)ᶜ from by ext; simp; grind]
    exact IsGδ.biInter_of_isOpen hc fun _ _ ↦ isClosed_singleton.isOpen_compl
  rw [h.eq_univ_of_dense hd hg] at hc
  exact countable_univ_iff.mp hc

end AlmostPSpace

namespace VolterraSpace

/-- A continuous open map with dense range preserves the Volterra property. -/
theorem map {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f) (hd : DenseRange f)
    (h : VolterraSpace X) : VolterraSpace Y := by
  intro A B da ga db gb
  have hi := h _ _ (da.preimage ho) (ga.preimage hc) (db.preimage ho) (gb.preimage hc)
  exact hd.dense_of_mapsTo hc hi fun _ hx ↦ hx

/-- Homeomorphisms preserve the Volterra property. -/
theorem invariant (e : X ≃ₜ Y) : VolterraSpace X ↔ VolterraSpace Y :=
  ⟨map e.continuous e.isOpenMap e.surjective.denseRange,
    map e.symm.continuous e.symm.isOpenMap e.symm.surjective.denseRange⟩

/-- In a Baire space the intersection of two dense Gδ sets is residual, hence dense. -/
theorem of_baire [BaireSpace X] : VolterraSpace X := fun _ _ da ga db gb ↦
  dense_of_mem_residual (inter_mem (residual_of_dense_Gδ ga da) (residual_of_dense_Gδ gb db))

/-- Every submaximal space is Volterra. -/
theorem of_submaximal (h : SubmaximalSpace X) : VolterraSpace X := fun _ _ da _ db _ ↦
  da.inter_of_isOpen_left db (h _ da)

/-- In a nonempty space the Volterra property gives the weak Volterra property. -/
theorem weakly [Nonempty X] (h : VolterraSpace X) : WeaklyVolterraSpace X :=
  fun A B da ga db gb ↦ (h A B da ga db gb).nonempty

end VolterraSpace

namespace WeaklyVolterraSpace

/-- The weak Volterra property passes along continuous open maps. -/
theorem map {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f) (h : WeaklyVolterraSpace X) :
    WeaklyVolterraSpace Y := by
  intro A B da ga db gb
  obtain ⟨x, hx⟩ := h _ _ (da.preimage ho) (ga.preimage hc) (db.preimage ho) (gb.preimage hc)
  exact ⟨f x, hx⟩

/-- Homeomorphisms preserve the weak Volterra property. -/
theorem invariant (e : X ≃ₜ Y) : WeaklyVolterraSpace X ↔ WeaklyVolterraSpace Y :=
  ⟨map e.continuous e.isOpenMap, map e.symm.continuous e.symm.isOpenMap⟩

/-- The empty space fails the weak Volterra property. -/
theorem not_empty (h : WeaklyVolterraSpace X) : ¬ IsEmpty X := by
  obtain ⟨x, _⟩ := h _ _ dense_univ isOpen_univ.isGδ dense_univ isOpen_univ.isGδ
  exact fun he ↦ he.false x

/-- Any isolated point lies in the intersection of all dense sets. -/
theorem of_isolated [h : HasIsolatedPoint X] : WeaklyVolterraSpace X := by
  obtain ⟨x, hx⟩ := h
  exact fun _ _ da _ db _ ↦ ⟨x, da.mem_of_isOpen_singleton hx, db.mem_of_isOpen_singleton hx⟩

/-- A space of second category is weakly Volterra. -/
theorem of_secondCategory (h : ¬ IsMeagre (univ : Set X)) : WeaklyVolterraSpace X := by
  intro A B da ga db gb
  by_contra he
  apply h
  rw [IsMeagre, compl_univ, ← not_nonempty_iff_eq_empty.mp he]
  exact inter_mem (residual_of_dense_Gδ ga da) (residual_of_dense_Gδ gb db)

/-- In a countable T₁ space every set is Gδ, so disjoint dense sets are impossible. -/
theorem not_resolvable [T1Space X] [Countable X] (h : WeaklyVolterraSpace X) :
    ¬ ResolvableSpace X := by
  have hg (A : Set X) : IsGδ A := by
    rw [show A = ⋂ x ∈ Aᶜ, ({x} : Set X)ᶜ from by ext; simp; grind]
    exact IsGδ.biInter_of_isOpen (to_countable _) fun _ _ ↦ isClosed_singleton.isOpen_compl
  rintro ⟨A, B, da, db, hab⟩
  exact (h A B da (hg A) db (hg B)).ne_empty (disjoint_iff_inter_eq_empty.mp hab)

end WeaklyVolterraSpace

end TopologyByExample
