/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianModelTests
import all TopologyByExample.Theorems.ArtinianModelTests
import Mathlib.Tactic.TypeStar

/-!
# Refining finite directed neighbourhood families

Include prescribed principal opens so that the associated section may be
required to fix their tips. Refining by the complements of the closures of
a finite set of points detects specialisation from those points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- A finite family of directed opens with a least neighbourhood of each
point, containing the principal opens at the marked points. -/
structure NeighbourhoodFamily (D : Set X) where
  /-- The finite collection of opens. -/
  sets : Set (Set X)
  /-- Finiteness of the collection. -/
  finite : sets.Finite
  /-- Each member is open, nonempty and ultraconnected. -/
  good : ∀ U ∈ sets, IsOpen U ∧ U.Nonempty ∧ UltraconnectedSpace U
  /-- Each point lies in a least member. -/
  least : ∀ x : X, ∃ U ∈ sets, x ∈ U ∧ ∀ V ∈ sets, x ∈ V → U ⊆ V
  /-- The principal opens at all marked points belong to the collection. -/
  marked : ∀ x ∈ D, nhdsKer {x} ∈ sets

namespace NeighbourhoodFamily

/-- Start with the finitely many principal neighbourhoods of marked points. -/
theorem exists_family [ArtinianSpace X] (hD : D.Finite) : Nonempty (NeighbourhoodFamily D) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have good (x : X) : IsOpen (nhdsKer {x}) ∧ (nhdsKer {x}).Nonempty ∧
      UltraconnectedSpace (nhdsKer {x}) := by
    have hx : x ∈ nhdsKer {x} := subset_nhdsKer rfl
    exact ⟨isOpen_nhdsKer, ⟨x, hx⟩, ultraconnectedSpace_iff_exists_specializes.mpr
      fun y z ↦ ⟨⟨x, hx⟩, (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp y.property),
        (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp z.property)⟩⟩
  obtain ⟨F, hf, hs, hg, hl⟩ := enlarge_directed_family
    (hD.image fun x ↦ nhdsKer {x}) (by rintro U ⟨x, -, rfl⟩; exact good x)
  exact ⟨F, hf, hg, hl, fun x hx ↦ hs ⟨x, hx, rfl⟩⟩

/-- On a refinement, membership in the neighbourhoods of a point detects
specialisation to it from any member of a given finite set. -/
theorem split [ArtinianSpace X] (F : NeighbourhoodFamily D) {B : Set X} (hb : B.Finite) :
    ∃ G : NeighbourhoodFamily D, F.sets ⊆ G.sets ∧
      ∀ x y, y ∈ B → (∀ U ∈ G.sets, x ∈ U → y ∈ U) → y ⤳ x := by
  let A (y : X) : Opens X := ⟨(closure {y})ᶜ, isClosed_closure.isOpen_compl⟩
  choose H hf hh hu using fun y ↦ finite_union_ultraconnected (A y)
  obtain ⟨G, hg, hs, hgood, hl⟩ := enlarge_directed_family
    (F.finite.union (hb.biUnion fun y _ ↦ hf y)) (by
      rintro U (hU | hU)
      · exact F.good _ hU
      obtain ⟨y, _, hy⟩ := mem_iUnion₂.mp hU
      exact hh y _ hy)
  have hsub : F.sets ⊆ G := subset_union_left.trans hs
  refine ⟨⟨G, hg, hgood, hl, fun x hx ↦ hsub (F.marked x hx)⟩, hsub, ?_⟩
  intro x y hy h
  by_contra hn
  have hx : x ∈ ⋃₀ H y := by
    rw [hu]
    exact fun hc ↦ hn (specializes_iff_mem_closure.mpr hc)
  obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
  have hy' := h U (hs (Or.inr (mem_iUnion₂.mpr ⟨y, hy, hU⟩))) hxU
  have hyU : y ∈ ⋃₀ H y := mem_sUnion.mpr ⟨U, hU, hy'⟩
  rw [hu] at hyU
  exact hyU (subset_closure rfl)

