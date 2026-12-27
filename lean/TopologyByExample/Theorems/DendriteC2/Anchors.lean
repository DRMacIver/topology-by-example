/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Leaves
public import Mathlib.Order.Minimal

/-!
# Finite unions of arcs with outward extensions

Cover finitely many open conditions using arcs from a common point to
nonleaf anchors. In each selected direction, a maximal anchor admits
an outward arc still in the original region and meeting this union only
at the anchor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {p x y : X} {A V : Set X}

/-- A finite set of nonleaf anchors in a given open set, meeting each
of the specified open sets. -/
theorem anchors [ClosedEnds X] [Nontrivial X] (ho : IsOpen V)
    {S : Set (Set X)} (hs : S.Finite) (hu : ∀ U ∈ S, IsOpen U ∧ (V ∩ U).Nonempty) :
    ∃ A : Set X, A.Finite ∧ A ⊆ V ∧ (∀ a ∈ A, ¬ Leaf a) ∧ ∀ U ∈ S, (A ∩ U).Nonempty := by
  have : Finite S := hs
  choose a ha hne _ using fun U : S ↦
    ordinary (ho.inter (hu U U.property).1) (hu U U.property).2
  refine ⟨range a, finite_range a, ?_, ?_, fun U h ↦
    ⟨_, mem_range_self (⟨U, h⟩ : S), (ha ⟨U, h⟩).2⟩⟩
  · rintro _ ⟨i, rfl⟩
    exact (ha i).1
  · rintro _ ⟨i, rfl⟩
    exact hne i

/-- Union of arcs from a common point to an anchor set. -/
def fan (p : X) (A : Set X) := ⋃ a ∈ A, arcHull p a

/-- Every anchor belongs to the union. -/
theorem into_fan (p : X) (A : Set X) : A ⊆ fan p A :=
  fun a ha ↦ mem_iUnion₂.mpr ⟨a, ha, right_mem_arcHull _ _⟩

variable [Tree X]

/-- Compactness of the finite union. -/
theorem fan_compact (p : X) (ha : A.Finite) : IsCompact (fan p A) :=
  ha.isCompact_biUnion fun a _ ↦ arc_compact p a

/-- Connectedness via the common point. -/
theorem fan_connected (p : X) (ha : A.Nonempty) : IsConnected (fan p A) := by
  refine ⟨ha.mono (into_fan p A), isPreconnected_of_forall p ?_⟩
  intro y hy
  obtain ⟨a, h, hy⟩ := mem_iUnion₂.mp hy
  exact ⟨arcHull p a, fun _ hh ↦ mem_iUnion₂.mpr ⟨a, h, hh⟩,
    left_mem_arcHull _ _, hy,
    (arc_connected _ _).isPreconnected⟩

omit [Tree X] in
/-- Connected sets containing the root and anchors contain the union. -/
theorem fan_subset (hp : p ∈ V) (hv : IsPreconnected V) (ha : A ⊆ V) : fan p A ⊆ V :=
  iUnion₂_subset fun _ h ↦ arcHull_subset hv hp (ha h)

/-- In a direction containing anchors, choose one maximal in the rooted order. -/
theorem last_anchor (ha : A.Finite) (hx : (A ∩ side p x).Nonempty) :
    ∃ a ∈ A ∩ side p x, ∀ d ∈ A, a ∈ arcHull p d → d = a := by
  obtain ⟨a, h, hm⟩ := (ha.inter_of_left _).exists_maximalFor (arcHull p) _ hx
  refine ⟨a, h, fun d hd had ↦ ?_⟩
  have hd' := forward had (side_ne h.2)
  rw [← side_eq h.2] at hd'
  have sub : arcHull p a ⊆ arcHull p d := subarc (left_mem_arcHull _ _) had
  exact above_antisymm (hm (show d ∈ A ∩ side p x from ⟨hd, hd'⟩) sub
    (right_mem_arcHull _ _)) had

/-- An outward arc at the last anchor within an open connected set.
It stays entirely within the chosen direction and reaches outside the fan. -/
theorem outward (ho : IsOpen V) (hv : IsPreconnected V)
    (ha : A.Finite) (hs : A ⊆ V) (hl : ∀ a ∈ A, ¬ Leaf a)
    (hx : (A ∩ side p x).Nonempty) :
    ∃ g : unitInterval → X, IsEmbedding g ∧ (∀ t, g t ∈ V) ∧
      (∀ t, g t ∈ fan p A ↔ t = 0) ∧ range g ⊆ side p x := by
  obtain ⟨a, h, hm⟩ := last_anchor ha hx
  have hap := side_ne h.2
  obtain ⟨e, he, hae⟩ := exists_leaf p a
  have hne : e ≠ a := fun h' ↦ hl a h.1 (h' ▸ he)
  obtain ⟨b, hb, hbe⟩ := mem_closure_iff.mp (side_closure hne) V ho (hs h.1)
  obtain ⟨g, hg, hg₀, -, hr⟩ := parametrize (side_ne hbe).symm
  have hab := separates hae hbe
  have after (z) (hz : z ∈ arcHull a b) : a ∈ arcHull p z := by
    by_cases he : z = a
    · exact he.symm ▸ right_mem_arcHull p a
    · exact separates hab (side_swap (forward hz he))
  have hg' (t) : g t ∈ arcHull a b := hr.subset (mem_range_self t)
  refine ⟨g, hg, fun t ↦ arcHull_subset hv (hs h.1) hb (hg' t), ?_, ?_⟩
  · intro t
    constructor
    · intro ht
      obtain ⟨d, hd, ht⟩ := mem_iUnion₂.mp ht
      have hw := after _ (hg' t)
      have hd' := hm d hd (subarc (left_mem_arcHull p d) ht hw)
      subst d
      exact hg.injective ((above_antisymm ht hw).trans hg₀.symm)
    · rintro rfl
      rw [hg₀]
      exact into_fan p A h.1
  · rw [side_eq h.2]
    exact fun z hz ↦ forward (after z (hr.subset hz)) hap

end TopologyByExample.DendriteC2
