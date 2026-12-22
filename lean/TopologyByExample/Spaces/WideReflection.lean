/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideCones

/-!
# Reflection for a sequence of finite sets of columns

Given a sequence of rows and a finite set of columns for each row,
take a limit ordinal at which earlier columns are distinguished and
matches for earlier finite conditions are reflected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal

namespace TopologyByExample.WideLindelof

open OrdinalCombinatorics

/-- The least countable ordinal. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

variable (E : I → Finset Column) (Y : I → Row) (S : Set I)

/-- Columns used through stage `b`. -/
def cols (b : I) : Set Column := ⋃ i ∈ Iic b, (E i : Set Column)

/-- Requirements whose cones can be specified by stage `b`. -/
def known (b : I) : Set Rule := {r | r.ht ≤ b ∧ ∃ x ∈ cols E b, x ∈ r.cone}

/-- The values on the specified finite set of columns are consistent
with the requirements. -/
def Fits (p : Condition) (i : I) : Prop :=
  ∀ r ∈ p, ∀ x ∈ E i, x ∈ r.cone → Y i x = r.bit

/-- Countably many countable ordinals at or below a given one. -/
theorem countable_Iic (b : I) : (Iic b).Countable := by
  rw [← insert_Iio]
  exact (to_countable (Iio b)).insert b

private theorem cols_countable (b : I) : (cols E b).Countable :=
  (countable_Iic b).biUnion fun i _ ↦ (E i).countable_toSet

private theorem known_countable (b : I) : (known E b).Countable := by
  refine ((((countable_Iic b).prod (cols_countable E b)).prod
    (to_countable (Set.univ : Set Bool))).image
      (fun t ↦ rule t.1.1 t.1.2 t.2)).mono ?_
  rintro ⟨a, t, c⟩ ⟨ha, x, hx, he⟩
  refine ⟨((a, x), c), ⟨⟨ha, hx⟩, mem_univ _⟩, ?_⟩
  change x ∩ Iio a = t.val at he
  simp only [rule, Rule.mk.injEq, true_and, and_true]
  exact Subtype.ext he

private theorem stage (b : I) :
    ∃ d : I, (∃ a < d, InjOn (fun x : Column ↦ x ∩ Iio a) (cols E b)) ∧
      ∀ p : Condition, (p : Set Rule) ⊆ known E b →
        (∃ i ∈ S, b < i ∧ Fits E Y p i) →
        ∃ i ∈ S, b < i ∧ i < d ∧ Fits E Y p i := by
  classical
  let G := {p : Condition | (p : Set Rule) ⊆ known E b}
  have hg : G.Countable := by
    refine ((countable_ofPred_finite_subset (known_countable E b)).preimage
      (f := fun p : Condition ↦ (p : Set Rule)) Finset.coe_injective).mono ?_
    exact fun p hp ↦ ⟨p.finite_toSet, hp⟩
  have hi (p : Condition) : ∃ i, (∃ j ∈ S, b < j ∧ Fits E Y p j) →
      i ∈ S ∧ b < i ∧ Fits E Y p i := by
    by_cases h : ∃ j ∈ S, b < j ∧ Fits E Y p j
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨⊥, fun h' ↦ (h h').elim⟩
  choose w hw using hi
  obtain ⟨a, ha⟩ := distinguish (cols_countable E b)
  obtain ⟨d, hd⟩ := exists_bound_of_countable ((hg.image w).insert a)
  refine ⟨d, ⟨a, hd (mem_insert _ _), ha⟩, fun p hp he ↦ ?_⟩
  obtain ⟨hs, hb, hf⟩ := hw p he
  exact ⟨w p, hs, hb, hd (mem_insert_of_mem _ (mem_image_of_mem w hp)), hf⟩

/-- A nonzero stage distinguishing the earlier columns and reflecting matches
for the earlier requirements. -/
structure Reflects (d : I) : Prop where
  /-- There are earlier stages. -/
  pos : ⊥ < d
  /-- The earlier columns have distinct initial segments. -/
  inj : InjOn (fun x : Column ↦ x ∩ Iio d) (⋃ i ∈ Iio d, (E i : Set Column))
  /-- Any match above a given bound can be taken below this stage. -/
  reflects : ∀ b < d, ∀ p : Condition, (p : Set Rule) ⊆ known E b →
    (∃ i ∈ S, b < i ∧ Fits E Y p i) → ∃ i ∈ S, b < i ∧ i < d ∧ Fits E Y p i

/-- Take a stage closed under the bounds needed for all earlier stages. -/
theorem reflects_some : ∃ d : I, Reflects E Y S d := by
  choose f hf hg using stage E Y S
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : I | ∀ b < a, f b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (f b))
  obtain ⟨d, hd, h⟩ := ((isClub_Ioi (⊥ : I)).inter hcf hc).nonempty
  change ∀ b < d, f b < d at h
  refine ⟨d, hd, ?_, ?_⟩
  · intro x hx y hy he
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
    obtain ⟨a, ha, hinj⟩ := hf (max i j)
    exact hinj (mem_iUnion₂.mpr ⟨i, le_max_left i j, hx⟩)
      (mem_iUnion₂.mpr ⟨j, le_max_right i j, hy⟩)
      (cut_mono (ha.trans (h _ (max_lt hi hj))).le he)
  intro b hb p hp he
  obtain ⟨i, hs, hi, hi', hf⟩ := hg b p hp he
  exact ⟨i, hs, hi, hi'.trans (h b hb), hf⟩

end TopologyByExample.WideLindelof
