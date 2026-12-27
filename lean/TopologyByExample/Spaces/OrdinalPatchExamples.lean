/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchCarrierCovering
public import TopologyByExample.Spaces.OrdinalPatchConverses
public import TopologyByExample.Theorems.SparseTwin004

/-!
# Closed carriers and the ladder example

Two complementary clopen cuts and the set of limit ordinals illustrate
the size tests. The ladder example cannot arise from one closed carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches

open Set Filter Topology TopologyByExample.OrdinalPatches.System

/-- A cut above a countably infinite set. -/
def cutoff : OmegaOne :=
  (OmegaOne.bddAbove_of_countable (countable_range (Infinite.natEmbedding OmegaOne))).choose

theorem cutoff_infinite : (Iic cutoff).Infinite := by
  have h := (OmegaOne.bddAbove_of_countable
    (countable_range (Infinite.natEmbedding OmegaOne))).choose_spec
  exact (infinite_range_of_injective (Infinite.natEmbedding OmegaOne).injective).mono
    fun _ hx ↦ h hx

/-- A countable initial segment together with a discrete tail. -/
def head : System := isolate (Iic cutoff) isClosed_Iic

theorem head_carrier : head.Carrier (Iic cutoff) := carrier_isolate _

theorem head_small : ∃ A : Set OmegaOne, head.Carrier A ∧ A.Countable :=
  ⟨_, head_carrier, OmegaOne.countable_Iic cutoff⟩

theorem head_infinite : ∃ A : Set OmegaOne, head.Carrier A ∧ A.Infinite :=
  ⟨_, head_carrier, cutoff_infinite⟩

theorem head_misses : ¬head.Catches := fun h ↦
  head_carrier.not_countable_of_countable_compl h (OmegaOne.countable_Iic cutoff)

/-- A discrete initial segment together with the ordinary tail. -/
def tail : System := isolate (Ioi cutoff)
  (isOpen_compl_iff.mp (by rw [compl_Ioi]; exact OmegaOne.isOpen_Iic cutoff))

theorem tail_carrier : tail.Carrier (Ioi cutoff) := carrier_isolate _

theorem tail_catches : tail.Catches :=
  tail_carrier.catches_iff.mpr (by rw [compl_Ioi]; exact OmegaOne.countable_Iic _)

theorem tail_refined : ¬tail.Ordinary := by
  intro h
  have hf := tail_carrier.ordinary_iff.mp h
  rw [compl_Ioi] at hf
  exact cutoff_infinite hf

theorem tail_large : ∃ A : Set OmegaOne, tail.Carrier A ∧ ¬A.Countable :=
  ⟨_, tail_carrier, tail_carrier.not_countable_of_countable_compl tail_catches⟩

/-- The nonisolated ordinals in the ordinary topology. -/
def limits : Set OmegaOne := {x | ¬IsOpen ({x} : Set OmegaOne)}

theorem limits_uncountable : ¬limits.Countable := by
  intro h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable h
  have hb' := OmegaOne.bddAbove_of_isClosed
    (C := Ioi b) (isOpen_compl_iff.mp (by rw [compl_Ioi]; exact OmegaOne.isOpen_Iic b))
    fun x hx ↦ by_contra fun h' ↦ (mem_Ioi.mp hx).not_ge (hb h')
  exact not_bddAbove_Ioi b hb'

theorem isolated_uncountable : ¬limitsᶜ.Countable := by
  intro h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable h
  exact (Order.lt_succ b).not_ge (hb (fun h ↦ h (isOpen_singleton_succ b)))

/-- The nonisolated ordinals form one summand and their complement the other. -/
def split : System := isolate limits isClosed_setOf_not_isOpen_singleton

theorem split_carrier : split.Carrier limits := carrier_isolate _

theorem split_misses : ¬split.Catches :=
  fun h ↦ isolated_uncountable (split_carrier.catches_iff.mp h)

theorem split_large : ∃ A : Set OmegaOne, split.Carrier A ∧ ¬A.Countable :=
  ⟨_, split_carrier, limits_uncountable⟩

theorem System.not_carrier (P : System) (hl : P.Labelled) (hc : P.Catches) :
    ¬∃ A, P.Carrier A := by
  rintro ⟨A, h⟩
  exact h.not_countable_of_countable_compl hc (h.diagonal_iff.mp (P.diagonal hl))

end TopologyByExample.OrdinalPatches
