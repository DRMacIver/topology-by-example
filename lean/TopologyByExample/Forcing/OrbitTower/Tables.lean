/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Changes
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ground tables for the relabelled tower

The new coding must be a pair of sets in the ground model, even before we
have a forcing order. We describe the translated names by testing their
members in both directions. This description also works on arbitrary sets,
so it can be used in separation without extra hypotheses on its arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C Z : ZFSet.{u}}

private theorem rename_iff (f ν μ : ZFSet.{u}) :
    μ = rename f ν ↔
    (∀ i ∈ dom ν, ∀ t ∈ ran ν, ZFSet.pair i t ∈ ν → ZFSet.pair i (apply f t) ∈ μ) ∧
      ∀ y ∈ μ, ∃ i ∈ dom ν, ∃ t ∈ ran ν, ZFSet.pair i t ∈ ν ∧ y = ZFSet.pair i (apply f t) := by
  constructor
  · rintro rfl
    refine ⟨fun i _ t _ ht ↦ mem_rename.mpr ⟨i, t, ht, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨i, t, ht, rfl⟩ := mem_rename.mp hy
    exact ⟨i, mem_dom.mpr ⟨t, ht⟩, t, mem_ran.mpr ⟨i, ht⟩, ht, rfl⟩
  rintro ⟨h₁, h₂⟩
  ext y
  constructor
  · intro hy
    obtain ⟨i, -, t, -, ht, rfl⟩ := h₂ y hy
    exact mem_rename.mpr ⟨i, t, ht, rfl⟩
  intro hy
  obtain ⟨i, t, ht, rfl⟩ := mem_rename.mp hy
  exact h₁ i (mem_dom.mpr ⟨t, ht⟩) t (mem_ran.mpr ⟨i, ht⟩) ht

private theorem translate_iff (f L y : ZFSet.{u}) :
    y ∈ translate f L ↔ ∃ ζ ∈ dom L, ∃ ν ∈ ran L, ZFSet.pair ζ ν ∈ L ∧
      ∃ μ ∈ ZFSet.sUnion y, y = ZFSet.pair ζ μ ∧ μ = rename f ν := by
  constructor
  · intro hy
    obtain ⟨ζ, ν, hx, rfl⟩ := mem_translate.mp hy
    refine ⟨ζ, mem_dom.mpr ⟨ν, hx⟩, ν, mem_ran.mpr ⟨ζ, hx⟩, hx, _, ?_, rfl, rfl⟩
    exact ZFSet.mem_sUnion.mpr ⟨{ζ, rename f ν}, ZFSet.mem_pair.mpr (.inr rfl),
      ZFSet.mem_pair.mpr (.inr rfl)⟩
  rintro ⟨ζ, -, ν, -, hx, _, -, rfl, rfl⟩
  exact mem_translate.mpr ⟨ζ, ν, hx, rfl⟩

theorem definable_translate (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable3 V fun f L y ↦ y ∈ translate f L := by
  have hr : Definable3 V fun f ν μ ↦ μ = rename f ν := by
    simp only [rename_iff]
    zfdef
  simp only [translate_iff]
  zfdef [hr]

theorem definable_clear (ha : A ∈ V) (hc : C ∈ V) :
    Definable3 V (Clear A C) := by
  unfold Clear used
  zfdef

/-- A table of all entries satisfying a definable condition at a given stage and label. -/
theorem exists_table {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hz : Z ∈ V)
    (hp : Definable3 V P) :
    ∃ F ∈ V, ∀ β i z, ZFSet.pair β (ZFSet.pair i z) ∈ F ↔
      β ∈ aleph2In V ∧ i ∈ aleph1In V ∧ z ∈ Z ∧ P β i z := by
  have h₁ := aleph1In_mem (M := V)
  have h₂ := aleph2In_mem (M := V)
  have hd : Definable1 V fun y ↦ ∃ β ∈ aleph2In V, ∃ i ∈ aleph1In V, ∃ z ∈ Z,
      y = ZFSet.pair β (ZFSet.pair i z) ∧ P β i z := by zfdef [hp]
  refine ⟨_, sep_mem_of_definable hd (prod_mem h₂ (prod_mem h₁ hz)), fun β i z ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hβ, hi, hx⟩, β', -, i', -, z', -, he, ht⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hβ, hi, hx, ht⟩
  exact fun ⟨hβ, hi, hx, ht⟩ ↦ ⟨⟨hβ, hi, hx⟩, β, hβ, i, hi, z, hx, rfl, ht⟩

end TopologyByExample.Forcing.OrbitTower
