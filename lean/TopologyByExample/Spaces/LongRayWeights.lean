/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Weights on the long ray

For each countable ordinal `α` there is a positive function `weight α` on the initial segment
`[0, α)` of the long ray. The quotient of any two of them is continuous where both are defined, and
`weight α` tends to infinity along every strictly increasing sequence of ordinals below `α`.

The logarithms of the weights at the ordinals are given by finite-to-one functions `height α`,
defined by recursion along a cofinal sequence of each countable ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.LongRay

/-! ### Finite-to-one functions on the countable ordinals -/

theorem exists_ladder (α : OmegaOne) : ∃ f : ℕ → OmegaOne, (∃ γ, γ < α) →
    (∀ n, f n < α) ∧ ∀ γ < α, ∃ n, γ ≤ f n := by
  by_cases h : ∃ γ, γ < α
  · obtain ⟨γ, hγ⟩ := h
    obtain ⟨f, hf⟩ := (OmegaOne.countable_Iio α).exists_eq_range ⟨γ, hγ⟩
    exact ⟨f, fun _ ↦ ⟨fun n ↦ (hf ▸ mem_range_self n : f n ∈ Iio α), fun β hβ ↦ by
      obtain ⟨n, hn⟩ := (hf ▸ hβ : β ∈ range f)
      exact ⟨n, hn.ge⟩⟩⟩
  · exact ⟨fun _ ↦ α, fun h' ↦ (h h').elim⟩

/-- A cofinal sequence below a countable ordinal. -/
noncomputable def ladder (α : OmegaOne) : ℕ → OmegaOne := (exists_ladder α).choose

theorem ladder_lt {α γ : OmegaOne} (h : γ < α) (n : ℕ) : ladder α n < α :=
  ((exists_ladder α).choose_spec ⟨γ, h⟩).1 n

/-- The first member of the cofinal sequence that is not below a given ordinal. -/
noncomputable def rung (α γ : OmegaOne) : ℕ := sInf {n | γ ≤ ladder α n}

theorem le_ladder_rung {α γ : OmegaOne} (h : γ < α) : γ ≤ ladder α (rung α γ) :=
  Nat.sInf_mem (s := {n | γ ≤ ladder α n}) (((exists_ladder α).choose_spec ⟨γ, h⟩).2 γ h)

theorem ladder_lt_of_lt_rung {α γ : OmegaOne} {n : ℕ} (h : n < rung α γ) : ladder α n < γ :=
  not_le.1 fun h' ↦ Nat.notMem_of_lt_sInf h h'

open Classical in
/-- A finite-to-one function on the ordinals below `α`. -/
noncomputable def height : OmegaOne → OmegaOne → ℕ :=
  wellFounded_lt.fix fun α ih γ ↦
    if γ < α then (if h : ladder α (rung α γ) < α then ih _ h γ else 0) + rung α γ else 0

theorem height_of_lt {α γ : OmegaOne} (h : γ < α) :
    height α γ = height (ladder α (rung α γ)) γ + rung α γ := by
  rw [height, WellFounded.fix_eq, ite_eq_left h, dite_eq_left (ladder_lt h _)]

theorem height_self (α : OmegaOne) : height α α = 0 := by
  rw [height, WellFounded.fix_eq, ite_eq_right (lt_irrefl α)]

/-- Just below an ordinal `δ`, the functions `height α` and `height δ` differ by a constant. -/
theorem height_eq (α : OmegaOne) : ∀ δ ≤ α, δ ≠ ⊥ → ∃ ξ < δ, ∀ γ, ξ < γ → γ ≤ δ →
    height α γ = height δ γ + height α δ := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro δ hδ hδ0
    have hbot : ⊥ < δ := bot_lt_iff_ne_bot.2 hδ0
    rcases hδ.eq_or_lt with rfl | hδ
    · exact ⟨⊥, hbot, fun γ _ _ ↦ by rw [height_self, add_zero]⟩
    obtain ⟨ξ, hξ, h⟩ := ih _ (ladder_lt hδ _) δ (le_ladder_rung hδ) hδ0
    let m := (Finset.range (rung α δ)).sup (ladder α)
    refine ⟨max ξ m, max_lt hξ ((Finset.sup_lt_iff hbot).2 fun n hn ↦
      ladder_lt_of_lt_rung (Finset.mem_range.1 hn)), fun γ hγ hγδ ↦ ?_⟩
    have hr : rung α γ = rung α δ := by
      refine le_antisymm (Nat.sInf_le (hγδ.trans (le_ladder_rung hδ))) (not_lt.1 fun hlt ↦ ?_)
      have h1 : ladder α (rung α γ) ≤ m := Finset.le_sup (f := ladder α) (Finset.mem_range.2 hlt)
      exact absurd (le_ladder_rung (hγδ.trans_lt hδ)) (not_le.2
        (h1.trans_lt ((le_max_right _ _).trans_lt hγ)))
    rw [height_of_lt (hγδ.trans_lt hδ), height_of_lt hδ, hr,
      h γ ((le_max_left _ _).trans_lt hγ) hγδ, add_assoc]

