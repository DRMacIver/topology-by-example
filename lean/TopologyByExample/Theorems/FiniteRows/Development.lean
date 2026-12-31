/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Symmetrizable
public import TopologyByExample.Spaces.FiniteRows.Games

/-!
# Development exactly for countably many occupied rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Develop

namespace Rows

variable {X I : Type*} [TopologicalSpace X] {p : X → I}

/-- At each level exclude an increasing finite set of rows, except
for the centre. Once the centre's row is excluded the star is a
single cover member. -/
theorem developable (h : Rows p) [Countable I] : Developable X := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let V := fun n x ↦ insert x {y | n < e (p y)}
  refine ⟨V, fun n x ↦ ⟨(h _).mpr fun _ ↦ ?_, .inl rfl⟩, ?_⟩
  · refine ((finite_Iic n).preimage he.injOn).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    change e (p y) ≤ n
    exact le_of_not_gt fun hn ↦ hy (.inr hn)
  intro x U hu
  obtain ⟨W, hW, hw, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := (((h _).mp hw ⟨x, hx⟩).image e).bddAbove
  refine ⟨max (e (p x)) n, ?_⟩
  rintro y (rfl | hy)
  · rintro z (rfl | hz)
    · exact hW hx
    exact hW (by_contra fun he ↦ (not_lt_of_ge (le_max_of_le_right
      (hn (mem_image_of_mem _ (mem_image_of_mem _ he))))) hz)
  exact (not_lt_of_ge (le_max_left (e (p x)) n) hy).elim

theorem countable_of_first (h : Rows p) [FirstCountableTopology X] : (range p).Countable := by
  by_contra hi
  have := h.t1
  obtain ⟨_, x, rfl⟩ := (show (range p).Infinite from fun hf ↦ hi hf.countable).nonempty
  exact h.not_gdelta hi x (IsGδ.singleton _)

theorem developable_iff (h : Rows p) : Developable X ↔ (range p).Countable := by
  constructor
  · intro hd
    have : FirstCountableTopology X := Develop.first
    exact h.countable_of_first
  intro hc
  have := hc.to_subtype
  exact h.occupied.developable

theorem semi_iff (h : Rows p) : Semi X ↔ (range p).Countable := by
  constructor
  · intro hs
    have : FirstCountableTopology X := semi_first
    exact h.countable_of_first
  intro hc
  have := h.t1
  have := h.developable_iff.mpr hc
  exact semi

theorem first_iff (h : Rows p) : FirstCountableTopology X ↔ (range p).Countable :=
  ⟨fun _ ↦ h.countable_of_first, fun hc ↦ by
    have := h.developable_iff.mpr hc
    exact Develop.first⟩

/-- Developability, semimetrizability and first countability all say that at most countably
many rows are occupied. -/
theorem countable_rows_iff (h : Rows p) :
    (Developable X ↔ (range p).Countable) ∧ (Semi X ↔ (range p).Countable) ∧
      (FirstCountableTopology X ↔ (range p).Countable) :=
  ⟨h.developable_iff, h.semi_iff, h.first_iff⟩

end Rows

end TopologyByExample.FiniteRows
