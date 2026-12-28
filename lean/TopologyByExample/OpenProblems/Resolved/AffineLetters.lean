/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Probability.ProductMeasure
public import Mathlib.Probability.UniformOn

/-!
# Random sequences of affine maps

The pairs `(n, b)` of natural numbers are regarded as the affine maps `x ↦ 2 ^ n * x + b`. They form
a cancellative monoid in which some elements have no common right multiples, and it has finite sets
that are almost invariant under right multiplication. We consider random sequences of letters from
these finite sets, and show that right multiplication by a fixed sequence does not increase the
probability of an event that depends on finitely many coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter MeasureTheory ProbabilityTheory
open scoped ENNReal Topology

namespace TopologyByExample.OpenProblems.Resolved.RandomTowers

/-- The pair `(n, b)` stands for the map `x ↦ 2 ^ n * x + b`; this is the composition. -/
def comp (g s : ℕ × ℕ) : ℕ × ℕ := (g.1 + s.1, g.2 + 2 ^ g.1 * s.2)

theorem comp_assoc (g s t : ℕ × ℕ) : comp (comp g s) t = comp g (comp s t) := by
  simp only [comp, Prod.mk.injEq]
  constructor <;> ring

@[simp] theorem comp_zero (g : ℕ × ℕ) : comp g 0 = g := by simp [comp]

@[simp] theorem zero_comp (g : ℕ × ℕ) : comp 0 g = g := by simp [comp]

theorem comp_left_cancel {g s t : ℕ × ℕ} (h : comp g s = comp g t) : s = t := by
  simp only [comp, Prod.mk.injEq, Nat.add_left_cancel_iff, Nat.mul_left_cancel_iff,
    Nat.two_pow_pos] at h
  exact Prod.ext h.1 h.2

theorem comp_right_cancel {g h s : ℕ × ℕ} (e : comp g s = comp h s) : g = h := by
  simp only [comp, Prod.mk.injEq, Nat.add_right_cancel_iff] at e
  have h1 := e.1
  have h2 := e.2
  rw [h1, Nat.add_right_cancel_iff] at h2
  exact Prod.ext h1 h2

/-- The second map is a right multiple of the first one. -/
def Below (s t : ℕ × ℕ) : Prop := ∃ u, t = comp s u

theorem Below.refl (s : ℕ × ℕ) : Below s s := ⟨0, (comp_zero s).symm⟩

theorem below_comp (s u : ℕ × ℕ) : Below s (comp s u) := ⟨u, rfl⟩