theorem finite_height_le (α : OmegaOne) : ∀ m, {γ | γ < α ∧ height α γ ≤ m}.Finite := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro m
    by_cases hα : ∃ γ, γ < α
    · obtain ⟨γ₀, h₀⟩ := hα
      refine ((finite_Iic m).biUnion fun n _ ↦
        (ih _ (ladder_lt h₀ n) m).union (finite_singleton (ladder α n))).subset ?_
      rintro γ ⟨hγ, hm⟩
      rw [height_of_lt hγ] at hm
      refine mem_iUnion₂.2 ⟨rung α γ, by simp only [mem_Iic]; omega, ?_⟩
      rcases (le_ladder_rung hγ).lt_or_eq with h | h
      · exact .inl ⟨h, by omega⟩
      · exact .inr h
    · exact finite_empty.subset fun γ hγ ↦ hα ⟨γ, hγ.1⟩

/-! ### Interpolation -/

/-- The value of a weight at an ordinal. -/
noncomputable def base (α ξ : OmegaOne) : ℝ := 2 ^ height α ξ

theorem one_le_base (α ξ : OmegaOne) : 1 ≤ base α ξ := one_le_pow₀ one_le_two

/-- The weight: at the ordinals it is a power of two, and it is affine between an ordinal and its
successor. -/
noncomputable def weight (α : OmegaOne) (p : LongRay) : ℝ :=
  (1 - ((ofLex p).2 : ℝ)) * base α (ofLex p).1 + (ofLex p).2 * base α (succ (ofLex p).1)

theorem min_le_weight (α : OmegaOne) (p : LongRay) :
    min (base α (ofLex p).1) (base α (succ (ofLex p).1)) ≤ weight α p := by
  have h0 := (ofLex p).2.property.1
  have h1 : 0 ≤ 1 - ((ofLex p).2 : ℝ) := sub_nonneg.2 (ofLex p).2.property.2.le
  have h2 := mul_le_mul_of_nonneg_left (min_le_left (base α (ofLex p).1)
    (base α (succ (ofLex p).1))) h1
  have h3 := mul_le_mul_of_nonneg_left (min_le_right (base α (ofLex p).1)
    (base α (succ (ofLex p).1))) h0
  unfold weight
  linarith

theorem one_le_weight (α : OmegaOne) (p : LongRay) : 1 ≤ weight α p :=
  (le_min (one_le_base _ _) (one_le_base _ _)).trans (min_le_weight α p)

theorem weight_pos (α : OmegaOne) (p : LongRay) : 0 < weight α p :=
  one_pos.trans_le (one_le_weight α p)

theorem weight_ofOmegaOne (α ξ : OmegaOne) : weight α (ofOmegaOne ξ) = base α ξ := by
  simp [weight, ofOmegaOne, icoZero]

theorem lt_ofOmegaOne {p : LongRay} {α : OmegaOne} : p < ofOmegaOne α ↔ (ofLex p).1 < α := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  refine ⟨fun h ↦ ?_, fun h ↦ Prod.Lex.toLex_lt_toLex.2 (.inl h)⟩
  rcases Prod.Lex.toLex_lt_toLex.1 h with h | ⟨-, h⟩
  exacts [h, (not_lt.2 (icoZero_le t) h).elim]

