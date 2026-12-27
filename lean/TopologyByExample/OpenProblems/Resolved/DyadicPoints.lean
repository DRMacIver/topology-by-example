/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import Mathlib.Analysis.Real.OfDigits
import Mathlib.Topology.MetricSpace.PiNat

/-!
# The interval in a space with a base of compact open sets

Let `C` be the space of binary sequences and `q : C → [0, 1]` the map given by binary expansions.
A dyadic number in `(0, 1)` has two expansions, and every other number has one. Add to `C` a point
for each such dyadic number `t`. A neighbourhood of a sequence `x` contains a cylinder about `x` and
the dyadic points with both expansions in the cylinder. A neighbourhood of a dyadic point is
obtained in the same way from two cylinders about its expansions, with the two expansions removed.

These sets are compact, since only finitely many dyadic points have expansions that differ at an
early place. The space is T₁, and it maps continuously to the real line so that only countably many
pairs of different points have the same image, so the diagonal is a `Gδ` set. The sequences that are
the only expansion of a number form with the dyadic points a copy of the interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.Resolved.DyadicPoints

private abbrev C : Type := ℕ → Fin 2

/-! ### Binary expansions -/

private noncomputable def q (x : C) : ℝ := Real.ofDigits x

private theorem q_step (x : C) : q x = (x 0 : ℕ) / 2 + q (fun i ↦ x (i + 1)) / 2 := by
  rw [q, Real.ofDigits_eq_sum_add_ofDigits x 1]
  simp only [Finset.sum_range_one, Real.ofDigitsTerm, q]
  norm_num
  ring

private theorem q_step₀ {x : C} (h : x 0 = 0) : q x = q (fun i ↦ x (i + 1)) / 2 := by
  rw [q_step, h]
  simp

private theorem q_step₁ {x : C} (h : x 0 = 1) : q x = 1 / 2 + q (fun i ↦ x (i + 1)) / 2 := by
  rw [q_step, h]
  simp

private theorem q_nonneg (x : C) : 0 ≤ q x := Real.ofDigits_nonneg x

private theorem q_le_one (x : C) : q x ≤ 1 := Real.ofDigits_le_one x

private theorem fin_cases' (a : Fin 2) : a = 0 ∨ a = 1 := by omega

private theorem eq_zero : ∀ (i : ℕ) (x : C), q x = 0 → x i = 0 := by
  have h0 (x : C) (h : q x = 0) : x 0 = 0 ∧ q (fun i ↦ x (i + 1)) = 0 := by
    have h₁ := q_step x
    have h₂ := q_nonneg fun i ↦ x (i + 1)
    rcases fin_cases' (x 0) with h₀ | h₀
    · rw [h₀] at h₁
      exact ⟨h₀, by norm_num at h₁; linarith⟩
    · rw [h₀] at h₁
      norm_num at h₁
      linarith
  intro i
  induction i with
  | zero => exact fun x h ↦ (h0 x h).1
  | succ i ih => exact fun x h ↦ ih _ (h0 x h).2

private theorem eq_one : ∀ (i : ℕ) (x : C), q x = 1 → x i = 1 := by
  have h0 (x : C) (h : q x = 1) : x 0 = 1 ∧ q (fun i ↦ x (i + 1)) = 1 := by
    have h₁ := q_step x
    have h₂ := q_le_one fun i ↦ x (i + 1)
    rcases fin_cases' (x 0) with h₀ | h₀
    · rw [h₀] at h₁
      norm_num at h₁
      linarith
    · rw [h₀] at h₁
      exact ⟨h₀, by norm_num at h₁; linarith⟩
  intro i
  induction i with
  | zero => exact fun x h ↦ (h0 x h).1
  | succ i ih => exact fun x h ↦ ih _ (h0 x h).2

private theorem q_const_one : q (fun _ ↦ 1) = 1 := by
  have h := q_step fun _ ↦ 1
  norm_num at h
  linarith

private theorem q_const_zero : q (fun _ ↦ 0) = 0 := by
  have h := q_step fun _ ↦ 0
  norm_num at h
  linarith

/-- The dyadic numbers in the open interval, given by a finite word that is followed by `1`. -/
private abbrev T : Type := Σ n : ℕ, (Fin n → Fin 2)

/-- The word of `t`, a digit and a constant sequence. -/
private def ext (t : T) (a b : Fin 2) : C := fun i ↦
  if h : i < t.1 then t.2 ⟨i, h⟩ else if i = t.1 then a else b

