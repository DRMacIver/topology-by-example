/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Selections
public import TopologyByExample.Spaces.PsiBranchMap
public import TopologyByExample.Theorems.MengerNotHurewicz
import TopologyByExample.Theorems.Transversal.Embedding
import TopologyByExample.Crosswalk.AssertDecl
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Failure of the full transversal dichotomy on coded branches

Take as row n all binary words ending at their (n + 1)-st one. Each coded
branch meets this row at a word whose final position is its n-th value.
Eventually different choices of positions supply a transversal after any
infinite thinning, while cofinite capture on infinitely many rows would
bound all the increasing enumerations simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Function Filter OnePoint

namespace TopologyByExample.Alpha.Branch

open CardinalCharacteristics Ellentuck Orthogonal PsiPartitions ScaleSets TransversalLevels

/-- Cut the range code just after the coordinate indexed by n. -/
private def word (g : ℕ → ℕ) (n : ℕ) : ℕ := prefixCode (rangeCode g) (g n + 1)

/-- The index of the last bit in a nonempty coded word. -/
private def lastPos (p : ℕ) := (FullTree.repr p).2 - 1

/-- The final position recovers the chosen value. -/
private theorem lastPos_word (g : ℕ → ℕ) (n : ℕ) : lastPos (word g n) = g n := by
  rw [lastPos, word, FullTree.repr_length, Nat.add_sub_cancel]

/-- The successive words of a branch have different lengths. -/
private theorem word_injective {g : ℕ → ℕ} (hg : StrictMono g) : Injective (word g) := by
  intro n m h
  apply hg.injective
  rw [← lastPos_word g n, ← lastPos_word g m, h]

/-- All finite words ending in their (n + 1)-st one. -/
private def row (n : ℕ) : Set ℕ := {p | ∃ g, StrictMono g ∧ word g n = p}

/-- Translates of the identity function give arbitrarily long words in every row. -/
private theorem row_infinite (n : ℕ) : (row n).Infinite := by
  let w (k : ℕ) := word (fun i ↦ k + i) n
  have hi : Injective w := by
    intro k l h
    have he := congrArg lastPos h
    simp only [w, lastPos_word] at he
    exact Nat.add_right_cancel he
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨k, rfl⟩
  exact ⟨fun i ↦ k + i, fun _ _ h ↦ Nat.add_lt_add_left h k, rfl⟩

/-- A branch meets a row only at the word obtained by cutting its own code. -/
private theorem eq_word {g : ℕ → ℕ} (hg : StrictMono g) {n p : ℕ} (hp : p ∈ row n)
    (hm : p ∈ range (prefixCode (rangeCode g))) : p = word g n := by
  obtain ⟨f, hf, rfl⟩ := hp
  obtain ⟨k, hk⟩ := hm
  have he := supportEnum_eq_of_prefix (x := ⟨rangeCode f, rangeCode_notMem_finiteSupport hf⟩)
    (y := ⟨rangeCode g, rangeCode_notMem_finiteSupport hg⟩) n (by
      rw [supportEnum_rangeCode hf]
      exact fun i hi ↦ (prefixCode_agree hk.symm hi).symm)
  rw [supportEnum_rangeCode hg, supportEnum_rangeCode hf] at he
  exact hk.symm.trans (congrArg (prefixCode (rangeCode g))
    ((prefixCode_length hk).trans (congrArg Nat.succ he.symm)))

/-- The number of ones in a word determines its row. -/
private theorem rows_disjoint : Pairwise (Disjoint on row) := by
  intro n m h
  apply disjoint_left.mpr
  rintro _ hp ⟨g, hg, rfl⟩
  exact h ((word_injective hg (eq_word hg hp (mem_range_self _))).symm)

/-- Infinitely many words in a row give infinitely many different final positions. -/
private theorem lastPos_infinite {n : ℕ} {B : Set ℕ} (hb : B ⊆ row n) (hi : B.Infinite) :
    (lastPos '' B).Infinite := by
  intro h
  apply hi
  refine (h.biUnion fun k _ ↦ PrefixIntervals.finite_codes (k + 1)).subset fun p hp ↦ ?_
  refine mem_iUnion₂.mpr ⟨_, mem_image_of_mem lastPos hp, ?_⟩
  obtain ⟨g, -, rfl⟩ := hb hp
  rw [lastPos_word]
  exact ⟨rangeCode g, rfl⟩

variable {I : Type} {f : I → ℕ → ℕ}

/-- Each fixed row has finite intersection with every labelled branch. -/
private theorem avoids_row (hf : ∀ i, StrictMono (f i)) (n : ℕ) :
    Avoids (range (branches (range fun i ↦ rangeCode (f i))).trace) (row n) := by
  rintro _ ⟨⟨_, i, rfl⟩, rfl⟩
  exact (finite_singleton (word (f i) n)).subset fun _ hp ↦ eq_word (hf i) hp.1 hp.2

