/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.GenRowSpace
public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.CCompact

/-!
# `C`-compact sets in the space of rows

A `C`-compact subset of the space `Sp s u` contains only finitely many points `x ξ` and meets only
finitely many rows, and in each row it is finite, contains the limit of the row or is uncountable.
It follows that it is strongly `C`-compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RowSpace

open QagtPartQ1 CCompact Sp

variable {Ξ : Type} {s : Ξ → ℕ → ℕ} {u : Ξ → Ultrafilter ℕ} {C : Set (Sp s u)}

/-- A `C`-compact set contains only finitely many limits `x ξ`. -/
private theorem finite_x (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (hC : IsCCompactSubset C) : {ξ | x ξ ∈ C}.Finite := by
  classical
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  have he : Function.Injective fun k ↦ (e k).val := fun i j h ↦ e.injective (Subtype.ext h)
  obtain ⟨c, hc, hc0⟩ : ∃ c : Ξ → ℕ, (∀ k, c (e k).val = k) ∧
      ∀ n, {ξ | c ξ ≠ 0 ∧ c ξ ≤ n}.Finite := by
    refine ⟨Function.extend (fun k ↦ (e k).val) id 0, fun k ↦ he.extend_apply _ _ k, fun n ↦ ?_⟩
    refine ((finite_Iic n).image fun k ↦ (e k).val).subset ?_
    rintro ξ ⟨h0, hn⟩
    by_cases h : ∃ k, (e k).val = ξ
    · obtain ⟨k, rfl⟩ := h
      rw [he.extend_apply] at hn
      exact ⟨k, hn, rfl⟩
    · exact absurd (Function.extend_apply' _ _ _ h) h0
  let g : Sp s u → ℝ := fun p ↦ match p with
    | a _ => 0
    | t ξ j => if c ξ ≤ s ξ j then c ξ else 0
    | x ξ => c ξ
  have hg : Continuous g := by
    refine continuous_of_eventually (fun n ↦ ?_) fun ξ ↦ ?_
    · refine (finite_row hs (hc0 n) n).subset ?_
      rintro ⟨ξ, j⟩ ⟨h, h'⟩
      simp only [g, ne_eq, ite_eq_right_iff, Nat.cast_eq_zero, Classical.not_imp] at h'
      exact ⟨h, h'.2, h'.1.trans h.le⟩
    · filter_upwards [(tendsto_row hs hu ξ).eventually_ge_atTop (c ξ)] with j hj
      simp [g, hj]
  obtain ⟨M, hM⟩ := exists_bound hC hg
  have := hM (x (e (M + 1)).val) (e (M + 1)).property
  simp only [g, hc] at this
  rw [Nat.abs_cast, Nat.cast_le] at this
  omega

/-- A `C`-compact set contains isolated points from only finitely many rows. -/
private theorem finite_t (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (hC : IsCCompactSubset C) :
    {n | ∃ ξ j, s ξ j = n ∧ t ξ j ∈ C}.Finite := by
  classical
  by_contra hinf
  by_cases h : ∃ ξ, {j | t ξ j ∈ C}.Infinite
  · obtain ⟨ξ, hξ⟩ := h
    obtain ⟨J, hJC, hJ, hJu⟩ : ∃ J ⊆ {j | t ξ j ∈ C}, J.Infinite ∧ Jᶜ ∈ u ξ := by
      let e := Set.Infinite.natEmbedding _ hξ
      have he : Function.Injective fun k ↦ (e k).val := fun i j h ↦ e.injective (Subtype.ext h)
      have h1 : (range fun k ↦ (e (2 * k)).val).Infinite :=
        infinite_range_of_injective (he.comp (mul_right_injective₀ two_ne_zero))
      have h2 : (range fun k ↦ (e (2 * k + 1)).val).Infinite :=
        infinite_range_of_injective (he.comp fun i j h ↦ by simpa using h)
      by_cases h : (range fun k ↦ (e (2 * k)).val) ∈ u ξ
      · refine ⟨_, ?_, h2, mem_of_superset h ?_⟩
        · rintro _ ⟨k, rfl⟩
          exact (e _).property
        · rintro _ ⟨k, rfl⟩ ⟨l, hl⟩
          have := he hl
          omega
      · refine ⟨_, ?_, h1, Ultrafilter.compl_mem_iff_notMem.mpr h⟩
        rintro _ ⟨k, rfl⟩
        exact (e _).property
    let g : Sp s u → ℝ := fun p ↦ match p with
      | a _ => 0
      | t η j => if η = ξ ∧ j ∈ J then j else 0
      | x _ => 0
    have hg : Continuous g := by
      refine continuous_of_eventually (fun n ↦ ?_) fun η ↦ ?_
      · refine (finite_row hs (finite_singleton ξ) n).subset ?_
        rintro ⟨η, j⟩ ⟨h, h'⟩
        simp only [g, ne_eq, ite_eq_right_iff, Classical.not_imp] at h'
        exact ⟨h, h'.1.1⟩
      · by_cases hη : η = ξ
        · subst hη
          filter_upwards [hJu] with j hj
          exact ite_eq_right fun h ↦ hj h.2
        · exact Eventually.of_forall fun j ↦ ite_eq_right fun h ↦ hη h.1
    obtain ⟨M, hM⟩ := exists_bound hC hg
    obtain ⟨j, hj, hjM⟩ := hJ.exists_gt M
    have := hM (t ξ j) (hJC hj)
    simp only [g, hj, and_self, ite_true] at this
    rw [Nat.abs_cast, Nat.cast_le] at this
    omega
  · push Not at h
    have hc (n : {n | ∃ ξ j, s ξ j = n ∧ t ξ j ∈ C}) : ∃ p : Ξ × ℕ, s p.1 p.2 = n.val ∧
        t p.1 p.2 ∈ C := by
      obtain ⟨ξ, j, h⟩ := n.property
      exact ⟨(ξ, j), h⟩
    choose c hc hcC using hc
    let g : Sp s u → ℝ := fun p ↦ match p with
      | a _ => 0
      | t η j => if (η, j) ∈ range c then s η j else 0
      | x _ => 0
    have hg : Continuous g := by
      refine continuous_of_eventually (fun n ↦ ?_) fun η ↦ ?_
      · refine Set.Subsingleton.finite ?_
        rintro p ⟨hp, hp'⟩ q ⟨hq, hq'⟩
        simp only [g, ne_eq, ite_eq_right_iff, Classical.not_imp] at hp' hq'
        obtain ⟨⟨k, hk⟩, -⟩ := hp'
        obtain ⟨⟨l, hl⟩, -⟩ := hq'
        have hk : c k = p := hk
        have hl : c l = q := hl
        rw [← hk, ← hl]
        refine congrArg c (Subtype.ext ?_)
        rw [← hc k, ← hc l, hk, hl, hp, hq]
      · filter_upwards [eventually_notMem hu η (h η)] with j hj
        refine ite_eq_right ?_
        rintro ⟨k, hk⟩
        have := hcC k
        rw [hk] at this
        exact hj this
    obtain ⟨M, hM⟩ := exists_bound hC hg
    obtain ⟨n, hn, hnM⟩ := Set.Infinite.exists_gt hinf M
    have := hM _ (hcC ⟨n, hn⟩)
    have hr : ((c ⟨n, hn⟩).1, (c ⟨n, hn⟩).2) ∈ range c := ⟨_, rfl⟩
    simp only [g, hr, ite_true, hc] at this
    rw [Nat.abs_cast, Nat.cast_le] at this
    omega

/-- A `C`-compact set contains only finitely many limits of rows. -/
private theorem finite_a (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (hC : IsCCompactSubset C) : {n | a n ∈ C}.Finite := by
  classical
  by_contra hinf
  have hx := finite_x hs hu hC
  let g : Sp s u → ℝ := fun p ↦ match p with
    | a n => 1 / (n + 1)
    | t ξ j => if x ξ ∈ C then 1 else 1 / (s ξ j + 1)
    | x ξ => if x ξ ∈ C then 1 else 0
  have hg : Continuous g := by
    refine continuous_iff.mpr ⟨fun n ↦ ?_, fun ξ ↦ ?_⟩
    · refine tendsto_nhds_of_eventually_eq (mem_inf_principal.mpr ?_)
      refine mem_cofinite.mpr ((finite_row hs hx n).subset fun p hp ↦ ?_)
      have hp : ¬ (s p.1 p.2 = n → g (t p.1 p.2) = g (a n)) := hp
      rw [Classical.not_imp] at hp
      refine ⟨hp.1, ?_⟩
      by_contra h
      refine hp.2 ?_
      have h : x p.1 ∉ C := h
      simp [g, h, hp.1]
    · by_cases h : x ξ ∈ C
      · simp [g, h]
      · simp only [g, h, ite_false]
        exact tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_row hs hu ξ)
  obtain ⟨p, hp, hp0⟩ := exists_zero hC hg fun ε hε ↦ by
    obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε
    obtain ⟨n, hn, hnM⟩ := Set.Infinite.exists_gt hinf M
    refine ⟨a n, hn, ?_⟩
    have h1 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    simp only [g]
    rw [abs_of_pos h1]
    refine lt_of_le_of_lt ?_ hM
    exact one_div_le_one_div_of_le (by positivity) (by gcongr)
  cases p with
  | a n =>
    have h1 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact h1.ne' hp0
  | t ξ j =>
    have h1 : (0 : ℝ) < 1 / ((s ξ j : ℝ) + 1) := by positivity
    by_cases h : x ξ ∈ C
    · simp [g, h] at hp0
    · simp only [g, h, ite_false] at hp0
      exact h1.ne' hp0
  | x ξ => simp [g, hp] at hp0

/-- In each row a `C`-compact set is finite, contains the limit or is uncountable. -/
private theorem uncountable_row (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (hC : IsCCompactSubset C) {n : ℕ}
    (ha : a n ∉ C) (hinf : {p : Ξ × ℕ | s p.1 p.2 = n ∧ t p.1 p.2 ∈ C}.Infinite) :
    ¬ {p : Ξ × ℕ | s p.1 p.2 = n ∧ t p.1 p.2 ∈ C}.Countable := by
  classical
  intro hc
  have := hc.to_subtype
  have := hinf.to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ)
    (β := {p : Ξ × ℕ | s p.1 p.2 = n ∧ t p.1 p.2 ∈ C})
  have he : Function.Injective fun k ↦ (e k).val := fun i j h ↦ e.injective (Subtype.ext h)
  obtain ⟨φ, hφ, hφ0⟩ : ∃ φ : Ξ × ℕ → ℝ, (∀ k, φ (e k).val = 1 / ((k : ℝ) + 1)) ∧
      ∀ p ∉ range fun k ↦ (e k).val, φ p = 0 :=
    ⟨Function.extend (fun k ↦ (e k).val) (fun k ↦ 1 / ((k : ℝ) + 1)) 0,
      fun k ↦ he.extend_apply _ _ k, fun p hp ↦ Function.extend_apply' _ _ _ hp⟩
  have hφt : Tendsto φ cofinite (𝓝 0) := by
    intro V hV
    have h1 := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) hV
    rw [← Nat.cofinite_eq_atTop] at h1
    refine mem_cofinite.mpr (((mem_cofinite.mp h1).image fun k ↦ (e k).val).subset fun p hp ↦ ?_)
    by_cases h : p ∈ range fun k ↦ (e k).val
    · obtain ⟨k, rfl⟩ := h
      refine ⟨k, fun hk ↦ hp ?_, rfl⟩
      have hk : 1 / ((k : ℝ) + 1) ∈ V := hk
      rw [← hφ k] at hk
      exact hk
    · refine absurd ?_ hp
      have : φ p ∈ V := by
        rw [hφ0 p h]
        exact mem_of_mem_nhds hV
      exact this
  let g : Sp s u → ℝ := fun p ↦ match p with
    | a m => if m = n then 0 else 1
    | t ξ j => if s ξ j = n then φ (ξ, j) else 1
    | x _ => 1
  have hg : Continuous g := by
    refine continuous_iff.mpr ⟨fun m ↦ ?_, fun ξ ↦ ?_⟩
    · by_cases hm : m = n
      · subst hm
        simp only [g, ite_true]
        refine (hφt.mono_left inf_le_left).congr' (mem_inf_principal.mpr ?_)
        exact Eventually.of_forall fun p hp ↦ (ite_eq_left (show s p.1 p.2 = m from hp)).symm
      · refine tendsto_nhds_of_eventually_eq (mem_inf_principal.mpr ?_)
        refine Eventually.of_forall fun p hp ↦ ?_
        have hp : s p.1 p.2 = m := hp
        simp [g, hp, hm]
    · refine tendsto_nhds_of_eventually_eq ?_
      filter_upwards [(tendsto_row hs hu ξ).eventually_gt_atTop n] with j hj
      exact ite_eq_right hj.ne'
  obtain ⟨p, hp, hp0⟩ := exists_zero hC hg fun ε hε ↦ by
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨t (e k).val.1 (e k).val.2, (e k).property.2, ?_⟩
    have h1 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
    simp only [g, (e k).property.1, ite_true, Prod.mk.eta, hφ]
    rwa [abs_of_pos h1]
  cases p with
  | a m =>
    by_cases hm : m = n
    · exact ha (hm ▸ hp)
    · simp [g, hm] at hp0
  | t ξ j =>
    by_cases h : s ξ j = n
    · obtain ⟨k, hk⟩ := e.surjective ⟨(ξ, j), h, hp⟩
      have hk : (e k).val = (ξ, j) := congrArg Subtype.val hk
      simp only [g, h, ite_true] at hp0
      rw [← hk, hφ] at hp0
      have h1 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
      exact h1.ne' hp0
    · simp [g, h] at hp0
  | x ξ => simp [g] at hp0

/-- A continuous function agrees with its value at the limit of a row outside a countable part of
the row. -/
private theorem countable_ne {h : Sp s u → ℝ} (hh : Continuous h) (n : ℕ) :
    {p : Ξ × ℕ | s p.1 p.2 = n ∧ h (t p.1 p.2) ≠ h (a n)}.Countable := by
  have hk (k : ℕ) : {p : Ξ × ℕ | s p.1 p.2 = n ∧
      1 / ((k : ℝ) + 1) ≤ |h (t p.1 p.2) - h (a n)|}.Finite := by
    have h1 := (Metric.tendsto_nhds.mp ((continuous_iff.mp hh).1 n)) (1 / ((k : ℝ) + 1))
      (by positivity)
    refine (mem_cofinite.mp (mem_inf_principal.mp h1)).subset ?_
    rintro p ⟨hp, hp'⟩ hcon
    have hcon : dist (h (t p.1 p.2)) (h (a n)) < 1 / ((k : ℝ) + 1) := hcon hp
    rw [Real.dist_eq] at hcon
    exact absurd hp' (not_le.mpr hcon)
  refine (countable_iUnion fun k ↦ (hk k).countable).mono ?_
  rintro p ⟨hp, hne⟩
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hne))
  exact mem_iUnion.mpr ⟨k, hp, hk.le⟩

