/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle056
public import TopologyByExample.Theorems.DendriteBranchExtensions

/-!
# Arcs and directions in dendrites

The intrinsic arc between two points lies in every connected set containing
them. Directions at a point are the components after puncturing there.
We collect the relations between these descriptions of betweenness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

/-- The consequences of the dendrite axioms used for arc arguments. -/
class Tree (X : Type*) [TopologicalSpace X] : Prop extends CompactSpace X, T2Space X,
    ConnectedSpace X, LocallyPathConnectedSpace X, InjectivelyPathConnectedSpace X where
  /-- There is no simple closed curve. -/
  noCircle : NoSimpleClosedCurve X

variable {X : Type*} [TopologicalSpace X] {a b c p q x y : X}

/-- A dendrite supplies all the arc hypotheses. -/
theorem tree_of_dendrite (h : DendriteSpace X) : Tree X := by
  obtain ⟨hc, hm, hp, hl, hn⟩ := h
  let _ := metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  exact {noCircle := hn}

/-- A leaf never lies strictly between two points. -/
def Leaf (p : X) : Prop := ∀ x y : X, p ∈ arcHull x y → p = x ∨ p = y

/-- The direction of x from p, empty when x equals p. -/
def side (p x : X) := connectedComponentIn ({p}ᶜ : Set X) x

/-- The branch points are those with at least three directions. -/
def branches (X : Type*) [TopologicalSpace X] : Set X :=
  {p | ∃ z : Fin 3 → X, (∀ i, z i ≠ p) ∧ Pairwise fun i j ↦ p ∈ arcHull (z i) (z j)}

/-- The open part away from the accumulation and occurrence of branching. -/
def regular (X : Type*) [TopologicalSpace X] := (closure (branches X))ᶜ

/-- Dendrite arc hypotheses with the additional closedness of the leaf set. -/
class ClosedEnds (X : Type*) [TopologicalSpace X] : Prop extends Tree X where
  /-- The leaf set is closed. -/
  closed : IsClosed {x : X | Leaf x}

/-- The puncture is missing from every direction. -/
theorem side_ne (h : y ∈ side p x) : y ≠ p :=
  connectedComponentIn_subset _ _ h

/-- A point lies in its own direction. -/
theorem side_self (h : x ≠ p) : x ∈ side p x := mem_connectedComponentIn h

/-- Two points in one direction give the same direction. -/
theorem side_eq (h : y ∈ side p x) : side p x = side p y := connectedComponentIn_eq h

/-- The direction lies in the complement of the puncture. -/
theorem side_preconnected (p x : X) : IsPreconnected (side p x) :=
  isPreconnected_connectedComponentIn

variable [Tree X]

/-- Directions are open. -/
theorem side_open (p x : X) : IsOpen (side p x) :=
  isClosed_singleton.isOpen_compl.connectedComponentIn

/-- Every nonempty direction accumulates at its puncture. -/
theorem side_closure (h : x ≠ p) : p ∈ closure (side p x) :=
  puncture_mem_closure_component p ⟨x, h⟩

/-- Compactness of each intrinsic arc. -/
theorem arc_compact (x y : X) : IsCompact (arcHull x y) :=
  isCompact_arcHull Tree.noCircle x y

/-- Connectedness of each intrinsic arc. -/
theorem arc_connected (x y : X) : IsConnected (arcHull x y) :=
  ⟨⟨x, left_mem_arcHull x y⟩, isPreconnected_arcHull Tree.noCircle x y⟩

/-- Each nondegenerate intrinsic arc has an interval parametrization. -/
theorem parametrize (hne : x ≠ y) :
    ∃ e : unitInterval → X, IsEmbedding e ∧ e 0 = x ∧ e 1 = y ∧ range e = arcHull x y := by
  obtain ⟨e, he⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hne
  exact ⟨e, (e.continuous.isClosedEmbedding he).isEmbedding, e.source, e.target,
    range_eq_arcHull Tree.noCircle e he⟩

/-- The arc through a middle point contains the direct arc. -/
theorem arc_via (x y z : X) : arcHull x z ⊆ arcHull x y ∪ arcHull y z :=
  arcHull_triangle_subset Tree.noCircle x y z

/-- Arcs whose endpoints lie in a given arc are contained in it. -/
theorem subarc (hx : x ∈ arcHull a b) (hy : y ∈ arcHull a b) :
    arcHull x y ⊆ arcHull a b := arcHull_subset_arcHull Tree.noCircle hx hy