theorem Below.trans {s t u : ℕ × ℕ} (h : Below s t) (h' : Below t u) : Below s u := by
  obtain ⟨v, rfl⟩ := h
  obtain ⟨w, rfl⟩ := h'
  exact ⟨comp v w, comp_assoc s v w⟩

theorem Below.antisymm {s t : ℕ × ℕ} (h : Below s t) (h' : Below t s) : s = t := by
  obtain ⟨u, rfl⟩ := h
  obtain ⟨v, hv⟩ := h'
  rw [comp_assoc] at hv
  have h1 : comp u v = 0 := (comp_left_cancel ((comp_zero s).trans hv)).symm
  have h2 : u = 0 := by
    simp only [comp, Prod.mk_eq_zero, Nat.add_eq_zero_iff] at h1
    exact Prod.ext h1.1.1 h1.2.1
  rw [h2, comp_zero]

/-- The finite set of letters with index `m`. -/
def letters (m : ℕ) : Finset (ℕ × ℕ) :=
  Finset.range (2 ^ m) ×ˢ Finset.range (2 ^ m * 2 ^ (2 ^ m - 1))

theorem mem_letters {m : ℕ} {s : ℕ × ℕ} :
    s ∈ letters m ↔ s.1 < 2 ^ m ∧ s.2 < 2 ^ m * 2 ^ (2 ^ m - 1) := by
  simp [letters]

theorem letters_mono {m n : ℕ} (h : m ≤ n) : letters m ⊆ letters n := by
  intro s hs
  rw [mem_letters] at hs ⊢
  have h1 : 2 ^ m ≤ 2 ^ n := Nat.pow_le_pow_right two_pos h
  exact ⟨hs.1.trans_le h1, hs.2.trans_le
    (Nat.mul_le_mul h1 (Nat.pow_le_pow_right two_pos (Nat.sub_le_sub_right h1 1)))⟩

theorem zero_mem_letters (m : ℕ) : (0 : ℕ × ℕ) ∈ letters m := by simp [mem_letters]

theorem mem_letters_zero {s : ℕ × ℕ} : s ∈ letters 0 ↔ s = 0 := by
  simp [mem_letters, Prod.ext_iff]

/-- Every letter can be extended to a letter that is not below a given one. -/
theorem exists_not_below (g t : ℕ × ℕ) {m : ℕ} (hm : 1 ≤ m) :
    ∃ e ∈ letters m, ¬Below (comp g e) t := by
  have h0 : ((1, 0) : ℕ × ℕ) ∈ letters 1 := by simp [mem_letters]
  have h1 : ((1, 1) : ℕ × ℕ) ∈ letters 1 := by simp [mem_letters]
  by_cases h : Below (comp g (1, 0)) t
  · refine ⟨(1, 1), letters_mono hm h1, ?_⟩
    rintro ⟨v, rfl⟩
    obtain ⟨u, hu⟩ := h
    rw [comp_assoc, comp_assoc] at hu
    have h2 := congrArg Prod.snd (comp_left_cancel hu)
    simp only [comp] at h2
    lia
  · exact ⟨(1, 0), letters_mono hm h0, h⟩

/-- Few letters leave the finite set after a right multiplication. -/
theorem card_exit (m : ℕ) (s : ℕ × ℕ) :
    ((letters m).filter fun w ↦ comp w s ∉ letters m).card * 2 ^ m ≤
      (s.1 + s.2) * (letters m).card := by
  set R := 2 ^ m
  set Q := 2 ^ (R - 1)
  have hR : 0 < R := Nat.two_pow_pos m
  have hsub : ((letters m).filter fun w ↦ comp w s ∉ letters m) ⊆
      (Finset.Ico (R - s.1) R ×ˢ Finset.range (R * Q)) ∪
        (Finset.range R ×ˢ Finset.Ico (R * Q - Q * s.2) (R * Q)) := by
    intro w hw
    rw [Finset.mem_filter, mem_letters, mem_letters] at hw
    obtain ⟨⟨h1, h2⟩, h3⟩ := hw
    simp only [Finset.mem_union, Finset.mem_product, Finset.mem_Ico, Finset.mem_range]
    by_cases h4 : w.1 + s.1 < R
    · right
      have h5 : R * Q ≤ w.2 + 2 ^ w.1 * s.2 := not_lt.mp fun h ↦ h3 ⟨h4, h⟩
      have h6 : 2 ^ w.1 * s.2 ≤ Q * s.2 :=
        Nat.mul_le_mul_right _ (Nat.pow_le_pow_right two_pos (Nat.le_sub_one_of_lt h1))
      exact ⟨h1, by lia, h2⟩
    · left
      exact ⟨⟨by lia, h1⟩, h2⟩
  have hcard : (letters m).card = R * (R * Q) := by simp [letters, R, Q]
  have h1 := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
  simp only [Finset.card_product, Nat.card_Ico, Finset.card_range] at h1
  have h2 : R - (R - s.1) ≤ s.1 := by lia
  have h3 : R * Q - (R * Q - Q * s.2) ≤ Q * s.2 := by lia
  rw [hcard]
  calc _ ≤ ((R - (R - s.1)) * (R * Q) + R * (R * Q - (R * Q - Q * s.2))) * R :=
        Nat.mul_le_mul_right _ h1
    _ ≤ (s.1 * (R * Q) + R * (Q * s.2)) * R := by gcongr
    _ = (s.1 + s.2) * (R * (R * Q)) := by ring

/-- The uniform probability measure on the letters with index `m`. -/
noncomputable def letterMeasure (m : ℕ) : Measure (ℕ × ℕ) := uniformOn (letters m : Set (ℕ × ℕ))

/-- The uniform measure on the letters is a probability measure. -/
instance instIsProbabilityMeasureLetterMeasure (m : ℕ) : IsProbabilityMeasure (letterMeasure m) :=
  isProbabilityMeasure_uniformOn (Finset.finite_toSet _) ⟨0, zero_mem_letters m⟩

theorem letterMeasure_apply (m : ℕ) (t : Finset (ℕ × ℕ)) :
    letterMeasure m t = ((letters m ∩ t).card : ℝ≥0∞) / (letters m).card :=
  uniformOn_apply_finset

/-- The law of a sequence of independent uniformly distributed letters. -/
noncomputable def coin : Measure (ℕ → ℕ × ℕ) := Measure.infinitePi letterMeasure

/-- The law of the random sequence is a probability measure. -/
instance instIsProbabilityMeasureCoin : IsProbabilityMeasure coin :=
  inferInstanceAs (IsProbabilityMeasure (Measure.infinitePi letterMeasure))

theorem ae_mem_letters : ∀ᵐ w ∂coin, ∀ m, w m ∈ letters m := by
  refine ae_all_iff.mpr fun m ↦ ?_
  have h := (measurePreserving_eval_infinitePi letterMeasure m).quasiMeasurePreserving.ae
    (p := fun s ↦ s ∈ letters m) ?_
  · exact h
  · rw [ae_iff]
    have : letterMeasure m (letters m : Set (ℕ × ℕ)) = 1 :=
      uniformOn_self (Finset.finite_toSet _) ⟨0, zero_mem_letters m⟩
    exact (prob_compl_eq_zero_iff (Finset.measurableSet _)).mpr this

/-- The sequences whose first terms are prescribed. -/
theorem coin_cylinder (k : ℕ) (t : ℕ → ℕ × ℕ) (ht : ∀ m < k, t m ∈ letters m) :
    coin {w | ∀ m < k, w m = t m} = ∏ m ∈ Finset.range k, ((letters m).card : ℝ≥0∞)⁻¹ := by
  have h : {w : ℕ → ℕ × ℕ | ∀ m < k, w m = t m} = Set.pi (Finset.range k) fun m ↦ {t m} := by
    ext w
    simp [Set.mem_pi]
  rw [h, coin, Measure.infinitePi_pi _ fun _ _ ↦ measurableSet_singleton _]
  refine Finset.prod_congr rfl fun m hm ↦ ?_
  have h1 := letterMeasure_apply m {t m}
  rw [Finset.coe_singleton, Finset.inter_singleton_of_mem (ht m (Finset.mem_range.mp hm))] at h1
  simp [h1]

/-- Right multiplication by a fixed sequence does not increase the probability of an event that
depends only on the first terms, as long as the products are letters of the same index. -/
theorem coin_shift_le (k : ℕ) (s : ℕ → ℕ × ℕ) {S : Set (ℕ → ℕ × ℕ)}
    (hS : ∀ x y, (∀ m < k, x m = y m) → x ∈ S → y ∈ S) :
    coin {w | (∀ m < k, w m ∈ letters m ∧ comp (w m) (s m) ∈ letters m) ∧
      (fun m ↦ comp (w m) (s m)) ∈ S} ≤ coin S := by
  classical
  let C (t : ℕ → ℕ × ℕ) : Set (ℕ → ℕ × ℕ) := {w | ∀ m < k, w m = t m}
  let ext (t : ∀ m ∈ Finset.range k, ℕ × ℕ) (m : ℕ) : ℕ × ℕ :=
    if h : m ∈ Finset.range k then t m h else 0
  have hext (t : ∀ m ∈ Finset.range k, ℕ × ℕ) (m : ℕ) (h : m < k) :
      ext t m = t m (Finset.mem_range.mpr h) := dite_eq_left (Finset.mem_range.mpr h)
  let P : Finset (∀ m ∈ Finset.range k, ℕ × ℕ) := (Finset.range k).pi fun m ↦ letters m
  have hP (t) (ht : t ∈ P) (m) (h : m < k) : ext t m ∈ letters m := by
    rw [hext t m h]
    exact Finset.mem_pi.mp ht m _
  let mul (t : ∀ m ∈ Finset.range k, ℕ × ℕ) : ∀ m ∈ Finset.range k, ℕ × ℕ :=
    fun m h ↦ comp (t m h) (s m)
  let P₁ := P.filter fun t ↦ mul t ∈ P ∧ C (ext (mul t)) ⊆ S
  set c := ∏ m ∈ Finset.range k, ((letters m).card : ℝ≥0∞)⁻¹
  have hC (t) (ht : t ∈ P) : coin (C (ext t)) = c := coin_cylinder k _ (hP t ht)
  have hmul : Function.Injective mul := fun t t' h ↦ by
    funext m hm
    exact comp_right_cancel (congrFun (congrFun h m) hm)
  have h1 : {w | (∀ m < k, w m ∈ letters m ∧ comp (w m) (s m) ∈ letters m) ∧
      (fun m ↦ comp (w m) (s m)) ∈ S} ⊆ ⋃ t ∈ P₁, C (ext t) := by
    rintro w ⟨hw, hwS⟩
    refine mem_biUnion (x := fun m _ ↦ w m) ?_
      fun m hm ↦ (hext (fun m _ ↦ w m) m hm).symm
    refine Finset.mem_coe.mpr (Finset.mem_filter.mpr ⟨Finset.mem_pi.mpr fun m hm ↦
      (hw m (Finset.mem_range.mp hm)).1, Finset.mem_pi.mpr fun m hm ↦
        (hw m (Finset.mem_range.mp hm)).2, fun y hy ↦ hS _ y (fun m hm ↦ ?_) hwS⟩)
    exact ((hy m hm).trans (hext _ m hm)).symm
  have h2 : ⋃ t ∈ P₁.image mul, C (ext t) ⊆ S := by
    refine iUnion₂_subset fun t ht ↦ ?_
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp ht
    exact (Finset.mem_filter.mp hu).2.2
  have hmeas (t) : MeasurableSet (C t) := by
    have : C t = ⋂ m, ⋂ _ : m < k, {w | w m = t m} := by
      ext w
      simp [C]
    rw [this]
    exact .iInter fun m ↦ .iInter fun _ ↦ measurable_pi_apply m (measurableSet_singleton _)
  calc _ ≤ coin (⋃ t ∈ P₁, C (ext t)) := measure_mono h1
    _ ≤ ∑ t ∈ P₁, coin (C (ext t)) := measure_biUnion_finset_le _ _
    _ = ∑ t ∈ P₁.image mul, coin (C (ext t)) := by
      rw [Finset.sum_image hmul.injOn]
      refine Finset.sum_congr rfl fun t ht ↦ ?_
      rw [hC t (Finset.mem_filter.mp ht).1, hC _ (Finset.mem_filter.mp ht).2.1]
    _ = coin (⋃ t ∈ P₁.image mul, C (ext t)) := by
      refine (measure_biUnion_finset (fun t _ t' _ h ↦ ?_) fun t _ ↦ hmeas _).symm
      refine disjoint_left.mpr fun w hw hw' ↦ h ?_
      funext m hm
      have h3 := (hw m (Finset.mem_range.mp hm)).symm.trans (hw' m (Finset.mem_range.mp hm))
      rwa [hext _ m (Finset.mem_range.mp hm), hext _ m (Finset.mem_range.mp hm)] at h3
    _ ≤ coin S := measure_mono h2

/-- For a finite set of right factors, the sequence almost surely stays in the sets of letters from
some place on; more precisely, the probabilities of exit are summable. -/
theorem exit_summable (F : Finset (ℕ × ℕ)) :
    ∑' m, coin {w | w m ∈ letters m ∧ ∃ s ∈ F, comp (w m) s ∉ letters m} ≠ ∞ := by
  classical
  have h1 (m : ℕ) : coin {w | w m ∈ letters m ∧ ∃ s ∈ F, comp (w m) s ∉ letters m} ≤
      (∑ s ∈ F, (s.1 + s.2 : ℕ) : ℕ) * (2⁻¹ : ℝ≥0∞) ^ m := by
    let B (s : ℕ × ℕ) := (letters m).filter fun w ↦ comp w s ∉ letters m
    have hB (s) : letterMeasure m (B s) ≤ (s.1 + s.2 : ℕ) * (2⁻¹ : ℝ≥0∞) ^ m := by
      rw [letterMeasure_apply, Finset.inter_eq_right.mpr (Finset.filter_subset _ _),
        ENNReal.div_le_iff (by exact_mod_cast (Finset.card_pos.mpr ⟨0, zero_mem_letters m⟩).ne')
          (ENNReal.natCast_ne_top _), ← ENNReal.inv_pow, mul_right_comm, ← div_eq_mul_inv,
        ENNReal.le_div_iff_mul_le (.inl (by simp)) (.inl (by simp))]
      exact_mod_cast card_exit m s
    calc _ ≤ coin ((fun w ↦ w m) ⁻¹' ⋃ s ∈ F, (B s : Set (ℕ × ℕ))) := by
          refine measure_mono ?_
          rintro w ⟨hw, s, hs, h⟩
          exact mem_biUnion (Finset.mem_coe.mpr hs)
            (Finset.mem_coe.mpr (Finset.mem_filter.mpr ⟨hw, h⟩))
      _ = letterMeasure m (⋃ s ∈ F, (B s : Set (ℕ × ℕ))) :=
          (measurePreserving_eval_infinitePi letterMeasure m).measure_preimage
            (to_countable _).measurableSet.nullMeasurableSet
      _ ≤ ∑ s ∈ F, letterMeasure m (B s) := measure_biUnion_finset_le _ _
      _ ≤ ∑ s ∈ F, (s.1 + s.2 : ℕ) * (2⁻¹ : ℝ≥0∞) ^ m := Finset.sum_le_sum fun s _ ↦ hB s
      _ = _ := by rw [← Finset.sum_mul, Nat.cast_sum]
  refine ne_top_of_le_ne_top ?_ (tsum_le_tsum h1)
  rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric]
  refine ENNReal.mul_ne_top (ENNReal.natCast_ne_top _) (ENNReal.inv_ne_top.mpr ?_)
  simp

end TopologyByExample.OpenProblems.Resolved.RandomTowers