private def plus (t : T) : C := ext t 1 0
private def minus (t : T) : C := ext t 0 1

private theorem ext_lt (t : T) (a b : Fin 2) {i : ℕ} (h : i < t.1) : ext t a b i = t.2 ⟨i, h⟩ :=
  dite_eq_left h

private theorem ext_self (t : T) (a b : Fin 2) : ext t a b t.1 = a := by simp [ext]

private theorem ext_gt (t : T) (a b : Fin 2) {i : ℕ} (h : t.1 < i) : ext t a b i = b := by
  simp [ext, not_lt.2 h.le, h.ne']

private theorem plus_ne_minus (t s : T) : plus t ≠ minus s := fun h ↦ by
  have h₁ := congrFun h (max t.1 s.1 + 1)
  rw [plus, minus, ext_gt _ _ _ (by omega), ext_gt _ _ _ (by omega)] at h₁
  exact zero_ne_one h₁

/-- Two different sequences with the same value have a common beginning. -/
private theorem fibre {x y : C} (hn : ∃ n, (∀ i < n, x i = y i) ∧ x n = 0 ∧ y n = 1)
    (h : q x = q y) : ∃ t, x = minus t ∧ y = plus t := by
  obtain ⟨n, hlt, hx, hy⟩ := hn
  have key : ∀ (n : ℕ) (x y : C), (∀ i < n, x i = y i) → x n = 0 → y n = 1 → q x = q y →
      (∀ i, n < i → x i = 1) ∧ ∀ i, n < i → y i = 0 := by
    intro n
    induction n with
    | zero =>
      intro x y _ hx hy h
      rw [q_step₀ hx, q_step₁ hy] at h
      have h₁ := q_le_one fun i ↦ x (i + 1)
      have h₂ := q_nonneg fun i ↦ y (i + 1)
      constructor
      · rintro (_ | i) hi
        · omega
        · exact eq_one i (fun i ↦ x (i + 1)) (by linarith)
      · rintro (_ | i) hi
        · omega
        · exact eq_zero i (fun i ↦ y (i + 1)) (by linarith)
    | succ n ih =>
      intro x y hlt hx hy h
      rw [q_step x, q_step y, hlt 0 (by omega)] at h
      obtain ⟨h₁, h₂⟩ := ih (fun i ↦ x (i + 1)) (fun i ↦ y (i + 1))
        (fun i hi ↦ hlt (i + 1) (by omega)) hx hy (by linarith)
      constructor
      · rintro (_ | i) hi
        · omega
        · exact h₁ i (by omega)
      · rintro (_ | i) hi
        · omega
        · exact h₂ i (by omega)
  obtain ⟨h₁, h₂⟩ := key n x y hlt hx hy h
  refine ⟨⟨n, fun i ↦ x i⟩, funext fun i ↦ ?_, funext fun i ↦ ?_⟩
  · rcases lt_trichotomy i n with hi | rfl | hi
    · exact (ext_lt ⟨n, fun i ↦ x i⟩ _ _ hi).symm
    · exact hx.trans (ext_self ⟨i, fun j ↦ x j⟩ _ _).symm
    · exact (h₁ i hi).trans (ext_gt ⟨n, fun i ↦ x i⟩ _ _ hi).symm
  · rcases lt_trichotomy i n with hi | rfl | hi
    · exact (hlt i hi).symm.trans (ext_lt ⟨n, fun i ↦ x i⟩ _ _ hi).symm
    · exact hy.trans (ext_self ⟨i, fun j ↦ x j⟩ _ _).symm
    · exact (h₂ i hi).trans (ext_gt ⟨n, fun i ↦ x i⟩ _ _ hi).symm

private theorem q_plus (t : T) : q (plus t) = q (minus t) := by
  have key : ∀ (n : ℕ) (x y : C), (∀ i < n, x i = y i) → x n = 0 → y n = 1 →
      (∀ i, n < i → x i = 1) → (∀ i, n < i → y i = 0) → q y = q x := by
    intro n
    induction n with
    | zero =>
      intro x y _ hx hy h₁ h₂
      rw [q_step x, q_step y, hx, hy, show (fun i ↦ x (i + 1)) = fun _ ↦ 1 from
        funext fun i ↦ h₁ _ (by omega), show (fun i ↦ y (i + 1)) = fun _ ↦ 0 from
        funext fun i ↦ h₂ _ (by omega), q_const_one, q_const_zero]
      norm_num
    | succ n ih =>
      intro x y hlt hx hy h₁ h₂
      rw [q_step x, q_step y, hlt 0 (by omega), ih (fun i ↦ x (i + 1)) (fun i ↦ y (i + 1))
        (fun i hi ↦ hlt (i + 1) (by omega)) hx hy (fun i hi ↦ h₁ _ (by omega))
        fun i hi ↦ h₂ _ (by omega)]
  exact key t.1 _ _ (fun i hi ↦ (ext_lt t _ _ hi).trans (ext_lt t _ _ hi).symm) (ext_self t _ _)
    (ext_self t _ _) (fun i hi ↦ ext_gt t _ _ hi) fun i hi ↦ ext_gt t _ _ hi

private theorem fibre' {x y : C} (hne : x ≠ y) (h : q x = q y) :
    ∃ t, (x = minus t ∧ y = plus t) ∨ (x = plus t ∧ y = minus t) := by
  have h₁ := apply_firstDiff_ne hne
  have h₂ (i : ℕ) (hi : i < firstDiff x y) : x i = y i := apply_eq_of_lt_firstDiff hi
  rcases fin_cases' (x (firstDiff x y)) with hx | hx <;>
    rcases fin_cases' (y (firstDiff x y)) with hy | hy
  · exact (h₁ (hx.trans hy.symm)).elim
  · obtain ⟨t, ht⟩ := fibre ⟨_, h₂, hx, hy⟩ h
    exact ⟨t, Or.inl ht⟩
  · obtain ⟨t, ht⟩ := fibre ⟨_, fun i hi ↦ (h₂ i hi).symm, hy, hx⟩ h.symm
    exact ⟨t, Or.inr ht.symm⟩
  · exact (h₁ (hx.trans hy.symm)).elim

/-! ### The space -/

/-- The binary sequences and the dyadic points. -/
private inductive Space : Type
  | pt (x : C)
  | dy (t : T)

open Space

/-- A set of sequences, with the dyadic points that have both expansions in it. -/
private def M (S : Set C) : Set Space := {p | match p with
  | pt x => x ∈ S
  | dy t => plus t ∈ S ∧ minus t ∈ S}

private theorem M_mono {S S' : Set C} (h : S ⊆ S') : M S ⊆ M S' := by
  rintro (x | t) hp
  · exact h hp
  · exact ⟨h hp.1, h hp.2⟩

/-- The cylinders about the two expansions, without the expansions. -/
private def two (t : T) (N : ℕ) : Set C :=
  (cylinder (plus t) N ∪ cylinder (minus t) N) \ {plus t, minus t}

private theorem two_anti (t : T) {N N' : ℕ} (h : N ≤ N') : two t N' ⊆ two t N :=
  sdiff_subset_sdiff_left (union_subset_union (cylinder_anti _ h) (cylinder_anti _ h))

private instance : TopologicalSpace Space where
  IsOpen U := (∀ x, pt x ∈ U → ∃ N, M (cylinder x N) ⊆ U) ∧ ∀ t, dy t ∈ U → ∃ N, M (two t N) ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, subset_univ _⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    constructor
    · intro x hx
      obtain ⟨n, hn⟩ := hU.1 x hx.1
      obtain ⟨m, hm⟩ := hV.1 x hx.2
      exact ⟨max n m, subset_inter ((M_mono (cylinder_anti _ (le_max_left _ _))).trans hn)
        ((M_mono (cylinder_anti _ (le_max_right _ _))).trans hm)⟩
    · intro x hx
      obtain ⟨n, hn⟩ := hU.2 x hx.1
      obtain ⟨m, hm⟩ := hV.2 x hx.2
      exact ⟨max n m, subset_inter ((M_mono (two_anti _ (le_max_left _ _))).trans hn)
        ((M_mono (two_anti _ (le_max_right _ _))).trans hm)⟩
  isOpen_sUnion S hS := by
    constructor
    · rintro x ⟨U, hU, hx⟩
      obtain ⟨n, hn⟩ := (hS U hU).1 x hx
      exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩
    · rintro x ⟨U, hU, hx⟩
      obtain ⟨n, hn⟩ := (hS U hU).2 x hx
      exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    (∀ x, pt x ∈ U → ∃ N, M (cylinder x N) ⊆ U) ∧ ∀ t, dy t ∈ U → ∃ N, M (two t N) ⊆ U := Iff.rfl

private theorem exists_cylinder {S : Set C} (hS : IsOpen S) {x : C} (hx : x ∈ S) :
    ∃ N, cylinder x N ⊆ S := by
  obtain ⟨_, ⟨y, N, rfl⟩, hxy, hy⟩ :=
    (isTopologicalBasis_cylinders fun _ : ℕ ↦ Fin 2).exists_subset_of_mem_open hx hS
  exact ⟨N, (mem_cylinder_iff_eq.1 hxy).symm ▸ hy⟩

private theorem isOpen_two (t : T) (N : ℕ) : IsOpen (two t N) :=
  ((isOpen_cylinder _ _ _).union (isOpen_cylinder _ _ _)).sdiff (toFinite _).isClosed

/-- The set given by an open set of sequences is open, with or without a further dyadic point. -/
private theorem isOpen_union {S : Set C} (hS : IsOpen S) (A : Set T)
    (hA : ∀ t ∈ A, ∃ N, two t N ⊆ S) : IsOpen (M S ∪ dy '' A) := by
  refine isOpen_iff.2 ⟨fun x hx ↦ ?_, fun t ht ↦ ?_⟩
  · have hx : x ∈ S := hx.resolve_right fun ⟨t, _, h⟩ ↦ by cases h
    obtain ⟨N, hN⟩ := exists_cylinder hS hx
    exact ⟨N, (M_mono hN).trans subset_union_left⟩
  · rcases ht with ht | ⟨s, hs, h⟩
    · obtain ⟨N, hN⟩ := exists_cylinder hS ht.1
      obtain ⟨N', hN'⟩ := exists_cylinder hS ht.2
      refine ⟨max N N', (M_mono ?_).trans subset_union_left⟩
      exact sdiff_subset.trans (union_subset ((cylinder_anti _ (le_max_left _ _)).trans hN)
        ((cylinder_anti _ (le_max_right _ _)).trans hN'))
    · cases h
      obtain ⟨N, hN⟩ := hA t hs
      exact ⟨N, (M_mono hN).trans subset_union_left⟩

private theorem isOpen_M {S : Set C} (hS : IsOpen S) : IsOpen (M S) := by
  simpa using isOpen_union hS ∅ (by simp)

private theorem isOpen_dy (t : T) (N : ℕ) : IsOpen (M (two t N) ∪ dy '' {t}) :=
  isOpen_union (isOpen_two t N) _ fun s hs ↦ ⟨N, by rw [show s = t from hs]⟩

/-- A late dyadic point has both expansions in one member of a finite family of cylinders. -/
private theorem cover {A : Set C} (hA : IsCompact A) {ι : Type*} {U : ι → Set Space}
    (hU : ∀ i, IsOpen (U i)) (hAU : ∀ x ∈ A, pt x ∈ ⋃ i, U i) :
    ∃ (s : Finset ι) (N : ℕ), (∀ x ∈ A, pt x ∈ ⋃ i ∈ s, U i) ∧
      ∀ t : T, N ≤ t.1 → plus t ∈ A ∨ minus t ∈ A → dy t ∈ ⋃ i ∈ s, U i := by
  classical
  have h (x : C) : ∃ (N : ℕ) (i : Option ι), x ∈ A → ∃ j, i = some j ∧ M (cylinder x N) ⊆ U j := by
    by_cases hx : x ∈ A
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (hAU x hx)
      obtain ⟨N, hN⟩ := (isOpen_iff.1 (hU j)).1 x hj
      exact ⟨N, some j, fun _ ↦ ⟨j, rfl, hN⟩⟩
    · exact ⟨0, none, fun h ↦ (hx h).elim⟩
  choose N i hi using h
  obtain ⟨r, hrA, hr⟩ := hA.elim_nhds_subcover (fun x ↦ cylinder x (N x)) fun x _ ↦
    (isOpen_cylinder _ _ _).mem_nhds (self_mem_cylinder _ _)
  have hmem (x : C) (hx : x ∈ r) : ∃ j ∈ r.biUnion fun x ↦ (i x).toFinset,
      M (cylinder x (N x)) ⊆ U j := by
    obtain ⟨j, hj, hN⟩ := hi x (hrA x hx)
    exact ⟨j, Finset.mem_biUnion.2 ⟨x, hx, by simp [hj]⟩, hN⟩
  refine ⟨r.biUnion fun x ↦ (i x).toFinset, r.sup N, fun x hx ↦ ?_, fun t ht h ↦ ?_⟩
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hr hx)
    obtain ⟨j, hj, hN⟩ := hmem y hy
    exact mem_iUnion₂.2 ⟨j, hj, hN hxy⟩
  · obtain ⟨y, hy, hyt⟩ : ∃ y ∈ r, plus t ∈ cylinder y (N y) ∨ minus t ∈ cylinder y (N y) := by
      rcases h with h | h
      · obtain ⟨y, hy, h⟩ := mem_iUnion₂.1 (hr h)
        exact ⟨y, hy, Or.inl h⟩
      · obtain ⟨y, hy, h⟩ := mem_iUnion₂.1 (hr h)
        exact ⟨y, hy, Or.inr h⟩
    have hle : N y ≤ t.1 := (Finset.le_sup hy).trans ht
    have heq (k : ℕ) (hk : k < N y) : plus t k = minus t k :=
      (ext_lt t _ _ (hk.trans_le hle)).trans (ext_lt t _ _ (hk.trans_le hle)).symm
    obtain ⟨j, hj, hN⟩ := hmem y hy
    refine mem_iUnion₂.2 ⟨j, hj, hN ?_⟩
    rcases hyt with h | h
    · exact ⟨h, fun k hk ↦ (heq k hk).symm.trans (h k hk)⟩
    · exact ⟨fun k hk ↦ (heq k hk).trans (h k hk), h⟩

private theorem finite_early (N : ℕ) : {t : T | t.1 < N}.Finite := by
  have : {t : T | t.1 < N} = ⋃ n ∈ Iio N, range (Sigma.mk n) := by
    ext ⟨n, w⟩
    simp only [mem_ofPred_eq, mem_iUnion, mem_Iio, mem_range, exists_prop]
    refine ⟨fun h ↦ ⟨n, h, w, rfl⟩, ?_⟩
    rintro ⟨m, hm, v, h⟩
    cases h
    exact hm
  rw [this]
  exact (finite_Iio N).biUnion fun n _ ↦ finite_range _

private theorem compact_of {A : Set C} (hA : IsCompact A) {E : Set T}
    (hE : ∀ t ∈ E, plus t ∈ A ∨ minus t ∈ A) : IsCompact (pt '' A ∪ dy '' E) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hK ↦ ?_
  obtain ⟨s, N, h₁, h₂⟩ := cover hA hU fun x hx ↦ hK (Or.inl (mem_image_of_mem _ hx))
  obtain ⟨r, hr⟩ := (((finite_early N).inter_of_right E).image dy).isCompact.elim_finite_subcover U
    hU ((image_mono inter_subset_left).trans (subset_union_right.trans hK))
  refine ⟨s ∪ r, ?_⟩
  rw [Finset.set_biUnion_union]
  rintro _ (⟨x, hx, rfl⟩ | ⟨t, ht, rfl⟩)
  · exact Or.inl (h₁ x hx)
  · by_cases h : t.1 < N
    · exact Or.inr (hr (mem_image_of_mem _ ⟨ht, h⟩))
    · exact Or.inl (h₂ t (not_lt.1 h) (hE t ht))

private theorem isCompact_M {S : Set C} (hS : IsClosed S) : IsCompact (M S) := by
  convert compact_of hS.isCompact (E := {t | plus t ∈ S ∧ minus t ∈ S}) fun t ht ↦ Or.inl ht.1
  ext (x | t) <;> simp [M]

private theorem isCompact_dy (t : T) (N : ℕ) : IsCompact (M (two t N) ∪ dy '' {t}) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hK ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hK (Or.inr (mem_image_of_mem _ rfl)))
  obtain ⟨n, hn⟩ := (isOpen_iff.1 (hU i)).2 t hi
  set A : Set C := (cylinder (plus t) N ∪ cylinder (minus t) N) \
    (cylinder (plus t) n ∪ cylinder (minus t) n) with hAdef
  have hcl (x : C) (k : ℕ) : IsClosed (cylinder x k) := by
    rw [cylinder_eq_pi]
    exact isClosed_set_pi fun _ _ ↦ isClosed_discrete _
  have hA : IsCompact A := (((hcl _ _).union (hcl _ _)).sdiff
    ((isOpen_cylinder _ _ _).union (isOpen_cylinder _ _ _))).isCompact
  have hAt : A ⊆ two t N := fun x hx ↦ ⟨hx.1, fun h ↦ hx.2 (by
    rcases h with rfl | rfl
    · exact Or.inl (self_mem_cylinder _ _)
    · exact Or.inr (self_mem_cylinder _ _))⟩
  have hAn (x : C) (hx : x ∈ two t N) (hx' : x ∉ two t n) : x ∈ A :=
    ⟨hx.1, fun h ↦ hx' ⟨h, hx.2⟩⟩
  have hc := compact_of hA (E := {s | dy s ∈ M (two t N) ∧ (plus s ∈ A ∨ minus s ∈ A)})
    fun s hs ↦ hs.2
  obtain ⟨r, hr⟩ := hc.elim_finite_subcover U hU (Subset.trans (by
    rintro _ (⟨x, hx, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact Or.inl (hAt hx)
    · exact Or.inl hs.1) hK)
  refine ⟨insert i r, ?_⟩
  rw [Finset.set_biUnion_insert]
  rintro (x | s) (h | h)
  · by_cases hx : x ∈ two t n
    · exact Or.inl (hn hx)
    · exact Or.inr (hr (Or.inl (mem_image_of_mem _ (hAn x h hx))))
  · obtain ⟨_, _, h⟩ := h
    cases h
  · by_cases hs : dy s ∈ M (two t n)
    · exact Or.inl (hn hs)
    · refine Or.inr (hr (Or.inr (mem_image_of_mem _ ⟨h, ?_⟩)))
      by_cases h₁ : plus s ∈ two t n
      · exact Or.inr (hAn _ h.2 fun h₂ ↦ hs ⟨h₁, h₂⟩)
      · exact Or.inl (hAn _ h.1 h₁)
  · obtain ⟨_, rfl, h⟩ := h
    cases h
    exact Or.inl hi

private instance : PrespectralSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.1) ?_
    rintro (x | t) U hx hU
    · obtain ⟨N, hN⟩ := (isOpen_iff.1 hU).1 x hx
      refine ⟨_, ⟨isOpen_M (isOpen_cylinder _ x N), isCompact_M ?_⟩, self_mem_cylinder x N, hN⟩
      rw [cylinder_eq_pi]
      exact isClosed_set_pi fun _ _ ↦ isClosed_discrete _
    · obtain ⟨N, hN⟩ := (isOpen_iff.1 hU).2 t hx
      refine ⟨_, ⟨isOpen_dy t N, isCompact_dy t N⟩, Or.inr (mem_image_of_mem _ rfl),
        union_subset hN ?_⟩
      rintro _ ⟨_, rfl, rfl⟩
      exact hx

/-! ### The diagonal -/

private theorem avoid (y : C) (t : T) : ∃ N, y ∉ two t N := by
  by_cases h : y = plus t ∨ y = minus t
  · exact ⟨0, fun hy ↦ hy.2 h⟩
  · rw [not_or] at h
    obtain ⟨n, hn⟩ := exists_cylinder (isOpen_compl_singleton (x := y)) (Ne.symm h.1)
    obtain ⟨m, hm⟩ := exists_cylinder (isOpen_compl_singleton (x := y)) (Ne.symm h.2)
    refine ⟨max n m, ?_⟩
    rintro ⟨hy | hy, -⟩
    · exact hn (cylinder_anti _ (le_max_left _ _) hy) rfl
    · exact hm (cylinder_anti _ (le_max_right _ _) hy) rfl

private instance : T1Space Space := by
  refine ⟨fun p ↦ isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun y hy ↦ ?_, fun s hs ↦ ?_⟩)⟩
  · obtain ⟨z, hz, hzp⟩ : ∃ z, y ≠ z ∧ ∀ S, p ∈ M S → z ∈ S := by
      rcases p with x | t
      · exact ⟨x, fun h ↦ hy (congrArg pt h), fun S h ↦ h⟩
      · by_cases h : y = plus t
        · exact ⟨minus t, h ▸ plus_ne_minus t t, fun S h ↦ h.2⟩
        · exact ⟨plus t, h, fun S h ↦ h.1⟩
    obtain ⟨n, hn⟩ := exists_cylinder (isOpen_compl_singleton (x := z)) hz
    refine ⟨n, fun r hr h ↦ ?_⟩
    rw [show r = p from h] at hr
    exact hn (hzp _ hr) rfl
  · obtain ⟨z, hzp⟩ : ∃ z, ∀ S, p ∈ M S → z ∈ S := by
      rcases p with x | t
      · exact ⟨x, fun S h ↦ h⟩
      · exact ⟨plus t, fun S h ↦ h.1⟩
    obtain ⟨n, hn⟩ := avoid z s
    refine ⟨n, fun r hr h ↦ ?_⟩
    rw [show r = p from h] at hr
    exact hn (hzp _ hr)

/-- The number given by a point. -/
private noncomputable def val : Space → ℝ
  | pt x => q x
  | dy t => q (plus t)

private theorem continuous_q : Continuous q := Real.continuous_ofDigits

private theorem continuous_val : Continuous val := by
  refine continuous_def.2 fun V hV ↦ ?_
  convert isOpen_M (hV.preimage continuous_q)
  ext (x | t)
  · rfl
  · exact ⟨fun h ↦ ⟨h, (q_plus t ▸ h : q (minus t) ∈ V)⟩, fun h ↦ h.1⟩

private theorem plus_injective {t s : T} (h : plus t = plus s) : t = s := by
  have h₁ : t.1 = s.1 := by
    rcases lt_trichotomy t.1 s.1 with hl | hl | hl
    · have := congrFun h s.1
      rw [plus, plus, ext_self, ext_gt _ _ _ hl] at this
      exact (zero_ne_one this).elim
    · exact hl
    · have := congrFun h t.1
      rw [plus, plus, ext_self, ext_gt _ _ _ hl] at this
      exact (zero_ne_one this.symm).elim
  obtain ⟨n, w⟩ := t
  obtain ⟨m, v⟩ := s
  obtain rfl : n = m := h₁
  congr 1
  funext i
  have := congrFun h i
  rwa [plus, plus, ext_lt _ _ _ i.isLt, ext_lt _ _ _ i.isLt] at this

private theorem fibre_dy {x : C} {t : T} (h : q x = q (plus t)) : x = plus t ∨ x = minus t := by
  by_contra hx
  rw [not_or] at hx
  obtain ⟨s, ⟨h₁, h₂⟩ | ⟨_, h₂⟩⟩ := fibre' hx.1 h
  · exact hx.2 (plus_injective h₂ ▸ h₁)
  · exact plus_ne_minus _ _ h₂

private theorem isGδ_diagonal : IsGδ (diagonal Space) := by
  set K : T → Set Space := fun t ↦ {pt (plus t), pt (minus t), dy t}
  have hK (t : T) : (K t).Countable := (toFinite _).countable
  have hcount : {p : Space × Space | val p.1 = val p.2 ∧ p.1 ≠ p.2}.Countable := by
    refine Countable.mono ?_ (countable_iUnion fun t ↦ (hK t).prod (hK t))
    rintro ⟨x | t, y | s⟩ ⟨h, hne⟩
    · obtain ⟨t, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := fibre' (fun h ↦ hne (congrArg pt h)) h
      · exact mem_iUnion.2 ⟨t, by simp [K]⟩
      · exact mem_iUnion.2 ⟨t, by simp [K]⟩
    · rcases fibre_dy h with rfl | rfl <;> exact mem_iUnion.2 ⟨s, by simp [K]⟩
    · rcases fibre_dy h.symm with rfl | rfl <;> exact mem_iUnion.2 ⟨t, by simp [K]⟩
    · rcases fibre_dy h with h | h
      · exact (hne (congrArg dy (plus_injective h))).elim
      · exact (plus_ne_minus _ _ h).elim
  have hcl : IsClosed {p : Space × Space | val p.1 = val p.2} :=
    isClosed_eq (continuous_val.comp continuous_fst) (continuous_val.comp continuous_snd)
  have hG : IsGδ {p : Space × Space | val p.1 = val p.2} :=
    (isClosed_diagonal.isGδ.preimage (continuous_val.prodMap continuous_val) :)
  convert hG.inter hcount.isGδ_compl
  ext ⟨x, y⟩
  constructor
  · intro h
    obtain rfl : x = y := h
    exact ⟨rfl, fun h ↦ h.2 rfl⟩
  · exact fun h ↦ by_contra fun hne ↦ h.2 ⟨h.1, hne⟩

/-! ### The interval -/

private theorem exists_lift (r : unitInterval) : ∃ p : Space, val p = r ∧
    ∀ x, p = pt x → ∀ t, q (plus t) ≠ r := by
  by_cases h : ∃ t, q (plus t) = r
  · obtain ⟨t, ht⟩ := h
    exact ⟨dy t, ht, fun x h ↦ by cases h⟩
  · obtain ⟨x, -, hx⟩ := Real.ofDigits_SurjOn (b := 2) one_lt_two r.property
    exact ⟨pt x, hx, fun _ _ t ht ↦ h ⟨t, ht⟩⟩

private noncomputable def lift (r : unitInterval) : Space := (exists_lift r).choose

private theorem val_lift (r : unitInterval) : val (lift r) = r := (exists_lift r).choose_spec.1

private theorem lift_mem {S : Set C} {r : unitInterval} (h : ∀ y, q y = r → y ∈ S) :
    lift r ∈ M S := by
  have h₁ := val_lift r
  generalize lift r = p at h₁ ⊢
  rcases p with x | t
  · exact h x h₁
  · exact ⟨h _ h₁, h _ ((q_plus t).symm.trans h₁)⟩

private theorem isOpen_values {S : Set C} (hS : IsOpen S) :
    IsOpen {r : unitInterval | ∀ y, q y = r → y ∈ S} := by
  have := (hS.isClosed_compl.isCompact.image continuous_q).isClosed.isOpen_compl.preimage
    (continuous_subtypeVal (p := (· ∈ unitInterval)))
  convert this using 1
  ext r
  simp only [mem_ofPred_eq, mem_preimage, mem_compl_iff, mem_image, not_exists, not_and]
  exact ⟨fun h y hy hr ↦ hy (h y hr), fun h y hr ↦ by_contra fun hy ↦ h y hy hr⟩

private theorem continuous_lift : Continuous lift := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun r hr ↦ ?_
  have hv := val_lift r
  have hs := (exists_lift r).choose_spec.2
  change ∀ x, lift r = pt x → _ at hs
  have hr : lift r ∈ U := hr
  rcases hl : lift r with x | t
  · rw [hl] at hr hv
    obtain ⟨N, hN⟩ := (isOpen_iff.1 hU).1 x hr
    refine mem_of_superset ((isOpen_values (isOpen_cylinder _ x N)).mem_nhds fun y hy ↦ ?_)
      fun r' hr' ↦ hN (lift_mem hr')
    by_contra hxy
    have hne : y ≠ x := fun h ↦ hxy (h ▸ self_mem_cylinder x N)
    obtain ⟨t, ⟨-, h⟩ | ⟨h, -⟩⟩ := fibre' hne (hy.trans hv.symm)
    · exact hs x hl t (h ▸ hv)
    · exact hs x hl t (h ▸ hy)
  · rw [hl] at hv
    obtain ⟨N, hN⟩ := (isOpen_iff.1 hU).2 t (hl ▸ hr)
    refine mem_of_superset ((isOpen_values ((isOpen_cylinder _ (plus t) N).union
      (isOpen_cylinder _ (minus t) N))).mem_nhds fun y hy ↦ ?_) fun r' hr' ↦ ?_
    · rcases fibre_dy (hy.trans hv.symm) with rfl | rfl
      · exact Or.inl (self_mem_cylinder _ _)
      · exact Or.inr (self_mem_cylinder _ _)
    · by_cases h : r' = r
      · exact h ▸ hr
      · refine hN (lift_mem fun y hy ↦ ⟨hr' y hy, fun hyt ↦ h (Subtype.ext ?_)⟩)
        rw [← hy, ← hv]
        rcases hyt with rfl | rfl
        · rfl
        · exact (q_plus t).symm

open FrontierMined in
/-- A space with a base of compact open sets and a `Gδ` diagonal can have a path that is not
constant. -/
theorem op11448 : RankedTriple0777 := by
  refine ⟨Space, inferInstance, inferInstance, isGδ_diagonal, fun h ↦ ?_⟩
  have h₁ := h.eq_of_joined (lift 0) (lift 1) ⟨⟨⟨lift, continuous_lift⟩, rfl, rfl⟩⟩
  have h₂ := congrArg val h₁
  rw [val_lift, val_lift] at h₂
  exact zero_ne_one (congrArg Subtype.val (Subtype.ext h₂ : (0 : unitInterval) = 1))

end TopologyByExample.OpenProblems.Resolved.DyadicPoints