/-- A part of a row together with the limit of the row is compact. -/
private theorem isCompact_insert (n : ℕ) {P : Set (Ξ × ℕ)} (hP : ∀ p ∈ P, s p.1 p.2 = n) :
    IsCompact (insert (a n : Sp s u) ((fun p : Ξ × ℕ ↦ t p.1 p.2) '' P)) := by
  have h : Tendsto (fun p : P ↦ (t p.val.1 p.val.2 : Sp s u)) cofinite (𝓝 (a n)) := by
    rw [Sp.nhds_eq]
    have h1 : Tendsto (Subtype.val : P → Ξ × ℕ) cofinite
        (cofinite ⊓ 𝓟 {p | s p.1 p.2 = n}) := tendsto_inf.mpr ⟨?_, ?_⟩
    · exact (tendsto_map.comp h1).mono_right le_sup_right
    · exact Subtype.val_injective.tendsto_cofinite
    · exact tendsto_principal.mpr (Eventually.of_forall fun p ↦ hP _ p.property)
  have h1 := h.isCompact_insert_range_of_cofinite
  rwa [image_eq_range]

/-- Every `C`-compact subset of the space is strongly `C`-compact. -/
public theorem stronglyCCompact (hs : ∀ ξ, Function.Injective (s ξ))
    (hu : ∀ ξ, (u ξ : Filter ℕ) ≤ cofinite) (hC : IsCCompactSubset C) :
    IsStronglyCCompactSubset C := by
  refine ⟨hC, fun Z _ _ D hD f ↦ ?_⟩
  let P (n : ℕ) : Set (Ξ × ℕ) := {p | s p.1 p.2 = n ∧ t p.1 p.2 ∈ C}
  let T (n : ℕ) : Set (Sp s u) := (C ∩ {a n}) ∪ (fun p : Ξ × ℕ ↦ t p.1 p.2) '' P n
  have hC' : C = (x '' {ξ | x ξ ∈ C}) ∪
      ⋃ n ∈ {n | ∃ ξ j, s ξ j = n ∧ t ξ j ∈ C} ∪ {n | a n ∈ C}, T n := by
    refine Subset.antisymm (fun p hp ↦ ?_) (union_subset ?_ (iUnion₂_subset fun n _ ↦ ?_))
    · cases p with
      | a n => exact Or.inr (mem_biUnion (x := n) (Or.inr hp) (Or.inl ⟨hp, rfl⟩))
      | t ξ j =>
        exact Or.inr (mem_biUnion (x := s ξ j) (Or.inl ⟨ξ, j, rfl, hp⟩)
          (Or.inr ⟨(ξ, j), ⟨rfl, hp⟩, rfl⟩))
      | x ξ => exact Or.inl ⟨ξ, hp, rfl⟩
    · rintro _ ⟨ξ, hξ, rfl⟩
      exact hξ
    · refine union_subset inter_subset_left ?_
      rintro _ ⟨p, hp, rfl⟩
      exact hp.2
  rw [hC', union_prod, image_union, iUnion₂_prod_const, image_iUnion₂]
  refine (isCompact_image ((finite_x hs hu hC).image x).isCompact hD f).union
    (((finite_t hs hu hC).union (finite_a hs hu hC)).isCompact_biUnion fun n _ ↦ ?_)
  have hK := isCompact_insert (u := u) n (P := P n) fun p hp ↦ hp.1
  by_cases ha : a n ∈ C
  · have hT : T n = insert (a n) ((fun p : Ξ × ℕ ↦ t p.1 p.2) '' P n) := by
      simp only [T, inter_eq_right.mpr (singleton_subset_iff.mpr ha)]
      rfl
    rw [hT]
    exact isCompact_image hK hD f
  · have hT : T n = (fun p : Ξ × ℕ ↦ t p.1 p.2) '' P n := by
      simp only [T, inter_singleton_eq_empty.mpr ha, empty_union]
    by_cases hfin : (P n).Finite
    · rw [hT]
      exact isCompact_image (hfin.image _).isCompact hD f
    · have hun := uncountable_row hs hu hC ha hfin
      have he : f '' (T n ×ˢ D) =
          f '' (insert (a n) ((fun p : Ξ × ℕ ↦ t p.1 p.2) '' P n) ×ˢ D) := by
        rw [hT]
        refine Subset.antisymm (image_mono (prod_mono (subset_insert _ _) Subset.rfl)) ?_
        rintro _ ⟨⟨q, d⟩, ⟨rfl | hq, hd⟩, rfl⟩
        · have hh : Continuous fun q : Sp s u ↦ f (q, d) := by fun_prop
          obtain ⟨p, hp, hpn⟩ : ∃ p ∈ P n, f (t p.1 p.2, d) = f (a n, d) := by
            by_contra! hcon
            have hsub : P n ⊆ {p : Ξ × ℕ | s p.1 p.2 = n ∧ f (t p.1 p.2, d) ≠ f (a n, d)} :=
              fun p hp ↦ And.intro hp.1 (hcon p hp)
            exact hun ((countable_ne hh n).mono hsub)
          exact ⟨(t p.1 p.2, d), ⟨⟨p, hp, rfl⟩, hd⟩, hpn⟩
        · exact ⟨(q, d), ⟨hq, hd⟩, rfl⟩
      rw [he]
      exact isCompact_image hK hD f

end TopologyByExample.OpenProblems.Resolved.RowSpace
