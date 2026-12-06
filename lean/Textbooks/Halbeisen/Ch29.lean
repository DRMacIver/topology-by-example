/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# `Halbeisen.Ch29`

This module consolidates 15 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch29.S_ch_no_measure`: Halbeisen 29.S.ch_no_measure: no finite zero-for-points measure on all subsets of the reals under CH
* `Halbeisen.Ch29.S_measure_reduce_unit_interval`: Halbeisen 29.S.measure_reduce_unit_interval: Measures on the unit interval suffice
* `Halbeisen.Ch29.I29_0`: Halbeisen 29.0: BK-matrices and the cardinal 𝔩
* `Halbeisen.Ch29.I29_1`: Halbeisen 29.1: compact closures and pointwise bounds
* `Halbeisen.Ch29.I29_4`: Halbeisen 29.4: the cardinal 𝔩 and K-Lusin sets of size 𝔠
* `Halbeisen.Ch29.S_bk_matrix_iff_k_lusin`: Halbeisen 29.S.bk_matrix_iff_k_lusin: BK-matrices and K-Lusin sets of size continuum
* `Halbeisen.Ch29.S_banach_kuratowski`: Halbeisen 29.S.banach_kuratowski: Theorem of Banach and Kuratowski
* `Halbeisen.Ch29.S_ulam_generalisation`: Halbeisen 29.S.ulam_generalisation: Ulam's generalisation on measures
* `Halbeisen.Ch29.S_lambda_bounds`: Halbeisen 29.S.lambda_bounds: bounds on the cardinal λ(F) of a family of functions
* `Halbeisen.Ch29.S_bk_implies_no_measure`: Halbeisen 29.S.bk_implies_no_measure: a BK-Matrix excludes a measure on all subsets of the reals
* `Halbeisen.Ch29.S_ch_implies_l_omega1`: Halbeisen 29.S.ch_implies_l_omega1: the continuum hypothesis gives `𝔩 = ω₁`
* `Halbeisen.Ch29.I29_2`: Halbeisen 29.2: Lusin sets are K-Lusin sets
* `Halbeisen.Ch29.I29_3`: Halbeisen 29.3: K-Lusin sets and concentrated sets of size continuum
* `Halbeisen.Ch29.I29_5`: Halbeisen 29.5: K-Lusin sets of size 𝔠 and the cardinals 𝔟 and 𝔡
* `Halbeisen.Ch29.S_k_lusin_unbounded`: Halbeisen 29.S.k_lusin_unbounded: K-Lusin sets are the strongly unbounded sets

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_ch_no_measure

/-!
## Halbeisen 29.S.ch_no_measure: no finite zero-for-points measure on all subsets of the reals under CH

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

end S_ch_no_measure

section S_measure_reduce_unit_interval

/-!
## Halbeisen 29.S.measure_reduce_unit_interval: Measures on the unit interval suffice

The item is a parenthetical remark in the chapter's historical prelude: when showing that the Continuum Hypothesis
rules out a finite, σ-additive, non-vanishing measure on all subsets of `ℝ` that is zero for points, it is enough
to look at measures on subsets of the unit interval. We formalize this as an equivalence between the existence of
such a measure on `ℝ` and the existence of one on the subsets of `Set.Icc 0 1` with the same three properties.
The two directions are both included; the reading and its alternative are recorded in the flags of the
translation record.

The notions on the unit interval (a measure on the subsets of `I`, finite, zero for points, vanishing identically)
are used only by this item, so they are local definitions: they are the glossary notions with every quantifier
restricted to subsets of `I`, and values outside `I` are ignored. The σ-additivity clause is the glossary clause
restricted to countable families of pairwise disjoint subsets of `I`. The glossary notions on all subsets of `ℝ`
(`Halbeisen.IsFiniteSigmaMeasure`, `Halbeisen.IsZeroForPoints`, `Halbeisen.VanishesIdentically`) are used unchanged.
The statement does not depend on any result of the book. The proof uses no translation invariance: a measure on
`ℝ` that does not vanish identically has a positive value on some piece `X ∩ [n, n+1)`; the sets `Z ⊆ [0, 1]`
are assigned the measure of their shift `Z + n`, which lies in that piece (the shift is injective, so images of
disjoint families stay disjoint). Conversely, a measure on the subsets of `[0, 1]` is extended to `ℝ` by
restriction: `X ↦ ν (X ∩ [0, 1])`.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function `μ : Set ℝ → ENNReal` is σ-additive on the
subsets of `I` when the measure of a union of a countable, pairwise disjoint family of subsets of `I` is the sum of
the measures of its members. Values on sets not contained in `I` are ignored. -/
def IsSigmaAdditiveOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ (ι : Type) [Countable ι] (X : ι → Set ℝ), (∀ i, X i ⊆ I) →
    Pairwise (fun i j => Disjoint (X i) (X j)) → μ (⋃ i, X i) = ∑' i, μ (X i)

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A finite measure on the subsets of `I`: it is σ-additive on
the subsets of `I` and its value on `I` is not infinite. -/
def IsFiniteSigmaMeasureOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  IsSigmaAdditiveOn I μ ∧ μ I ≠ ⊤

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function on the subsets of `I` is zero for points of `I`
when every singleton contained in `I` has measure zero. -/
def IsZeroForPointsOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ x ∈ I, μ {x} = 0

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function on the subsets of `I` vanishes identically on
`I` when it is zero on every subset of `I`. Non-vanishing is the negation. -/
def VanishesIdenticallyOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ X ⊆ I, μ X = 0

/-- A σ-additive function on `ℝ` stays σ-additive on the subsets of `I` after an injective change of variable
`f`: the images of a countable disjoint family are a countable disjoint family. -/
private lemma isSigmaAdditiveOn_comp_image (I : Set ℝ) {μ : Set ℝ → ENNReal} (hμ : Halbeisen.IsSigmaAdditive μ)
    (f : ℝ → ℝ) (hf : Function.Injective f) : IsSigmaAdditiveOn I (fun Z => μ (f '' Z)) := by
  intro ι _ X _ hX
  simp only [Set.image_iUnion]
  exact hμ ι (fun i => f '' X i) (fun i j hij => (Set.disjoint_image_iff hf).2 (hX hij))

/-- The measure of the empty set is zero for a σ-additive function on the subsets of `I`. -/
private lemma measure_empty_of_isSigmaAdditiveOn {I : Set ℝ} {ν : Set ℝ → ENNReal}
    (h : IsSigmaAdditiveOn I ν) : ν ∅ = 0 := by
  have h0 := h PEmpty (fun _ => ∅) (fun i => i.elim) (by intro i j _; exact i.elim)
  simpa using h0

/-- A σ-additive function on `ℝ` with a non-zero value on some set has a non-zero value on some piece
`X ∩ [n, n+1)` for an integer `n`. -/
private lemma exists_piece_ne_zero {μ : Set ℝ → ENNReal} (hμ : Halbeisen.IsSigmaAdditive μ) {X : Set ℝ}
    (hX : μ X ≠ 0) : ∃ n : ℤ, μ (X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) ≠ 0 := by
  by_contra hc
  simp only [ne_eq, not_exists, not_not] at hc
  apply hX
  have hU : X = ⋃ n : ℤ, X ∩ Ico (n : ℝ) ((n : ℝ) + 1) := by
    ext x
    simp only [mem_iUnion, mem_inter_iff, mem_Ico]
    constructor
    · intro hx
      exact ⟨⌊x⌋, hx, Int.floor_le x, Int.lt_floor_add_one x⟩
    · rintro ⟨n, hx, -⟩
      exact hx
  have hd : Pairwise (fun m n : ℤ => Disjoint (X ∩ Ico (m : ℝ) ((m : ℝ) + 1))
      (X ∩ Ico (n : ℝ) ((n : ℝ) + 1))) := by
    intro m n hmn
    have key : (m : ℝ) + 1 ≤ n ∨ (n : ℝ) + 1 ≤ m := by
      rcases lt_or_gt_of_ne hmn with h | h
      · left
        exact_mod_cast Int.add_one_le_of_lt h
      · right
        exact_mod_cast Int.add_one_le_of_lt h
    have hd0 : Disjoint (Ico (m : ℝ) ((m : ℝ) + 1)) (Ico (n : ℝ) ((n : ℝ) + 1)) := by
      rw [Set.disjoint_left]
      intro x hx hy
      rcases key with h | h <;> linarith [hx.1, hx.2, hy.1, hy.2]
    exact Disjoint.mono inter_subset_right inter_subset_right hd0
  have h2 : μ (⋃ n : ℤ, X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) =
      ∑' n : ℤ, μ (X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) :=
    hμ ℤ (fun n : ℤ => X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) hd
  rw [hU, h2]
  simp only [hc, tsum_zero]

/-- Halbeisen 29.S.measure_reduce_unit_interval. It is enough to consider measures on the unit interval: there is a
finite σ-additive measure on all subsets of `ℝ` that is zero for points and does not vanish identically if and only
if there is one on the subsets of `[0, 1]` with the same three properties. -/
theorem exists_measure_real_iff_exists_measure_unit_interval :
    (∃ μ : Set ℝ → ENNReal,
        IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ) ↔
      (∃ ν : Set ℝ → ENNReal,
        IsFiniteSigmaMeasureOn (Icc 0 1) ν ∧ IsZeroForPointsOn (Icc 0 1) ν ∧
          ¬ VanishesIdenticallyOn (Icc 0 1) ν) := by
  constructor
  · rintro ⟨μ, ⟨hσ, htop⟩, hzero, hnv⟩
    have hz : ∀ x : ℝ, μ {x} = 0 := hzero
    obtain ⟨X, hX⟩ : ∃ X : Set ℝ, μ X ≠ 0 := by
      by_contra hc
      simp only [ne_eq, not_exists, not_not] at hc
      exact hnv hc
    obtain ⟨n, hn⟩ := exists_piece_ne_zero hσ hX
    have hφ : Function.Injective (fun x : ℝ => x + (n : ℝ)) := add_left_injective _
    have hsurj : Function.Surjective (fun x : ℝ => x + (n : ℝ)) := fun y => ⟨y - n, by simp⟩
    obtain ⟨ρ, hρ⟩ := (isSigmaAdditive_iff_exists_measure μ).1 hσ
    refine ⟨fun Z => μ ((fun x : ℝ => x + (n : ℝ)) '' Z), ⟨isSigmaAdditiveOn_comp_image _ hσ _ hφ, ?_⟩,
      ?_, ?_⟩
    · show μ ((fun x : ℝ => x + (n : ℝ)) '' Icc 0 1) ≠ ⊤
      have hle : ρ ((fun x : ℝ => x + (n : ℝ)) '' Icc 0 1) ≤ ρ univ :=
        MeasureTheory.measure_mono (μ := ρ) (subset_univ _)
      simp only [hρ] at hle
      exact ne_top_of_le_ne_top htop hle
    · intro x _
      show μ ((fun x : ℝ => x + (n : ℝ)) '' {x}) = 0
      rw [Set.image_singleton]
      exact hz _
    · unfold VanishesIdenticallyOn
      intro h
      have hsub : (fun x : ℝ => x + (n : ℝ)) ⁻¹' (X ∩ Ico (n : ℝ) ((n : ℝ) + 1)) ⊆ Icc 0 1 := by
        intro x hx
        simp only [Set.mem_preimage, Set.mem_inter_iff, Set.mem_Ico] at hx
        exact ⟨by linarith [hx.2.1], by linarith [hx.2.2]⟩
      have h1 := h _ hsub
      simp only at h1
      rw [Set.image_preimage_eq _ hsurj] at h1
      exact hn h1
  · rintro ⟨ν, ⟨hσ, htop⟩, hzero, hnv⟩
    have hempty := measure_empty_of_isSigmaAdditiveOn hσ
    refine ⟨fun X => ν (X ∩ Icc 0 1), ⟨⟨?_, ?_⟩, ?_, ?_⟩⟩
    · intro ι _ X hX
      show ν ((⋃ i, X i) ∩ Icc 0 1) = ∑' i, ν (X i ∩ Icc 0 1)
      rw [Set.iUnion_inter]
      exact hσ ι (fun i => X i ∩ Icc 0 1) (fun i => inter_subset_right)
        (fun i j hij => Disjoint.mono inter_subset_left inter_subset_left (hX hij))
    · show ν (univ ∩ Icc 0 1) ≠ ⊤
      rw [univ_inter]
      exact htop
    · intro x
      show ν ({x} ∩ Icc 0 1) = 0
      by_cases hx : x ∈ Icc 0 1
      · rw [Set.inter_eq_left.2 (singleton_subset_iff.2 hx)]
        exact hzero x hx
      · rw [Set.singleton_inter_eq_empty.2 hx]
        exact hempty
    · simp only [VanishesIdenticallyOn, not_forall] at hnv
      obtain ⟨Y, hYI, hY⟩ := hnv
      intro h
      have h' := h Y
      simp only [Set.inter_eq_left.2 hYI] at h'
      exact hY h'

end Halbeisen

end S_measure_reduce_unit_interval

section I29_0

/-!
## Halbeisen 29.0: BK-matrices and the cardinal 𝔩

The item states that a Banach–Kuratowski matrix exists exactly when the cardinal `𝔩` equals `ω₁`. The
matrix is `IsBKMatrix`, a family of subsets of `[0,1]` indexed by pairs of naturals, and `𝔩` is
`lCardinal`, the least value of `λ(F)` over families of functions in the Baire space of size `𝔠`. The
statement is a single equivalence, with `ω₁` written as `Cardinal.aleph 1`. The proof has two directions.
From a matrix, the family of functions whose sections are nonempty has size `𝔠`, and every initial
segment of it is countable, so `𝔩 ≤ ω₁`; the reverse inequality is the general lower bound on `𝔩`.
From `𝔩 = ω₁`, a family of size `𝔠` with `λ(F) = ω₁` is indexed by the reals of `[0,1]`, and the
coordinates of the indexing give the matrix.

No claim of the item is deferred. The item needs no Cited or Related Result proposition beyond the
glossary.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The family of functions `f : ω → ω` whose sections `⋂ i, A i (f i)` are nonempty. -/
private def bkFamily (A : ℕ → ℕ → Set ℝ) : Set (ℕ → ℕ) :=
  {f | (⋂ i, A i (f i)).Nonempty}

/-- A set of functions is countable exactly when its cardinality is below `ω₁`. -/
private lemma countable_iff_card_lt_aleph_one (s : Set (ℕ → ℕ)) :
    s.Countable ↔ Cardinal.mk ↥s < Cardinal.aleph 1 :=
  Set.countable_coe_iff.symm.trans (Cardinal.mk_le_aleph0_iff.symm.trans Cardinal.lt_aleph_one_iff.symm)

/-- If every initial segment `{f ∈ F | f ≤ g}` is countable, then `λ(F) ≤ ω₁`. -/
private lemma lambdaF_le_aleph_one_of {F : Set (ℕ → ℕ)}
    (h : ∀ g : ℕ → ℕ, ({f ∈ F | f ≤ g} : Set (ℕ → ℕ)).Countable) :
    lambdaF F ≤ Cardinal.aleph 1 := by
  have hmem : Cardinal.aleph 1 ∈ lambdaSet F := fun g => (countable_iff_card_lt_aleph_one _).1 (h g)
  exact csInf_le' hmem

/-- For a Banach–Kuratowski matrix, every initial segment of `bkFamily A` is countable: a member `f` is
sent to a point of its section, and the points are distinct because the columns are disjoint. -/
private lemma below_countable_I29_0 {A : ℕ → ℕ → Set ℝ} (hA : IsBKMatrix A) (g : ℕ → ℕ) :
    ({f ∈ bkFamily A | f ≤ g} : Set (ℕ → ℕ)).Countable := by
  obtain ⟨-, -, hdisj, hcount⟩ := hA
  have hw : ∀ f : ↥(bkFamily A), ∃ x, x ∈ ⋂ i, A i (f.1 i) := fun f => f.2
  choose xf hxf using hw
  have hC := hcount g
  have hmap : ∀ p : ↥({f ∈ bkFamily A | f ≤ g} : Set (ℕ → ℕ)),
      xf ⟨p.1, p.2.1⟩ ∈ ⋂ i, ⋃ j ∈ Iic (g i), A i j := fun p =>
    mem_iInter.2 fun i => mem_iUnion₂.2 ⟨p.1 i, mem_Iic.2 (Pi.le_def.1 p.2.2 i),
      mem_iInter.1 (hxf ⟨p.1, p.2.1⟩) i⟩
  let φ : ↥({f ∈ bkFamily A | f ≤ g} : Set (ℕ → ℕ)) → ↥(⋂ i, ⋃ j ∈ Iic (g i), A i j) :=
    fun p => ⟨xf ⟨p.1, p.2.1⟩, hmap p⟩
  have hinj : Function.Injective φ := by
    intro p q hpq
    have hxeq : xf ⟨p.1, p.2.1⟩ = xf ⟨q.1, q.2.1⟩ := congrArg Subtype.val hpq
    apply Subtype.ext
    funext i
    by_contra hne
    have hp : xf ⟨p.1, p.2.1⟩ ∈ A i (p.1 i) := mem_iInter.1 (hxf ⟨p.1, p.2.1⟩) i
    have hq : xf ⟨p.1, p.2.1⟩ ∈ A i (q.1 i) := by
      rw [hxeq]
      exact mem_iInter.1 (hxf ⟨q.1, q.2.1⟩) i
    exact Set.disjoint_left.1 (hdisj i _ _ hne) hp hq
  have : Countable ↥(⋂ i, ⋃ j ∈ Iic (g i), A i j) := Set.countable_coe_iff.2 hC
  exact Set.countable_coe_iff.1 hinj.countable

/-- For a Banach–Kuratowski matrix, the family `bkFamily A` has cardinality `𝔠`. It has at most `𝔠`
members, and the sections cover `[0,1]`: if it had fewer than `𝔠` members, the cover by countable sets
would be too small. -/
private lemma bkFamily_card {A : ℕ → ℕ → Set ℝ} (hA : IsBKMatrix A) :
    Cardinal.mk ↥(bkFamily A) = Cardinal.continuum := by
  obtain ⟨-, hcov, -, hcount⟩ := hA
  apply le_antisymm
  · calc Cardinal.mk ↥(bkFamily A) ≤ Cardinal.mk (ℕ → ℕ) := Cardinal.mk_set_le _
      _ = Cardinal.continuum := mk_baire_space
  · by_contra hlt
    have hlt' : Cardinal.mk ↥(bkFamily A) < Cardinal.continuum := not_le.1 hlt
    have hK : ∀ i, ∀ x ∈ Icc (0 : ℝ) 1, ∃ k, x ∈ A i k := fun i x hx => by
      have hx' : x ∈ ⋃ k, A i k := by
        rw [hcov i]
        exact hx
      exact mem_iUnion.1 hx'
    choose! K hK using hK
    have hcov' : Icc (0 : ℝ) 1 ⊆ ⋃ f : ↥(bkFamily A), ⋂ i, A i (f.1 i) := fun x hx =>
      mem_iUnion.2 ⟨⟨fun i => K i x, ⟨x, mem_iInter.2 fun i => hK i x hx⟩⟩,
        mem_iInter.2 fun i => hK i x hx⟩
    have hpc : ∀ f : ↥(bkFamily A), (⋂ i, A i (f.1 i)).Countable := fun f =>
      (hcount f.1).mono fun x hx =>
        mem_iInter.2 fun i => mem_iUnion₂.2 ⟨f.1 i, mem_Iic.2 le_rfl, mem_iInter.1 hx i⟩
    have hS : Cardinal.mk ↥(Icc (0 : ℝ) 1) ≤ Cardinal.mk ↥(⋃ f : ↥(bkFamily A), ⋂ i, A i (f.1 i)) :=
      Cardinal.mk_le_mk_of_subset hcov'
    have hU : Cardinal.mk ↥(⋃ f : ↥(bkFamily A), ⋂ i, A i (f.1 i)) ≤
        Cardinal.mk ↥(bkFamily A) * Cardinal.aleph0 := by
      refine (Cardinal.mk_iUnion_le _).trans ?_
      gcongr
      exact ciSup_le' fun f => Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (hpc f))
    have hlt2 : Cardinal.mk ↥(bkFamily A) * Cardinal.aleph0 < Cardinal.continuum :=
      Cardinal.mul_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt' Cardinal.aleph0_lt_continuum
    have hIcc : Cardinal.mk ↥(Icc (0 : ℝ) 1) = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
    rw [hIcc] at hS
    exact lt_irrefl _ (hS.trans_lt (hU.trans_lt hlt2))

/-- Halbeisen 29.0. A Banach–Kuratowski matrix exists if and only if `𝔩 = ω₁`. -/
theorem exists_bkMatrix_iff_lCardinal_eq_aleph_one :
    (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) ↔ lCardinal = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨A, hA⟩
    refine le_antisymm ?_ aleph_one_le_lCardinal
    exact (lCardinal_le_lambdaF (bkFamily_card hA)).trans (lambdaF_le_aleph_one_of (below_countable_I29_0 hA))
  · intro hl
    obtain ⟨F, hF, hlam⟩ := exists_lambdaF_eq_lCardinal
    rw [hl] at hlam
    have hmem : Cardinal.aleph 1 ∈ lambdaSet F := by
      rw [← hlam]
      exact csInf_mem (lambdaSet_nonempty F)
    have hcard : ∀ g : ℕ → ℕ, ({f ∈ F | f ≤ g} : Set (ℕ → ℕ)).Countable := fun g =>
      (countable_iff_card_lt_aleph_one _).2 (hmem g)
    have hc : Cardinal.mk ↥(Icc (0 : ℝ) 1) = Cardinal.mk ↥F := by
      rw [Cardinal.mk_Icc_real zero_lt_one, hF]
    obtain ⟨e⟩ := Cardinal.eq.1 hc
    refine ⟨fun i k => {x | ∃ h : x ∈ Icc (0 : ℝ) 1, ((e ⟨x, h⟩ : ↥F) : ℕ → ℕ) i = k}, ?_, ?_, ?_, ?_⟩
    · intro i k x hx
      obtain ⟨h, -⟩ := hx
      exact h
    · intro i
      refine Set.ext fun x => ⟨fun hx => ?_, fun hx => ?_⟩
      · obtain ⟨k, h, -⟩ := mem_iUnion.1 hx
        exact h
      · exact mem_iUnion.2 ⟨((e ⟨x, hx⟩ : ↥F) : ℕ → ℕ) i, hx, rfl⟩
    · intro i k k' hkk'
      refine Set.disjoint_left.2 fun x hx hx' => ?_
      obtain ⟨h, hk⟩ := hx
      obtain ⟨h', hk'⟩ := hx'
      exact hkk' (hk.symm.trans hk')
    · intro f
      let Y : Set (Icc (0 : ℝ) 1) := {y | ((e y : ↥F) : ℕ → ℕ) ≤ f}
      let ψ : ↥Y → ↥({h ∈ F | h ≤ f} : Set (ℕ → ℕ)) := fun y =>
        ⟨(e y.1 : ↥F).1, (e y.1).2, y.2⟩
      have hinj : Function.Injective ψ := by
        intro y z hyz
        have h1 : ((e y.1 : ↥F) : ℕ → ℕ) = ((e z.1 : ↥F) : ℕ → ℕ) :=
          congrArg (fun w : ↥({h ∈ F | h ≤ f} : Set (ℕ → ℕ)) => w.1) hyz
        exact Subtype.ext (e.injective (Subtype.ext h1))
      have : Countable ↥({h ∈ F | h ≤ f} : Set (ℕ → ℕ)) := Set.countable_coe_iff.2 (hcard f)
      have hYc : Countable ↥Y := hinj.countable
      have hYs : Y.Countable := Set.countable_coe_iff.1 hYc
      refine (hYs.image Subtype.val).mono ?_
      intro x hx
      have hxI : x ∈ Icc (0 : ℝ) 1 := by
        obtain ⟨j, -, h, -⟩ := mem_iUnion₂.1 (mem_iInter.1 hx 0)
        exact h
      refine ⟨⟨x, hxI⟩, ?_, rfl⟩
      show ((e ⟨x, hxI⟩ : ↥F) : ℕ → ℕ) ≤ f
      refine Pi.le_def.2 fun i => ?_
      obtain ⟨j, hj, h', heq⟩ := mem_iUnion₂.1 (mem_iInter.1 hx i)
      exact (show ((e ⟨x, hxI⟩ : ↥F) : ℕ → ℕ) i = j from heq).trans_le (mem_Iic.1 hj)

end Halbeisen

end I29_0

section I29_1

/-!
## Halbeisen 29.1: compact closures and pointwise bounds

The statement says that the closure of a set `A` of functions `ℕ → ℕ` is compact exactly when some single
function bounds every member of `A` pointwise. Compactness is the book's notion for subsets of the Baire
space, `IsBaireCompact` (covers by basic open sets), and the pointwise order is Lean's order on `ℕ → ℕ`.

The proof follows the book's two directions. If the closure is compact, each coordinate projection maps it
to a compact subset of `ℕ`, which is finite and so bounded; these bounds form the function `f₀`. This is the
book's observation that each set of values `{g(n) : g ∈ A}` must be finite, obtained from compactness
directly rather than through the finitely branching tree. Conversely, if `A` lies below `f₀`, the closure
lies in the box `{f | f ≤ f₀}`, which is a product of finite sets and hence compact, and a closed subset of a
compact set is compact.
-/

namespace Halbeisen

open Set

/-- A compact subset of the Baire space is bounded pointwise by a single function: each coordinate
projection maps it to a compact subset of `ℕ`, which is bounded above. -/
private theorem exists_bound_of_isCompact_I29_1 {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ f₀ : ℕ → ℕ, K ⊆ {f | f ≤ f₀} := by
  have hb : ∀ n : ℕ, ∃ b : ℕ, ∀ g ∈ K, g n ≤ b := fun n => by
    obtain ⟨b, hb⟩ := hK.bddAbove_image (continuous_apply n).continuousOn
    exact ⟨b, fun g hg => hb ⟨g, hg, rfl⟩⟩
  choose f₀ hf₀ using hb
  exact ⟨f₀, fun g hg => Pi.le_def.2 fun n => hf₀ n g hg⟩

/-- The set of functions bounded pointwise by `f₀` is a product of finite intervals, hence compact. -/
private theorem isCompact_le_bound (f₀ : ℕ → ℕ) : IsCompact {f : ℕ → ℕ | f ≤ f₀} := by
  have h : {f : ℕ → ℕ | f ≤ f₀} = Set.pi Set.univ fun n => Set.Iic (f₀ n) := by
    ext f
    simp [Pi.le_def]
  rw [h]
  exact isCompact_univ_pi fun n => (Set.finite_Iic (f₀ n)).isCompact

/-- Halbeisen 29.1. The closure of a set `A` of functions in the Baire space is compact if and only if
there is one function `f₀` with `f ≤ f₀` pointwise for every `f ∈ A`. -/
theorem isBaireCompact_closure_iff_bounded (A : Set (ℕ → ℕ)) :
    IsBaireCompact (closure A) ↔ ∃ f₀ : ℕ → ℕ, A ⊆ {f | f ≤ f₀} := by
  constructor
  · intro h
    obtain ⟨f₀, hf⟩ := exists_bound_of_isCompact_I29_1 (isCompact_of_isBaireCompact h)
    exact ⟨f₀, (subset_closure).trans hf⟩
  · rintro ⟨f₀, hA⟩
    apply isBaireCompact_of_isCompact
    exact (isCompact_le_bound f₀).of_isClosed_subset isClosed_closure
      (closure_minimal hA (isCompact_le_bound f₀).isClosed)

end Halbeisen

end I29_1

section I29_4

/-!
## Halbeisen 29.4: the cardinal 𝔩 and K-Lusin sets of size 𝔠

The statement says that the cardinal `𝔩` equals `ω₁` exactly when some K-Lusin set has cardinality `𝔠`.
Here `𝔩` is the glossary's `lCardinal`, the least value of `λ(F)` over families of size `𝔠` in the Baire
space, and a K-Lusin set is `IsKLusinSet`, which requires the set to be uncountable and to meet every
compact set in a countable set.

The proof follows the book's two directions, using Lemma 29.1 (imported here as `isBaireCompact_closure_iff_bounded`)
to bound compact sets and closures of pointwise lower sets by a single function.

For the forward direction, a family `F` of size `𝔠` with `λ(F) = ω₁` has the property that each set
`{f ∈ F : f ≤ g}` is countable, because `ω₁` is attained as a minimum. Each compact `K` lies below some `g`,
so `F ∩ K` is countable, and `F` is uncountable since its size is `𝔠`.

For the converse, a K-Lusin set `X` of size `𝔠` meets each lower set `{f : f ≤ g}` (contained in the compact
closure of that set) in a countable set, so `λ(X) ≤ ω₁`. The lower bound `ω₁ ≤ λ(X)` holds because `X` has
size `𝔠`, and `𝔩 ≤ λ(X)` together with `ω₁ ≤ 𝔩` gives `𝔩 = ω₁`.
-/

namespace Halbeisen

open Set

/-- Every compact subset of the Baire space lies below a single function: it is a compact set, hence closed,
so it equals its closure, and Lemma 29.1 gives the bound. -/
private theorem exists_bound_of_isBaireCompact {K : Set (ℕ → ℕ)} (hK : IsBaireCompact K) :
    ∃ g : ℕ → ℕ, K ⊆ {f | f ≤ g} := by
  have hc : IsClosed K := (isCompact_of_isBaireCompact hK).isClosed
  exact (isBaireCompact_closure_iff_bounded K).1 (by rw [hc.closure_eq]; exact hK)

/-- Halbeisen 29.4. The cardinal `𝔩` takes the value `ω₁` precisely when some K-Lusin subset of the Baire
space has `𝔠` many elements. -/
theorem lCardinal_eq_aleph_one_iff_exists_kLusinSet :
    lCardinal = Cardinal.aleph 1 ↔
      ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  constructor
  · intro h
    obtain ⟨F, hF, hlam⟩ := exists_lambdaF_eq_lCardinal
    rw [h] at hlam
    -- the minimum `λ(F) = ω₁` is itself a member of `lambdaSet F`
    have hmem : lambdaF F ∈ lambdaSet F := csInf_mem (lambdaSet_nonempty F)
    rw [hlam] at hmem
    have hcount : ∀ g : ℕ → ℕ, ({f ∈ F | f ≤ g} : Set (ℕ → ℕ)).Countable := fun g =>
      Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 (hmem g))
    refine ⟨F, ⟨?_, ?_⟩, hF⟩
    · intro hc
      have hct : Countable ↥F := Set.countable_coe_iff.2 hc
      have h1 : Cardinal.mk ↥F ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
      rw [hF] at h1
      exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
    · intro K hK
      obtain ⟨g, hKg⟩ := exists_bound_of_isBaireCompact hK
      have hsub : (F ∩ K) ⊆ {f ∈ F | f ≤ g} := fun f hf => ⟨hf.1, hKg hf.2⟩
      exact Set.Countable.mono hsub (hcount g)
  · rintro ⟨X, hXl, hXc⟩
    -- every lower set `{f ∈ X : f ≤ g}` is countable, since it lies in a compact set meeting `X` countably
    have hmemX : Cardinal.aleph 1 ∈ lambdaSet X := by
      rw [lambdaSet, Set.mem_ofPred_eq]
      intro g
      have hcl : IsBaireCompact (closure {f : ℕ → ℕ | f ≤ g}) :=
        (isBaireCompact_closure_iff_bounded _).2 ⟨g, Set.Subset.rfl⟩
      have hcount : (X ∩ closure {f : ℕ → ℕ | f ≤ g}).Countable := hXl.2 _ hcl
      have hsub : ({f ∈ X | f ≤ g} : Set (ℕ → ℕ)) ⊆ X ∩ closure {f : ℕ → ℕ | f ≤ g} :=
        fun f hf => ⟨hf.1, subset_closure hf.2⟩
      exact Cardinal.lt_aleph_one_iff.2
        (Cardinal.le_aleph0_iff_set_countable.2 (Set.Countable.mono hsub hcount))
    have hle : lambdaF X ≤ Cardinal.aleph 1 := csInf_le' hmemX
    have hge : Cardinal.aleph 1 ≤ lambdaF X := aleph_one_le_lambdaF_of_card hXc
    have heq : lambdaF X = Cardinal.aleph 1 := le_antisymm hle hge
    have h1 : lCardinal ≤ lambdaF X := lCardinal_le_lambdaF hXc
    rw [heq] at h1
    exact le_antisymm h1 aleph_one_le_lCardinal

end Halbeisen

end I29_4

section S_bk_matrix_iff_k_lusin

/-!
## Halbeisen 29.S.bk_matrix_iff_k_lusin: BK-matrices and K-Lusin sets of size continuum

The item records that a Banach–Kuratowski matrix exists exactly when there is a K-Lusin set of cardinality
`𝔠`. The proof chains two equivalences established earlier in this chapter: a BK-matrix exists exactly when
`𝔩 = ω₁`, and `𝔩 = ω₁` exactly when a K-Lusin set of size `𝔠` exists. The Lean statement is a single
equivalence, using the glossary notions `IsBKMatrix`, `IsKLusinSet` and `Cardinal.continuum`; the existence
of a matrix is an existential over `ℕ → ℕ → Set ℝ`. The reading taken for "the Banach–Kuratowski Theorem" is
its conclusion, the existence of a BK-matrix, as the item's own proof reference indicates. The item has no
deferred parts, and no Cited or Related Result proposition is needed. The two imported equivalences are
the results of Halbeisen 29.0 and 29.4.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.bk_matrix_iff_k_lusin. A BK-matrix exists if and only if there is a K-Lusin set
of cardinality the continuum. -/
theorem exists_bkMatrix_iff_exists_kLusinSet_card_continuum :
    (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) ↔
      ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  exact exists_bkMatrix_iff_lCardinal_eq_aleph_one.trans lCardinal_eq_aleph_one_iff_exists_kLusinSet

end Halbeisen

end S_bk_matrix_iff_k_lusin

section S_banach_kuratowski

/-!
## Halbeisen 29.S.banach_kuratowski: Theorem of Banach and Kuratowski

Under the Continuum Hypothesis, a BK-Matrix exists. The Lean statement uses the glossary predicate
`Halbeisen.IsBKMatrix` (29.D.bk_matrix), which carries the three clauses of the book's definition
(each set lies in the unit interval, the columns cover it, distinct columns are disjoint, and the
intersections over the rows are countable) together with the requirement that the matrix be indexed
by pairs of naturals. The hypothesis is `Halbeisen.CH` at universe `0`.

The proof indexes the reals and the Baire space by the ordinal `ω₁`, using CH for both cardinalities.
A transfinite recursion produces a sequence `F` of functions in `ω^ω` in which each new term
eventually dominates the earlier ones and escapes a prescribed function everywhere. Every function
is then bounded below in the sequence only by an initial segment, which is countable. Sending a real
`x` to `F (e x)`, for an injection `e` of the reals into `ω₁`, gives the matrix: the column of `x` in
row `i` is the value of `F (e x)` at `i`.
-/

namespace Halbeisen

open Set

/-- Eventual domination of natural-number sequences: `f` is pointwise at most `g` from some stage on. -/
private def Dom (f g : ℕ → ℕ) : Prop :=
  ∃ m : ℕ, ∀ n, m ≤ n → f n ≤ g n

private lemma dom_refl (f : ℕ → ℕ) : Dom f f :=
  ⟨0, fun _ _ => le_rfl⟩

private lemma dom_of_le {f g : ℕ → ℕ} (h : ∀ n, f n ≤ g n) : Dom f g :=
  ⟨0, fun n _ => h n⟩

private lemma dom_trans {f g h : ℕ → ℕ} (hfg : Dom f g) (hgh : Dom g h) : Dom f h := by
  obtain ⟨m, hm⟩ := hfg
  obtain ⟨m', hm'⟩ := hgh
  exact ⟨max m m', fun n hn => le_trans (hm n ((le_max_left m m').trans hn))
    (hm' n ((le_max_right m m').trans hn))⟩

private lemma not_dom_of_lt {f g : ℕ → ℕ} (h : ∀ n, g n < f n) : ¬ Dom f g := by
  rintro ⟨m, hm⟩
  exact absurd (hm m le_rfl) (not_le.2 (h m))

/-- A countable family of sequences has a common eventual upper bound. -/
private lemma exists_dom_bound {ι : Type} [Countable ι] (φ : ι → ℕ → ℕ) :
    ∃ h : ℕ → ℕ, ∀ i, Dom (φ i) h := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨fun _ => 0, fun i => isEmptyElim i⟩
  · obtain ⟨s, hs⟩ := exists_surjective_nat ι
    refine ⟨fun n => (Finset.range (n + 1)).sup (fun m => φ (s m) n), fun i => ?_⟩
    obtain ⟨m, rfl⟩ := hs i
    refine ⟨m, fun n hn => ?_⟩
    exact Finset.le_sup (f := fun m' => φ (s m') n) (Finset.mem_range.2 (Nat.lt_succ_of_le hn))

/-- A well-ordered index type with countable proper initial segments carries a sequence `F` of
functions which is increasing for eventual domination, escapes each `g α` pointwise, and is bounded
below, on every set of the form `{α | F α dominated by f}`, by an initial segment. -/
private lemma exists_scale {W : Type} [LinearOrder W] [WellFoundedLT W]
    (hIio : ∀ β : W, (Iio β).Countable) (g : W → ℕ → ℕ) (hg : Function.Surjective g) :
    ∃ F : W → ℕ → ℕ, (∀ α n, g α n < F α n) ∧ (∀ β α, β ≤ α → Dom (F β) (F α)) ∧
      ∀ f : ℕ → ℕ, ∃ β₀ : W, ∀ α, Dom (F α) f → α < β₀ := by
  have hB : ∀ (α : W) (φ : Iio α → ℕ → ℕ), ∃ h : ℕ → ℕ, ∀ i, Dom (φ i) h := by
    intro α φ
    have : Countable (Iio α) := (hIio α).to_subtype
    exact exists_dom_bound φ
  choose B hB using hB
  let G : (α : W) → (∀ y, y < α → ℕ → ℕ) → ℕ → ℕ :=
    fun α IH n => B α (fun i => IH i.1 i.2) n + g α n + 1
  let F : W → ℕ → ℕ := WellFounded.fix (C := fun _ => ℕ → ℕ) wellFounded_lt G
  have hFe : ∀ α n, F α n = B α (fun i => F i.1) n + g α n + 1 :=
    fun α n => congrFun (WellFounded.fix_eq wellFounded_lt G α) n
  have hgt : ∀ α n, g α n < F α n := fun α n => by
    rw [hFe α n]; omega
  have hstep : ∀ i α : W, i < α → Dom (F i) (F α) := by
    intro i α hi
    refine dom_trans (hB α (fun j => F j.1) ⟨i, hi⟩) (dom_of_le fun n => ?_)
    rw [hFe α n]; omega
  have hdom : ∀ β α : W, β ≤ α → Dom (F β) (F α) := by
    intro β α hβα
    rcases hβα.lt_or_eq with h | rfl
    · exact hstep β α h
    · exact dom_refl _
  refine ⟨F, hgt, hdom, ?_⟩
  intro f
  obtain ⟨γ, rfl⟩ := hg f
  by_contra hcon
  push Not at hcon
  obtain ⟨α, hα, hγα⟩ := hcon γ
  exact not_dom_of_lt (hgt γ) (dom_trans (hdom γ α hγα) hα)

/-- Initial segments of the ordinal `ω₁`, viewed as a type, are countable. -/
private lemma countable_Iio_toType (β : (Ordinal.omega.{0} 1).ToType) :
    (Set.Iio β).Countable := by
  have hφinj : Function.Injective (fun x : (Ordinal.omega.{0} 1).ToType =>
      (Ordinal.ToType.mk.symm x).1) :=
    Subtype.val_injective.comp Ordinal.ToType.mk.symm.injective
  have hφlt : ∀ x y : (Ordinal.omega.{0} 1).ToType, x < y →
      (Ordinal.ToType.mk.symm x).1 < (Ordinal.ToType.mk.symm y).1 := fun x y hxy =>
    Subtype.coe_lt_coe.2 (Ordinal.ToType.mk.symm.strictMono hxy)
  have hcount : (Set.Iio (Ordinal.ToType.mk.symm β).1).Countable :=
    Cardinal.countable_Iio_of_lt_omega_one (Ordinal.ToType.mk.symm β).2
  exact (hcount.preimage hφinj).mono (fun x hx => hφlt x β hx)

/-- Halbeisen 29.S.banach_kuratowski. If the Continuum Hypothesis holds, then there is a BK-Matrix. -/
theorem exists_isBKMatrix_of_ch (hCH : CH) : ∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A := by
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  have hW : Cardinal.mk (Ordinal.ToType (Ordinal.omega.{0} 1)) = Cardinal.aleph.{0} 1 := by
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hR : Cardinal.mk ℝ = Cardinal.mk (Ordinal.ToType (Ordinal.omega.{0} 1)) := by
    rw [Cardinal.mk_real, hW]; exact hCH'.symm
  have hN : Cardinal.mk (ℕ → ℕ) = Cardinal.mk (Ordinal.ToType (Ordinal.omega.{0} 1)) := by
    rw [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0, hW]; exact hCH'.symm
  obtain ⟨e⟩ := Cardinal.eq.1 hR
  obtain ⟨σ⟩ := Cardinal.eq.1 hN
  obtain ⟨F, hgt, hdom, hbound⟩ :=
    exists_scale countable_Iio_toType σ.symm σ.symm.surjective
  refine ⟨fun i k => Icc (0 : ℝ) 1 ∩ {x | F (e x) i = k}, ?_⟩
  unfold IsBKMatrix
  refine ⟨fun i k => inter_subset_left, fun i => ?_, fun i k k' hkk' => ?_, fun f => ?_⟩
  · ext x
    simp only [mem_iUnion, mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨k, hk, -⟩
      exact hk
    · intro hx
      exact ⟨F (e x) i, hx, rfl⟩
  · rw [Set.disjoint_left]
    rintro x ⟨-, hx⟩ ⟨-, hx'⟩
    have h1 : F (e x) i = k := hx
    have h2 : F (e x) i = k' := hx'
    exact hkk' (h1.symm.trans h2)
  · obtain ⟨β₀, hβ₀⟩ := hbound f
    refine ((countable_Iio_toType β₀).preimage e.injective).mono ?_
    intro x hx
    have hle : ∀ i, F (e x) i ≤ f i := by
      intro i
      have hi := mem_iInter.1 hx i
      simp only [mem_iUnion, mem_Iic, exists_prop] at hi
      obtain ⟨j, hj, hxj⟩ := hi
      have h1 : F (e x) i = j := hxj.2
      omega
    show e x < β₀
    exact hβ₀ (e x) (dom_of_le hle)

end Halbeisen

end S_banach_kuratowski

section S_ulam_generalisation

/-!
## Halbeisen 29.S.ulam_generalisation: Ulam's generalisation on measures

The book mentions, without proof, a strengthening due to Ulam of the measure-theoretic results of
Banach and Kuratowski. In brief, it asserts that a set-theoretic obstruction (the absence of large
regular limit cardinals up to the continuum) forces every countably additive, finite, real-line measure
that gives singletons no mass to be trivial. The book cites the literature for it and gives no proof,
so the claim is recorded as the cited proposition `Cited.ulam_generalisation`, a `Prop`-valued
definition, and is not a theorem.

The glossary of Chapter 29 supplies the measure notions: `IsFiniteSigmaMeasure` (σ-additive with total
mass not infinite), `IsZeroForPoints`, and `VanishesIdentically`, on functions `Set ℝ → ENNReal`. The
notion of a weakly inaccessible cardinal is not in the glossary. It is used only by this item, so it is
defined in this file (`IsWeaklyInaccessible`, read as an uncountable regular limit cardinal in the sense
of the Chapter 3 glossary). The hypothesis about cardinals is quantified over `Cardinal.{0}`, since the
measures live on `ℝ`.

No part of the item is deferred. No hypothesis is added or removed, and no degenerate case is excluded:
the zero measure satisfies every hypothesis and conclusion alike.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 29.S.ulam_generalisation. A cardinal is weakly inaccessible when it is uncountable, regular
and a limit cardinal. Only this item uses the notion, so it is defined here and not in the glossary.
new. -/
def IsWeaklyInaccessible (κ : Cardinal.{0}) : Prop :=
  Cardinal.aleph0 < κ ∧ IsRegularCardinal κ ∧ IsLimitCardinal κ

/-- Halbeisen 29.S.ulam_generalisation (cited, not proved in the book). Assuming that no cardinal at most the
continuum is weakly inaccessible, each finite countably additive measure on all subsets of `ℝ` that
assigns zero to singletons is identically zero. -/
def Cited.ulam_generalisation : Prop :=
  (∀ κ : Cardinal.{0}, κ ≤ Cardinal.continuum → ¬ IsWeaklyInaccessible κ) →
    ∀ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ → IsZeroForPoints μ → VanishesIdentically μ

end Halbeisen

end S_ulam_generalisation

section S_lambda_bounds

/-!
## Halbeisen 29.S.lambda_bounds: bounds on the cardinal λ(F) of a family of functions

The item bounds the cardinal `λ(F)` of a family `F` of functions in the Baire space. Two claims are
made. For every family `F ⊆ ω^ω`, `λ(F)` is at most `𝔠⁺`; the Lean states this for every
`F : Set (ℕ → ℕ)` with `Order.succ Cardinal.continuum` for `𝔠⁺`. For a family of size `𝔠`, `ℵ₁` is at
most `λ(F)`; the Lean states this with the hypothesis `Cardinal.mk ↥F = Cardinal.continuum` and
`Cardinal.aleph 1` for `ℵ₁`. The Lean `λ(F)` is the glossary's `lambdaF`, the least cardinal `κ` such
that every subfamily of `F` lying pointwise below a fixed function has size less than `κ`.

The book's proof of the second claim and its remarks on the first are not stated separately; only the
claims themselves are formalized. Nothing in the item is deferred. Both claims are proved from the
bridge lemmas of the Chapter 29 glossary, which carry the book's argument: the upper bound is immediate
from the definition, and the lower bound goes through the uncountable case, since a family of size `𝔠`
is not countable.

No degenerate-case hypothesis, reading choice or erratum is needed: the first claim holds for every
family, and the second is stated for the families of size `𝔠` that the book names.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.lambda_bounds. For every family `F` of functions in `ω^ω`, `λ(F)` is at most `𝔠⁺`. -/
theorem lambda_bound_upper_succ_continuum (F : Set (ℕ → ℕ)) :
    lambdaF F ≤ Order.succ Cardinal.continuum :=
  lambdaF_le_succ_continuum F

/-- Halbeisen 29.S.lambda_bounds. For every family `F` of functions in `ω^ω` of size `𝔠`, `ℵ₁` is at most
`λ(F)`. -/
theorem aleph_one_le_lambda_of_size_continuum {F : Set (ℕ → ℕ)}
    (hF : Cardinal.mk ↥F = Cardinal.continuum) :
    Cardinal.aleph 1 ≤ lambdaF F :=
  aleph_one_le_lambdaF_of_card hF

end Halbeisen

end S_lambda_bounds

section S_bk_implies_no_measure

/-!
## Halbeisen 29.S.bk_implies_no_measure: a BK-Matrix excludes a measure on all subsets of the reals

The item says that the existence of a BK-Matrix rules out a measure on all subsets of `ℝ` that is finite,
σ-additive, zero on points and non-vanishing. The book gives no proof and refers to Banach and Kuratowski, so
the claim is stated as a cited proposition, `Halbeisen.Cited.bk_implies_no_measure`, and is not proved here.
The measure notions (`IsFiniteSigmaMeasure`, `IsZeroForPoints`, `VanishesIdentically`) and the matrix notion
(`IsBKMatrix`) are the glossary definitions of Chapter 29. "Non-vanishing" is rendered as
`¬ VanishesIdentically μ`. No hypothesis is added and no degenerate case is excluded.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.bk_implies_no_measure (cited, not proved in the book). If some infinite matrix of subsets
of `[0,1]` is a BK-Matrix, then there is no finite, σ-additive measure on all subsets of `ℝ` that is zero on
points and does not vanish identically. -/
def Cited.bk_implies_no_measure : Prop :=
  (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) →
    ¬ ∃ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ

end Halbeisen

end S_bk_implies_no_measure

section S_ch_implies_l_omega1

/-!
## Halbeisen 29.S.ch_implies_l_omega1: the continuum hypothesis gives `𝔩 = ω₁`

The item says that, assuming the continuum hypothesis, some subfamily of the Baire space of size `𝔠` has
`λ`-value `ω₁`, and that this gives `𝔩 = ω₁`. Both claims are stated with the glossary notions `lambdaF` (the book's `λ`),
`lCardinal` (the book's `𝔩`) and `CH`, and the hypothesis `CH` is taken explicitly. The second claim is stated as
its own theorem; the book introduces it with "hence".

The construction. Under CH the Baire space is in bijection with a well-ordered set `W` of size `ℵ₁` in which
every proper initial segment is countable. Transport the order to the Baire space. For each `x` the set
`P x` of its predecessors is countable, so it admits an injection into `ℕ`. Let `f x` be the function that
takes the value `y n + 1` at the code `n` of each predecessor `y`, and `0` elsewhere. Then `f x` is not
pointwise below any of its predecessors, and the family `F` of all the `f x` has the two properties of
`λ`: below any function `g` lie only countably many members of `F` (the indices are predecessors of `g`
or `g` itself), and `F` is uncountable, which gives `ω₁ ≤ λ(F)` by the glossary bridge. Since `F` has size
`𝔠`, the value `λ(F)` is `ω₁`, and `𝔩 ≤ λ(F) = ω₁ ≤ 𝔩` gives the second claim.
-/

namespace Halbeisen

/-- The well-ordered index set of size `ℵ₁`: the ordinal `ω₁` as a type. -/
private noncomputable abbrev OmegaOne : Type := (Cardinal.aleph.{0} 1).ord.ToType

private lemma mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph.{0} 1 :=
  Cardinal.mk_ord_toType _

/-- Every proper initial segment of `ω₁` is countable. -/
private lemma countable_Iio_omegaOne (w : OmegaOne) : (Set.Iio w).Countable := by
  have hT : @Ordinal.type OmegaOne (· < ·) inferInstance = (Cardinal.aleph.{0} 1).ord := Ordinal.type_toType _
  have hO : Cardinal.ord (Cardinal.mk OmegaOne) = @Ordinal.type OmegaOne (· < ·) inferInstance := by
    rw [mk_omegaOne, hT]
  have h1 : Cardinal.mk (Set.Iio w) < Cardinal.mk OmegaOne := Cardinal.mk_Iio_lt w hO
  rw [mk_omegaOne] at h1
  exact Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 h1)

/-- The predecessors of `x` for the order on the Baire space transported from `ω₁` along `e`. -/
private noncomputable def predSet_S_ch_implies_l_omega1 (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : Set (ℕ → ℕ) :=
  e ⁻¹' Set.Iio (e x)

private lemma predSet_countable (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : (predSet_S_ch_implies_l_omega1 e x).Countable :=
  (countable_Iio_omegaOne (e x)).preimage e.injective

/-- An injection of the predecessors of `x` into `ℕ`. -/
private noncomputable def predIdx (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : predSet_S_ch_implies_l_omega1 e x → ℕ :=
  have : Countable (predSet_S_ch_implies_l_omega1 e x) := (predSet_countable e x).to_subtype
  (Countable.exists_injective_nat (predSet_S_ch_implies_l_omega1 e x)).choose

private lemma predIdx_injective (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) :
    Function.Injective (predIdx e x) := by
  have : Countable (predSet_S_ch_implies_l_omega1 e x) := (predSet_countable e x).to_subtype
  exact (Countable.exists_injective_nat (predSet_S_ch_implies_l_omega1 e x)).choose_spec

open Classical in
/-- The member `fam e x` of the family: at the code `n` of a predecessor `y` of `x` it takes the value
`y n + 1`, and it is `0` at the other codes. -/
private noncomputable def fam_S_ch_implies_l_omega1 (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : ℕ → ℕ :=
  fun n => if h : ∃ y : predSet_S_ch_implies_l_omega1 e x, predIdx e x y = n then (h.choose).1 n + 1 else 0

/-- `fam e x` is not pointwise below any predecessor of `x`. -/
private lemma fam_not_le (e : (ℕ → ℕ) ≃ OmegaOne) {x y : ℕ → ℕ} (hy : y ∈ predSet_S_ch_implies_l_omega1 e x) :
    ¬ fam_S_ch_implies_l_omega1 e x ≤ y := by
  intro hle
  have hex : ∃ z : predSet_S_ch_implies_l_omega1 e x, predIdx e x z = predIdx e x ⟨y, hy⟩ := ⟨⟨y, hy⟩, rfl⟩
  have hn : fam_S_ch_implies_l_omega1 e x (predIdx e x ⟨y, hy⟩) ≤ y (predIdx e x ⟨y, hy⟩) := hle _
  dsimp only [fam_S_ch_implies_l_omega1] at hn
  rw [dite_eq_left hex] at hn
  have hz : hex.choose = ⟨y, hy⟩ := predIdx_injective e x hex.choose_spec
  have hval : ((hex.choose : predSet_S_ch_implies_l_omega1 e x) : ℕ → ℕ) = y := congrArg Subtype.val hz
  rw [hval] at hn
  omega

/-- The index of `fam e x` is never strictly above its own value. -/
private lemma le_fam (e : (ℕ → ℕ) ≃ OmegaOne) (x : ℕ → ℕ) : e x ≤ e (fam_S_ch_implies_l_omega1 e x) := by
  by_contra h
  exact fam_not_le e (x := x) (y := fam_S_ch_implies_l_omega1 e x) (not_le.1 h) le_rfl

private lemma mem_of_le (e : (ℕ → ℕ) ≃ OmegaOne) {x g : ℕ → ℕ} (h : e x ≤ e g) :
    x ∈ predSet_S_ch_implies_l_omega1 e g ∪ {g} := by
  rcases h.lt_or_eq with h' | h'
  · exact Or.inl h'
  · exact Or.inr (e.injective h')

/-- Only countably many members of the family lie pointwise below any `g`. -/
private lemma below_countable_S_ch_implies_l_omega1 (e : (ℕ → ℕ) ≃ OmegaOne) (g : ℕ → ℕ) :
    ({f ∈ Set.range (fam_S_ch_implies_l_omega1 e) | f ≤ g}).Countable := by
  have hsub : {f ∈ Set.range (fam_S_ch_implies_l_omega1 e) | f ≤ g} ⊆
      fam_S_ch_implies_l_omega1 e '' (predSet_S_ch_implies_l_omega1 e g ∪ {g}) := by
    rintro f ⟨⟨x, rfl⟩, hle⟩
    refine ⟨x, mem_of_le e ?_, rfl⟩
    by_contra h
    exact fam_not_le e (x := x) (y := g) (not_le.1 h) hle
  exact Set.Countable.mono hsub
    (((predSet_countable e g).union (Set.countable_singleton g)).image (fam_S_ch_implies_l_omega1 e))

/-- The family is uncountable. -/
private lemma range_uncountable (e : (ℕ → ℕ) ≃ OmegaOne) : ¬ (Set.range (fam_S_ch_implies_l_omega1 e)).Countable := by
  intro hF
  have hsub : (Set.univ : Set (ℕ → ℕ)) ⊆ ⋃ f ∈ Set.range (fam_S_ch_implies_l_omega1 e), (predSet_S_ch_implies_l_omega1 e f ∪ {f}) := by
    intro x _
    exact Set.mem_biUnion ⟨x, rfl⟩ (mem_of_le e (le_fam e x))
  have hcount : (Set.univ : Set (ℕ → ℕ)).Countable :=
    Set.Countable.mono hsub
      (hF.biUnion fun f _ => (predSet_countable e f).union (Set.countable_singleton f))
  rw [Set.countable_univ_iff] at hcount
  have h1 : Cardinal.mk (ℕ → ℕ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hcount
  rw [mk_baire_space] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Halbeisen 29.S.ch_implies_l_omega1. Under the continuum hypothesis there is a family of functions in
`ω^ω`, of cardinality `𝔠`, whose value `λ(F)` is `ω₁`. -/
theorem exists_family_lambdaF_eq_aleph_one_of_ch (hCH : CH) :
    ∃ F : Set (ℕ → ℕ), Cardinal.mk ↥F = Cardinal.continuum ∧ lambdaF F = Cardinal.aleph 1 := by
  unfold CH at hCH
  have hCH' : Cardinal.continuum = Cardinal.aleph 1 := hCH.symm
  have hc : Cardinal.mk (ℕ → ℕ) = Cardinal.mk OmegaOne := by
    rw [mk_baire_space, mk_omegaOne, hCH']
  obtain ⟨e⟩ := Cardinal.eq.1 hc
  have hle : Cardinal.mk ↥(Set.range (fam_S_ch_implies_l_omega1 e)) ≤ Cardinal.aleph 1 := by
    rw [← hCH', ← mk_baire_space]
    exact Cardinal.mk_set_le _
  have hge : Cardinal.aleph 1 ≤ Cardinal.mk ↥(Set.range (fam_S_ch_implies_l_omega1 e)) := by
    by_contra h
    exact range_uncountable e
      (Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 (not_le.1 h)))
  refine ⟨Set.range (fam_S_ch_implies_l_omega1 e), ?_, ?_⟩
  · rw [hCH']
    exact le_antisymm hle hge
  · apply le_antisymm
    · have hmem : Cardinal.aleph 1 ∈ lambdaSet (Set.range (fam_S_ch_implies_l_omega1 e)) := fun g =>
        Cardinal.lt_aleph_one_iff.2 (Cardinal.le_aleph0_iff_set_countable.2 (below_countable_S_ch_implies_l_omega1 e g))
      exact csInf_le' hmem
    · exact aleph_one_le_lambdaF (range_uncountable e)

/-- Halbeisen 29.S.ch_implies_l_omega1 (the consequence stated with "hence"). Under the continuum
hypothesis, the cardinal `𝔩` equals `ω₁`. -/
theorem lCardinal_eq_aleph_one_of_ch (hCH : CH) : lCardinal = Cardinal.aleph 1 := by
  obtain ⟨F, hF, hlam⟩ := exists_family_lambdaF_eq_aleph_one_of_ch hCH
  have h1 := lCardinal_le_lambdaF hF
  rw [hlam] at h1
  exact le_antisymm h1 aleph_one_le_lCardinal

end Halbeisen

end S_ch_implies_l_omega1

section I29_2

/-!
## Halbeisen 29.2: Lusin sets are K-Lusin sets

The item states that every Lusin set in the Baire space is a K-Lusin set. Both notions are glossary
predicates on subsets of `ℕ → ℕ`: `IsLusinSet` (uncountable, and meeting every meagre set in a countable
set) and `IsKLusinSet` (uncountable, and meeting every compact set in a countable set). The statement is
a single implication between them.

The argument has two steps. First, every compact subset of the Baire space is meagre: a compact set is
closed, and it has empty interior, because a basic open set contains a sequence of points with no
convergent subsequence. A closed set with empty interior is nowhere dense, hence meagre. Second, the
defining property of Lusin sets applies to each compact set, which is meagre by the first step. The
uncountability clause carries over unchanged.
-/

namespace Halbeisen

open Set

/-- A compact subset of the Baire space has empty interior. If it contained a nonempty open set, it would
contain a basic open set `O_s` around some point; the points that agree with that point up to the length of
`s` and then take an arbitrary value `n` at the next coordinate form a sequence in `O_s` with no convergent
subsequence. -/
private lemma interior_eq_empty_of_isBaireCompact {K : Set (ℕ → ℕ)} (hK : IsBaireCompact K) :
    interior K = ∅ := by
  by_contra hne
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.1 hne
  obtain ⟨s, hxs, hsub⟩ := exists_baireCylinder_subset isOpen_interior hx
  have hKc : IsCompact K := isCompact_of_isBaireCompact hK
  set N := s.length with hN
  -- the sequence: agree with `x` below `N`, and take the value `n` at coordinate `N`
  let g : ℕ → ℕ → ℕ := fun n i => if i < N then x i else if i = N then n else 0
  have hgK : ∀ n, g n ∈ K := by
    intro n
    apply interior_subset
    apply hsub
    intro i hi
    have hi' : i < N := by simpa [hN] using hi
    simp only [g, hi', ↓reduceIte]
    exact hxs i hi
  obtain ⟨a, -, φ, hφ, hT⟩ := hKc.tendsto_subseq hgK
  have hcoord : Filter.Tendsto (fun k => φ k) Filter.atTop (nhds (a N)) := by
    have h := (continuous_apply N).continuousAt.tendsto.comp hT
    refine h.congr fun k => ?_
    simp [g]
  have hev : ∀ᶠ k in Filter.atTop, φ k ∈ ({a N} : Set ℕ) :=
    hcoord.eventually ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨k0, hk0⟩ := Filter.eventually_atTop.1 hev
  have h1 : φ k0 = a N := hk0 k0 le_rfl
  have h2 : φ (k0 + 1) = a N := hk0 (k0 + 1) (Nat.le_succ k0)
  exact absurd (h1.trans h2.symm) (hφ (Nat.lt_succ_self k0)).ne

/-- Every compact subset of the Baire space is meagre: it is closed with empty interior, hence nowhere
dense. -/
private lemma isMeagreSet_of_isBaireCompact {K : Set (ℕ → ℕ)} (hK : IsBaireCompact K) :
    IsMeagreSet K := by
  have hclosed : IsClosed K := (isCompact_of_isBaireCompact hK).isClosed
  have hnd : IsNowhereDense K := (hclosed.isNowhereDense_iff).2 (interior_eq_empty_of_isBaireCompact hK)
  exact (isMeagreSet_iff K).2 hnd.isMeagre

/-- Halbeisen 29.2. For a subset `X` of the Baire space, being Lusin implies being K-Lusin. -/
theorem lusinSet_isKLusinSet {X : Set (ℕ → ℕ)} (hX : IsLusinSet X) : IsKLusinSet X := by
  unfold IsLusinSet at hX
  unfold IsKLusinSet
  obtain ⟨huncount, hmeagre⟩ := hX
  exact ⟨huncount, fun K hK => hmeagre K (isMeagreSet_of_isBaireCompact hK)⟩

end Halbeisen

end I29_2

section I29_3

/-!
## Halbeisen 29.3: K-Lusin sets and concentrated sets of size continuum

The statement says that a K-Lusin set of cardinality `𝔠` exists exactly when a concentrated set of
cardinality `𝔠` exists. Both notions are glossary definitions for subsets of the Baire space `ℕ → ℕ`:
`IsKLusinSet` (uncountable, with countable intersection with every compact set) and `IsConcentrated`
(concentrated on some countable dense set). The cardinality is `Cardinal.mk` of the set, compared with
`Cardinal.continuum`.

The book passes through a homeomorphism between the Baire space minus a countable dense set and the
Baire space, and leaves its construction to the reader. The proof here uses two explicit injections
instead, neither of which needs to be a homeomorphism.

* From a set `X` concentrated on `Q` to a K-Lusin set: enumerate a countable superset of `Q` as
  `q 0, q 1, …`, and send each `x` outside it to the function whose `n`-th value codes the pair
  `x n` and the first place where `x` differs from `q n`. A compact set is bounded pointwise by some
  `b`, so the points sent into it avoid the open set of all functions agreeing with some `q n` below
  `b n + 1`; that open set contains `Q`, hence only countably many points of `X` are involved.
* From a K-Lusin set `Y` to a concentrated set: send `f` to the `0`–`1` sequence whose ones sit at
  the positions `f 0 + ⋯ + f n + n`. These sequences have infinitely many ones, so they avoid the
  countable dense set `Q` of eventually zero functions. If `U` is open and contains `Q`, the `0`–`1`
  sequences outside `U` form a compact set whose members all have infinitely many ones; compactness
  bounds the position of the `n`-th one uniformly, so the `f` whose codes lie outside `U` form a
  pointwise bounded, hence compact, set, which meets `Y` countably.

The second construction also avoids a gap in the book's second direction: a homeomorphism from the
Baire space minus `Q` onto the Baire space need not send closed sets disjoint from `Q` to σ-compact
sets, so the preimage of a K-Lusin set under such a homeomorphism need not be concentrated.
-/

namespace Halbeisen

open Set

/-- A compact subset of the Baire space is bounded pointwise. -/
private theorem exists_bound_of_isCompact_I29_3 {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ b : ℕ → ℕ, ∀ f ∈ K, ∀ n, f n ≤ b n := by
  have h : ∀ n, ∃ M, ∀ f ∈ K, f n ≤ M := fun n => by
    obtain ⟨M, hM⟩ := ((hK.image (continuous_apply n)).finite_of_discrete).bddAbove
    exact ⟨M, fun f hf => hM ⟨f, hf, rfl⟩⟩
  choose b hb using h
  exact ⟨b, fun f hf n => hb n f hf⟩

/-- A pointwise bounded box in the Baire space is compact. -/
private theorem isCompact_box (b : ℕ → ℕ) : IsCompact (Set.pi univ fun n => Iic (b n)) :=
  isCompact_univ_pi fun n => (Set.finite_Iic (b n)).isCompact

/-- A set of size `𝔠` is uncountable. -/
private theorem not_countable_of_mk_eq_continuum {α : Type} {X : Set α}
    (hX : Cardinal.mk ↥X = Cardinal.continuum) : ¬ X.Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, hX]
  exact not_le.mpr Cardinal.aleph0_lt_continuum

/-! ### From a concentrated set to a K-Lusin set -/

/-- The first place where `x` differs from `q` (zero if they are equal). -/
private noncomputable def firstDiff (x q : ℕ → ℕ) : ℕ := sInf {i | x i ≠ q i}

/-- The coding map: the `n`-th value pairs `x n` with the first difference of `x` from `q n`. -/
private noncomputable def pairCode (q : ℕ → ℕ → ℕ) (x : ℕ → ℕ) : ℕ → ℕ :=
  fun n => Nat.pair (x n) (firstDiff x (q n))

private theorem pairCode_injective (q : ℕ → ℕ → ℕ) : Function.Injective (pairCode q) := by
  intro x y h
  funext n
  have := congrFun h n
  simp only [pairCode, Nat.pair_eq_pair] at this
  exact this.1

private theorem kLusin_of_concentrated {X : Set (ℕ → ℕ)} (hX : IsConcentrated X)
    (hc : Cardinal.mk ↥X = Cardinal.continuum) :
    ∃ Y : Set (ℕ → ℕ), IsKLusinSet Y ∧ Cardinal.mk ↥Y = Cardinal.continuum := by
  obtain ⟨Q, hQc, -, hQ⟩ := hX
  obtain ⟨q, hq⟩ := Set.countable_iff_exists_subset_range.mp hQc
  have hXinf : X.Infinite := fun hfin => not_countable_of_mk_eq_continuum hc hfin.countable
  have hX'c : Cardinal.mk ↥(X \ range q) = Cardinal.continuum := by
    rw [Cardinal.mk_sdiff_eq_left hXinf, hc]
    rw [hc]
    exact (Cardinal.le_aleph0_iff_set_countable.mpr (Set.countable_range q)).trans_lt
      Cardinal.aleph0_lt_continuum
  have hYc : Cardinal.mk ↥(pairCode q '' (X \ range q)) = Cardinal.continuum := by
    rw [Cardinal.mk_image_eq (pairCode_injective q), hX'c]
  refine ⟨pairCode q '' (X \ range q), ⟨not_countable_of_mk_eq_continuum hYc, ?_⟩, hYc⟩
  intro K hK
  rw [isBaireCompact_iff_isCompact] at hK
  obtain ⟨b, hb⟩ := exists_bound_of_isCompact_I29_3 hK
  set U := ⋃ n, PiNat.cylinder (q n) (b n + 1) with hU
  have hUo : IsOpen U := isOpen_iUnion fun n => PiNat.isOpen_cylinder (fun _ : ℕ => ℕ) _ _
  have hQU : Q ⊆ U := by
    intro x hx
    obtain ⟨n, rfl⟩ := hq hx
    exact mem_iUnion.mpr ⟨n, PiNat.self_mem_cylinder _ _⟩
  refine ((hQ U hUo hQU).image (pairCode q)).mono ?_
  rintro y ⟨⟨x, ⟨hxX, hxq⟩, rfl⟩, hyK⟩
  refine ⟨x, ⟨hxX, fun hxU => ?_⟩, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
  have hne : {i | x i ≠ q n i}.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty, Set.eq_empty_iff_forall_notMem] at h
    exact hxq ⟨n, funext fun i => by
      have := h i
      simp only [mem_ofPred_eq, not_not] at this
      exact this.symm⟩
  have hmem : x (firstDiff x (q n)) ≠ q n (firstDiff x (q n)) := Nat.sInf_mem hne
  have hle : firstDiff x (q n) ≤ b n :=
    (Nat.right_le_pair _ _).trans (hb _ hyK n)
  exact hmem (hn _ (by omega))

/-! ### From a K-Lusin set to a concentrated set -/

/-- The positions of the ones in the code of `f`: `f 0 + ⋯ + f n + n`. -/
private def onePos (f : ℕ → ℕ) (n : ℕ) : ℕ := (∑ i ∈ Finset.range (n + 1), f i) + n

private theorem onePos_succ (f : ℕ → ℕ) (n : ℕ) : onePos f (n + 1) = onePos f n + f (n + 1) + 1 := by
  simp only [onePos, Finset.sum_range_succ (n := n + 1)]
  omega

private theorem onePos_strictMono (f : ℕ → ℕ) : StrictMono (onePos f) :=
  strictMono_nat_of_lt_succ fun n => by rw [onePos_succ]; omega

private theorem le_onePos (f : ℕ → ℕ) (n : ℕ) : f n ≤ onePos f n := by
  cases n with
  | zero => simp [onePos]
  | succ n => rw [onePos_succ]; omega

/-- The `0`–`1` code of `f`: the indicator of the positions `onePos f n`. -/
private noncomputable def oneCode (f : ℕ → ℕ) : ℕ → ℕ :=
  fun i => by classical exact if i ∈ range (onePos f) then 1 else 0

private theorem oneCode_eq_one_iff (f : ℕ → ℕ) (i : ℕ) : oneCode f i = 1 ↔ i ∈ range (onePos f) := by
  unfold oneCode
  split_ifs with h <;> simp [h]

private theorem oneCode_le_one (f : ℕ → ℕ) (i : ℕ) : oneCode f i ≤ 1 := by
  unfold oneCode
  split_ifs <;> simp

private theorem oneCode_injective : Function.Injective oneCode := by
  intro f g h
  have hr : range (onePos f) = range (onePos g) := by
    ext i
    rw [← oneCode_eq_one_iff, ← oneCode_eq_one_iff, h]
  have hs := (StrictMono.range_inj_of_wellFoundedLT (onePos_strictMono f)
    (onePos_strictMono g)).mp hr
  funext n
  cases n with
  | zero =>
    have := congrFun hs 0
    simpa [onePos] using this
  | succ n =>
    have h1 := congrFun hs (n + 1)
    have h2 := congrFun hs n
    rw [onePos_succ, onePos_succ] at h1
    omega

/-- The eventually zero functions. -/
private def evZero : Set (ℕ → ℕ) := {q | ∃ N, ∀ i ≥ N, q i = 0}

private theorem evZero_subset_range :
    evZero ⊆ range (fun l : List ℕ => fun i => l.getD i 0) := by
  rintro q ⟨N, hN⟩
  refine ⟨List.ofFn fun j : Fin N => q j, funext fun i => ?_⟩
  simp only [List.getD_eq_getElem?_getD, List.getElem?_ofFn]
  by_cases hi : i < N
  · simp [hi]
  · simp [hi, hN i (by omega)]

private theorem evZero_countable : evZero.Countable :=
  (Set.countable_range _).mono evZero_subset_range

private theorem evZero_dense : Dense evZero := by
  rw [(PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => ℕ)).dense_iff]
  rintro o ⟨x, n, rfl⟩ -
  refine ⟨fun i => if i < n then x i else 0, ?_, n, fun i hi => ?_⟩
  · intro i hi
    simp [hi]
  · simp [show ¬ i < n by omega]

/-- The number of ones among the first `m` values of `z`. -/
private def countOnes (m : ℕ) (z : ℕ → ℕ) : ℕ :=
  ((Finset.range m).filter fun i => z i = 1).card

private theorem continuous_countOnes (m : ℕ) : Continuous (countOnes m) := by
  have : countOnes m = fun z => ∑ i ∈ Finset.range m, (fun k : ℕ => if k = 1 then 1 else 0) (z i) := by
    funext z
    rw [countOnes, Finset.card_filter]
  rw [this]
  exact continuous_finsetSum _ fun i _ =>
    (continuous_of_discreteTopology (f := fun k : ℕ => if k = 1 then 1 else 0)).comp
      (continuous_apply i)

private theorem countOnes_mono (z : ℕ → ℕ) : Monotone fun m => countOnes m z := by
  intro m m' h
  exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.range_subset_range.mpr h))

/-- If the code of `f` has more than `n` ones below `m`, then `onePos f n < m`. -/
private theorem onePos_lt_of_countOnes (f : ℕ → ℕ) {n m : ℕ} (h : n < countOnes m (oneCode f)) :
    onePos f n < m := by
  by_contra hm
  push Not at hm
  have hsub : ((Finset.range m).filter fun i => oneCode f i = 1) ⊆
      (Finset.range n).image (onePos f) := by
    intro i hi
    simp only [Finset.mem_filter, Finset.mem_range] at hi
    obtain ⟨him, hi1⟩ := hi
    obtain ⟨k, rfl⟩ := (oneCode_eq_one_iff f i).mp hi1
    refine Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr ?_, rfl⟩
    by_contra hk
    push Not at hk
    have := (onePos_strictMono f).monotone hk
    omega
  have := (Finset.card_le_card hsub).trans Finset.card_image_le
  simp only [Finset.card_range] at this
  exact absurd h (by unfold countOnes; omega)

private theorem concentrated_of_kLusin {Y : Set (ℕ → ℕ)} (hY : IsKLusinSet Y)
    (hc : Cardinal.mk ↥Y = Cardinal.continuum) :
    ∃ X : Set (ℕ → ℕ), IsConcentrated X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  refine ⟨oneCode '' Y, ⟨evZero, evZero_countable, evZero_dense, ?_⟩, ?_⟩
  · intro U hUo hQU
    set C := (Set.pi univ fun _ : ℕ => Iic (1 : ℕ)) ∩ Uᶜ with hC
    have hCc : IsCompact C := (isCompact_box fun _ => 1).inter_right hUo.isClosed_compl
    have hbound : ∀ n, ∃ m, C ⊆ {z | n < countOnes m z} := by
      intro n
      refine hCc.elim_directed_cover (fun m => {z | n < countOnes m z})
        (fun m => (continuous_countOnes m).isOpen_preimage {k | n < k} (isOpen_discrete _)) ?_
        (Monotone.directed_le fun m m' h z hz => lt_of_lt_of_le hz (countOnes_mono z h))
      intro z ⟨hz1, hzU⟩
      have hinf : {i | z i = 1}.Infinite := by
        intro hfin
        obtain ⟨N, hN⟩ := hfin.bddAbove
        refine hzU (hQU ⟨N + 1, fun i hi => ?_⟩)
        have h1 : z i ≤ 1 := hz1 i (mem_univ i)
        have h2 : z i ≠ 1 := fun h => by have := hN h; omega
        omega
      obtain ⟨t, hts, htc⟩ := hinf.exists_subset_card_eq (n + 1)
      obtain ⟨m, hm⟩ := Finset.exists_nat_subset_range t
      refine mem_iUnion.mpr ⟨m, ?_⟩
      show n < countOnes m z
      have : t ⊆ (Finset.range m).filter fun i => z i = 1 := fun i hi =>
        Finset.mem_filter.mpr ⟨hm hi, hts hi⟩
      have := Finset.card_le_card this
      unfold countOnes
      omega
    choose b hb using hbound
    refine ((hY.2 _ ((isBaireCompact_iff_isCompact _).mpr (isCompact_box b))).image
      oneCode).mono ?_
    rintro x ⟨⟨f, hfY, rfl⟩, hxU⟩
    refine ⟨f, ⟨hfY, ?_⟩, rfl⟩
    intro n _
    have hC' : oneCode f ∈ C := ⟨fun i _ => oneCode_le_one f i, hxU⟩
    exact (le_onePos f n).trans (onePos_lt_of_countOnes f (hb n hC')).le
  · rw [Cardinal.mk_image_eq oneCode_injective, hc]

/-- Halbeisen 29.3. Existence of a K-Lusin subset of the Baire space of size `𝔠` is equivalent to
existence of a concentrated subset of size `𝔠`: one witness type yields the other. -/
theorem exists_kLusinSet_card_continuum_iff_exists_concentrated_card_continuum :
    (∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum) ↔
      ∃ X : Set (ℕ → ℕ), IsConcentrated X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  constructor
  · rintro ⟨Y, hY, hc⟩
    exact concentrated_of_kLusin hY hc
  · rintro ⟨X, hX, hc⟩
    exact kLusin_of_concentrated hX hc

end Halbeisen

end I29_3

section I29_5

/-!
## Halbeisen 29.5: K-Lusin sets of size 𝔠 and the cardinals 𝔟 and 𝔡

The item says that a K-Lusin set of cardinality 𝔠 forces two equalities among the cardinal characteristics
of the Baire space: the bounding number 𝔟 is ω₁ and the dominating number 𝔡 is 𝔠. The statement is split into
its two claims, one theorem each, both assuming the existence of such a set. The Lean notions are
`IsKLusinSet` (K-Lusin set), `boundingNumber` and `dominatingNumber` from the glossary, with ω₁ written as
`Cardinal.aleph 1` and 𝔠 as `Cardinal.continuum`.

The proofs use one counting fact about a K-Lusin set `X`. Every set `{f | f <* g}` is covered by countably
many compact boxes `{f | ∀ n, f n ≤ F n}`, each of which meets `X` in a countable set, so `X` meets each
such set in a countable set. Both claims follow from this fact: an uncountable subset of `X` cannot be
bounded by a single function, and a family of fewer than 𝔠 functions cannot dominate all of `X`.

No hypothesis is added and no claim of the item is deferred.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- A box of functions bounded pointwise by `F`: the compact set `{f | ∀ n, f n ≤ F n}`. -/
private def boxSet (F : ℕ → ℕ) : Set (ℕ → ℕ) :=
  Set.pi Set.univ fun n => Set.Iic (F n)

/-- Every box is compact in the Baire space, since each coordinate ranges over a finite set. -/
private lemma isBaireCompact_boxSet (F : ℕ → ℕ) : IsBaireCompact (boxSet F) := by
  refine isBaireCompact_of_isCompact ?_
  unfold boxSet
  exact isCompact_univ_pi fun n => (Set.finite_Iic (F n)).isCompact

/-- The functions eventually strictly below `g` lie in a countable union of boxes: for a cut-off point `N`
and a bound `b` on the finitely many coordinates before `N`, bound the coordinates before `N` by `b` and
the rest by `g`. -/
private lemma eventuallyLT_subset_union (g : ℕ → ℕ) :
    {f : ℕ → ℕ | EventuallyLT f g} ⊆
      ⋃ p : ℕ × ℕ, boxSet (fun n => if n < p.1 then p.2 else g n) := by
  intro f hf
  unfold EventuallyLT at hf
  obtain ⟨N, hN⟩ := hf
  refine mem_iUnion.2 ⟨(N, (Finset.range N).sup f), ?_⟩
  simp only [boxSet, mem_univ_pi, mem_Iic]
  intro n
  split_ifs with h
  · exact Finset.le_sup (Finset.mem_range.2 h)
  · exact (hN n (not_lt.1 h)).le

/-- For a K-Lusin set `X` and any `g`, the points of `X` eventually strictly below `g` form a countable set. -/
private lemma countable_inter_eventuallyLT {X : Set (ℕ → ℕ)} (hX : IsKLusinSet X) (g : ℕ → ℕ) :
    (X ∩ {f : ℕ → ℕ | EventuallyLT f g}).Countable := by
  refine (Set.countable_iUnion fun p : ℕ × ℕ =>
    hX.2 (boxSet (fun n => if n < p.1 then p.2 else g n))
      (isBaireCompact_boxSet _)).mono ?_
  intro f hf
  obtain ⟨p, hp⟩ := mem_iUnion.1 (eventuallyLT_subset_union g hf.2)
  exact mem_iUnion.2 ⟨p, hf.1, hp⟩

/-- A countable family of functions is bounded: some `f` eventually dominates each member. -/
private lemma exists_bound_of_countable {B : Set (ℕ → ℕ)} (hB : B.Countable) :
    ∃ f : ℕ → ℕ, ∀ g ∈ B, EventuallyLT g f := by
  obtain ⟨e, he⟩ := Set.countable_iff_exists_subset_range.1 hB
  refine ⟨fun k => (Finset.range (k + 1)).sup (fun i => e i k) + 1, ?_⟩
  intro g hg
  obtain ⟨i, rfl⟩ := he hg
  unfold EventuallyLT
  refine ⟨i, fun k hk => ?_⟩
  have h1 : e i k ≤ (Finset.range (k + 1)).sup (fun j => e j k) :=
    Finset.le_sup (f := fun j => e j k) (Finset.mem_range.2 (by omega))
  dsimp only
  omega

/-- A K-Lusin set has cardinality strictly above `ℵ₀`. -/
private lemma aleph0_lt_mk_of_kLusinSet {X : Set (ℕ → ℕ)} (hX : IsKLusinSet X) : Cardinal.aleph0 < #X := by
  have hnot : ¬ #X ≤ Cardinal.aleph0 := fun hle => hX.1 (Cardinal.le_aleph0_iff_set_countable.1 hle)
  exact not_le.1 hnot

/-- Halbeisen 29.5. Assuming a K-Lusin subset of the Baire space of size 𝔠 exists, the bounding number 𝔟 is ω₁. -/
theorem boundingNumber_eq_aleph_one_of_exists_kLusinSet_card_continuum
    (h : ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk X = Cardinal.continuum) :
    boundingNumber = Cardinal.aleph 1 := by
  obtain ⟨X, hX, hXc⟩ := h
  have h1 : Cardinal.aleph 1 ≤ #X := Cardinal.aleph_one_le_iff.2 (aleph0_lt_mk_of_kLusinSet hX)
  obtain ⟨Y, hYX, hYc⟩ := Cardinal.le_mk_iff_exists_subset.1 h1
  have hYunc : ¬ Y.Countable := fun hc => by
    have h2 := Cardinal.le_aleph0_iff_set_countable.2 hc
    rw [hYc] at h2
    exact absurd h2 (not_le.2 Cardinal.aleph0_lt_aleph_one)
  apply le_antisymm
  · have hU : IsUnboundedFamily Y := by
      intro f
      by_contra hcon
      simp only [not_exists, not_and, not_not] at hcon
      apply hYunc
      refine (countable_inter_eventuallyLT hX f).mono ?_
      intro g hg
      exact ⟨hYX hg, hcon g hg⟩
    have h3 := boundingNumber_le_of_witness hU
    rwa [hYc] at h3
  · unfold boundingNumber
    refine le_csInf ?_ ?_
    · exact ⟨_, Set.univ, isUnboundedFamily_univ, rfl⟩
    rintro κ ⟨B, hB, rfl⟩
    rw [Cardinal.aleph_one_le_iff]
    by_contra hle
    have hle' : #B ≤ Cardinal.aleph0 := not_lt.1 hle
    obtain ⟨f, hf⟩ := exists_bound_of_countable (Cardinal.le_aleph0_iff_set_countable.1 hle')
    obtain ⟨g, hg, hng⟩ := hB f
    exact hng (hf g hg)

/-- Halbeisen 29.5. Assuming a K-Lusin subset of the Baire space of size 𝔠 exists, the dominating number 𝔡 is 𝔠. -/
theorem dominatingNumber_eq_continuum_of_exists_kLusinSet_card_continuum
    (h : ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk X = Cardinal.continuum) :
    dominatingNumber = Cardinal.continuum := by
  obtain ⟨X, hX, hXc⟩ := h
  apply le_antisymm dominatingNumber_le_continuum
  unfold dominatingNumber
  refine le_csInf ?_ ?_
  · exact ⟨_, Set.univ, isDominatingFamily_univ, rfl⟩
  rintro κ ⟨D, hD, rfl⟩
  by_contra hlt
  have hlt' : #D < Cardinal.continuum := not_le.1 hlt
  let A : (ℕ → ℕ) → Set (ℕ → ℕ) := fun g => X ∩ {f : ℕ → ℕ | EventuallyLT f g}
  have hsub : X ⊆ ⋃ g ∈ D, A g := by
    intro f hf
    obtain ⟨g, hg, hfg⟩ := hD f
    exact mem_biUnion hg ⟨hf, hfg⟩
  have hcard : #X ≤ #D * Cardinal.aleph0 := by
    calc #X ≤ #(⋃ g ∈ D, A g : Set (ℕ → ℕ)) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #D * ⨆ g : D, #(A g.val : Set (ℕ → ℕ)) := Cardinal.mk_biUnion_le A D
      _ ≤ #D * Cardinal.aleph0 := by
        gcongr
        exact ciSup_le' fun g => Cardinal.le_aleph0_iff_set_countable.2 (countable_inter_eventuallyLT hX g.val)
  have hbound : #X ≤ max (max #D Cardinal.aleph0) Cardinal.aleph0 :=
    hcard.trans (Cardinal.mul_le_max _ _)
  have hlt' := lt_of_le_of_lt hbound
    (max_lt (max_lt hlt' Cardinal.aleph0_lt_continuum) Cardinal.aleph0_lt_continuum)
  rw [hXc] at hlt'
  exact lt_irrefl _ hlt'

end Halbeisen

end I29_5

section S_k_lusin_unbounded

/-!
## Halbeisen 29.S.k_lusin_unbounded: K-Lusin sets are the strongly unbounded sets

The remark says that the K-Lusin sets are exactly the uncountable subsets of the Baire space all of whose
uncountable subsets are unbounded, and that this is why they are called strongly unbounded. The Lean file
introduces the name `IsStronglyUnbounded` (a local definition, flagged) for that condition, using the
Chapter 9 notion `IsUnboundedFamily` of an unbounded family, and states one equivalence with the glossary
predicate `IsKLusinSet`. Both sides are predicates on subsets of `ℕ → ℕ`, and the equivalence holds for
every `X`, so no hypothesis is needed.

The closing comment of the remark, on the use of these sets in later forcing arguments, is motivation with
no definite claim. It is not formalized here (class
NO_FORMAL_CONTENT). The remark needs no Cited or Related Result proposition: the book omits its proof as obvious. The proof given
here is direct. An uncountable subset of a K-Lusin set that is bounded by some `f` is covered by countably many
compact sets of the form `{g | ∀ n, g n ≤ b n}`, and a compact set is pointwise bounded, so the other
direction follows by applying unboundedness to `f + 1`.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 29.S.k_lusin_unbounded (the name "strongly unbounded" that the remark introduces). A set
`X ⊆ ω^ω` is strongly unbounded when it is uncountable and every uncountable subset of `X` is an unbounded
family in the sense of Chapter 9. new. -/
def IsStronglyUnbounded (X : Set (ℕ → ℕ)) : Prop :=
  ¬ X.Countable ∧ ∀ Y ⊆ X, ¬ Y.Countable → IsUnboundedFamily Y

/-- Halbeisen 29.S.k_lusin_unbounded. A set `X ⊆ ω^ω` is a K-Lusin set exactly when it is strongly unbounded,
that is, when it is uncountable and each of its uncountable subsets is unbounded. -/
private lemma isBaireCompact_le_bound (f : ℕ → ℕ) : IsBaireCompact {g : ℕ → ℕ | ∀ n, g n ≤ f n} := by
  apply isBaireCompact_of_isCompact
  have h : {g : ℕ → ℕ | ∀ n, g n ≤ f n} = Set.pi Set.univ (fun n => Set.Iic (f n)) := by
    ext g
    exact ⟨fun hg n _ => hg n, fun hg n => hg n (Set.mem_univ n)⟩
  rw [h]
  exact isCompact_univ_pi fun n => (Set.finite_Iic (f n)).isCompact

theorem isKLusinSet_iff_isStronglyUnbounded (X : Set (ℕ → ℕ)) :
    IsKLusinSet X ↔ IsStronglyUnbounded X := by
  unfold IsKLusinSet IsStronglyUnbounded
  constructor
  · rintro ⟨hnc, hK⟩
    refine ⟨hnc, fun Y hYX hYnc => ?_⟩
    unfold IsUnboundedFamily
    intro f
    by_contra hcon
    have hcon' : ∀ g ∈ Y, EventuallyLT g f := fun g hg => by
      by_contra h
      exact hcon ⟨g, hg, h⟩
    apply hYnc
    have hcount : (⋃ p : ℕ × ℕ,
        X ∩ {g : ℕ → ℕ | ∀ n, g n ≤ (fun n => if n < p.1 then p.2 else f n) n}).Countable :=
      Set.countable_iUnion fun p => hK _ (isBaireCompact_le_bound _)
    refine hcount.mono ?_
    intro g hg
    obtain ⟨N, hN⟩ := hcon' g hg
    refine Set.mem_iUnion.2 ⟨(N, (Finset.range N).sup g), hYX hg, ?_⟩
    intro n
    show g n ≤ (if n < N then (Finset.range N).sup g else f n)
    split_ifs with hn
    · exact Finset.le_sup (f := g) (Finset.mem_range.2 hn)
    · exact (hN n (by omega)).le
  · rintro ⟨hnc, hU⟩
    refine ⟨hnc, fun K hK => ?_⟩
    by_contra hKc
    have hKm : IsCompact K := isCompact_of_isBaireCompact hK
    have hbd : ∀ n, ∃ b : ℕ, ∀ g ∈ K, g n ≤ b := by
      intro n
      obtain ⟨b, hb⟩ := (hKm.image (continuous_apply n)).bddAbove
      exact ⟨b, fun g hg => hb ⟨g, hg, rfl⟩⟩
    choose f hf using hbd
    have hUn := hU (X ∩ K) Set.inter_subset_left hKc
    unfold IsUnboundedFamily at hUn
    obtain ⟨g, ⟨-, hgK⟩, hnot⟩ := hUn (fun n => f n + 1)
    apply hnot
    refine ⟨0, fun n _ => ?_⟩
    show g n < f n + 1
    have := hf n g hgK
    omega

end Halbeisen

end S_k_lusin_unbounded
