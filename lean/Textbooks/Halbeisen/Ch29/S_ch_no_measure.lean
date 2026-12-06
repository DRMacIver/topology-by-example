/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.ch_no_measure: no finite zero-for-points measure on all subsets of the reals under CH

The item says that Banach and Kuratowski showed that a non-vanishing, finite, σ-additive measure on all
subsets of `ℝ` that is zero for points does not exist when the Continuum Hypothesis holds. The Lean states
this as one theorem: under `CH`, there is no `μ : Set ℝ → ENNReal` with `IsFiniteSigmaMeasure μ`,
`IsZeroForPoints μ` and `¬ VanishesIdentically μ`. "Non-vanishing" is the negation of `VanishesIdentically`.

The argument has two links. The first, that `CH` yields a BK-Matrix, is proved in this file (the private
lemma `exists_bkMatrix_of_ch`), by an explicit diagonal construction indexed by the ordinals below `ℵ₁`.
It does not import the later item 29.S.banach_kuratowski. The second, that a BK-Matrix rules out such a
measure, is the cited 29.S.bk_implies_no_measure. Following the convention for cited results, the second
link is taken as an explicit hypothesis `hBK`, in the form the cited item gives it: the existence of a
BK-Matrix excludes such a measure. The reduction to measures on `[0,1]` (29.S.measure_reduce_unit_interval)
is not used, since the cited form already concerns measures on all subsets of `ℝ`. The reading of "such a
measure" as a measure on all subsets of `ℝ` is the one used here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The index type of the diagonal construction: the ordinals below `ℵ₁`, as a type. Its proper initial
segments are countable, and it has cardinality `ℵ₁`. -/
private abbrev BKIdx : Type := (Cardinal.aleph.{0} 1).ord.ToType

/-- Every proper initial segment of `BKIdx` is countable. -/
private theorem countable_lt_bkIdx (w : BKIdx) : {v : BKIdx | v < w}.Countable := by
  have h2 : Cardinal.mk ({v : BKIdx | v < w} : Set BKIdx) =
      (Ordinal.typein (α := BKIdx) (· < ·) w).card := by
    rw [Ordinal.card_typein]
    rfl
  rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.lt_aleph_one_iff, h2]
  exact Cardinal.lt_ord.1 (Ordinal.typein_lt_self w)

/-- Every initial segment `{v | v ≤ w}` of `BKIdx` is countable. -/
private theorem countable_le_bkIdx (w : BKIdx) : {v : BKIdx | v ≤ w}.Countable := by
  refine Set.Countable.mono ?_ ((countable_lt_bkIdx w).insert w)
  intro v hv
  have hv' : v ≤ w := hv
  rcases hv'.eq_or_lt with h | h
  · exact Set.mem_insert_iff.2 (Or.inl h)
  · exact Set.mem_insert_iff.2 (Or.inr h)

/-- Under the Continuum Hypothesis there is a BK-Matrix. The proof indexes `[0,1]` and the Baire space
by the same `ℵ₁`-sized well-order and assigns to each point a function that exceeds, at a coordinate
chosen from a countable enumeration, every earlier function in the order. -/
private theorem exists_bkMatrix_of_ch (hCH : CH) : ∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A := by
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  obtain ⟨eR⟩ : Nonempty (ℝ ≃ BKIdx) :=
    Cardinal.eq.1 (by rw [Cardinal.mk_real, ← hCH', Cardinal.mk_ord_toType])
  obtain ⟨eN⟩ : Nonempty ((ℕ → ℕ) ≃ BKIdx) :=
    Cardinal.eq.1 (by rw [mk_baire_space, ← hCH', Cardinal.mk_ord_toType])
  -- each initial segment is the range of a sequence
  have hsurj : ∀ w : BKIdx, ∃ s : ℕ → BKIdx, {v : BKIdx | v ≤ w} = Set.range s :=
    fun w => (countable_le_bkIdx w).exists_eq_range ⟨w, le_refl w⟩
  choose s hs using hsurj
  obtain ⟨F, hF⟩ : ∃ F : BKIdx → ℕ → ℕ, ∀ w n, F w n = eN.symm (s w n) n + 1 :=
    ⟨fun w n => eN.symm (s w n) n + 1, fun _ _ => rfl⟩
  -- the function assigned to `w` is not pointwise below the function of any earlier index
  have hkey : ∀ w v : BKIdx, v < w → ¬ (F w ≤ eN.symm v) := by
    intro w v hvw hle
    have hv : v ∈ Set.range (s w) := by
      rw [← hs w]
      exact le_of_lt hvw
    obtain ⟨n, hn⟩ := hv
    have h1 := (Pi.le_def.1 hle) n
    rw [hF, hn] at h1
    omega
  obtain ⟨A, hA⟩ : ∃ A : ℕ → ℕ → Set ℝ,
      ∀ i k, A i k = {x | x ∈ Icc (0 : ℝ) 1 ∧ F (eR x) i = k} :=
    ⟨fun i k => {x | x ∈ Icc (0 : ℝ) 1 ∧ F (eR x) i = k}, fun _ _ => rfl⟩
  have hmem : ∀ i k x, x ∈ A i k ↔ x ∈ Icc (0 : ℝ) 1 ∧ F (eR x) i = k := fun i k x => by
    simp [hA]
  refine ⟨A, ?_⟩
  unfold IsBKMatrix
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i k x hx
    exact ((hmem i k x).1 hx).1
  · intro i
    ext x
    simp only [Set.mem_iUnion]
    constructor
    · rintro ⟨k, hk⟩
      exact ((hmem i k x).1 hk).1
    · intro hx
      exact ⟨F (eR x) i, (hmem _ _ x).2 ⟨hx, rfl⟩⟩
  · intro i k k' hkk'
    rw [Set.disjoint_left]
    intro x hx hx'
    exact hkk' (((hmem i k x).1 hx).2.symm.trans ((hmem i k' x).1 hx').2)
  · intro f
    refine Set.Countable.mono ?_ ((countable_le_bkIdx (eN f)).preimage eR.injective)
    intro x hx
    have hle : ∀ i, F (eR x) i ≤ f i := by
      intro i
      obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 (Set.mem_iInter.1 hx i)
      have h2 := ((hmem i j x).1 hxj).2
      rw [h2]
      exact Set.mem_Iic.1 hj
    have hfle : F (eR x) ≤ eN.symm (eN f) := by
      rw [Equiv.symm_apply_apply]
      exact fun i => hle i
    show eR x ≤ eN f
    by_contra hcon
    exact hkey (eR x) (eN f) (not_le.1 hcon) hfle

/-- Halbeisen 29.S.ch_no_measure. Under the Continuum Hypothesis there is no finite σ-additive measure on
all subsets of `ℝ`, zero for points and not vanishing identically. The hypothesis `hBK` is the cited
result 29.S.bk_implies_no_measure (assumed, not proved here). -/
theorem no_nonvanishing_finite_sigma_measure_of_ch (hCH : CH)
    (hBK : ∀ A : ℕ → ℕ → Set ℝ, IsBKMatrix A →
      ¬ ∃ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ) :
    ¬ ∃ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ := by
  obtain ⟨A, hA⟩ := exists_bkMatrix_of_ch hCH
  exact hBK A hA

end Halbeisen
