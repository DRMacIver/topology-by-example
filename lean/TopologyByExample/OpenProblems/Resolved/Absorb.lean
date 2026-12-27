/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformPush
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Basic.Denumerable
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Null sequences absorb bounded sequences

For a set `S` of natural numbers consider the real sequences that tend to zero along `S` and are
bounded outside `S`. If `S` is infinite, then a map between compact sets of sequences that respects
two such conditions can be extended to larger compact sets, with changes only in late coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformPush

/-- The sequences tending to zero along `S` and bounded outside `S`. -/
@[expose] def Good (S : Set ℕ) : Set E :=
  {x | (∀ ε > 0, {i | i ∈ S ∧ ε ≤ |x i|}.Finite) ∧ ∃ l : ℕ, ∀ i ∉ S, |x i| ≤ l}

private theorem good_of_finite {S : Set ℕ} {x y : E} (h : {i | x i ≠ y i}.Finite)
    (hx : x ∈ Good S) : y ∈ Good S := by
  obtain ⟨h1, l, hl⟩ := hx
  refine ⟨fun ε hε ↦ ((h1 ε hε).union h).subset fun i hi ↦ ?_, ?_⟩
  · by_cases he : x i = y i
    · exact Or.inl ⟨hi.1, he ▸ hi.2⟩
    · exact Or.inr he
  · obtain ⟨m, hm⟩ := (h.image fun i ↦ |y i|).bddAbove
    obtain ⟨m', hm'⟩ := exists_nat_ge (max m l)
    refine ⟨m', fun i hi ↦ ?_⟩
    by_cases he : x i = y i
    · exact he ▸ (hl i hi).trans ((le_max_right _ _).trans hm')
    · exact (hm ⟨i, he, rfl⟩).trans ((le_max_left _ _).trans hm')

section Bump

/-- A function on `[0, 1]` concentrated near `1 / k`. -/
private noncomputable def bump (k : ℕ) (r : ℝ) : ℝ := max 0 (1 - |k * r - 1|)

private theorem continuous_bump (k : ℕ) : Continuous (bump k) := by
  unfold bump
  fun_prop

private theorem bump_nonneg (k : ℕ) (r : ℝ) : 0 ≤ bump k r := le_max_left _ _

private theorem bump_le (k : ℕ) (r : ℝ) : bump k r ≤ 1 :=
  max_le zero_le_one (by linarith [abs_nonneg (k * r - 1)])

private theorem bump_zero (k : ℕ) : bump k 0 = 0 := by simp [bump]

private theorem finite_bump {r : ℝ} (hr : 0 < r) : {k | bump k r ≠ 0}.Finite := by
  refine (finite_le_nat ⌈2 / r⌉₊).subset fun k hk ↦ ?_
  by_contra hlt
  have hlt : ⌈2 / r⌉₊ < k := not_le.1 hlt
  have h1 : 2 / r < k := (Nat.le_ceil _).trans_lt (by exact_mod_cast hlt)
  rw [div_lt_iff₀ hr] at h1
  refine hk (max_eq_left ?_)
  linarith [le_abs_self ((k : ℝ) * r - 1)]

private theorem exists_bump {r : ℝ} (hr : 0 < r) (hr1 : r ≤ 1) : ∃ k, 1 / 2 ≤ bump k r := by
  refine ⟨⌊1 / r + 1 / 2⌋₊, le_max_of_le_right ?_⟩
  have h1 : (⌊1 / r + 1 / 2⌋₊ : ℝ) ≤ 1 / r + 1 / 2 := Nat.floor_le (by positivity)
  have h2 := Nat.lt_floor_add_one (1 / r + 1 / 2)
  have h3 : 1 / r * r = 1 := one_div_mul_cancel hr.ne'
  have h4 : |(⌊1 / r + 1 / 2⌋₊ : ℝ) * r - 1| ≤ 1 / 2 := by
    rw [abs_le]
    constructor <;> nlinarith
  linarith

end Bump

section Reduction

variable (S : Set ℕ)

open Classical in
private noncomputable def excess (l i : ℕ) (x : E) : ℝ :=
  if i ∈ S then 0 else (1 / 2) ^ (i + 1) * min 1 (max 0 (|x i| - l))

private theorem excess_nonneg (l i : ℕ) (x : E) : 0 ≤ excess S l i x := by
  unfold excess
  split_ifs
  · exact le_rfl
  · positivity

private theorem excess_le (l i : ℕ) (x : E) : excess S l i x ≤ (1 / 2) ^ (i + 1) := by
  unfold excess
  split_ifs
  · positivity
  · exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)

private theorem hasSum_half : HasSum (fun i : ℕ ↦ (1 / 2 : ℝ) ^ (i + 1)) 1 := by
  have := hasSum_geometric_two.mul_left (1 / 2 : ℝ)
  simpa only [← pow_succ', one_div, inv_mul_cancel₀ (two_ne_zero' ℝ)] using this

