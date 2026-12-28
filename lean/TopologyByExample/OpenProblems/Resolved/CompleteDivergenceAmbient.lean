/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergencePrinciple
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceCompact
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Interpreting the table in the universe

For the example after A. Dow's *Compact C-closed spaces need not be sequential*,
identify the levels with the countable ordinals, and read an output at a
node by completing the node to a branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel BinarySplitting

/-- A witness to the table principle in the ambient universe. -/
structure Ambient where
  /-- Its parameters. -/
  D : Chart.{0}
  full : D.T = Set.univ
  laws : D.Laws

namespace Ambient

/-- The ambient class of sets. -/
abbrev Universe := (Set.univ : Set ZFSet.{0})

variable (U : Ambient) {i j : OmegaOne} {x s : ZFSet.{0}}

/-- The order embedding of levels as ordinals. -/
def level (j : OmegaOne) : ZFSet.{0} := aleph1InUnivOrderIso j

/-- Distinct levels have distinct codes. -/
theorem level_injective : Function.Injective level :=
  Subtype.val_injective.comp aleph1InUnivOrderIso.injective

/-- Strict inequality on levels is membership of their codes. -/
theorem level_lt : level i ∈ level j ↔ i < j := aleph1InUnivOrderIso_mem_iff

/-- Any set is available as a parameter. -/
theorem inside (s : ZFSet.{0}) : s ∈ U.D.T := by rw [U.full]; trivial

/-- The height really is the first uncountable ordinal. -/
theorem height : U.D.O = aleph1In Universe := by
  obtain ⟨hw, ho, hn, hc, -⟩ := U.laws.1
  rw [hw, U.full] at hn hc
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_aleph1In (M := Universe)) with
    h | h | h
  · exact (hn (isCountableIn_of_mem_aleph1In h)).elim
  · exact h
  · exact (not_isCountableIn_aleph1In (hc _ h)).elim

/-- A level code belongs to the height. -/
theorem level_mem (i : OmegaOne) : level i ∈ U.D.O := by
  rw [U.height]
  exact (aleph1InUnivOrderIso i).property

/-- Every ordinal below the height codes a level. -/
theorem of_level (hx : x ∈ U.D.O) : ∃ i, level i = x := by
  rw [U.height] at hx
  obtain ⟨i, hi⟩ := aleph1InUnivOrderIso.surjective ⟨_, hx⟩
  exact ⟨i, congrArg Subtype.val hi⟩

/-- Every predecessor of a coded level is a coded level. -/
theorem of_below (hx : x ∈ level j) : ∃ i, i < j ∧ level i = x := by
  have hm := isOrdinal_aleph1In.isTransitive _ (aleph1InUnivOrderIso j).property hx
  obtain ⟨i, hi⟩ := aleph1InUnivOrderIso.surjective ⟨_, hm⟩
  have he : level i = x := congrArg Subtype.val hi
  exact ⟨i, level_lt.mp (he.symm ▸ hx), he⟩

/-- Every natural number gives a row. -/
theorem nat_mem (n : ℕ) : zfNat n ∈ U.D.w := by
  rw [U.laws.1.1]
  exact zfNat_mem_omega n

/-- All row indices are represented. -/
theorem of_nat (hx : x ∈ U.D.w) : ∃ n, zfNat n = x := by
  rw [U.laws.1.1] at hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  exact ⟨n, rfl⟩

/-- On subsets of the height, the given family recognizes ordinary finiteness. -/
theorem finite_iff (hs : s ⊆ U.D.O) : s ∈ U.D.F ↔ s.toSet.Finite := by
  have h := U.laws.1.2.2.2.2 s (U.inside s)
  rw [U.laws.1.1, U.full, Dow.finite_iff, and_iff_right hs] at h
  exact h.trans ⟨IsFiniteIn.finite, isFiniteIn_of_finite (Set.mem_univ _)⟩

