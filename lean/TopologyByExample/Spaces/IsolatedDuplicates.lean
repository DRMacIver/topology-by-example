/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle011
public import TopologyByExample.Theorems.Compactness

/-!
# Isolated duplicates of the Hofmann–Lawson space

Adjoining countably many isolated copies over each point makes the
space semiregular. A finite selection covering a part of the base
also covers all but finitely many copies above that part. This is
enough to preserve core-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IsolatedDuplicates

/-- Original points and isolated copies. -/
inductive Point (X : Type)
  /-- A point of the base. -/
  | base (x : X)
  /-- An isolated copy of a point of the base. -/
  | dot (a : X × ℕ)

open Point

variable {X : Type} [TopologicalSpace X]

/-- Over each member of U include all its copies except those listed in F. -/
def basic (U : Set X) (F : Set (X × ℕ)) : Set (Point X) := {p | match p with
  | base x => x ∈ U
  | dot a => a.1 ∈ U ∧ a ∉ F}

instance : TopologicalSpace (Point X) where
  IsOpen A := ∀ x, base x ∈ A →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ F : Set (X × ℕ), F.Finite ∧ basic U F ⊆ A
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, ∅, finite_empty, subset_univ _⟩
  isOpen_inter _ _ h g x hx := by
    obtain ⟨U, hu, hxU, F, hf, hs⟩ := h x hx.1
    obtain ⟨V, hv, hxV, E, he, ht⟩ := g x hx.2
    refine ⟨U ∩ V, hu.inter hv, ⟨hxU, hxV⟩, F ∪ E, hf.union he, ?_⟩
    rintro (y | a) hy
    · exact ⟨hs (show base y ∈ basic U F from hy.1), ht (show base y ∈ basic V E from hy.2)⟩
    exact ⟨hs (show dot a ∈ basic U F from ⟨hy.1.1, fun b ↦ hy.2 (.inl b)⟩),
      ht (show dot a ∈ basic V E from ⟨hy.1.2, fun b ↦ hy.2 (.inr b)⟩)⟩
  isOpen_sUnion S h x := by
    rintro ⟨A, ha, hx⟩
    obtain ⟨U, hu, hU, F, hf, hs⟩ := h A ha x hx
    exact ⟨U, hu, hU, F, hf, hs.trans (subset_sUnion_of_mem ha)⟩

private theorem basic_open {U : Set X} (h : IsOpen U) {F : Set (X × ℕ)} (hf : F.Finite) :
    IsOpen (basic U F) :=
  fun _ hx ↦ ⟨U, h, hx, F, hf, Subset.rfl⟩

private theorem isolated (a : X × ℕ) : IsOpen ({dot a} : Set (Point X)) :=
  fun _ h ↦ by cases h

private theorem clopen_dot (a : X × ℕ) : IsClopen ({dot a} : Set (Point X)) := by
  refine ⟨isOpen_compl_iff.mp ?_, isolated _⟩
  rw [show ({dot a} : Set (Point X))ᶜ = basic univ {a} by
    ext p
    cases p <;> simp [basic]]
  exact basic_open isOpen_univ (finite_singleton _)

private theorem basic_regular {U : Set X} (hu : IsOpen U) {F : Set (X × ℕ)} (hf : F.Finite) :
    IsRegularOpen (basic U F) := by
  have aux {a : X × ℕ} (ha : dot a ∈ closure (basic U F)) : dot a ∈ basic U F := by
    obtain ⟨z, hz, h⟩ := mem_closure_iff.mp ha _ (isolated a) rfl
    exact (show z = dot a from hz) ▸ h
  refine Subset.antisymm ?_ (basic_open hu hf).subset_interior_closure
  rintro (x | a) h
  · obtain ⟨V, _, hv, E, he, hs⟩ :=
      (show IsOpen (interior (closure (basic U F))) from isOpen_interior) _ h
    obtain ⟨i, hi⟩ := (he.image Prod.snd).exists_notMem
    have hd : dot (x, i) ∈ basic V E := ⟨hv, fun ha ↦ hi ⟨_, ha, rfl⟩⟩
    exact (aux (interior_subset (hs hd))).1
  exact aux (interior_subset h)

instance : SemiregularSpace (Point X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ (show IsRegularOpen _ from h).isOpen) ?_⟩
  rintro (x | a) A hx hA
  · obtain ⟨U, hu, hxU, F, hf, hs⟩ := hA x hx
    exact ⟨_, basic_regular hu hf, hxU, hs⟩
  exact ⟨_, IsClopen.isRegularOpen (clopen_dot a), rfl, singleton_subset_iff.mpr hx⟩

