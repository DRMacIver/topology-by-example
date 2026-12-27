/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Theorems.LindelofInduced
public import TopologyByExample.Operators.ProductTransfers

/-!
# Indiscrete fibres and the deleted square

Project the deleted square along a map inducing the topology.
The point on the diagonal above a given value is retained exactly
when the corresponding fibre has more than one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.LindelofDeletedSquare

universe u v

variable {X I : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A deleted square over the whole space with a single exceptional
diagonal point per nonsingleton fibre. -/
theorem inducing_iff {f : X → Y} (hf : IsInducing f) (hs : Surjective f) :
    LindelofDeletedSquare X ↔ IsLindelof ((diagonal Y)ᶜ ∪
      (fun y : Y ↦ (y, y)) '' {y | ∃ x z, x ≠ z ∧ f x = y ∧ f z = y}) := by
  rw [LindelofDeletedSquare, (hf.prodMap hf).isLindelof_iff]
  refine iff_of_eq (congrArg IsLindelof (Subset.antisymm ?_ ?_))
  · rintro _ ⟨⟨x, z⟩, hn, rfl⟩
    by_cases he : f x = f z
    · exact .inr ⟨f x, ⟨x, z, hn, rfl, he.symm⟩, Prod.ext rfl he⟩
    exact .inl he
  rintro ⟨y, w⟩ (hn | ⟨z, ⟨x, a, h, hx, ha⟩, he⟩)
  · obtain ⟨x, rfl⟩ := hs y
    obtain ⟨a, rfl⟩ := hs w
    exact ⟨(x, a), fun h ↦ hn (congrArg f h), rfl⟩
  exact ⟨(x, a), h, (Prod.ext hx ha).trans he⟩

/-- Blowing up countably many points preserves Lindelöfness of a
deleted square. -/
theorem of_inducing {f : X → Y} (hf : IsInducing f) (hs : Surjective f)
    (hc : {y | ∃ x z, x ≠ z ∧ f x = y ∧ f z = y}.Countable)
    (h : LindelofDeletedSquare Y) : LindelofDeletedSquare X :=
  (inducing_iff hf hs).mpr (IsLindelof.union h (hc.image _).isLindelof)

/-- A nontrivial indiscrete factor replaces the deleted square condition
by Lindelöfness of the whole square of the base. -/
theorem prod_indiscrete [IndiscreteTopology Y] [Nontrivial Y] :
    LindelofDeletedSquare (X × Y) ↔ LindelofSquare X := by
  rw [inducing_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective]
  have he : (diagonal X)ᶜ ∪ (fun x : X ↦ (x, x)) ''
      {x | ∃ a b : X × Y, a ≠ b ∧ a.1 = x ∧ b.1 = x} = univ := by
    obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
    refine eq_univ_of_forall fun p ↦ or_iff_not_imp_left.mpr fun hp ↦ ?_
    have hd : p.1 = p.2 := not_not.mp hp
    exact ⟨p.1, ⟨(p.1, y), (p.1, z), fun h ↦ hyz (congrArg Prod.snd h), rfl, rfl⟩,
      Prod.ext rfl hd⟩
  rw [he]
  exact isLindelof_univ_iff

/-- The criterion specialized to the indiscrete double. -/
theorem double : LindelofDeletedSquare (IndiscreteDouble X) ↔ LindelofSquare X := by
  have : Nontrivial IndiscreteBool.{u} := IndiscreteBool.equivBool.symm.injective.nontrivial
  exact prod_indiscrete

/-- One additional twin preserves Lindelöfness of the deleted square. -/
theorem singlePoint (h : LindelofDeletedSquare X) :
    LindelofDeletedSquare (SinglePointBlowUp X) := by
  refine of_inducing SinglePointBlowUp.isInducing_retract
    SinglePointBlowUp.retract_surjective ?_ h
  refine (countable_range (fun t : Nonempty X ↦ Classical.choice t)).mono ?_
  rintro x ⟨a, b, hn, ha, hb⟩
  cases a with
  | dup t => exact ⟨t, ha⟩
  | of y =>
    cases b with
    | dup t => exact ⟨t, hb⟩
    | of z => exact (hn (congrArg SinglePointBlowUp.of (ha.trans hb.symm))).elim

/-- A single fibre of arbitrary size has the same preservation law. -/
theorem singlePointBy (h : LindelofDeletedSquare X) :
    LindelofDeletedSquare (SinglePointBlowUpBy X I) := by
  refine of_inducing SinglePointBlowUpBy.isInducing_retract
    SinglePointBlowUpBy.retract_surjective ?_ h
  refine (countable_range (fun t : Nonempty X ↦ Classical.choice t)).mono ?_
  rintro x ⟨a, b, hn, ha, hb⟩
  cases a with
  | dup t _ => exact ⟨t, ha⟩
  | of y =>
    cases b with
    | dup t _ => exact ⟨t, hb⟩
    | of z => exact (hn (congrArg SinglePointBlowUpBy.of (ha.trans hb.symm))).elim

end TopologyByExample.LindelofDeletedSquare