/-- The set of true bits of a branch. -/
def code (r : Branch) := ZFSet.sep (fun x ↦ ∃ i, level i = x ∧ r.bit i = true)
  (aleph1In Universe)

/-- Branch codes are subsets of the height. -/
theorem code_sub (r : Branch) : code r ⊆ U.D.O := by
  rw [U.height]
  exact ZFSet.sep_subset

/-- Read the coded branch. -/
theorem mem_code (r : Branch) (i : OmegaOne) : level i ∈ code r ↔ r.bit i = true := by
  rw [code, ZFSet.mem_sep]
  exact ⟨fun ⟨_, _, he, ht⟩ ↦ level_injective he ▸ ht, fun ht ↦
    ⟨(aleph1InUnivOrderIso i).property, i, rfl, ht⟩⟩

open Classical in
/-- Complete the strict prefix by zeroes. -/
def complete (t : Node) : Branch := ⟨fun i ↦ if h : i < t.1 then t.2 ⟨i, h⟩ else false⟩

/-- The completion agrees below the given level. -/
theorem below (r : Branch) (h : i < j) : (complete (path r j)).bit i = r.bit i := by
  simp [complete, path, h]

/-- Coherence for the particular completion used to evaluate a split. -/
theorem agree (r : Branch) (j : OmegaOne) :
    (∀ k ∈ U.D.w, U.D.Light (code (complete (path r j))) k (level j) ↔
      U.D.Light (code r) k (level j)) ∧
    ∀ i ∈ level j, U.D.Bright (code (complete (path r j))) i (level j) ↔
      U.D.Bright (code r) i (level j) := by
  apply (U.laws.2 _ (U.inside _) (U.code_sub _)).1 _ (U.inside _) (U.code_sub _) _ (U.level_mem j)
  intro x hx
  obtain ⟨i, hi, rfl⟩ := of_below hx
  rw [mem_code, mem_code, below r hi]

open Classical in
/-- The Boolean table read at completed nodes. -/
def table : Table where
  row k t := decide (U.D.Light (code (complete t)) (zfNat k) (level t.1))
  colour t i := decide (U.D.Bright (code (complete t)) (level i) (level t.1))

private theorem bit_eq (a b : Bool) (P : Prop) (h : a = true ↔ (b = true ↔ P)) :
    a = b ↔ P := by
  cases a <;> cases b <;> simp_all

/-- Agreement for a row is read on any branch through the node. -/
theorem row_eq (r : Branch) (k : ℕ) (j : OmegaOne) :
    U.table.row k (path r j) = r.bit j ↔ U.D.Row (code r) (zfNat k) (level j) := by
  apply bit_eq
  simp only [table, decide_eq_true_eq]
  exact ((U.agree r j).1 _ (U.nat_mem k)).trans (iff_congr (mem_code r j) Iff.rfl)

/-- Agreement for an earlier exit is read on any branch through the node. -/
theorem colour_eq (r : Branch) (h : i < j) :
    U.table.colour (path r j) i = r.bit j ↔ U.D.Exit (code r) (level i) (level j) := by
  apply bit_eq
  simp only [table, decide_eq_true_eq]
  exact ((U.agree r j).2 _ (level_lt.mpr h)).trans (iff_congr (mem_code r j) Iff.rfl)

/-- The three possible relative positions give the actual pass predicate. -/
theorem pass (r : Branch) (i j : OmegaOne) :
    U.table.Pass r i j ↔ U.D.Exit (code r) (level i) (level j) := by
  have h := (U.laws.2 _ (U.inside _) (U.code_sub r)).2.1 _ (U.level_mem i)
  rcases lt_trichotomy i j with hij | rfl | hji
  · rw [Table.Pass, or_iff_right hij.not_gt, and_iff_right hij, U.colour_eq r hij]
  · exact iff_of_false (by simp [Table.Pass]) h.1
  · exact iff_of_true (.inl hji) (h.2 _ (level_lt.mpr hji))

end Ambient

end TopologyByExample.OpenProblems.Resolved.Dow
