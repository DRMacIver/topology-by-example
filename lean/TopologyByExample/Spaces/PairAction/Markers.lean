/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAction.Action
public import Mathlib.Data.Finset.Range

/-!
# Finite sets labelling the vertices

Fix six roots as anchors. Each remaining point x receives a finite set
consisting of the anchors, x and a collection of auxiliary roots. Give
different points different numbers of auxiliary roots. The sizes of the
maximal sets recover the labels, even after taking all translates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PairAction

/-- Six distinguished roots. -/
def anchors : Finset X := (Finset.range 6).image root

/-- There are six anchors. -/
theorem card_anchors : anchors.card = 6 := by
  have hi : Injective root := fun _ _ h ↦ congrArg Prod.fst h
  rw [anchors, Finset.card_image_of_injective _ hi, Finset.card_range]

/-- Labels for the remaining points. -/
abbrev Label := {x : X // x ∉ anchors}

/-- Select an injective numbering that dominates the level. -/
theorem numbering : ∃ r : Label → ℕ, Injective r ∧ ∀ x, 7 ≤ r x ∧ Old (r x) x.val := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Label
  choose f hf using old_some
  refine ⟨fun x ↦ Nat.pair (max 7 (f x.val)) (e x),
    fun _ _ h ↦ he (Nat.pair_eq_pair.mp h).2, fun x ↦ ?_⟩
  have h := Nat.left_le_pair (max 7 (f x.val)) (e x)
  exact ⟨(le_max_left _ _).trans h, (hf x.val).mono ((le_max_right _ _).trans h)⟩

/-- The number of auxiliary roots for a given point. -/
def rank : Label → ℕ := numbering.choose

/-- Different labels receive different ranks. -/
theorem rank_injective : Injective rank := numbering.choose_spec.1

/-- Every rank is large enough to allow several auxiliary roots. -/
theorem rank_ge (x : Label) : 7 ≤ rank x := (numbering.choose_spec.2 x).1

/-- The seven ordinary members of the marker set. -/
def core (x : Label) := insert x.val anchors

/-- Size of the core. -/
theorem card_core (x : Label) : (core x).card = 7 := by
  rw [core, Finset.card_insert_of_notMem x.prop, card_anchors]

/-- Each member of the core precedes the rank of its label. -/
theorem core_old {x : Label} {v : X} (hv : v ∈ core x) : Old (rank x) v := by
  rcases Finset.mem_insert.mp hv with h | h
  · rw [h]
    exact (numbering.choose_spec.2 x).2
  obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp h
  exact ⟨(Finset.mem_range.mp hm).trans_le (le_trans (by decide) (rank_ge x)), by simp [Low, root]⟩

/-- Auxiliary roots have even indices, with disjoint sets for different labels. -/
def aux (x : Label) (m : ℕ) := 2 * Nat.pair (rank x) m

/-- The auxiliary index is beyond the core. -/
theorem aux_ge (x : Label) (m : ℕ) : rank x ≤ aux x m := by
  have := Nat.left_le_pair (rank x) m
  unfold aux
  omega

/-- Auxiliary indices encode both arguments. -/
theorem aux_inj {x y : Label} {m n : ℕ} (h : aux x m = aux y n) : x = y ∧ m = n := by
  unfold aux at h
  obtain ⟨hx, hm⟩ := Nat.pair_eq_pair.mp (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h)
  exact ⟨rank_injective hx, hm⟩

/-- A marker set combines the core with its own auxiliary roots. -/
def marker (x : Label) := core x ∪ (Finset.range (rank x)).image (fun m ↦ root (aux x m))

/-- The cardinality recovers the rank. -/
theorem card_marker (x : Label) : (marker x).card = 7 + rank x := by
  have hi : Injective (fun m ↦ root (aux x m)) := fun _ _ h ↦
    (aux_inj (x := x) (y := x) (congrArg Prod.fst h)).2
  rw [marker, Finset.card_union_of_disjoint, card_core, Finset.card_image_of_injective _ hi,
    Finset.card_range]
  apply Finset.disjoint_left.mpr
  intro v hv h
  obtain ⟨m, -, rfl⟩ := Finset.mem_image.mp h
  exact (aux_ge x m).not_gt (core_old hv).1

/-- Marker membership by cases. -/
theorem marker_cases {x : Label} {v : X} (hv : v ∈ marker x) :
    v ∈ core x ∨ ∃ m, v = root (aux x m) := by
  rcases Finset.mem_union.mp hv with h | h
  · exact .inl h
  obtain ⟨m, -, he⟩ := Finset.mem_image.mp h
  exact .inr ⟨_, he.symm⟩

/-- Bounds on the letters of a marker set omit its high root indices. -/
theorem marker_low {x : Label} {v : X} (hv : v ∈ marker x) : Low (rank x) v := by
  rcases marker_cases hv with h | ⟨m, rfl⟩
  · exact (core_old h).2
  · simp [Low, root]

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [Config]

/-- The hereditary family to be recovered from the topology. -/
def Good (s : Finset X) : Prop := s.card ≤ 7 ∨
  ∃ (x : Label) (g : G), ∀ v ∈ s, g.val v ∈ marker x

/-- Subsets of good sets are good. -/
theorem Good.mono {s t : Finset X} (h : Good t) (hst : s ⊆ t) : Good s := by
  rcases h with h | ⟨x, g, h⟩
  · exact .inl ((Finset.card_le_card hst).trans h)
  · exact .inr ⟨x, g, fun _ hv ↦ h _ (hst hv)⟩

/-- Each of the specified permutations preserves goodness. -/
theorem Good.image {s : Finset X} (h : Good s) (g : G) : Good (s.image g.val) := by
  rcases h with h | ⟨x, a, h⟩
  · exact .inl (Finset.card_image_le.trans h)
  · refine .inr ⟨x, comp a (inv g), fun v hv ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hv
    change a.val (g.val.symm (g.val y)) ∈ marker x
    rw [Equiv.symm_apply_apply]
    exact h y hy

/-- The specified marker itself belongs to the family. -/
theorem good_marker (x : Label) : Good (marker x) :=
  .inr ⟨x, unit, fun _ hv ↦ hv⟩

end TopologyByExample.PairAction
