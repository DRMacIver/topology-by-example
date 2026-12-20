/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.TypeStar

/-!
# Cardinal bounds for factors and local charts for discrete products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set

namespace TopologyByExample

variable {X Y : Type*}

/-- Each summand embeds in the disjoint union. -/
theorem BelowMeasurable.of_sum :
    (BelowMeasurable (X ⊕ Y) → BelowMeasurable X) ∧
    (BelowMeasurable (X ⊕ Y) → BelowMeasurable Y) :=
  ⟨of_injective Sum.inl_injective, of_injective Sum.inr_injective⟩

/-- Each factor embeds in a nonempty product. -/
theorem BelowMeasurable.of_prod [Nonempty X] [Nonempty Y] :
    (BelowMeasurable (X × Y) → BelowMeasurable X) ∧
    (BelowMeasurable (X × Y) → BelowMeasurable Y) :=
  ⟨of_injective (f := fun x ↦ (x, Classical.arbitrary Y))
    (fun _ _ he ↦ congrArg Prod.fst he),
    of_injective (f := fun y ↦ (Classical.arbitrary X, y))
    (fun _ _ he ↦ congrArg Prod.snd he)⟩

/-- The open extension contains a copy of its argument. -/
theorem BelowMeasurable.of_openExtension (h : BelowMeasurable (OpenExtension X)) :
    BelowMeasurable X :=
  of_injective (f := fun x ↦ (some x : OpenExtension X)) (fun _ _ he ↦ Option.some.inj he) h

/-- Crossing a discretely indexed family with a local model preserves its charts. -/
theorem LocalModels.Charts.discrete_prod [TopologicalSpace X] [TopologicalSpace Y]
    {M : Type*} [TopologicalSpace M] [DiscreteTopology X] (h : LocalModels.Charts Y M) :
    LocalModels.Charts (X × Y) M := by
  constructor
  rintro ⟨x, y⟩
  refine (h.out y).push (f := Prod.mk x) ⟨isEmbedding_prodMkRight _, ?_⟩
  have hr : range (Prod.mk x : Y → X × Y) = {x} ×ˢ univ := by
    ext p
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨rfl, mem_univ _⟩
    · rintro ⟨hp, _⟩
      exact ⟨p.2, Prod.ext (mem_singleton_iff.mp hp).symm rfl⟩
  rw [hr]
  exact (isOpen_discrete _).prod isOpen_univ

end TopologyByExample
