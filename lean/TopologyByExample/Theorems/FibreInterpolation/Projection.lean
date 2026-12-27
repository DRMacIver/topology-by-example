/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Switch

/-!
# Continuous partitions into nondegenerate chainable subcontinua

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable (X B : Type*) [MetricSpace X] [MetricSpace B]

/-- A quotient whose points index a continuously varying partition. -/
structure Projection where
  /-- The quotient map. -/
  q : X → B
  /-- Each point determines a compact subset. -/
  part : B → NonemptyCompacts X
  /-- Continuity of the quotient. -/
  cont : Continuous q
  /-- Continuity of the fibres in the hyperspace. -/
  varies : Continuous part
  /-- The fibres are the parts. -/
  mem : ∀ x b, x ∈ part b ↔ q x = b
  /-- Every part admits chain matching. -/
  good : ∀ b, Fibre (part b : Set X)

namespace Projection

variable {X B} (d : Projection X B) {b : B}

theorem own (x : X) : x ∈ d.part (d.q x) := (d.mem x _).mpr rfl

theorem surjective : Function.Surjective d.q := by
  intro b
  obtain ⟨x, hx⟩ := (d.part b).nonempty
  exact ⟨x, (d.mem x b).mp hx⟩

theorem openMap : IsOpenMap d.q := by
  intro U hu
  have e : d.q '' U = d.part ⁻¹' {K : NonemptyCompacts X | ((K : Set X) ∩ U).Nonempty} := by
    ext b
    exact ⟨fun ⟨x, hx, e⟩ ↦ ⟨x, (d.mem _ _).mpr e, hx⟩,
      fun ⟨x, hx, hu⟩ ↦ ⟨x, hu, (d.mem _ _).mp hx⟩⟩
  rw [e]
  exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hu).preimage d.varies

theorem admits_open {R : Set (X × X)} (hr : IsOpen R) :
    IsOpen {b | Admits (d.part b) R} := by
  apply isOpen_iff_mem_nhds.mpr
  intro b hb
  have hd := Admits.near (F := d.part b) hb (d.good b) hr
  filter_upwards [(d.varies.tendsto b).eventually hd] with c hc
  exact hc (d.good c)

theorem switch_near [CompactSpace X] [ConnectedSpace X] (hn : HasNestedSubcontinua X)
    {R S : Set (X × X)} (hR : IsOpen R) (hS : IsOpen S)
    (hr : Admits (d.part b) R) (hs : Admits (d.part b) S) :
    ∃ O : Set X, IsOpen O ∧ ∀ᶠ c in 𝓝 b, Switchable (d.part c) O R S := by
  obtain ⟨O, ho, hh⟩ := exists_switch hn (d.good b) hR hS hr hs
  refine ⟨O, ho, ?_⟩
  filter_upwards [(d.varies.tendsto b).eventually hh] with c hc
  exact hc (d.good c)

end Projection

end TopologyByExample.FibreInterpolation