/-- After thinning each row, choose final positions eventually different from
every branch function and lift them to surviving words. -/
private theorem choose_words (hf : ∀ i, StrictMono (f i)) (hd : DifferentSelections f)
    {t : ℕ → Set ℕ} (ht : ∀ n, t n ⊆ row n) (hi : ∀ n, (t n).Infinite) :
    ∃ a : ℕ → ℕ, (∀ n, a n ∈ t n) ∧
      Avoids (range (branches (range fun i ↦ rangeCode (f i))).trace) (range a) := by
  obtain ⟨m, hm, he⟩ := hd _ fun n ↦ lastPos_infinite (ht n) (hi n)
  choose a ha hm' using hm
  refine ⟨a, ha, ?_⟩
  rintro _ ⟨⟨_, i, rfl⟩, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he i)
  refine ((finite_Iio N).image a).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hp⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun hn ↦ hN n hn ?_), rfl⟩
  rw [← hm' n, eq_word (hf i) (ht n (ha n)) hp, lastPos_word]

/-- Bounds on the omitted words give eventual bounds along the captured rows.
Monotonicity extends these bounds to all indices. -/
private theorem bounded_of_rows (hf : ∀ i, StrictMono (f i)) {B : Set ℕ}
    (hb : Avoids (range (branches (range fun i ↦ rangeCode (f i))).trace) B)
    (hm : {n | (row n \ B).Finite}.Infinite) : IsEventuallyBounded (range f) := by
  classical
  choose! b hbound using fun n (hn : (row n \ B).Finite) ↦ (hn.image lastPos).bddAbove
  refine isEventuallyBounded_of_monotone_of_bound_on_infinite hm ?_ b ?_
  · rintro _ ⟨i, rfl⟩
    exact (hf i).monotone
  rintro _ ⟨i, rfl⟩
  let y : (range fun i ↦ rangeCode (f i)) := ⟨_, mem_range_self i⟩
  have hfin := (hb _ (mem_range_self y)).preimage (word_injective (hf i)).injOn
  have he : ∀ᶠ n in atTop, word (f i) n ∉ B := by
    rw [← Nat.cofinite_eq_atTop]
    exact hfin.subset fun _ hn ↦ ⟨not_not.mp hn, mem_range_self _⟩
  filter_upwards [he] with n hn hnm
  exact hbound n hnm ⟨_, ⟨⟨f i, hf i, rfl⟩, hn⟩, lastPos_word _ _⟩

/-- An unbounded family with eventually different selections obstructs the
full transversal dichotomy at infinity in its compactified branch space. -/
theorem not_fullAt_rangeCode (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : DifferentSelections f) :
    ¬FullAt (∞ : (branches (range fun i ↦ rangeCode (f i))).compactum) := by
  let A := branches (range fun i ↦ rangeCode (f i))
  let _ := topology (range A.trace)
  intro h
  have hh : FullAt (0 : ℕ) := by
    apply h.restrict (Psi.injective (range A.trace))
    intro B
    rw [Psi.converges A.almostDisjoint, preimage_image_eq _ (Psi.injective _), converges_iff]
  have hs : Rows 0 row := fun n ↦ ⟨to_countable _, row_infinite n,
    (converges_iff _ _).mpr (avoids_row hf n)⟩
  have ht : ∀ t : ℕ → Set ℕ, (∀ n, t n ⊆ row n) → (∀ n, (t n).Infinite) →
      univ ∈ rowIdeal .hit 0 t := by
    intro t ht hi
    obtain ⟨a, ha, he⟩ := choose_words hf hd ht hi
    exact ⟨range a, (converges_iff _ _).mpr he, fun n _ ↦ ⟨_, ha n, mem_range_self n⟩⟩
  obtain ⟨B, hb, hm⟩ := hh row hs rows_disjoint ht
  exact hu (bounded_of_rows hf ((converges_iff _ _).mp hb) hm)

variable {X : Set (ℕ → ℕ)}

/-- For the range codes of a generalized tower the dichotomy fails at infinity. -/
theorem not_fullAt_generalizedTower (h : GeneralizedTower X) :
    ¬FullAt (∞ : (branches (rangeCode '' X)).compactum) := by
  rw [image_eq_range]
  have hf (i : X) := h.2.1 _ i.property
  exact not_fullAt_rangeCode hf (h.2.2.unbounded hf h.1) h.2.2.differentSelections

/-- The compactified branch space of the range codes of a generalized tower
fails the full transversal dichotomy. -/
theorem not_full_generalizedTower (h : GeneralizedTower X) :
    ¬FullTransversalDichotomy (branches (rangeCode '' X)).compactum :=
  fun hf ↦ not_fullAt_generalizedTower h (hf.out ∞)

assert_standard_axioms not_full_generalizedTower

end TopologyByExample.Alpha.Branch
