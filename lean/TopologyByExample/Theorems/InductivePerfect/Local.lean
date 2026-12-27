/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InductivePerfect.Base

/-!
# Perturbing finite-support points inside the restricted base

To test an obstruction at one point of the core it suffices to work on
a convergent sequence, all of whose points are again in the base. This
localizes the perturbation argument to a partially valid closed relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open scoped unitInterval OnePoint

variable {L : Set (Bits × Height)} {Y : Set I}

/-- A closed relation that lies in the graph and has nonempty fibers
wherever the ternary code is in the chosen base. -/
structure Part (L : Set (Bits × Height)) (Y : Set I) : Prop where
  /-- The whole auxiliary relation is closed. -/
  closed : IsClosed L
  /-- Validity of the heights above the base. -/
  valid : ∀ x, ternary x ∈ Y → ∀ z, (x, z) ∈ L → (x, z) ∈ exampleGraph
  /-- Surjectivity above the base. -/
  full : ∀ x, ternary x ∈ Y → ∃ z, (x, z) ∈ L

theorem Part.core_nonempty (h : Part L Y) (hb : Base Y) : (core L).Nonempty := by
  let x : Bits := fun _ ↦ false
  have hd : x ∈ short := ⟨0, fun _ _ ↦ Bool.false_ne_true⟩
  refine ⟨x, fun _ ↦ Bool.false_ne_true, fun hx ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨_, _, he⟩ := hx 0
    exact Bool.false_ne_true he
  · obtain ⟨_, _, _, _, he⟩ := at_height.mp (h.valid x (hb.contains x hd) _ hi)
    exact Bool.false_ne_true he

theorem Part.turn_avoids (h : Part L Y) (hb : Base Y) {x : Bits} (hx : x ∈ core L) :
    ∀ᶠ n in atTop, avoidsRows L (turn x n) := by
  let G := Prod.fst ⁻¹' insert x (range (turn x)) ∩ L
  have hg : IsClosed G :=
    ((tendsto_turn x).isCompact_insert_range.isClosed.preimage continuous_fst).inter h.closed
  have hs : G ⊆ exampleGraph := by
    rintro ⟨y, z⟩ ⟨hy, hl⟩
    refine h.valid y (hb.contains y ?_) z hl
    change y ∈ insert x (range (turn x)) at hy
    rcases hy with rfl | ⟨n, rfl⟩
    · exact core_short hx
    · exact short_turn (core_short hx) n
  have hc : x ∈ core G := ⟨hx.1, hx.2.1, fun i hi ↦ hx.2.2 i hi.2⟩
  filter_upwards [MichaelMaps.turn_avoids hg hs hc] with n hn
  exact fun i hi ↦ hn i ⟨Or.inr (mem_range_self n), hi⟩

theorem Part.zero_forced (h : Part L Y) (hb : Base Y) :
    core L ⊆ {x | (x, ((0 : ℕ) : Height)) ∈ L} := by
  intro x hx
  have ht : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
    tendsto_atTop_mono (f := id) (by intro n; simp; omega) tendsto_id
  apply (isClosed_height h.closed _).mem_of_tendsto ((tendsto_turn x).comp ht)
  filter_upwards [ht.eventually (h.turn_avoids hb hx)] with n hn
  have hy := hb.contains _ (short_turn (core_short hx) (2 * n + 1))
  rcases OnePoint.exists.mp (h.full _ hy) with hl | ⟨k, hk⟩
  · exact (turn_odd x n (at_limit.mp (h.valid _ hy _ hl))).elim
  · cases k with
    | zero => exact hk
    | succ i => exact (hn i hk).elim

end TopologyByExample.MichaelMaps.Restriction