/-- Direction membership is equivalent to avoiding the puncture on the joining arc. -/
theorem side_iff : y ∈ side p x ↔ p ∉ arcHull x y := by
  constructor
  · intro hy hp
    have hx : x ≠ p := fun h ↦ by
      subst x
      exact (connectedComponentIn_eq_empty (show p ∉ ({p}ᶜ : Set X) from fun e ↦ e rfl)
        ▸ (show y ∈ connectedComponentIn ({p}ᶜ : Set X) p from hy) : y ∈ (∅ : Set X))
    exact side_ne (arcHull_subset (side_preconnected p x) (side_self hx) hy hp) rfl
  · intro h
    have hs : arcHull x y ⊆ {p}ᶜ := fun z hz he ↦ h ((show z = p from he) ▸ hz)
    exact (arc_connected x y).isPreconnected.subset_connectedComponentIn
      (left_mem_arcHull x y) hs (right_mem_arcHull x y)

/-- Membership in the same direction is symmetric. -/
theorem side_swap (h : y ∈ side p x) : x ∈ side p y :=
  side_iff.mpr (by rw [arcHull_comm]; exact side_iff.mp h)

/-- The two sides at an interior point are disjoint. -/
theorem side_disjoint (h : p ∈ arcHull x y) : Disjoint (side p x) (side p y) := by
  apply disjoint_left.mpr
  intro z hx hy
  exact side_iff.mp ((side_eq hx).symm ▸ (side_swap hy) : y ∈ side p x) h

/-- Initial and final subarcs meet only at their common point. -/
theorem first_last (h : p ∈ arcHull x y) (ha : a ∈ arcHull x p)
    (hb : a ∈ arcHull p y) : a = p := by
  by_cases he : x = y
  · subst y
    rw [arcHull_self, mem_singleton_iff] at h
    subst p
    rwa [arcHull_self, mem_singleton_iff] at ha
  obtain ⟨e, hf, h₀, h₁, hr⟩ := parametrize he
  obtain ⟨t, rfl⟩ := hr.symm ▸ h
  obtain ⟨u, hu, hu'⟩ := arcHull_subset
    (isPreconnected_Iic.image e hf.continuous.continuousOn)
    ⟨0, bot_le, h₀⟩ ⟨t, le_rfl, rfl⟩ ha
  obtain ⟨v, hv, hv'⟩ := arcHull_subset
    (isPreconnected_Ici.image e hf.continuous.continuousOn)
    ⟨t, le_rfl, rfl⟩ ⟨1, t.property.2, h₁⟩ hb
  have huv := hf.injective (hu'.trans hv'.symm)
  exact hu'.symm.trans (congrArg e (le_antisymm hu (huv.symm ▸ hv)))

/-- A nondegenerate arc has an interior point. -/
theorem exists_between (h : x ≠ y) : ∃ p ∈ arcHull x y, p ≠ x ∧ p ≠ y := by
  obtain ⟨e, hf, h₀, h₁, hr⟩ := parametrize h
  obtain ⟨t, ht, ht'⟩ := _root_.exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  exact ⟨e t, hr ▸ mem_range_self _, fun e' ↦ ht.ne' (hf.injective (e'.trans h₀.symm)),
    fun e' ↦ ht'.ne (hf.injective (e'.trans h₁.symm))⟩

/-- The intrinsic definition of a leaf agrees with the arc definition. -/
theorem leaf_iff : Leaf p ↔
    ∀ e : unitInterval → X, IsEmbedding e → ∀ t, e t = p → t = 0 ∨ t = 1 := by
  constructor
  · intro hp e he t ht
    let g : Path (e 0) (e 1) := ⟨⟨e, he.continuous⟩, rfl, rfl⟩
    have h : p ∈ arcHull (e 0) (e 1) := by
      rw [← range_eq_arcHull Tree.noCircle g (show Injective g from he.injective)]
      exact ⟨t, ht⟩
    exact (hp _ _ h).imp (fun h ↦ he.injective (ht.trans h))
      (fun h ↦ he.injective (ht.trans h))
  · intro h x y hp
    by_cases hxy : x = y
    · subst y
      exact Or.inl (by rwa [arcHull_self, mem_singleton_iff] at hp)
    obtain ⟨e, he, h₀, h₁, hr⟩ := parametrize hxy
    obtain ⟨t, ht⟩ := hr.symm ▸ hp
    exact (h e he t ht).imp (fun h ↦ ht.symm.trans ((congrArg e h).trans h₀))
      (fun h ↦ ht.symm.trans ((congrArg e h).trans h₁))

end TopologyByExample.DendriteC2
