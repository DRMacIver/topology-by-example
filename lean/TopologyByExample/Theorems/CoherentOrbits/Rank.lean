/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Data.Set.Card
import Mathlib.Order.Iterate

/-!
# A finite rank on the specialization order

In a T₀ space with torsion homeomorphism group no two points of an orbit are
strictly comparable. Counting orbits in upper cones gives a strictly decreasing
natural number rank when there are finitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CoherentOrbits

open Function Set

variable {X : Type*} [TopologicalSpace X] [T0Space X]
attribute [local instance] specializationOrder

/-- The number of orbits met by the principal upper set at a point. -/
noncomputable def rank (x : X) : ℕ :=
  (Quotient.mk (homeoOrbitSetoid X) '' Ici x).ncard

/-- The rank is uniformly bounded by the total number of orbits. -/
theorem rank_le [ho : FinitelyManyOrbitsSpace X] (x : X) :
    rank x ≤ Nat.card (Quotient (homeoOrbitSetoid X)) := by
  have := ho.out
  exact ncard_le_card _

variable [TorsionHomeomorphismGroup X]

/-- A point and its image under a homeomorphism cannot form a strict chain. -/
theorem not_lt_image (h : X ≃ₜ X) (x : X) : ¬x < h x := by
  intro hx
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out h
  have hm : StrictMono h := by
    intro a b hab
    exact lt_of_le_of_ne (show h b ⤳ h a from (show b ⤳ a from hab.le).map h.continuous)
      (h.injective.ne hab.ne)
  have hc : Function.Commute (id : X → X) h := fun _ ↦ rfl
  have hh := hc.iterate_pos_lt_of_map_lt monotone_id hm hx hn
  simp only [he, iterate_id, lt_self_iff_false] at hh

variable [ho : FinitelyManyOrbitsSpace X]

/-- Ascending a strict step loses at least the orbit of the starting point. -/
theorem rank_strict : StrictAnti (rank (X := X)) := by
  intro x y h
  have := ho.out
  refine ncard_lt_ncard ⟨image_mono (Ici_subset_Ici.mpr h.le), fun hsub ↦ ?_⟩
  obtain ⟨z, hz, hz'⟩ := hsub ⟨x, self_mem_Ici, rfl⟩
  obtain ⟨g, hg⟩ := Quotient.exact hz'.symm
  exact not_lt_image g x (by rw [hg]; exact lt_of_lt_of_le h hz)

/-- Every strict upper bound lies above an immediate successor. -/
theorem exists_step {x z : X} (h : x < z) :
    ∃ a, x < a ∧ a ≤ z ∧ ∀ b, x < b → b ≤ a → b = a := by
  let m (a : X) := Nat.card (Quotient (homeoOrbitSetoid X)) - rank a
  obtain ⟨_, ⟨a, ha, rfl⟩, hm⟩ := wellFounded_lt.has_min (m '' Ioc x z)
    (Nonempty.image m ⟨z, h, le_rfl⟩)
  refine ⟨a, ha.1, ha.2, fun b hb hba ↦ hba.eq_or_lt.resolve_right fun h' ↦ ?_⟩
  have hl := rank_strict h'
  have hu := rank_le b
  exact hm (m b) ⟨b, ⟨hb, hba.trans ha.2⟩, rfl⟩ (by unfold m; omega)

end TopologyByExample.CoherentOrbits
