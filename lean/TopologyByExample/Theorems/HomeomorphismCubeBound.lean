/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.TinyBundle063

/-!
# Restrictions on independent homeomorphism group properties

On uncountable spaces the six predicates below contain two disjoint incompatible
pairs. Thus a full cube with an uncountable slice, on which the group properties
remain free, can include at most four of these predicates. There is no restriction
on how a space on that slice is obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The six candidate group coordinates. -/
inductive GroupAxis
  /-- Finiteness of the group. -/
  | finite
  /-- Countability of the group. -/
  | countable
  /-- Periodicity of the group. -/
  | torsion
  /-- Commutativity of the group. -/
  | abelian
  /-- The compact-open topology makes the group a topological group. -/
  | compactOpen
  /-- The action has finitely many orbits. -/
  | orbits
  deriving DecidableEq

namespace GroupAxis

/-- Interpretation on a topological space. -/
@[expose] def holds (X : Type) [TopologicalSpace X] : GroupAxis → Prop
  | finite => FiniteHomeomorphismGroup X
  | countable => CountableHomeomorphismGroup X
  | torsion => TorsionHomeomorphismGroup X
  | abelian => AbelianHomeomorphismGroup X
  | compactOpen => CompactOpenHomeoGroup X
  | orbits => FinitelyManyOrbitsSpace X

/-- Every assignment on the indicated group properties has an uncountable witness. -/
@[expose] def Free (s : Finset GroupAxis) : Prop :=
  ∀ t : Finset GroupAxis, ∃ (X : Type) (_ : TopologicalSpace X),
    ¬Countable X ∧ ∀ i ∈ s, holds X i ↔ i ∈ t

/-- Finiteness forces every element to have finite order. -/
theorem Free.finite_excludes_torsion {s : Finset GroupAxis} (h : Free s)
    (hf : finite ∈ s) (ht : torsion ∈ s) : False := by
  obtain ⟨X, tx, _, bits⟩ := h {finite}
  have : FiniteHomeomorphismGroup X := (bits finite hf).mpr (by simp)
  have bad := (bits torsion ht).mp finiteHomeomorphismGroup_torsionHomeomorphismGroup
  simp at bad

/-- A countable group with finitely many orbits can only act on a countable set. -/
theorem Free.countable_excludes_orbits {s : Finset GroupAxis} (h : Free s)
    (hc : countable ∈ s) (ho : orbits ∈ s) : False := by
  obtain ⟨X, tx, hu, bits⟩ := h s
  have : CountableHomeomorphismGroup X := (bits countable hc).mpr hc
  have : FinitelyManyOrbitsSpace X := (bits orbits ho).mpr ho
  exact hu countableHomeo_finitelyManyOrbits_countable

/-- No five of the six group properties are independent on uncountable spaces. -/
theorem Free.card_le_four {s : Finset GroupAxis} (h : Free s) : s.card ≤ 4 := by
  let a := if finite ∈ s then finite else torsion
  let b := if countable ∈ s then countable else orbits
  have sub : s ⊆ {a, b, abelian, compactOpen} := by
    intro i hi
    cases i with
    | finite => simp [a, hi]
    | torsion =>
      have hn : finite ∉ s := fun hf ↦ h.finite_excludes_torsion hf hi
      simp [a, hn]
    | countable => simp [b, hi]
    | orbits =>
      have hn : countable ∉ s := fun hc ↦ h.countable_excludes_orbits hc hi
      simp [b, hn]
    | abelian | compactOpen => simp
  refine (Finset.card_le_card sub).trans ?_
  exact (Finset.card_insert_le _ _).trans
    (Nat.add_le_add_right (Finset.card_insert_le _ _) 1 |>.trans
      (Nat.add_le_add_right (Nat.add_le_add_right (Finset.card_insert_le _ _) 1) 1 |>.trans
        (by simp)))

end GroupAxis

end TopologyByExample.HomeoGroups
