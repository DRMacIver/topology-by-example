/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleTail

/-!
# Countable remainders in the Michael scale space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets MichaelModification SelectionPrinciples

namespace Scale

variable (s : Scale)

/-- The non-isolated core of finite sets. -/
def core : Set s.Space := out ⁻¹' finiteSupport

/-- The finite subsets and the portion of the scale before a given index. -/
def initial (a : BoundingIndex) : Set s.Space := s.core ∪ s.row '' Iio a

theorem countable_core : s.core.Countable :=
  countable_finiteSupport.preimage injective_out

theorem countable_initial (hb : boundingNumber = ℵ₁) (a : BoundingIndex) :
    (s.initial a).Countable :=
  s.countable_core.union ((le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex a).trans_eq hb))).image _)

theorem split (a : BoundingIndex) (p : s.Space) :
    p ∈ s.initial a ∨ ∃ b ≥ a, s.row b = p := by
  rcases MichaelModification.mem p with hp | ⟨_, ⟨b, rfl⟩, he⟩
  · exact .inl (.inl hp)
  have hh : s.row b = p := injective_out he
  rcases lt_or_ge b a with h | h
  · exact .inl (.inr ⟨b, h, hh⟩)
  exact .inr ⟨b, h, hh⟩

/-- An open set containing the finite supports times Y contains a whole tail times Y. -/
theorem tail_of_open {Y : Type*} [TopologicalSpace Y] (h : Hurewicz Y)
    {W : Set (s.Space × Y)} (hw : IsOpen W) (hc : ∀ p ∈ s.core, ∀ y, (p, y) ∈ W) :
    ∃ a, ∀ b ≥ a, ∀ y, (s.row b, y) ∈ W := by
  obtain ⟨a, F, ha⟩ := s.tail_selection h (ι := fun _ ↦ Unit) (fun _ _ ↦ W)
    (fun _ _ ↦ hw) (fun _ p hp y ↦ ⟨(), hc p hp y⟩)
  refine ⟨a, fun b hb y ↦ ?_⟩
  obtain ⟨_, _, _, he⟩ := (ha b hb y).exists
  exact he

end Scale

end TopologyByExample.MichaelScale