private theorem way_below {V U : Set X} (h : WayBelowOpen V U) (F : Set (X × ℕ))
    {A : Set (Point X)} (ha : basic U F ⊆ A) : WayBelowOpen (basic V F) A := by
  classical
  have hsub : basic V F ⊆ A := by
    rintro (x | a) hx
    · exact ha (show base x ∈ basic U F from h.1 hx)
    exact ha (show dot a ∈ basic U F from ⟨h.1 hx.1, hx.2⟩)
  refine ⟨hsub, ?_⟩
  intro C ho hc
  have aux (x : U) : ∃ W ∈ C, ∃ O : Set X, IsOpen O ∧ x.val ∈ O ∧
      ∃ E : Set (X × ℕ), E.Finite ∧ basic O E ⊆ W := by
    obtain ⟨W, hw, hx⟩ := hc (ha (show base x.val ∈ basic U F from x.property))
    exact ⟨W, hw, ho W hw _ hx⟩
  choose W hw O hO hx E he hs using aux
  have hcov : U ⊆ ⋃₀ range O := fun x hu ↦ ⟨_, mem_range_self ⟨x, hu⟩, hx _⟩
  obtain ⟨B, hb, hf, hV⟩ := h.2 (range O) (forall_mem_range.mpr hO) hcov
  have : Finite B := hf.to_subtype
  choose i hi using fun b : B ↦ hb b.property
  let S := ⋃ b : B, E (i b)
  have hS : S.Finite := finite_iUnion fun b ↦ he (i b)
  have hrest : (basic V F \ ⋃ b : B, W (i b)) ⊆ dot '' S := by
    rintro (x | a) ⟨hp, hm⟩
    · obtain ⟨b, hB, hxb⟩ := hV hp
      let z : B := ⟨b, hB⟩
      have hv : x ∈ O (i z) := by rw [hi]; exact hxb
      have hmz : base x ∈ basic (O (i z)) (E (i z)) := hv
      exact (hm (mem_iUnion.mpr ⟨z, hs _ hmz⟩)).elim
    obtain ⟨b, hB, hab⟩ := hV hp.1
    let z : B := ⟨b, hB⟩
    have hv : a.1 ∈ O (i z) := by rw [hi]; exact hab
    have hE : a ∈ E (i z) := by
      by_contra hn
      have hmz : dot a ∈ basic (O (i z)) (E (i z)) := ⟨hv, hn⟩
      exact hm (mem_iUnion.mpr ⟨z, hs _ hmz⟩)
    exact ⟨a, mem_iUnion.mpr ⟨z, hE⟩, rfl⟩
  obtain ⟨D, hd, hD, hr⟩ := ((hS.image dot).subset hrest).isCompact.elim_finite_subcover_image
    (c := id) ho (show basic V F \ ⋃ b : B, W (i b) ⊆ ⋃ O ∈ C, id O by
      simp only [id_eq, ← sUnion_eq_biUnion]
      exact sdiff_subset.trans (hsub.trans hc))
  refine ⟨range (fun b ↦ W (i b)) ∪ D, union_subset (forall_mem_range.mpr fun _ ↦ hw _) hd,
    (finite_range _).union hD, fun p hp ↦ ?_⟩
  by_cases hm : p ∈ ⋃ b : B, W (i b)
  · obtain ⟨b, hb⟩ := mem_iUnion.mp hm
    exact ⟨_, .inl (mem_range_self b), hb⟩
  obtain ⟨d, hD, hpd⟩ := mem_iUnion₂.mp (hr ⟨hp, hm⟩)
  exact ⟨_, .inr hD, hpd⟩

instance [CoreCompactSpace X] : CoreCompactSpace (Point X) where
  exists_wayBelowOpen A ho p hp := by
    cases p with
    | base x =>
      obtain ⟨U, hu, hx, F, hf, hs⟩ := ho x hp
      obtain ⟨V, hv, hxV, h⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x hx
      exact ⟨_, basic_open hv hf, hxV, way_below h F hs⟩
    | dot a =>
      refine ⟨_, isolated a, rfl, singleton_subset_iff.mpr hp, fun C _ hc ↦ ?_⟩
      obtain ⟨U, hu, hx⟩ := hc hp
      exact ⟨{U}, singleton_subset_iff.mpr hu, finite_singleton _,
        singleton_subset_iff.mpr ⟨U, rfl, hx⟩⟩

/-- The base is a closed subspace. -/
theorem closedEmbedding_base : IsClosedEmbedding (base (X := X)) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap _ (fun _ _ h ↦ base.inj h)
  · intro A ha
    apply isOpen_compl_iff.mp
    intro x hx
    refine ⟨Aᶜ, ha.isOpen_compl, fun h ↦ hx (mem_image_of_mem _ h), ∅, finite_empty, ?_⟩
    rintro _ h ⟨y, hy, rfl⟩
    exact h hy
  apply continuous_def.mpr
  intro A ha
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨U, hu, hxu, F, _, hs⟩ := ha x hx
  exact ⟨U, fun y hy ↦ hs (show base y ∈ basic U F from hy), hu, hxu⟩

/-- The isolated duplicates of the Hofmann–Lawson space. -/
abbrev Space := Point HofmannLawsonSpace

instance [Nonempty X] : Nontrivial (Point X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨base x, dot (x, 0), by simp⟩

/-- A compact neighbourhood at every point would make the closed,
second-countable base σ-compact. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace Space := by
  intro h
  have : WeaklyLocallyCompactSpace HofmannLawsonSpace :=
    closedEmbedding_base.weaklyLocallyCompactSpace
  exact SatV1.hofmannLawson_not_sigmaCompactSpace
    sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

end TopologyByExample.IsolatedDuplicates