/-- A retraction associated to a neighbourhood family. -/
structure Realizes (F : NeighbourhoodFamily D) (r : C(X, X)) : Prop where
  /-- The retraction has finite image. -/
  finite : (range r).Finite
  /-- Its image is fixed. -/
  idem : ∀ x, r (r x) = r x
  /-- All marked points are fixed. -/
  fixes : ∀ x ∈ D, r x = x
  /-- Each member of the family is preserved. -/
  stays : ∀ U ∈ F.sets, ∀ x ∈ U, r x ∈ U
  /-- The preimages of principal opens at image points are ultraconnected. -/
  directed : ∀ x, UltraconnectedSpace {y | r y ⤳ r x}

/-- A finite retraction can be chosen to lie above all prescribed points
belonging to the same least neighbourhood. -/
theorem realizes [AlexandrovDiscrete X] [T0Space X] (F : NeighbourhoodFamily D)
    (hD : D.Finite) {B : Set X} (hb : B.Finite) :
    ∃ r : C(X, X), F.Realizes r ∧
      ∀ x y, y ∈ B → (∀ U ∈ F.sets, x ∈ U → y ∈ U) → y ⤳ r x := by
  have : Finite F.sets := F.finite
  let U (i : F.sets) := i.val
  have ho (i : F.sets) : IsOpen (U i) := (F.good _ i.property).1
  have hu (i : F.sets) : UltraconnectedSpace (U i) := (F.good _ i.property).2.2
  have hp (x : X) : ∃ i : F.sets, ∀ j : F.sets, x ∈ U j ↔ i ≤ j := by
    obtain ⟨V, hv, hx, hl⟩ := F.least x
    exact ⟨⟨V, hv⟩, fun j ↦ ⟨hl _ j.property, fun hij ↦ hij hx⟩⟩
  choose p hp using hp
  have hex (i : F.sets) : ∃ x : X, p x = i := by
    have := hu i
    obtain ⟨x, hx, hx'⟩ := test_point (U := U i) (F.good _ i.property).2.1 F.finite
      (fun _ hv ↦ (F.good _ hv).1)
    exact ⟨x, le_antisymm ((hp _ _).mp hx) (hx' _ (p x).property ((hp _ _).mpr le_rfl))⟩
  choose a ha using hex
  obtain ⟨s, hs, hm, -, hbound⟩ := section_above ho hu hp ha
    (C := fun i ↦ (D ∪ B) ∩ U i)
    (fun _ ↦ ((hD.union hb).inter_of_left _).isCompact) (fun _ ↦ inter_subset_right)
  have hc : Continuous (fun x ↦ s (p x)) :=
    continuous_def.mpr fun _ hv ↦ isOpen_iff_forall_specializes.mpr fun _ _ hxy hy ↦
      (hm _ _ (label_mono ho hp hxy)).mem_open hv hy
  let r : C(X, X) := ⟨fun x ↦ s (p x), hc⟩
  have stays : ∀ V ∈ F.sets, ∀ x ∈ V, r x ∈ V := by
    intro V hv x hx
    exact (hp _ ⟨V, hv⟩).mpr ((hs _).le.trans ((hp _ _).mp hx))
  refine ⟨r, ⟨(finite_range s).subset (by rintro _ ⟨x, rfl⟩; exact mem_range_self _),
    fun x ↦ congrArg s (hs (p x)), ?_, stays, ?_⟩, ?_⟩
  · intro x hx
    have h : r x ⤳ x :=
      mem_nhdsKer_singleton.mp (stays _ (F.marked x hx) x (subset_nhdsKer rfl))
    exact (h.antisymm (hbound (p x) x ⟨Or.inl hx, (hp _ _).mpr le_rfl⟩)).eq
  · intro x
    have heq : {y | r y ⤳ r x} = U (p x) := by
      ext y
      rw [mem_ofPred_eq, hp]
      change s (p y) ⤳ s (p x) ↔ p y ≤ p x
      exact ⟨fun hxy ↦ (hs _).ge.trans ((label_mono ho hp hxy).trans (hs _).le),
        hm _ _⟩
    rw [heq]
    exact hu _
  intro x y hy h
  exact hbound (p x) _ ⟨Or.inr hy, h _ (p x).property ((hp _ _).mpr le_rfl)⟩

end NeighbourhoodFamily

end TopologyByExample.ArtinianSpace
