/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Adjoining a point below a subset

Adjoin a point whose open neighbourhoods contain a prescribed subset.
Weak bases and Fréchet–Urysohn selection lift across this extension,
even when the new point lacks a countable neighbourhood base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UnderSet

variable {X : Type*}

/-- Old points and the new point below every member of `D`. -/
inductive Point (D : Set X)
  | old (x : X)
  | root

open Point

variable {D : Set X} [TopologicalSpace X]

/-- The old space is open, and a neighbourhood of the root must include all of D. -/
instance : TopologicalSpace (Point D) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (root ∈ U → D ⊆ old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ subset_univ _⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h ↦ subset_inter (hu.2 h.1) (hv.2 h.2)⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1
    rintro ⟨U, hu, hx⟩ _ hy
    exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2 hx hy⟩

theorem isOpen_iff {U : Set (Point D)} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ (root ∈ U → D ⊆ old ⁻¹' U) := Iff.rfl

theorem embedding : IsOpenEmbedding (old : X → Point D) := by
  have hi : Function.Injective (old : X → Point D) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  exact ⟨by rwa [preimage_image_eq U hi], by simp⟩

theorem raised {V : Set X} (hv : IsOpen V) (hs : D ⊆ V) :
    IsOpen (insert root (old '' V) : Set (Point D)) := by
  rw [isOpen_iff, show (old : X → Point D) ⁻¹' insert root (old '' V) = V by ext; simp]
  exact ⟨hv, fun _ ↦ hs⟩

theorem below {x : X} (hx : x ∈ D) : (old x : Point D) ⤳ root :=
  specializes_iff_forall_open.mpr fun _ hu hr ↦ hu.2 hr hx

open RadialMore

theorem weak [Weak X] : Weak (Point D) := by
  obtain ⟨B, hb, ha, ho⟩ := Weak.out (X := X)
  let C : Point D → ℕ → Set (Point D)
    | root, _ => insert root (old '' D)
    | old x, n => old '' B x n
  constructor
  refine ⟨C, ?_, ?_, ?_⟩
  · rintro (x | _) n
    · exact mem_image_of_mem old (hb x n)
    exact mem_insert _ _
  · rintro (x | _) i j hij
    · exact image_mono (ha x hij)
    exact Subset.rfl
  intro U
  constructor
  · rintro hu (x | _) hx
    · obtain ⟨n, hn⟩ := (ho _).mp hu.1 x hx
      exact ⟨n, image_subset_iff.mpr hn⟩
    exact ⟨0, insert_subset hx (image_subset_iff.mpr (hu.2 hx))⟩
  intro h
  constructor
  · apply (ho _).mpr
    intro x hx
    obtain ⟨n, hn⟩ := h (old x) hx
    exact ⟨n, image_subset_iff.mp hn⟩
  intro hr
  obtain ⟨_, hn⟩ := h root hr
  exact image_subset_iff.mp ((subset_insert _ _).trans hn)

theorem frechet [FrechetUrysohnSpace X] : FrechetUrysohnSpace (Point D) := by
  constructor
  intro S p hp
  have e := embedding (D := D)
  cases p with
  | old x =>
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (old ⁻¹' S) from
        e.isOpenMap.preimage_closure_subset_closure_preimage hp)
    exact ⟨fun n ↦ old (u n), hu, (e.continuous.tendsto x).comp ht⟩
  | root =>
    by_cases h : root ∈ S
    · exact ⟨fun _ ↦ root, fun _ ↦ h, tendsto_const_nhds⟩
    have hD : (D ∩ closure (old ⁻¹' S)).Nonempty := by
      by_contra hn
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hp _
        (raised isClosed_closure.isOpen_compl (fun x hx hx' ↦ hn ⟨x, hx, hx'⟩))
        (mem_insert _ _)
      rcases hz with rfl | ⟨x, hx, rfl⟩
      · exact h hz'
      exact hx (subset_closure hz')
    obtain ⟨x, hx, hc⟩ := hD
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hc
    exact ⟨fun n ↦ old (u n), hu, ((e.continuous.tendsto x).comp ht).mono_right (below hx)⟩

end TopologyByExample.UnderSet
