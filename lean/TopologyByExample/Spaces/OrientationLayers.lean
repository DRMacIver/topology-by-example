/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Orientations
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete subsets of the orientation space

Prescribing more outgoing arrows than the allowed number of extra
arrows isolates each vertex in the corresponding layer. At any given
vertex an unused target separates it from a small set of other vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrientationSpace

variable {α : Type*}

local notation "V" => OrientationSpace α

instance [Infinite α] : Infinite V := Infinite.of_injective plain (fun _ _ ↦ plain.inj)

/-- Each vertex has a neighbourhood that excludes all other vertices
carrying at most a fixed number of extra arrows. -/
theorem isolate_layer [Infinite α] (x : V) (n : ℕ) : ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ y ∈ U, (extra y).card ≤ n → y = x := by
  classical
  have hi := Set.infinite_univ (α := V) |>.sdiff (finite_singleton x)
  obtain ⟨s, hs, hc⟩ := hi.exists_subset_card_eq (n + 1)
  let t := s.image (Prod.mk x)
  refine ⟨cylinder t, isOpen_cylinder _, ?_, fun y hy hm ↦ ?_⟩
  · intro p hp
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hp
    exact Or.inl ⟨rfl, (hs hz).2⟩
  by_contra hne
  have hsub : t ⊆ extra y := by
    intro p hp
    refine (hy p hp).resolve_left fun h ↦ ?_
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hp
    exact hne h.1.symm
  have ht := (Finset.card_le_card hsub).trans hm
  rw [show t.card = s.card from Finset.card_image_of_injective _ (fun _ _ h ↦
    (Prod.mk.inj h).2), hc] at ht
  exact Nat.not_succ_le_self n ht

/-- A set with a uniform finite bound on its extra arrows is closed discrete. -/
theorem closed_discrete_of_bounded [Infinite α] {s : Set V} {n : ℕ}
    (h : ∀ x ∈ s, (extra x).card ≤ n) : IsClosed s ∧ IsDiscrete s := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    obtain ⟨U, ho, hu, hi⟩ := isolate_layer x n
    exact Filter.mem_of_superset (ho.mem_nhds hu) fun y hy hys ↦ hx (hi y hy (h y hys) ▸ hys)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨U, ho, hu, hi⟩ := isolate_layer x n
  exact ⟨U, ho, Subset.antisymm (fun y hy ↦ hi y hy.1 (h y hy.2))
    (singleton_subset_iff.mpr ⟨hu, hx⟩)⟩

/-- The plain vertices form a closed discrete copy of the set of names. -/
theorem plain_closed_discrete [Infinite α] :
    IsClosed (range (plain (α := α))) ∧ IsDiscrete (range (plain (α := α))) := by
  apply closed_discrete_of_bounded (n := 0)
  rintro _ ⟨a, rfl⟩
  simp [extra, raw, Consistent]

/-- Group the vertices by their number of extra arrows. -/
theorem sigmaClosedDiscrete [Infinite α] : SigmaClosedDiscreteSpace V :=
  ⟨fun n ↦ {x : V | (extra x).card ≤ n}, eq_univ_of_forall
    (fun x ↦ mem_iUnion.mpr ⟨(extra x).card, by exact Nat.le_refl _⟩),
    fun n ↦ closed_discrete_of_bounded (n := n) (fun _ h ↦ h)⟩

/-- The set of targets that occur in a countable collection of finite lists is countable. -/
theorem countableSetsClosed [Uncountable α] : CountableSetsClosed V := by
  constructor
  intro A ha
  have hc : (⋃ y ∈ A, Prod.snd '' (extra y : Set (V × V))).Countable :=
    ha.biUnion fun y _ ↦ (extra y).finite_toSet.countable.image _
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  have hi : Function.Injective (plain (α := α)) := fun _ _ ↦ plain.inj
  obtain ⟨a, ha⟩ := not_forall.mp (fun h ↦
    not_countable_univ (((hc.insert x).preimage hi).mono (fun a _ ↦ h a)))
  let z := plain a
  have hz : z ∉ insert x (⋃ y ∈ A, Prod.snd '' (extra y : Set (V × V))) := ha
  have hne : z ≠ x := fun h ↦ hz (Or.inl h)
  have hm : x ∈ cylinder {(x, z)} := by
    intro p hp
    rw [Finset.mem_singleton.mp hp]
    exact Or.inl ⟨rfl, hne⟩
  refine Filter.mem_of_superset ((isOpen_cylinder _).mem_nhds hm) fun y hy hya ↦ ?_
  rcases hy _ (Finset.mem_singleton_self _) with h | h
  · exact hx ((show y = x from h.1.symm) ▸ hya)
  exact hz (Or.inr (mem_iUnion₂.mpr ⟨y, hya, (x, z), h, rfl⟩))

end TopologyByExample.OrientationSpace
