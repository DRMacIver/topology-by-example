/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Quantifiers
public import TopologyByExample.Forcing.Logic.Ordinals
public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# Strict ordinals on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem transitiveSet : (view M).TransitiveSet X ↔ X.val.IsTransitive :=
  all_mem fun _ _ ↦ included

theorem wellFoundedOn : (view M).WellFoundedOn X := by
  rintro B _ ⟨x, hx⟩
  obtain ⟨y, hy, he⟩ := ZFSet.regularity B.val
    (fun e ↦ ZFSet.notMem_empty _ (e ▸ mem.mp hx))
  refine ⟨⟨_, trans B.property hy⟩, hy, fun z hz hzy ↦ ZFSet.notMem_empty z.val ?_⟩
  rw [← he]
  exact ZFSet.mem_inter.mpr ⟨hz, hzy⟩

theorem ordinal : (view M).Ordinal X ↔ X.val.IsOrdinal := by
  constructor
  · intro h
    exact ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr ⟨transitiveSet.mp h.1,
      fun _ hy ↦ transitiveSet.mp (h.2.1 ⟨_, trans X.property hy⟩ hy).1⟩
  intro ho
  refine ⟨transitiveSet.mpr ho.isTransitive,
    fun y hy ↦ ⟨transitiveSet.mpr (ho.mem (mem.mp hy)).isTransitive,
      ZFSet.mem_irrefl y.val⟩, ?_, wellFoundedOn⟩
  intro x hx y hy
  exact ((ho.mem (mem.mp hx)).mem_trichotomous (ho.mem (mem.mp hy))).imp id
    (Or.imp Subtype.ext id)

/-- The model's first uncountable ordinal. -/
abbrev firstUncountable (M : Set ZFSet.{u}) [TransitiveZF M] : Obj M :=
  ⟨aleph1In M, aleph1In_mem⟩

theorem hartogs : (view M).Hartogs (omega M) X ↔ X = firstUncountable M := by
  constructor
  · rintro ⟨ho, hn, hm⟩
    exact Subtype.ext (eq_aleph1In_of_char X.property (ordinal.mp ho)
      (fun h ↦ hn (countable.mpr h))
      (fun _ ha ↦ countable.mp (hm ⟨_, trans X.property ha⟩ ha)))
  rintro rfl
  exact ⟨ordinal.mpr isOrdinal_aleph1In, fun h ↦ not_isCountableIn_aleph1In (countable.mp h),
    fun _ ha ↦ countable.mpr (isCountableIn_of_mem_aleph1In ha)⟩

theorem exists_hartogs {P : Obj M → Prop} :
    (∃ κ, (view M).Hartogs (omega M) κ ∧ P κ) ↔ P (firstUncountable M) := by
  simp only [hartogs, exists_eq_left]
end TopologyByExample.Forcing.Language
