/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Order
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.WithBot

/-!
# Inserting intervals immediately before selected sites

At a family of sites in a dense spine, insert copies of another
dense order with no last element. This preserves density and induces an
embedding of the original comb into the enlarged one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.DendriteCombs

variable {I K L : Type} [LinearOrder I] [LinearOrder K] [LinearOrder L]
  {u : K ↪o I} {i j : I} {k m : K} {x y : L}

/-- Insert a copy of L just before each of the sites selected by u. -/
inductive Extended (u : K ↪o I) (L : Type)
  /-- An existing site. -/
  | old (i : I)
  /-- A new site in one of the inserted intervals. -/
  | slot (k : K) (x : L)

namespace Extended

/-- Read an inserted position before its corresponding old site. -/
def code : Extended u L → I ×ₗ WithTop L
  | old i => toLex (i, ⊤)
  | slot k x => toLex (u k, x)

omit [LinearOrder L] in
/-- The two coordinates uniquely specify a site. -/
theorem code_injective : Injective (code (u := u) (L := L)) := by
  rintro (i | ⟨k, x⟩) (j | ⟨m, y⟩) h <;> simp [code] at h <;> simp [h]

instance : LinearOrder (Extended u L) := LinearOrder.lift' code code_injective

/-- The old sites compare in their original order. -/
@[simp]
theorem old_lt_old : old (u := u) (L := L) i < old j ↔ i < j := by
  change code (u := u) (L := L) _ < code (u := u) (L := L) _ ↔ _
  simp [code, Prod.Lex.toLex_lt_toLex]

/-- A new position lies after all positions before its selected site. -/
@[simp]
theorem old_lt_slot : old (u := u) i < slot k x ↔ i < u k := by
  change code (u := u) (L := L) _ < code (u := u) (L := L) _ ↔ _
  simp [code, Prod.Lex.toLex_lt_toLex]

/-- A new position lies before its selected site. -/
@[simp]
theorem slot_lt_old : slot (u := u) k x < old i ↔ u k ≤ i := by
  change code (u := u) (L := L) _ < code (u := u) (L := L) _ ↔ _
  simp [code, Prod.Lex.toLex_lt_toLex, le_iff_lt_or_eq]

/-- New positions follow lexicographic order. -/
theorem slot_lt_slot : slot (u := u) k x < slot m y ↔ k < m ∨ k = m ∧ x < y := by
  change code (u := u) (L := L) _ < code (u := u) (L := L) _ ↔ _
  simp [code, Prod.Lex.toLex_lt_toLex]

/-- Comparison in one inserted interval. -/
@[simp]
theorem same : slot (u := u) k x < slot k y ↔ x < y := by
  simp [slot_lt_slot]

/-- Insertions of dense orders with no last element preserve density. -/
instance [DenselyOrdered I] [DenselyOrdered L] [NoMaxOrder L] :
    DenselyOrdered (Extended u L) where
  dense := by
    rintro (i | ⟨k, x⟩) (j | ⟨m, y⟩) h
    · obtain ⟨a, ha, ha'⟩ := exists_between (old_lt_old.mp h)
      exact ⟨old a, old_lt_old.mpr ha, old_lt_old.mpr ha'⟩
    · obtain ⟨a, ha, ha'⟩ := exists_between (old_lt_slot.mp h)
      exact ⟨old a, old_lt_old.mpr ha, old_lt_slot.mpr ha'⟩
    · obtain ⟨a, ha⟩ := exists_gt x
      exact ⟨slot k a, same.mpr ha, slot_lt_old.mpr (slot_lt_old.mp h)⟩
    rcases slot_lt_slot.mp h with hkm | ⟨he, hxy⟩
    · exact ⟨old (u k), slot_lt_old.mpr le_rfl, old_lt_slot.mpr (u.strictMono hkm)⟩
    subst m
    obtain ⟨a, ha, ha'⟩ := exists_between hxy
    exact ⟨slot k a, same.mpr ha, same.mpr ha'⟩

variable (u) (T : I → Tooth) (U : K → L → Tooth)

/-- The original side orders at old sites, and the inserted side
orders at their new sites. -/
def teeth : Extended u L → Tooth
  | old i => T i
  | slot k x => U k x

/-- Include an old position into the extended comb. -/
def includeOld : Comb T → Comb (teeth u T U)
  | .spine i => .spine (old i)
  | .off i x => .off (old i) x

/-- The old positions give an order embedding. -/
def original : Comb T ↪o Comb (teeth u T U) := by
  refine OrderEmbedding.ofMapLEIff (includeOld u T U) ?_
  rintro (i | ⟨i, x⟩) (j | ⟨j, y⟩)
  · simp only [includeOld, Comb.spine_le, ← not_lt, old_lt_old]
  · exact (Comb.spine_le_off (T := teeth u T U) (i := old i) (j := old j) (x := y)).trans
      ((show old (u := u) (L := L) i ≤ old j ↔ i ≤ j by rw [← not_lt, ← not_lt, old_lt_old]).trans
        Comb.spine_le_off.symm)
  · exact iff_of_false (Comb.not_off_le_spine (T := teeth u T U) (i := old i) x (old j))
      (Comb.not_off_le_spine x j)
  by_cases h : i = j
  · subst j
    exact (Comb.off_le_off (T := teeth u T U) (i := old i) (x := x) (y := y)).trans
      Comb.off_le_off.symm
  exact iff_of_false (fun he ↦ h (old.inj (Comb.site_eq he))) (fun he ↦ h (Comb.site_eq he))

end Extended

end TopologyByExample.DendriteCombs
