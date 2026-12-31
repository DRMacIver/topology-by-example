/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Points
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
public import TopologyByExample.Forcing.RandomSampling.Algebra
public import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Order.Filter.Ultrafilter.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Comparing limits of measures in the model

Let `Q` be a part of a poset with a measure representation which is itself represented by the same
sets. For two families of regular sets of conditions, indexed by the countable ordinals, consider
the limits, along a uniform ultrafilter of the model, of the measures of their intersections with
the conditions in `Q`. If these limits are the integrals of two functions, then the conditions below
which `a` times the first limit is at most `b` times the second one form a set in the model, and
this set decides, at almost every point, the corresponding inequality of the functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter
open scoped Topology

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- The poset `Q` consists of conditions of `P`, with the induced order, and is represented by the
same sets as `P`. -/
structure IsSubRep {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    (m : MeasureRep.{u, v} M P) (Q : ForcingPoset M) : Prop where
  /-- The conditions of `Q` are conditions of `P`. -/
  subset : Q.P ⊆ P.P
  /-- The order of `Q` is the order of `P`. -/
  le_iff : ∀ p ∈ Q.P, ∀ q ∈ Q.P, Q.Le p q ↔ P.Le p q
  /-- Conditions meeting in positive measure have a meet. -/
  inter : ∀ p ∈ Q.P, ∀ q ∈ Q.P, 0 < m.μ.real (m.c p ∩ m.c q) →
    ∃ r, Q.Le r p ∧ Q.Le r q ∧ m.c r = m.c p ∩ m.c q
  /-- The union of two represented sets is represented. -/
  union : ∀ p ∈ Q.P, ∀ q ∈ Q.P, ∃ r ∈ Q.P, m.c r = m.c p ∪ m.c q
  /-- Finitely many members of a maximal antichain cover almost everything. -/
  exhaust : ∀ A ∈ M, A ⊆ Q.P → Q.IsAntichain A → (∀ p ∈ Q.P, ∃ a ∈ A, Q.Compat p a) →
    ∀ ε : ℝ, 0 < ε → ∃ F : Finset ZFSet.{u}, (∀ q ∈ F, q ∈ A) ∧ m.μ.real (⋃ q ∈ F, m.c q)ᶜ < ε

/-- The representation of a part of the poset. -/
@[expose, reducible] def IsSubRep.rep {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {m : MeasureRep.{u, v} M P} {Q : ForcingPoset M} (hQ : IsSubRep m Q) :
    MeasureRep.{u, v} M Q where
  X := m.X
  μ := m.μ
  c := m.c
  meas p hp := m.meas p (hQ.subset hp)
  pos p hp := m.pos p (hQ.subset hp)
  mono p q h := m.mono p q ((hQ.le_iff p h.mem_left q h.mem_right).mp h)
  inter := hQ.inter
  union := hQ.union
  exhaust := hQ.exhaust
  compare B := by
    have hQP := Q.P_mem
    have h : DefinablePred M (fun ρ ↦ ρ 0 ∈ Q.P ∧ ρ 1 ∈ Q.P) := by zfdef
    refine (h.and (m.compare B)).of_iff fun ρ _ ↦ ?_
    exact ⟨fun ⟨⟨h1, h2⟩, _, _, h⟩ ↦ ⟨h1, h2, h⟩,
      fun ⟨h1, h2, h⟩ ↦ ⟨⟨h1, h2⟩, hQ.subset h1, hQ.subset h2, h⟩⟩

section Compare

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {S S' : ZFSet.{u} → ZFSet.{u} → Prop} {U : ZFSet.{u}} {a b : ℕ}

/-- Some condition in `S' η` below `p` has at least `a / b` times the measure of each condition in
`S η` below `p`. -/
@[expose] def Beats (S S' : ZFSet.{u} → ZFSet.{u} → Prop) (a b : ℕ) (p η : ZFSet.{u}) : Prop :=
  ∃ r' ∈ P.P, P.Le r' p ∧ S' η r' ∧
    ∀ r ∈ P.P, P.Le r p → S η r → a * m.μ.real (m.c r) ≤ b * m.μ.real (m.c r')

/-- Below `p`, the first family has at most `b / a` times the measure of the second one, for almost
all indices. -/
@[expose] def Dominated (Q : ForcingPoset M.carrier) (U : ZFSet.{u})
    (S S' : ZFSet.{u} → ZFSet.{u} → Prop) (a b : ℕ) (p : ZFSet.{u}) : Prop :=
  p ∈ Q.P ∧ ∀ p' ∈ Q.P, Q.Le p' p → ∃ V ∈ U, ∀ η ∈ V, Beats m S S' a b p' η

variable {m}

/-- An event occurs at a point exactly when its filter contains a witnessing condition. -/
theorem mem_event_iff {S : ZFSet.{u} → Prop} {x : m.X} :
    x ∈ m.event S ↔ ∃ p ∈ m.pointFilter x, S p := by
  simp only [MeasureRep.event, MeasureRep.pointFilter, Set.mem_iUnion, Set.mem_ofPred, exists_prop]
  exact ⟨fun ⟨p, ⟨h1, h2⟩, h3⟩ ↦ ⟨p, ⟨h1, h3⟩, h2⟩, fun ⟨p, ⟨h1, h3⟩, h2⟩ ↦ ⟨p, ⟨h1, h2⟩, h3⟩⟩

/-- The measures of the conditions in a regular set below `p` approach the measure of the part of
`p` in the set. -/
private theorem beats_le (hS : ∀ η ∈ aleph1In M.carrier, IsRegularSet P (S η))
    {p η : ZFSet.{u}} (hp : p ∈ P.P)
    (hη : η ∈ aleph1In M.carrier) (h : Beats m S S' a b p η) :
    a * m.μ.real (m.c p ∩ m.event (S η)) ≤ b * m.μ.real (m.c p ∩ m.event (S' η)) := by
  obtain ⟨r', hr', hle, hSr, h⟩ := h
  have h1 : m.μ.real (m.c r') ≤ m.μ.real (m.c p ∩ m.event (S' η)) :=
    measureReal_mono (Set.subset_inter (m.mono _ _ hle) (m.subset_event hr' hSr))
  by_cases h0 : 0 < m.μ.real (m.c p ∩ m.event (S η))
  swap
  · rw [le_antisymm (not_lt.mp h0) measureReal_nonneg, mul_zero]
    positivity
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  obtain ⟨r, hrp, hr, hlt⟩ := m.exists_approx (hS η hη) hp h0 (ε := ε / (a + 1)) (by positivity)
  have h2 : m.μ.real (m.c p ∩ m.event (S η)) ≤ m.μ.real (m.c r) + ε / (a + 1) := by
    calc _ ≤ m.μ.real (m.c r ∪ (m.c p ∩ m.event (S η)) \ m.c r) :=
          measureReal_mono fun x hx ↦ by
            by_cases h : x ∈ m.c r
            exacts [.inl h, .inr ⟨hx, h⟩]
      _ ≤ _ := (measureReal_union_le _ _).trans (by gcongr)
  have h3 : (a : ℝ) * (ε / (a + 1)) ≤ ε := by
    calc _ ≤ ((a : ℝ) + 1) * (ε / (a + 1)) := by gcongr; linarith
      _ = ε := by field_simp
  calc (a : ℝ) * m.μ.real (m.c p ∩ m.event (S η)) ≤ a * (m.μ.real (m.c r) + ε / (a + 1)) := by
        gcongr
    _ = a * m.μ.real (m.c r) + a * (ε / (a + 1)) := by ring
    _ ≤ b * m.μ.real (m.c r') + ε := add_le_add (h r hrp.mem_left hrp hr) h3
    _ ≤ _ := by gcongr

private theorem le_of_not_beats (hS' : ∀ η ∈ aleph1In M.carrier, IsRegularSet P (S' η))
    {p η : ZFSet.{u}} (hp : p ∈ P.P) (hη : η ∈ aleph1In M.carrier)
    (h : ¬ Beats m S S' a b p η) :
    b * m.μ.real (m.c p ∩ m.event (S' η)) ≤ a * m.μ.real (m.c p ∩ m.event (S η)) := by
  by_contra hlt
  rw [not_le] at hlt
  have h1 : 0 < b * m.μ.real (m.c p ∩ m.event (S' η)) := lt_of_le_of_lt (by positivity) hlt
  have hb : (0 : ℝ) < b := pos_of_mul_pos_left h1 measureReal_nonneg
  have h0 : 0 < m.μ.real (m.c p ∩ m.event (S' η)) := pos_of_mul_pos_right h1 hb.le
  obtain ⟨r', hrp, hr, hlt'⟩ := m.exists_approx (hS' η hη) hp h0
    (ε := (b * m.μ.real (m.c p ∩ m.event (S' η)) - a * m.μ.real (m.c p ∩ m.event (S η))) / b)
    (div_pos (sub_pos.mpr hlt) hb)
  have h2 : m.μ.real (m.c p ∩ m.event (S' η)) ≤ m.μ.real (m.c r') +
      m.μ.real ((m.c p ∩ m.event (S' η)) \ m.c r') := by
    refine (measureReal_mono fun x hx ↦ ?_).trans (measureReal_union_le _ _)
    by_cases h : x ∈ m.c r'
    exacts [.inl h, .inr ⟨hx, h⟩]
  rw [lt_div_iff₀ hb] at hlt'
  refine h ⟨r', hrp.mem_left, hrp, hr, fun r hrP hrp' hrS ↦ ?_⟩
  have h3 : m.μ.real (m.c r) ≤ m.μ.real (m.c p ∩ m.event (S η)) :=
    measureReal_mono (Set.subset_inter (m.mono _ _ hrp') (m.subset_event hrP hrS))
  have h4 : (a : ℝ) * m.μ.real (m.c r) ≤ a * m.μ.real (m.c p ∩ m.event (S η)) := by gcongr
  nlinarith

variable {f f' : m.X → ℝ} {𝒰 : Ultrafilter ZFSet.{u}}

/-- **Comparison in the model.** At almost every point, the conditions in `Q` below which the first
family is dominated decide the inequality of the limit densities. -/
theorem ae_dominated (hQ : IsSubRep m Q) (hU : IsUniformUltrafilterIn M.carrier U)
    (h𝒰 : ∀ V ∈ U, ∀ᶠ η in 𝒰, η ∈ V)
    (hS : ∀ η ∈ aleph1In M.carrier, IsRegularSet P (S η))
    (hS' : ∀ η ∈ aleph1In M.carrier, IsRegularSet P (S' η))
    (hd : Definable2 M.carrier (Beats m S S' a b))
    (hfm : Measurable[hQ.rep.sigma] f) (hfm' : Measurable[hQ.rep.sigma] f')
    (h0 : ∀ x, 0 ≤ f x) (h1 : ∀ x, f x ≤ 1) (h0' : ∀ x, 0 ≤ f' x) (h1' : ∀ x, f' x ≤ 1)
    (hf : ∀ p ∈ Q.P, Tendsto (fun η ↦ m.μ.real (m.c p ∩ m.event (S η))) 𝒰
      (𝓝 (∫ x in m.c p, f x ∂m.μ)))
    (hf' : ∀ p ∈ Q.P, Tendsto (fun η ↦ m.μ.real (m.c p ∩ m.event (S' η))) 𝒰
      (𝓝 (∫ x in m.c p, f' x ∂m.μ))) :
    (∀ᵐ x ∂m.μ, (∃ p, Dominated m Q U S S' a b p ∧ x ∈ m.c p) → a * f x ≤ b * f' x) ∧
      ∀ᵐ x ∂m.μ, a * f x < b * f' x → ∃ p, Dominated m Q U S S' a b p ∧ x ∈ m.c p := by
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hUM := hU.mem
  have hQP := Q.P_mem
  have hle := definable_le Q
  have hD : Definable1 M.carrier (Dominated m Q U S S' a b) := by
    unfold Dominated
    zfdef [hd, hle]
  have hc : {p | p ∈ Q.P}.Countable := M.countable.mono fun p hp ↦ trans Q.P_mem hp
  let F (x : m.X) : ℝ := b * f' x - a * f x
  have hFm : Measurable[hQ.rep.sigma] F := (hfm'.const_mul _).sub (hfm.const_mul _)
  have hFb (x : m.X) : |F x| ≤ a + b := by
    have h2 : (b : ℝ) * f' x ≤ b := mul_le_of_le_one_right (by positivity) (h1' x)
    have h3 : (a : ℝ) * f x ≤ a := mul_le_of_le_one_right (by positivity) (h1 x)
    have h4 : (0 : ℝ) ≤ b * f' x := mul_nonneg (by positivity) (h0' x)
    have h5 : (0 : ℝ) ≤ a * f x := mul_nonneg (by positivity) (h0 x)
    rw [abs_le]
    constructor <;> linarith
  have hi (g : m.X → ℝ) (hg : Measurable[hQ.rep.sigma] g) (h0 : ∀ x, 0 ≤ g x)
      (h1 : ∀ x, g x ≤ 1) : Integrable g m.μ :=
    .of_bound (hg.mono hQ.rep.sigma_le le_rfl).aestronglyMeasurable 1 (.of_forall fun x ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (h0 x)]
      exact h1 x)
  have hfi := hi f hfm h0 h1
  have hfi' := hi f' hfm' h0' h1'
  have hint (p : ZFSet.{u}) : ∫ x in m.c p, F x ∂m.μ =
      b * ∫ x in m.c p, f' x ∂m.μ - a * ∫ x in m.c p, f x ∂m.μ := by
    rw [integral_sub (hfi'.const_mul _).integrableOn (hfi.const_mul _).integrableOn,
      integral_const_mul, integral_const_mul]
  constructor
  · -- a dominated condition lies in the set where the inequality holds
    have h : ∀ᵐ x ∂m.μ, ∀ p ∈ {p | p ∈ Q.P}, Dominated m Q U S S' a b p → x ∈ m.c p → 0 ≤ F x := by
      refine (ae_ball_iff hc).mpr fun p hp ↦ ?_
      by_cases hDp : Dominated m Q U S S' a b p
      swap
      · exact .of_forall fun _ h ↦ (hDp h).elim
      refine (hQ.rep.ae_nonneg_of_setIntegral hFm hFb hp fun q hq ↦ ?_).mono fun x hx _ ↦ hx
      rw [hint, sub_nonneg]
      obtain ⟨V, hV, h⟩ := hDp.2 q hq.mem_left hq
      refine le_of_tendsto_of_tendsto ((hf q hq.mem_left).const_mul _)
        ((hf' q hq.mem_left).const_mul _) ((h𝒰 V hV).mono fun η hη ↦ ?_)
      exact beats_le hS (hQ.subset hq.mem_left) (hU.subset V hV hη) (h η hη)
    filter_upwards [h] with x hx ⟨p, hDp, hxp⟩
    exact sub_nonneg.mp (hx p hDp.1 hDp hxp)
  · -- below the other conditions the reverse inequality holds
    let D (p : ZFSet.{u}) := Dominated m Q U S S' a b p ∨
      ∀ q ∈ Q.P, Q.Le q p → ¬ Dominated m Q U S S' a b q
    have hDd : Definable1 M.carrier D := by zfdef [hD, hle]
    have hcov := hQ.rep.ae_exists_mem (sep_mem_of_definable hDd Q.P_mem) ZFSet.sep_subset
      fun p hp ↦ by
        by_cases h : ∃ q ∈ Q.P, Q.Le q p ∧ Dominated m Q U S S' a b q
        · obtain ⟨q, hq, hqp, h⟩ := h
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl h⟩, q, hq, hqp, .refl hq⟩
        · push Not at h
          exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, p, hp, .refl hp, .refl hp⟩
    have h : ∀ᵐ x ∂m.μ, ∀ p ∈ {p | p ∈ Q.P}, (∀ q ∈ Q.P, Q.Le q p →
        ¬ Dominated m Q U S S' a b q) → x ∈ m.c p → 0 ≤ - F x := by
      refine (ae_ball_iff hc).mpr fun p hp ↦ ?_
      by_cases hDp : ∀ q ∈ Q.P, Q.Le q p → ¬ Dominated m Q U S S' a b q
      swap
      · exact .of_forall fun _ h ↦ (hDp h).elim
      refine (hQ.rep.ae_nonneg_of_setIntegral hFm.neg (fun x ↦ (abs_neg _).trans_le (hFb x))
        hp fun q hq ↦ ?_).mono fun x hx _ ↦ hx
      let B (q : ZFSet.{u}) := ¬ ∃ V ∈ U, ∀ η ∈ V, Beats m S S' a b q η
      have hB : Definable1 M.carrier B := by zfdef [hd]
      refine hQ.rep.setIntegral_nonneg_of_dense
        (((hfi'.const_mul _).sub (hfi.const_mul _)).neg) (fun x ↦ (abs_neg _).trans_le (hFb x))
        hB hq.mem_left (fun r hr ↦ ?_) fun r hr hBr ↦ ?_
      · have := hDp r hr.mem_left (hr.trans hq)
        simp only [Dominated, not_and, not_forall] at this
        obtain ⟨p', hp', hle, h⟩ := this hr.mem_left
        exact ⟨p', hle, h⟩
      · have hrQ := hr.mem_left
        have hrM := trans Q.P_mem hrQ
        change 0 ≤ ∫ x in m.c r, - F x ∂m.μ
        rw [integral_neg, hint, neg_sub, sub_nonneg]
        have hG : Definable1 M.carrier (fun η ↦ ¬ Beats m S S' a b r η) := by zfdef [hd]
        have hN : ZFSet.sep (fun η ↦ ¬ Beats m S S' a b r η) W ∈ U := by
          refine (hU.ultra _ (sep_mem_of_definable hG hW) ZFSet.sep_subset).resolve_right
            fun h ↦ hBr ⟨_, h, fun η hη ↦ ?_⟩
          obtain ⟨hη, hη'⟩ := ZFSet.mem_sdiff.mp hη
          by_contra hn
          exact hη' (ZFSet.mem_sep.mpr ⟨hη, hn⟩)
        refine le_of_tendsto_of_tendsto ((hf' r hrQ).const_mul _) ((hf r hrQ).const_mul _)
          ((h𝒰 _ hN).mono fun η hη ↦ ?_)
        obtain ⟨hη, h⟩ := ZFSet.mem_sep.mp hη
        exact le_of_not_beats hS' (hQ.subset hrQ) hη h
    filter_upwards [h, hcov] with x hx ⟨p, hp, hxp⟩ hlt
    obtain ⟨hpQ, hDp | hDp⟩ := ZFSet.mem_sep.mp hp
    · exact ⟨p, hDp, hxp.2⟩
    · have := hx p hpQ hDp hxp.2
      simp only [F] at this
      linarith

/-- An ultrafilter of the model extends to an ultrafilter. -/
theorem IsUniformUltrafilterIn.exists_ultrafilter {M : Set ZFSet.{u}} [TransitiveModel M]
    {U : ZFSet.{u}} (hU : IsUniformUltrafilterIn M U) :
    ∃ 𝒰 : Ultrafilter ZFSet.{u}, ∀ V ∈ U, ∀ᶠ η in 𝒰, η ∈ V := by
  classical
  obtain ⟨𝒰, h⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty
    {A : Set ZFSet.{u} | ∃ V ∈ U, A = {η | η ∈ V}} fun F hF ↦ by
      choose! V hV hVe using hF
      obtain ⟨η, -, -, h⟩ := hU.exists_common F V (fun A hA ↦ hV hA) omega_mem_aleph1In
      refine ⟨η, fun A hA ↦ ?_⟩
      rw [hVe hA]
      exact h A hA
  exact ⟨𝒰, fun V hV ↦ h ⟨V, hV, rfl⟩⟩

end Compare

end TopologyByExample.Forcing
