/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinHomeomorphisms

/-!
# A simultaneous construction under the continuum hypothesis

At every proper stage the preceding colouring and subgroup are countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open Cardinal BernsteinRecursion CDHBernstein

theorem start_small : ∃ p : Position, p.Small := by
  have hg : Admissible ⊥ := by
    intro g h
    rw [Subgroup.mem_bot.mp h]
    exact .inl vertical_one
  have h : Stable ⊥ ∅ := fun _ _ _ hx ↦ hx.elim
  exact ⟨⟨∅, ∅, ⊥, hg, h, h, disjoint_empty _⟩, countable_empty, countable_empty,
    inferInstanceAs (Countable (⊥ : Subgroup Motion))⟩

theorem realize (ch : continuum.{0} = ℵ₁) {R : Index → Position → Prop}
    (hs : ∀ i, Demand (R i)) : ∃ p, ∀ i, R i p := by
  obtain ⟨p, hp⟩ := start_small
  refine JonesGraph.realize Position.upper p (Position.small_iff.mp hp) R (fun i ↦ (hs i).mono) ?_
  intro i q κ hk hc hq
  have hm : κ ≤ ℵ₀ := lt_aleph_one_iff.mp (hc.trans_eq ch)
  obtain ⟨r, hr, hu, h⟩ := (hs i).step q (Position.small_iff.mpr (hq.trans hm))
  exact ⟨r, hr, (Position.small_iff.mp hu).trans hk, h⟩

/-- A completed position satisfies every one of the four types of requirements. -/
structure Complete (p : Position) : Prop where
  hit : ∀ F : Closed V, Hit F.val p
  trap : ∀ R : Closed (V × V), Trap R.val p
  matchSets : ∀ D E, Match D E p
  move : ∀ x y, Move x y p

theorem complete_exists (ch : continuum.{0} = ℵ₁) : ∃ p, Complete p := by
  obtain ⟨F, hF⟩ := list_closed (V := V)
  obtain ⟨R, hR⟩ := list_closed (V := V × V)
  obtain ⟨D, hD⟩ := list_tests (V := V)
  obtain ⟨A, hA⟩ := listing (cardinal_mk_le_continuum_of_secondCountable_t0 (X := V × V))
  obtain ⟨p, hp⟩ := realize ch (fun i ↦
    ((hit_request (F i).val).and (trap_request (R i).val)).and
      ((match_request (D i).1 (D i).2).and (move_request (A i).1 (A i).2)))
  refine ⟨p, ?_, ?_, ?_, ?_⟩
  · intro X
    obtain ⟨i, rfl⟩ := hF X
    exact (hp i).1.1
  · intro X
    obtain ⟨i, rfl⟩ := hR X
    exact (hp i).1.2
  · intro X Y
    obtain ⟨i, hi⟩ := hD (X, Y)
    simpa only [hi] using (hp i).2.1
  · intro x y
    obtain ⟨i, hi⟩ := hA (x, y)
    simpa only [hi] using (hp i).2.2

end TopologyByExample.VerticalBernstein
