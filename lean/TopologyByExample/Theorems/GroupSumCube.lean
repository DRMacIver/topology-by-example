/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteSumMarker
public import TopologyByExample.Theorems.HomeomorphismCubeBound
import TopologyByExample.Theorems.ProjectionGroupSizes
import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Keeping group properties while varying sum coordinates

Start with one connected space for each group assignment. Add one connected
summand per requested change, with every selected group property true. Its
distinguishing coordinate prevents it from matching any old component. Thus
no homeomorphism mixes summands, even in the abelian case where permutations
of isomorphic components could otherwise destroy commutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.IndependentProjection

open HomeoGroups

/-- Group coordinates combine by conjunction when the new summand is
connected and cannot be exchanged with an old component. -/
theorem MarkerAvoids.group_iff {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ConnectedSpace X] [Finite (Clopens Y)] (avoid : MarkerAvoids X Y) (i : GroupAxis) :
    i.holds (X ⊕ Y) ↔ i.holds X ∧ i.holds Y := by
  have := finiteClopens_of_preconnected X
  cases i with
  | finite => exact finiteHomeomorphismGroup_sum_iff X Y
  | countable => exact countableHomeomorphismGroup_sum_iff X Y
  | torsion => exact torsionHomeomorphismGroup_sum_iff X Y
  | compactOpen => exact compactOpenHomeoGroup_sum_iff X Y
  | orbits => exact finitelyManyOrbits_sum_iff X Y
  | abelian =>
    change AbelianHomeomorphismGroup (X ⊕ Y) ↔
      AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y
    exact ⟨fun _ ↦ sum_abelian_reflects, fun ⟨_, _⟩ ↦ sum_abelian_of_inv avoid.invariant⟩

namespace SumCoordinates

variable {ι : Type*} (p : SumCoordinates ι)

/-- A connected neutral space with prescribed group properties, together
with connected suppliers changing single coordinates, realises any finite
set of changes while preserving the prescribed group properties. -/
theorem realise_group_profile (axes : Finset GroupAxis) (bits : GroupAxis → Prop)
    {M : Type} [TopologicalSpace M] [ConnectedSpace M]
    (adm : p.admissible M) (neutral : ∀ i, ¬p.changed M i)
    (start : ∀ a ∈ axes, a.holds M ↔ bits a)
    (supply : ∀ i : ι, ∃ (X : Type) (_ : TopologicalSpace X),
      ConnectedSpace X ∧ p.admissible X ∧ (∀ j, p.changed X j ↔ j = i) ∧
        ∀ a ∈ axes, a.holds X)
    (t : Finset ι) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      (∀ j, p.changed X j ↔ j ∈ t) ∧ ∀ a ∈ axes, a.holds X ↔ bits a := by
  classical
  suffices ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ Finite (Clopens X) ∧
      (∀ j, p.changed X j ↔ j ∈ t) ∧ (∀ a ∈ axes, a.holds X ↔ bits a) ∧
      ∀ (Z : Type) [TopologicalSpace Z] [ConnectedSpace Z],
        ∀ j ∉ t, p.changed Z j → MarkerAvoids Z X by
    obtain ⟨X, tx, _, _, _, h, hg, _⟩ := this
    exact ⟨X, tx, h, hg⟩
  induction t using Finset.induction_on with
  | empty =>
    refine ⟨M, inferInstance, inferInstance, adm, finiteClopens_of_preconnected M,
      fun j ↦ iff_of_false (neutral j) (Finset.notMem_empty j), start, ?_⟩
    intro Z _ _ j _ hj
    exact MarkerAvoids.of_connected fun ⟨e⟩ ↦ neutral j ((p.invariant e j).mp hj)
  | @insert i t hi ih =>
    obtain ⟨Y, ty, ny, ay, fy, old, hg, free⟩ := ih
    obtain ⟨X, tx, cx, ax, one, good⟩ := supply i
    have avoid := free X i hi ((one i).mpr rfl)
    have := finiteClopens_of_preconnected X
    refine ⟨X ⊕ Y, inferInstance, inferInstance, p.closed X Y ax ay, finiteClopens_sum X Y,
      ?_, ?_, ?_⟩
    · intro j
      rw [p.sum_iff X Y ax ay, one, old, Finset.mem_insert]
    · intro a ha
      rw [avoid.group_iff, and_iff_right (good a ha), hg a ha]
    · intro Z _ _ j hj hz
      rw [Finset.mem_insert, not_or] at hj
      refine MarkerAvoids.sum (MarkerAvoids.of_connected ?_) (free Z j hj.2 hz)
      exact fun ⟨e⟩ ↦ hj.1 ((one j).mp ((p.invariant e j).mp hz))

end SumCoordinates

end TopologyByExample.IndependentProjection
