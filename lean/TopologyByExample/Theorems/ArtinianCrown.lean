/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinChains
public import TopologyByExample.Theorems.ArtinianConstructions
import Mathlib.Tactic.TypeStar

/-!
# A compact extension pairing closed and isolated points

Each isolated point indexes a closed point above the entire original
space. A further point between these two records their correspondence.
In particular a homeomorphism cannot act on the closed points independently
of the isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

open MinChains (Marks)

/-- Place one closed point above the old space per isolated point,
together with a point linking it to that isolated point. -/
inductive TipPair (X : Type*) [TopologicalSpace X] where
  /-- A point in the original space. -/
  | old (x : X)
  /-- A point between a particular isolated point and its closed point. -/
  | link (i : Marks X)
  /-- A new closed point above every old point and one link. -/
  | tip (i : Marks X)

namespace TipPair

variable {X : Type*} [TopologicalSpace X]

/-- The underlying disjoint union. -/
def equivSum : TipPair X ≃ X ⊕ Marks X ⊕ Marks X where
  toFun
    | old x => .inl x
    | link i => .inr (.inl i)
    | tip i => .inr (.inr i)
  invFun := Sum.elim old (Sum.elim link tip)
  left_inv := by rintro (_ | _ | _) <;> rfl
  right_inv := by rintro (_ | (_ | _)) <;> rfl

instance [Infinite X] : Infinite (TipPair X) :=
  Infinite.of_injective old (fun _ _ h ↦ old.inj h)

instance : TopologicalSpace (TipPair X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    (∀ i, link i ∈ U → old i.val ∈ U) ∧
    (∀ i, tip i ∈ U → link i ∈ U) ∧ ∀ i x, tip i ∈ U → old x ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h g := ⟨h.1.inter g.1,
    fun i hi ↦ ⟨h.2.1 i hi.1, g.2.1 i hi.2⟩,
    fun i hi ↦ ⟨h.2.2.1 i hi.1, g.2.2.1 i hi.2⟩,
    fun i x hi ↦ ⟨h.2.2.2 i x hi.1, g.2.2.2 i x hi.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun _ hu ↦ (h _ hu).1
    · rintro i ⟨U, hu, hi⟩
      exact ⟨U, hu, (h _ hu).2.1 i hi⟩
    · rintro i ⟨U, hu, hi⟩
      exact ⟨U, hu, (h _ hu).2.2.1 i hi⟩
    rintro i x ⟨U, hu, hi⟩
    exact ⟨U, hu, (h _ hu).2.2.2 i x hi⟩

/-- The original space is open. -/
theorem old_open : IsOpenEmbedding (old : X → TipPair X) := by
  have hi : Function.Injective (old : X → TipPair X) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  exact ⟨by rwa [preimage_image_eq U hi], by simp, by simp, by simp⟩

/-- A link has exactly two points in its least neighbourhood. -/
theorem open_link (i : Marks X) : IsOpen ({old i.val, link i} : Set (TipPair X)) := by
  refine ⟨?_, ?_, by simp, by simp⟩
  · rw [show old ⁻¹' ({old i.val, link i} : Set (TipPair X)) = {i.val} by ext; simp]
    exact i.property
  simp

/-- The least neighbourhood of a tip. -/
def cone (i : Marks X) : Set (TipPair X) := range old ∪ {link i, tip i}

/-- The cone of a tip is open. -/
theorem open_cone (i : Marks X) : IsOpen (cone i) := by
  refine ⟨?_, fun j _ ↦ Or.inl (mem_range_self _), ?_, fun _ x _ ↦ Or.inl (mem_range_self _)⟩
  · rw [show old ⁻¹' cone i = univ by ext; simp [cone]]
    exact isOpen_univ
  simp [cone]

/-- Every tip is closed. -/
theorem closed_tip (i : Marks X) : IsClosed ({tip i} : Set (TipPair X)) := by
  apply isOpen_compl_iff.mp
  refine ⟨?_, by simp, by simp, by simp⟩
  rw [show old ⁻¹' ({tip i} : Set (TipPair X))ᶜ = univ by ext; simp]
  exact isOpen_univ

/-- A mark specialises to the associated link. -/
theorem to_link (i : Marks X) : old i.val ⤳ link i :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 i

/-- Each link specialises to its associated tip. -/
theorem to_tip (i : Marks X) : link i ⤳ tip i :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.1 i

/-- All old points specialise to every tip. -/
theorem across (x : X) (i : Marks X) : old x ⤳ tip i :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.2 i x

/-- A tip is above exactly one link. -/
theorem link_tip {i j : Marks X} (h : link i ⤳ tip j) : i = j := by
  simpa [cone] using h.mem_open (open_cone j) (by simp [cone])

/-- An old point below a link is its mark. -/
theorem below_link {x : X} {i : Marks X} (h : old x ⤳ link i) : x = i.val := by
  simpa using h.mem_open (open_link i) (by simp)

/-- Continuity can be tested on the old space and the indicated comparisons. -/
theorem continuous_of_parts {B : Type*} [TopologicalSpace B] {f : TipPair X → B}
    (hc : Continuous (f ∘ old)) (hl : ∀ i, f (old i.val) ⤳ f (link i))
    (ht : ∀ i, f (link i) ⤳ f (tip i)) (ha : ∀ x i, f (old x) ⤳ f (tip i)) :
    Continuous f :=
  continuous_def.mpr fun _ hu ↦ ⟨hu.preimage hc, fun i ↦ (hl i).mem_open hu,
    fun i ↦ (ht i).mem_open hu, fun i x ↦ (ha x i).mem_open hu⟩

instance [T0Space X] : T0Space (TipPair X) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  intro x y h
  cases x with
  | old x =>
    obtain ⟨z, rfl⟩ := h.specializes'.mem_open old_open.isOpen_range (mem_range_self x)
    exact congrArg old ((old_open.isEmbedding.isInducing.inseparable_iff.mp h).eq)
  | link i =>
    have hs := h.specializes'.mem_open (open_link i) (by simp)
    rcases hs with hs | hs
    · have he : y = old i.val := hs
      subst y
      obtain ⟨_, hh⟩ := h.specializes.mem_open old_open.isOpen_range (mem_range_self _)
      contradiction
    exact (show y = link i from hs).symm
  | tip i =>
    exact (show y = tip i from h.specializes.mem_closed (closed_tip i) (mem_singleton _)).symm

instance [ArtinianSpace X] : ArtinianSpace (TipPair X) := by
  have : Finite (Marks X) := MinChains.finite_marks
  let I := Marks X ⊕ Marks X
  let : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  have : ArtinianSpace I := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens I))
  let f : I → TipPair X := Sum.elim link tip
  refine ArtinianSpace.of_cover old_open.continuous
    (show Continuous f from continuous_of_discreteTopology) ?_
  rintro (x | i | i)
  · exact Or.inl (mem_range_self _)
  · exact Or.inr ⟨Sum.inl i, rfl⟩
  exact Or.inr ⟨Sum.inr i, rfl⟩

end TipPair

end TopologyByExample