/-- Only finitely many segments below `α` contain a point of small weight. -/
theorem finite_weight_le (α : OmegaOne) (m : ℝ) :
    {ξ | ∃ p : LongRay, (ofLex p).1 = ξ ∧ ξ < α ∧ weight α p ≤ m}.Finite := by
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt m (one_lt_two (α := ℝ))
  have hb (ξ : OmegaOne) (h : base α ξ ≤ m) : height α ξ ≤ k :=
    (pow_lt_pow_iff_right₀ (one_lt_two (α := ℝ))).1 (h.trans_lt hk) |>.le
  have hs : Set.InjOn (succ : OmegaOne → OmegaOne) univ := succ_injective.injOn
  refine ((finite_height_le α k).union (((finite_height_le α k).union
    (finite_singleton α)).preimage (hs.mono (subset_univ _)))).subset ?_
  rintro ξ ⟨p, rfl, hξ, hp⟩
  rcases min_le_iff.1 ((min_le_weight α p).trans hp) with h | h
  · exact .inl ⟨hξ, hb _ h⟩
  · rcases (succ_le_of_lt hξ).lt_or_eq with h' | h'
    · exact .inr (.inl ⟨h', hb _ h⟩)
    · exact .inr (.inr h')

/-- The weights are continuous on each segment between an ordinal and its successor. -/
theorem continuousOn_weight (α η : OmegaOne) :
    ContinuousOn (weight α) (Icc (ofOmegaOne η) (ofOmegaOne (succ η))) := by
  classical
  have hcase (q : Icc (ofOmegaOne η) (ofOmegaOne (succ η))) :
      (ofLex q.val).1 = η ∨ q.val = ofOmegaOne (succ η) := by
    rcases q.property.2.lt_or_eq with h | h
    · refine .inl (le_antisymm (lt_succ_iff.1 (lt_ofOmegaOne.1 h)) (not_lt.1 fun h' ↦ ?_))
      exact not_lt.2 q.property.1 (lt_ofOmegaOne.2 h')
    · exact .inr h
  have hne : succ η ≠ η := (lt_succ η).ne'
  let T (q : Icc (ofOmegaOne η) (ofOmegaOne (succ η))) : unitInterval :=
    if (ofLex q.val).1 = η then ⟨(ofLex q.val).2, (ofLex q.val).2.property.1,
      (ofLex q.val).2.property.2.le⟩ else 1
  have hT : Continuous T := by
    refine Monotone.continuous_of_surjective (fun p q hpq ↦ ?_) fun t ↦ ?_
    · rcases hcase q with hq | hq
      · have hp : (ofLex p.val).1 = η := (hcase p).resolve_right fun h ↦ by
          have h1 : ofOmegaOne (succ η) ≤ q.val := h.symm.trans_le hpq
          have h2 : q.val < ofOmegaOne (succ η) := lt_ofOmegaOne.2 (hq.trans_lt (lt_succ _))
          exact not_lt.2 h1 h2
        simp only [T, hp, hq, ite_true]
        rcases Prod.Lex.le_iff.1 (show p.val ≤ q.val from hpq) with h | ⟨_, h⟩
        · exact (h.ne (hp.trans hq.symm)).elim
        · exact h
      · have : T q = 1 := ite_eq_right (by rw [hq]; exact hne)
        rw [this]
        exact unitInterval.le_one _
    · rcases t.property.2.lt_or_eq with ht | ht
      · have h1 : ofOmegaOne η ≤ toLex (η, ⟨(t : ℝ), t.property.1, ht⟩) :=
          Prod.Lex.toLex_le_toLex.2 (.inr ⟨rfl, icoZero_le _⟩)
        have h2 : toLex (η, ⟨(t : ℝ), t.property.1, ht⟩) < ofOmegaOne (succ η) :=
          lt_ofOmegaOne.2 (lt_succ η)
        exact ⟨⟨_, h1, h2.le⟩, ite_eq_left rfl⟩
      · refine ⟨⟨ofOmegaOne (succ η), (strictMono_ofOmegaOne (lt_succ η)).le, le_rfl⟩, ?_⟩
        exact (ite_eq_right hne : T ⟨ofOmegaOne (succ η), _⟩ = 1).trans (Subtype.ext ht.symm)
  rw [continuousOn_iff_continuous_domRestrict]
  have : (Icc (ofOmegaOne η) (ofOmegaOne (succ η))).domRestrict (weight α) =
      fun q ↦ (1 - (T q : ℝ)) * base α η + T q * base α (succ η) := by
    funext q
    rcases hcase q with hq | hq
    · have h : T q = _ := ite_eq_left hq
      rw [h, domRestrict_apply, weight, hq]
    · have h : T q = 1 := ite_eq_right (by rw [hq]; exact hne)
      rw [h, domRestrict_apply, hq, weight_ofOmegaOne]
      simp
  rw [this]
  fun_prop

/-- Below a limit ordinal, the weights `weight α` and `weight δ` differ by a constant factor. -/
theorem weight_eventuallyEq {α δ : OmegaOne} (h : δ ≤ α) (hδ : IsSuccLimit δ) :
    ∀ᶠ p in 𝓝[≤] ofOmegaOne δ, weight α p = weight δ p * base α δ := by
  obtain ⟨ξ, hξ, he⟩ := height_eq α δ h fun h ↦ hδ.not_isMin (h ▸ isMin_bot)
  filter_upwards [Ioc_mem_nhdsLE (strictMono_ofOmegaOne (hδ.succ_lt hξ))] with p hp
  rcases hp.2.lt_or_eq with h1 | rfl
  · have h2 : (ofLex p).1 < δ := lt_ofOmegaOne.1 h1
    have h3 : ξ < (ofLex p).1 := succ_le_iff.1 (not_lt.1 fun h' ↦
      not_lt.2 hp.1.le (lt_ofOmegaOne.2 h'))
    have h4 := he _ h3 h2.le
    have h5 := he _ (h3.trans (lt_succ _)) (hδ.succ_lt h2).le
    simp only [weight, base, h4, h5, pow_add]
    ring
  · rw [weight_ofOmegaOne, weight_ofOmegaOne]
    simp [base, height_self]

/-- The quotient of two weights is continuous where both are defined. -/
theorem continuousAt_weight_div {α β : OmegaOne} {p : LongRay} (hα : p < ofOmegaOne α)
    (hβ : p < ofOmegaOne β) : ContinuousAt (fun q ↦ weight β q / weight α q) p := by
  have seg (η : OmegaOne) : ContinuousOn (fun q ↦ weight β q / weight α q)
      (Icc (ofOmegaOne η) (ofOmegaOne (succ η))) :=
    (continuousOn_weight β η).div (continuousOn_weight α η) fun q _ ↦ (weight_pos α q).ne'
  obtain ⟨⟨ξ, t⟩, rfl⟩ := toLex.surjective p
  have h1 : ofOmegaOne ξ ≤ toLex (ξ, t) := Prod.Lex.toLex_le_toLex.2 (.inr ⟨rfl, icoZero_le _⟩)
  have h2 : toLex (ξ, t) < ofOmegaOne (succ ξ) := lt_ofOmegaOne.2 (lt_succ ξ)
  refine continuousAt_iff_continuous_left_right.2 ⟨?_, ?_⟩
  · rcases h1.lt_or_eq with h | h
    · refine ((seg ξ) _ ⟨h1, h2.le⟩).mono_of_mem_nhdsWithin ?_
      exact mem_of_superset (Ioc_mem_nhdsLE h) fun q hq ↦ ⟨hq.1.le, hq.2.trans h2.le⟩
    · rw [← h]
      rcases isMin_or_mem_range_succ_or_isSuccLimit ξ with hm | ⟨η, rfl⟩ | hl
      · have : Iic (ofOmegaOne ξ) = {ofOmegaOne ξ} := by
          rw [hm.eq_bot]
          exact Iic_bot
        rw [this]
        exact continuousWithinAt_singleton
      · refine ((seg η) _ ⟨(strictMono_ofOmegaOne (lt_succ η)).le, le_rfl⟩).mono_of_mem_nhdsWithin
          (mem_of_superset (Ioc_mem_nhdsLE (strictMono_ofOmegaOne (lt_succ η))) Ioc_subset_Icc_self)
      · have e1 := weight_eventuallyEq (show ξ ≤ α from (lt_ofOmegaOne.1 hα).le) hl
        have e2 := weight_eventuallyEq (show ξ ≤ β from (lt_ofOmegaOne.1 hβ).le) hl
        have e : (fun q ↦ weight β q / weight α q) =ᶠ[𝓝[≤] ofOmegaOne ξ]
            fun _ ↦ base β ξ / base α ξ := by
          filter_upwards [e1, e2] with q h1 h2
          rw [h1, h2, mul_div_mul_left _ _ (weight_pos ξ q).ne']
        refine continuousWithinAt_const.congr_of_eventuallyEq e ?_
        rw [weight_ofOmegaOne, weight_ofOmegaOne]
  · refine ((seg ξ) _ ⟨h1, h2.le⟩).mono_of_mem_nhdsWithin ?_
    exact mem_of_superset (Ico_mem_nhdsGE h2) fun q hq ↦ ⟨h1.trans hq.1, hq.2.le⟩

/-- There are positive functions on the long ray, one for each countable ordinal, whose quotients
are continuous on the common initial segments and which are bounded on only finitely many of the
segments below their index. -/
theorem exists_weights : ∃ w : OmegaOne → LongRay → ℝ, (∀ α p, 0 < w α p) ∧
    (∀ α β, ContinuousOn (fun p ↦ w β p / w α p) (Iio (ofOmegaOne α) ∩ Iio (ofOmegaOne β))) ∧
    ∀ α m, {ξ | ξ < α ∧ ∃ t, w α (toLex (ξ, t)) ≤ m}.Finite :=
  ⟨weight, weight_pos, fun _ _ _ hp ↦ (continuousAt_weight_div hp.1 hp.2).continuousWithinAt,
    fun α m ↦ (finite_weight_le α m).subset fun _ ⟨h, t, ht⟩ ↦ ⟨toLex (_, t), rfl, h, ht⟩⟩

end TopologyByExample.LongRay