private theorem summable_excess (l : ℕ) (x : E) : Summable fun i ↦ excess S l i x :=
  .of_nonneg_of_le (excess_nonneg S l · x) (excess_le S l · x) hasSum_half.summable

private noncomputable def level (l : ℕ) (x : E) : ℝ := ∑' i, excess S l i x

private theorem continuous_level (l : ℕ) : Continuous (level S l) := by
  refine continuous_tsum (fun i ↦ ?_) hasSum_half.summable fun i x ↦ ?_
  · unfold excess
    split_ifs <;> fun_prop
  · rw [Real.norm_of_nonneg (excess_nonneg S l i x)]
    exact excess_le S l i x

private theorem level_nonneg (l : ℕ) (x : E) : 0 ≤ level S l x :=
  tsum_nonneg (excess_nonneg S l · x)

private theorem level_le (l : ℕ) (x : E) : level S l x ≤ 1 :=
  ((summable_excess S l x).tsum_le_tsum (excess_le S l · x) hasSum_half.summable).trans_eq
    hasSum_half.tsum_eq

private theorem level_eq_zero {l : ℕ} {x : E} : level S l x = 0 ↔ ∀ i ∉ S, |x i| ≤ l := by
  have h1 : HasSum (fun i ↦ excess S l i x) (level S l x) := (summable_excess S l x).hasSum
  have h2 : level S l x = 0 ↔ (fun i ↦ excess S l i x) = 0 :=
    ⟨fun h ↦ (hasSum_zero_iff_of_nonneg (excess_nonneg S l · x)).1 (h ▸ h1),
      fun h ↦ by rw [level, h]; exact tsum_zero⟩
  rw [h2, funext_iff]
  refine forall_congr' fun i ↦ ?_
  by_cases hi : i ∈ S
  · simp [excess, hi]
  · have hp : ((1 / 2 : ℝ) ^ (i + 1)) ≠ 0 := by positivity
    simp only [excess, hi, ite_false, Pi.zero_apply, mul_eq_zero, hp, false_or,
      not_false_eq_true, true_implies]
    constructor
    · intro h
      by_contra hlt
      rw [not_le] at hlt
      have : 0 < min 1 (max 0 (|x i| - l)) :=
        lt_min one_pos (lt_max_of_lt_right (sub_pos.2 hlt))
      exact this.ne' h
    · intro h
      rw [max_eq_left (sub_nonpos.2 h)]
      exact min_eq_right zero_le_one

open Classical in
private noncomputable def red : ℕ ⊕ ℕ × ℕ → E → ℝ
  | .inl i => fun x ↦ if i ∈ S then min 1 |x i| else 0
  | .inr p => fun x ↦ bump p.2 (level S p.1 x)

private theorem good_iff_red (x : E) : x ∈ Good S ↔ ∀ ε > 0, {n | ε ≤ red S n x}.Finite := by
  classical
  constructor
  · rintro ⟨h1, l, hl⟩ ε hε
    have h2 : (Sum.inl '' {i | i ∈ S ∧ ε ≤ |x i|} : Set (ℕ ⊕ ℕ × ℕ)).Finite := (h1 ε hε).image _
    have h3 : (⋃ m ∈ {m | m ≤ l}, (fun k ↦ (Sum.inr (m, k) : ℕ ⊕ ℕ × ℕ)) ''
        {k | level S m x ≠ 0 ∧ bump k (level S m x) ≠ 0}).Finite := by
      refine (finite_le_nat l).biUnion fun m _ ↦ Finite.image _ ?_
      by_cases h0 : level S m x = 0
      · exact finite_empty.subset fun k hk ↦ hk.1 h0
      · exact (finite_bump ((level_nonneg S m x).lt_of_ne' h0)).subset fun k hk ↦ hk.2
    refine (h2.union h3).subset ?_
    rintro (i | ⟨m, k⟩) hn
    · have hn : ε ≤ if i ∈ S then min 1 |x i| else 0 := hn
      by_cases hi : i ∈ S
      · rw [ite_eq_left hi] at hn
        exact Or.inl ⟨i, ⟨hi, hn.trans (min_le_right _ _)⟩, rfl⟩
      · rw [ite_eq_right hi] at hn
        exact absurd hn (not_le.2 hε)
    · have hn : ε ≤ bump k (level S m x) := hn
      have h4 : bump k (level S m x) ≠ 0 := (hε.trans_le hn).ne'
      have h5 : level S m x ≠ 0 := fun h ↦ h4 (by rw [h, bump_zero])
      refine Or.inr (mem_iUnion₂.2 ⟨m, ?_, k, ⟨h5, h4⟩, rfl⟩)
      by_contra hlt
      have hlt : l < m := not_le.1 hlt
      exact h5 ((level_eq_zero S).2 fun i hi ↦
        (hl i hi).trans (by exact_mod_cast hlt.le))
  · intro h
    refine ⟨fun ε hε ↦ ?_, ?_⟩
    · refine ((h (min 1 ε) (lt_min one_pos hε)).preimage Sum.inl_injective.injOn).subset ?_
      rintro i ⟨hi, hx⟩
      change min 1 ε ≤ if i ∈ S then min 1 |x i| else 0
      rw [ite_eq_left hi]
      exact min_le_min_left _ hx
    · by_contra! hn
      have h1 (l : ℕ) : ∃ k, 1 / 2 ≤ bump k (level S l x) := by
        refine exists_bump ((level_nonneg S l x).lt_of_ne' fun h0 ↦ ?_) (level_le S l x)
        obtain ⟨i, hi, hlt⟩ := hn l
        exact ((level_eq_zero S).1 h0 i hi).not_gt hlt
      choose k hk using h1
      refine (infinite_range_of_injective (f := fun l ↦ (Sum.inr (l, k l) : ℕ ⊕ ℕ × ℕ)) ?_)
        ((h (1 / 2) (by norm_num)).subset ?_)
      · intro a b hab
        exact congrArg Prod.fst (Sum.inr_injective hab)
      · rintro _ ⟨l, rfl⟩
        exact hk l

/-- Membership in `Good S` is reduced continuously to convergence to zero. -/
private theorem exists_reduction : ∃ g : ℕ → E → ℝ, (∀ n, Continuous (g n)) ∧
    (∀ n x, 0 ≤ g n x) ∧ ∀ x, x ∈ Good S ↔ ∀ ε > 0, {n | ε ≤ g n x}.Finite := by
  classical
  let q : ℕ ≃ ℕ ⊕ ℕ × ℕ := (Denumerable.eqv (ℕ ⊕ ℕ × ℕ)).symm
  refine ⟨fun n ↦ red S (q n), fun n ↦ ?_, fun n x ↦ ?_, fun x ↦ ?_⟩
  · change Continuous (red S (q n))
    rcases q n with i | p
    · change Continuous fun x : E ↦ if i ∈ S then min 1 |x i| else 0
      split_ifs <;> fun_prop
    · exact (continuous_bump p.2).comp (continuous_level S p.1)
  · change 0 ≤ red S (q n) x
    rcases q n with i | p
    · change 0 ≤ if i ∈ S then min 1 |x i| else 0
      split_ifs
      · positivity
      · exact le_rfl
    · exact bump_nonneg p.2 _
  · rw [good_iff_red]
    refine forall₂_congr fun ε _ ↦ ⟨fun h ↦ h.preimage q.injective.injOn, fun h ↦ ?_⟩
    refine (h.image q).subset fun m hm ↦ ⟨q.symm m, ?_, q.apply_symm_apply m⟩
    change ε ≤ red S (q (q.symm m)) x
    rwa [q.apply_symm_apply]

end Reduction

/-- A closed set of sequences is the zero set of a continuous function. -/
private theorem exists_distance {D : Set E} (hD : IsClosed D) (hne : D.Nonempty) :
    ∃ r : E → ℝ, Continuous r ∧ (∀ x, 0 ≤ r x ∧ r x ≤ 1) ∧ ∀ x, r x = 0 ↔ x ∈ D := by
  let _ : MetricSpace E := TopologicalSpace.metrizableSpaceMetric E
  refine ⟨fun x ↦ min 1 (Metric.infDist x D), continuous_const.min (Metric.continuous_infDist_pt D),
    fun x ↦ ⟨le_min zero_le_one Metric.infDist_nonneg, min_le_left _ _⟩, fun x ↦ ?_⟩
  rw [hD.mem_iff_infDist_zero hne]
  change min 1 (Metric.infDist x D) = 0 ↔ _
  constructor
  · intro h
    rcases min_choice 1 (Metric.infDist x D) with h1 | h1
    · rw [h1] at h
      exact absurd h one_ne_zero
    · rwa [h1] at h
  · intro h
    rw [h]
    exact min_eq_right zero_le_one

private noncomputable def sep (n : ℕ) (x : E) : ℝ := (1 / 2) ^ n * Real.arctan (x n.unpair.1)

private theorem finite_sep (x : E) {ε : ℝ} (hε : 0 < ε) : {n | ε ≤ |sep n x|}.Finite := by
  have h1 : Tendsto (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * (Real.pi / 2)) atTop (𝓝 0) := by
    simpa only [zero_mul] using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
      (by norm_num) (by norm_num)).mul_const (Real.pi / 2)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.eventually_lt_const hε)
  refine (finite_lt_nat N).subset fun n hn ↦ ?_
  by_contra hlt
  refine (hN n (not_lt.1 hlt)).not_ge (hn.trans ?_)
  rw [sep, abs_mul, abs_of_nonneg (by positivity)]
  refine mul_le_mul_of_nonneg_left (abs_le.2 ⟨?_, ?_⟩) (by positivity)
  · exact (Real.neg_pi_div_two_lt_arctan _).le
  · exact (Real.arctan_lt_pi_div_two _).le

private theorem finite_mul_ne_one {t : ℝ} (ht : 0 < t) :
    {i : ℕ | min 1 ((i : ℝ) * t) ≠ 1}.Finite := by
  refine (finite_le_nat ⌈1 / t⌉₊).subset fun i hi ↦ ?_
  by_contra hlt
  have hlt : ⌈1 / t⌉₊ < i := not_le.1 hlt
  have h1 : 1 / t < i := (Nat.le_ceil _).trans_lt (by exact_mod_cast hlt)
  rw [div_lt_iff₀ ht] at h1
  exact hi (min_eq_left h1.le)

/-- The new coordinates in the extension step, on the free part of the index set. -/
private noncomputable def fresh (g : ℕ → E → ℝ) (M : ℕ → ℝ) (r : E → ℝ) (i : ℕ) (x : E) :
    ℕ ⊕ ℕ ⊕ ℕ → ℝ
  | .inl n => min 1 (i * r x) * g n x
  | .inr (.inl n) => min 1 (i * r x) * sep n x
  | .inr (.inr k) => (4 * M k + 2) * bump k (r x)

/-- The absorption property: a map which respects two conditions on a compact set `D` can be
changed outside `D`, and only in the coordinates from `N` on, so that it is injective and respects
the conditions on a larger compact set `C`. -/
theorem exists_absorb {S S' : Set ℕ} (hS' : S'.Infinite) {C D : Set E} (hC : IsCompact C)
    (hD : IsCompact D) (hne : D.Nonempty) {h : E → E} (hh : Continuous h)
    (hinj : InjOn h D) (hgood : ∀ x ∈ D, x ∈ Good S ↔ h x ∈ Good S') (N : ℕ) :
    ∃ f : E → E, Continuous f ∧ (∀ x ∈ D, f x = h x) ∧ (∀ x, ∀ i < N, f x i = h x i) ∧
      InjOn f C ∧ ∀ x ∈ C, x ∈ Good S ↔ f x ∈ Good S' := by
  classical
  obtain ⟨g, hg, hg0, hgS⟩ := exists_reduction S
  obtain ⟨r, hr, hr01, hr0⟩ := exists_distance hD.isClosed hne
  let T : Set ℕ := {i | i ∈ S' ∧ N ≤ i}
  have hT : T.Infinite := (hS'.sdiff (finite_lt_nat N)).mono fun _ hi ↦
    ⟨And.left hi, not_lt.1 (And.right hi)⟩
  have : Infinite T := hT.to_subtype
  let q : ℕ ⊕ ℕ ⊕ ℕ ≃ T :=
    Classical.choice (nonempty_equiv_of_countable (α := ℕ ⊕ ℕ ⊕ ℕ) (β := T))
  have hb (k : ℕ) : ∃ c : ℝ, 0 ≤ c ∧ ∀ x ∈ C, |h x (q (.inr (.inr k)))| ≤ c := by
    obtain ⟨c, hc⟩ := hC.exists_bound_of_continuousOn (f := fun x ↦ h x (q (.inr (.inr k))))
      ((continuous_apply _).comp hh).continuousOn
    exact ⟨max c 0, le_max_right _ _, fun x hx ↦ (hc x hx).trans (le_max_left _ _)⟩
  choose M hM0 hM using hb
  let w (i : ℕ) (x : E) : ℝ := if hi : i ∈ T then fresh g M r i x (q.symm ⟨i, hi⟩) else 0
  let f (x : E) (i : ℕ) : ℝ := if i < N then h x i else (1 - min 1 (i * r x)) * h x i + w i x
  have hwq (m : ℕ ⊕ ℕ ⊕ ℕ) (x : E) : w (q m) x = fresh g M r (q m) x m := by
    simp only [w, (q m).property, dite_true, Subtype.coe_eta, q.symm_apply_apply]
  have hfq (m : ℕ ⊕ ℕ ⊕ ℕ) (x : E) :
      f x (q m) = (1 - min 1 ((q m : ℕ) * r x)) * h x (q m) + fresh g M r (q m) x m := by
    simp only [f, (q m).property.2.not_gt, ite_false, hwq]
  have hfD : ∀ x ∈ D, f x = h x := by
    intro x hx
    have h0 : r x = 0 := (hr0 x).2 hx
    funext i
    by_cases hi : i < N
    · simp only [f, hi, ite_true]
    · have hw : w i x = 0 := by
        by_cases hiT : i ∈ T
        · simp only [w, hiT, dite_true]
          rcases q.symm ⟨i, hiT⟩ with n | n | k <;>
            simp [fresh, h0, bump_zero]
        · simp only [w, hiT, dite_false]
      simp [f, hi, hw, h0]
  -- outside `D` only finitely many coordinates are not of the new form
  let w' (x : E) (i : ℕ) : ℝ := if hi : i ∈ T then
    Sum.elim (g · x) (Sum.elim (sep · x) fun _ ↦ 0) (q.symm ⟨i, hi⟩) else 0
  have hw'q (m : ℕ ⊕ ℕ ⊕ ℕ) (x : E) :
      w' x (q m) = Sum.elim (g · x) (Sum.elim (sep · x) fun _ ↦ 0) m := by
    simp only [w', (q m).property, dite_true, Subtype.coe_eta, q.symm_apply_apply]
  have hfin : ∀ x ∉ D, {i | f x i ≠ w' x i}.Finite := by
    intro x hx
    have hpos : 0 < r x := (hr01 x).1.lt_of_ne' fun h ↦ hx ((hr0 x).1 h)
    refine (((finite_lt_nat N).union (finite_mul_ne_one hpos)).union
      ((finite_bump hpos).image fun k ↦ (q (.inr (.inr k)) : ℕ))).subset fun i hi ↦ ?_
    by_contra hnot
    simp only [mem_union, mem_ofPred_eq, not_or, not_lt, not_not, mem_image, not_exists,
      not_and] at hnot
    obtain ⟨⟨hN, h1⟩, h2⟩ := hnot
    refine hi ?_
    by_cases hiT : i ∈ T
    · obtain ⟨m, hm⟩ := q.surjective ⟨i, hiT⟩
      obtain rfl : (q m : ℕ) = i := congrArg Subtype.val hm
      rw [hfq, hw'q, h1, sub_self, zero_mul, zero_add]
      rcases m with n | n | k
      · simp only [fresh, h1, one_mul, Sum.elim_inl]
      · simp only [fresh, h1, one_mul, Sum.elim_inl, Sum.elim_inr]
      · have h3 : bump k (r x) = 0 := by
          by_contra h3
          exact h2 k h3 rfl
        simp only [fresh, h3, mul_zero, Sum.elim_inr]
    · simp only [f, hN.not_gt, ite_false, h1, sub_self, zero_mul, zero_add, w, w', hiT,
        dite_false]
  have hgw' (x : E) : w' x ∈ Good S' ↔ ∀ ε > 0, {n | ε ≤ g n x}.Finite := by
    constructor
    · intro hx ε hε
      refine ((hx.1 ε hε).preimage (f := fun n ↦ (q (.inl n) : ℕ)) ?_).subset fun n hn ↦ ?_
      · exact (Subtype.val_injective.comp (q.injective.comp Sum.inl_injective)).injOn
      · refine ⟨(q (.inl n)).property.1, ?_⟩
        rw [hw'q]
        exact hn.trans (le_abs_self _)
    · intro hx
      refine ⟨fun ε hε ↦ ?_, 0, fun i hi ↦ ?_⟩
      · refine (((hx ε hε).image fun n ↦ (q (.inl n) : ℕ)).union
          ((finite_sep x hε).image fun n ↦ (q (.inr (.inl n)) : ℕ))).subset ?_
        rintro i ⟨-, hi⟩
        by_cases hiT : i ∈ T
        · obtain ⟨m, hm⟩ := q.surjective ⟨i, hiT⟩
          obtain rfl : (q m : ℕ) = i := congrArg Subtype.val hm
          rw [hw'q] at hi
          rcases m with n | n | k
          · exact Or.inl ⟨n, show ε ≤ g n x by
              simpa only [Sum.elim_inl, abs_of_nonneg (hg0 n x)] using hi, rfl⟩
          · exact Or.inr ⟨n, hi, rfl⟩
          · simp only [Sum.elim_inr, abs_zero] at hi
            exact absurd hi (not_le.2 hε)
        · simp only [w', hiT, dite_false, abs_zero] at hi
          exact absurd hi (not_le.2 hε)
      · have hiT : i ∉ T := fun h ↦ hi h.1
        simp [w', hiT]
  refine ⟨f, continuous_pi fun i ↦ ?_, hfD, fun x i hi ↦ by simp only [f, hi, ite_true], ?_,
    fun x hx ↦ ?_⟩
  · have hhi : Continuous fun x ↦ h x i := (continuous_apply i).comp hh
    have hl : Continuous fun x ↦ min 1 ((i : ℝ) * r x) :=
      continuous_const.min (continuous_const.mul hr)
    have hw : Continuous (w i) := by
      by_cases hi : i ∈ T
      · have : w i = fun x ↦ fresh g M r i x (q.symm ⟨i, hi⟩) := by
          funext x
          simp only [w, hi, dite_true]
        rw [this]
        rcases q.symm ⟨i, hi⟩ with n | n | k
        · exact hl.mul (hg n)
        · exact hl.mul (continuous_const.mul
            (Real.continuous_arctan.comp (continuous_apply _)))
        · exact continuous_const.mul ((continuous_bump k).comp hr)
      · have : w i = fun _ ↦ 0 := by
          funext x
          simp only [w, hi, dite_false]
        rw [this]
        exact continuous_const
    by_cases hi : i < N
    · simpa only [f, hi, ite_true] using hhi
    · simp only [f, hi, ite_false]
      exact ((continuous_const.sub hl).mul hhi).add hw
  · -- injectivity
    have key : ∀ x ∈ C, ∀ y ∈ C, x ∈ D → y ∉ D → f x ≠ f y := by
      intro x hx y hy hxD hyD he
      have hpos : 0 < r y := (hr01 y).1.lt_of_ne' fun h ↦ hyD ((hr0 y).1 h)
      obtain ⟨k, hk⟩ := exists_bump hpos (hr01 y).2
      have h1 := congrFun he (q (.inr (.inr k)))
      rw [hfD x hxD, hfq] at h1
      have h2 := abs_le.1 (hM k x hx)
      have h3 := abs_le.1 (hM k y hy)
      set l := min 1 (((q (.inr (.inr k)) : T) : ℕ) * r y) with hl
      have hl0 : 0 ≤ l := le_min zero_le_one (mul_nonneg (Nat.cast_nonneg _) hpos.le)
      have hl1 : l ≤ 1 := min_le_left _ _
      have h4 : -M k ≤ (1 - l) * h y (q (.inr (.inr k))) := by nlinarith [hM0 k]
      have h5 : 2 * M k + 1 ≤ (4 * M k + 2) * bump k (r y) := by nlinarith [hM0 k]
      simp only [fresh] at h1
      linarith
    intro x hx y hy he
    by_cases hxD : x ∈ D
    · by_cases hyD : y ∈ D
      · rw [hfD x hxD, hfD y hyD] at he
        exact hinj hxD hyD he
      · exact absurd he (key x hx y hy hxD hyD)
    · by_cases hyD : y ∈ D
      · exact absurd he.symm (key y hy x hx hyD hxD)
      · by_contra hxy
        obtain ⟨j, hj⟩ := Function.ne_iff.1 hxy
        have hbad := (hfin x hxD).union (hfin y hyD)
        have hinf : (range fun l ↦ (q (.inr (.inl (Nat.pair j l))) : ℕ)).Infinite :=
          infinite_range_of_injective fun a b hab ↦
            (Nat.pair_eq_pair.1 (Sum.inl_injective (Sum.inr_injective
              (q.injective (Subtype.val_injective hab))))).2
        obtain ⟨_, ⟨l, rfl⟩, hl⟩ := (hinf.sdiff hbad).nonempty
        simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hl
        have h1 := (hl.1.symm.trans (congrFun he _)).trans hl.2
        rw [hw'q, hw'q] at h1
        have h2 : sep (Nat.pair j l) x = sep (Nat.pair j l) y := h1
        rw [sep, sep, Nat.unpair_pair] at h2
        exact hj (Real.arctan_injective (mul_left_cancel₀ (by positivity) h2))
  · by_cases hxD : x ∈ D
    · rw [hfD x hxD]
      exact hgood x hxD
    · rw [hgS, ← hgw']
      exact ⟨good_of_finite ((hfin x hxD).subset fun i hi ↦ Ne.symm hi),
        good_of_finite (hfin x hxD)⟩

end TopologyByExample.OpenProblems.Resolved.UniformPush

end
