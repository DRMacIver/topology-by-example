/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Bins
public import TopologyByExample.Forcing.RandomSouslin.MeasureRep
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Basic
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Measure.SeparableMeasure
import TopologyByExample.Forcing.RandomSouslin.Destroy

/-!
# Unions of regular sets and level sets of conditional expectations

Let a poset be represented by sets of positive measure. The union of a regular set of conditions
behaves well under finite Boolean operations: up to null sets, conditions without extensions in the
regular set represent the complement, and common members represent the intersection.

Let `E` be an event and `𝓕` a `σ`-algebra. The conditional expectation of `E` is within `1 / N` of
the average of the characteristic functions of `N` level sets. So there are `N` members `B k` of
`𝓕` such that for all `V` in `𝓕` the measure of `E ∩ V` is within `1 / N` of the average of the
measures of `B k ∩ V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

section LevelSets

/-- The measure of the intersection of a set with a member of a `σ`-algebra is almost the average
of the measures of its intersections with `N` fixed members of the `σ`-algebra. -/
theorem exists_level_sets {X : Type*} {𝓕 m₀ : MeasurableSpace X} (h𝓕 : 𝓕 ≤ m₀) (μ : Measure X)
    [IsProbabilityMeasure μ] {E : Set X} (hE : MeasurableSet E) {N : ℕ} (hN : 0 < N) :
    ∃ B : Fin N → Set X, (∀ k, MeasurableSet[𝓕] (B k)) ∧ ∀ V, MeasurableSet[𝓕] V →
      |μ.real (E ∩ V) - (∑ k, μ.real (B k ∩ V)) / N| ≤ 1 / N := by
  classical
  let g : X → ℝ := E.indicator fun _ ↦ 1
  have hg : Integrable g μ := (integrable_const 1).indicator hE
  let f := μ[g | 𝓕]
  have hf : Measurable[𝓕] f := stronglyMeasurable_condExp.measurable
  have hfi : Integrable f μ := integrable_condExp
  have hf0 : 0 ≤ᵐ[μ] f := condExp_nonneg (.of_forall fun x ↦ Set.indicator_nonneg (by simp) x)
  have hf1 : f ≤ᵐ[μ] fun _ ↦ 1 := by
    have h := condExp_mono (m := 𝓕) hg (integrable_const (1 : ℝ)) (.of_forall fun x ↦
      show g x ≤ 1 from Set.indicator_le_self' (by simp) x)
    rwa [condExp_const h𝓕] at h
  have hN' : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  let B (k : Fin N) : Set X := {x | ((k : ℕ) + 1 : ℝ) ≤ N * f x}
  have hB (k : Fin N) : MeasurableSet[𝓕] (B k) :=
    ((measurable_const_mul (N : ℝ)).comp hf) measurableSet_Ici
  refine ⟨B, hB, fun V hV ↦ ?_⟩
  have h1 : μ.real (E ∩ V) = ∫ x in V, f x ∂μ := by
    rw [setIntegral_condExp h𝓕 hg hV, setIntegral_indicator hE, Set.inter_comm]
    simp
  let s (x : X) : ℝ := (∑ k, (B k).indicator (fun _ ↦ (1 : ℝ)) x) / N
  have hsi : Integrable s μ :=
    (integrable_finsetSum _ fun k _ ↦
      (integrable_const (1 : ℝ)).indicator (h𝓕 _ (hB k))).div_const _
  have h2 : (∑ k, μ.real (B k ∩ V)) / N = ∫ x in V, s x ∂μ := by
    simp only [s]
    rw [integral_div, integral_finsetSum _ fun k _ ↦
      ((integrable_const (1 : ℝ)).indicator (h𝓕 _ (hB k))).integrableOn]
    congr 1
    refine Finset.sum_congr rfl fun k _ ↦ ?_
    rw [setIntegral_indicator (h𝓕 _ (hB k)), Set.inter_comm]
    simp
  have h3 : ∀ᵐ x ∂μ, |f x - s x| ≤ 1 / N := by
    filter_upwards [hf0, hf1] with x h0 h1
    simp only [Pi.zero_apply] at h0
    have hc : ∑ k, (B k).indicator (fun _ ↦ (1 : ℝ)) x = ⌊N * f x⌋₊ := by
      have hle : ⌊N * f x⌋₊ ≤ N := Nat.floor_le_of_le (by nlinarith)
      have : (Finset.univ.filter fun k : Fin N ↦ x ∈ B k) =
          Finset.univ.filter fun k : Fin N ↦ (k : ℕ) < ⌊N * f x⌋₊ := by
        ext k
        simp only [B, Finset.mem_filter, Finset.mem_univ, true_and, Set.mem_ofPred]
        rw [Nat.lt_iff_add_one_le, Nat.le_floor_iff (by positivity)]
        push_cast
        rfl
      simp only [Set.indicator_apply]
      rw [Finset.sum_ite, this]
      simp only [Finset.sum_const, nsmul_eq_mul, mul_one, mul_zero, add_zero]
      congr 1
      rw [Fin.card_filter_val_lt, min_eq_right hle]
    simp only [s, hc]
    have h4 := Nat.floor_le (a := N * f x) (by positivity)
    have h5 := Nat.lt_floor_add_one (N * f x)
    have h6 : f x - (⌊N * f x⌋₊ : ℝ) / N = (N * f x - ⌊N * f x⌋₊) / N := by field_simp
    rw [h6, abs_of_nonneg (div_nonneg (by linarith) hN'.le)]
    gcongr
    linarith
  rw [h1, h2, ← integral_sub hfi.integrableOn hsi.integrableOn]
  calc _ ≤ ∫ x in V, |f x - s x| ∂μ := abs_integral_le_integral_abs
    _ ≤ ∫ x in V, (1 / N : ℝ) ∂μ :=
      integral_mono_ae (hfi.sub hsi).abs.integrableOn (integrable_const _).integrableOn
        (ae_restrict_of_ae h3)
    _ ≤ _ := by
      rw [setIntegral_const, smul_eq_mul]
      exact mul_le_of_le_one_left (by positivity) measureReal_le_one

end LevelSets

section Regular

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

/-- The common members of two regular sets form a regular set. -/
theorem IsRegularSet.and {S T : ZFSet.{u} → Prop} (hS : IsRegularSet P S) (hT : IsRegularSet P T) :
    IsRegularSet P (fun p ↦ S p ∧ T p) where
  definable := (hS.definable.and hT.definable).of_iff fun _ _ ↦ Iff.rfl
  down p q hqp h := ⟨hS.down p q hqp h.1, hT.down p q hqp h.2⟩
  up p hp h := ⟨hS.up p hp fun q hq ↦ let ⟨r, hr, h⟩ := h q hq; ⟨r, hr, h.1⟩,
    hT.up p hp fun q hq ↦ let ⟨r, hr, h⟩ := h q hq; ⟨r, hr, h.2⟩⟩

/-- The conditions without extensions in a definable family of sets form a definable family. -/
theorem definable_perp {S : (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop}
    (hS : DefinablePred M (fun ρ ↦ S (fun k ↦ ρ (k + 1)) (ρ 0))) :
    DefinablePred M (fun ρ ↦ Perp P (S (fun k ↦ ρ (k + 1))) (ρ 0)) := by
  have hP := P.P_mem
  have hle : Definable2 M P.Le := (P.delta0_le 0 1).toDefinable
  refine DefinablePred.and (.mem' (.var 0) (.const hP)) (.ball' (P := fun q ρ ↦ P.Le q (ρ 0) →
    ¬ S (fun k ↦ ρ (k + 1)) q) (.const hP) (DefinablePred.imp (hle.app (.var 0) (.var 1)) ?_))
  exact (hS.reindex (fun | 0 => 0 | i + 1 => i + 2)).not.of_iff fun _ _ ↦ Iff.rfl

/-- The conditions without extensions in the members of a definable family of sets form a definable
family. -/
theorem Definable2.perp {S : ZFSet.{u} → ZFSet.{u} → Prop} (hS : Definable2 M S) :
    Definable2 M (fun a p ↦ Perp P (S a) p) :=
  ((definable_perp (P := P) (S := fun ρ p ↦ S (ρ 0) p)
    ((hS.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The members of a regular set without extensions in finitely many regular sets form a regular
set. -/
theorem IsRegularSet.avoid {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S)
    {F : ZFSet.{u} → ZFSet.{u} → Prop} (hF : Definable2 M F) (hFr : ∀ a ∈ M, IsRegularSet P (F a))
    {s : ZFSet.{u}} (hs : s ∈ M) :
    IsRegularSet P (fun p ↦ S p ∧ ∀ a ∈ ran s, Perp P (F a) p) := by
  have ha (a : ZFSet.{u}) (h : a ∈ ran s) := (hFr a (trans (ran_mem hs) h)).perp
  refine hS.and ⟨?_, fun p q hqp h a h' ↦ (ha a h').down p q hqp (h a h'), fun p hp h a h' ↦
    (ha a h').up p hp fun q hq ↦ let ⟨r, hr, h⟩ := h q hq; ⟨r, hr, h a h'⟩⟩
  exact (DefinablePred.ball' (P := fun a ρ ↦ Perp P (F a) (ρ 0)) (DefTerm.ran (.const hs))
    (hF.perp.app (.var 0) (.var 1))).of_iff fun _ _ ↦ Iff.rfl

/-- The conditions all of whose extensions are compatible with a term of a sequence. -/
@[expose] def Under (P : ForcingPoset M) (t p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ∃ r ∈ ran t, P.Compat q r

/-- The conditions covered by a sequence form a definable family. -/
theorem definable2_under : Definable2 M (Under P) := by
  have hP := P.P_mem
  have hle : Definable2 M P.Le := (P.delta0_le 0 1).toDefinable
  have hc : Definable2 M P.Compat := (P.delta0_compat 0 1).toDefinable
  exact DefinablePred.and (.mem' (.var 1) (.const hP)) (.ball' (P := fun q ρ ↦ P.Le q (ρ 1) →
    ∃ r ∈ ran (ρ 0), P.Compat q r) (.const hP) (DefinablePred.imp (hle.app (.var 0) (.var 2))
      (DefinablePred.bex' (P := fun r ρ ↦ P.Compat (ρ 0) r) (DefTerm.ran (.var 1))
        (hc.app (.var 1) (.var 0)))))

/-- The conditions covered by a sequence form a regular set. -/
theorem isRegularSet_under {t : ZFSet.{u}} (ht : t ∈ M) : IsRegularSet P (Under P t) where
  definable := (definable2_under.app (.const ht) (.var 0)).of_iff fun _ _ ↦ Iff.rfl
  down p q hqp h := ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  up p hp h := ⟨hp, fun q _ hqp ↦ by
    obtain ⟨r, hrq, hr⟩ := h q hqp
    obtain ⟨a, ha, s, hs, hsr, hsa⟩ := hr.2 r hr.1 (.refl hr.1)
    exact ⟨a, ha, s, hs, hsr.trans hrq, hsa⟩⟩

end Regular

namespace MeasureRep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
include m

/-- The conditions without extensions in a regular set represent the complement of its union. -/
theorem event_perp {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) :
    m.event (Perp P S) =ᵐ[m.μ] (m.event S)ᶜ := by
  refine ae_eq_set.mpr ⟨?_, ?_⟩
  · rw [Set.sdiff_compl, event, Set.iUnion₂_inter]
    refine (measure_biUnion_null_iff (countable_setOf (P := P) _)).mpr fun q hq ↦ ?_
    exact (measureReal_eq_zero_iff).mp (m.null_inter_event hS hq.2)
  · have h := (measureReal_eq_zero_iff).mp (m.null_compl hS)
    rwa [Set.compl_union] at h

/-- The common members of two regular sets represent the intersection of their unions. -/
theorem event_and {S T : ZFSet.{u} → Prop} (hS : IsRegularSet P S) (hT : IsRegularSet P T) :
    m.event (fun p ↦ S p ∧ T p) =ᵐ[m.μ] (m.event S ∩ m.event T : Set m.X) := by
  refine ae_eq_set.mpr ⟨?_, ?_⟩
  · convert measure_empty (μ := m.μ)
    refine Set.sdiff_eq_empty.mpr (Set.iUnion₂_subset fun q hq ↦ ?_)
    exact Set.subset_inter (m.subset_event hq.1 hq.2.1) (m.subset_event hq.1 hq.2.2)
  · refine measure_mono_null (t := ⋃ p ∈ {p | p ∈ P.P ∧ S p}, ⋃ q ∈ {q | q ∈ P.P ∧ T q},
      (m.c p ∩ m.c q) \ m.event (fun p ↦ S p ∧ T p)) ?_ ?_
    · rintro x ⟨⟨h1, h2⟩, h3⟩
      obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.mp h1
      obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp h2
      exact Set.mem_iUnion₂.mpr ⟨p, hp, Set.mem_iUnion₂.mpr ⟨q, hq, ⟨hxp, hxq⟩, h3⟩⟩
    refine (measure_biUnion_null_iff (countable_setOf (P := P) _)).mpr fun p hp ↦
      (measure_biUnion_null_iff (countable_setOf (P := P) _)).mpr fun q hq ↦ ?_
    by_cases h0 : 0 < m.μ.real (m.c p ∩ m.c q)
    · obtain ⟨r, h1, h2, h⟩ := m.inter p hp.1 q hq.1 h0
      rw [← h, Set.sdiff_eq_empty.mpr, measure_empty]
      exact m.subset_event h1.mem_left ⟨hS.down _ _ h1 hp.2, hT.down _ _ h2 hq.2⟩
    · exact measure_mono_null Set.sdiff_subset
        ((measureReal_eq_zero_iff).mp (le_antisymm (not_lt.mp h0) measureReal_nonneg))

/-- The members of a regular set without extensions in finitely many regular sets represent the
difference of the unions. -/
theorem event_avoid {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {ι : Type*} (A : Finset ι)
    {F : ι → ZFSet.{u} → Prop} (hF : ∀ a ∈ A, IsRegularSet P (F a)) :
    IsRegularSet P (fun p ↦ S p ∧ ∀ a ∈ A, Perp P (F a) p) ∧
      m.event (fun p ↦ S p ∧ ∀ a ∈ A, Perp P (F a) p) =ᵐ[m.μ]
        (m.event S \ ⋃ a ∈ A, m.event (F a) : Set m.X) := by
  induction A using Finset.cons_induction with
  | empty =>
    have : (fun p ↦ S p ∧ ∀ a ∈ (∅ : Finset ι), Perp P (F a) p) = S := by ext; simp
    rw [this]
    exact ⟨hS, by simp⟩
  | cons a A ha ih =>
    obtain ⟨h1, h2⟩ := ih fun b hb ↦ hF b (Finset.mem_cons_of_mem hb)
    have h := (hF a (Finset.mem_cons_self _ _))
    have he : (fun p ↦ S p ∧ ∀ b ∈ Finset.cons a A ha, Perp P (F b) p) =
        fun p ↦ (S p ∧ ∀ b ∈ A, Perp P (F b) p) ∧ Perp P (F a) p := by
      ext p
      simp only [Finset.mem_cons, forall_eq_or_imp]
      tauto
    rw [he]
    refine ⟨h1.and h.perp, (m.event_and h1 h.perp).trans
      ((h2.inter (m.event_perp h)).trans (.of_eq ?_))⟩
    ext x
    simp only [Finset.mem_cons, Set.mem_inter_iff, Set.mem_sdiff, Set.mem_iUnion, Set.mem_compl_iff,
      not_exists, forall_eq_or_imp, exists_prop, not_and]
    tauto

/-- The conditions covered by a sequence represent the union of the sets of its terms. -/
theorem event_under {t : ZFSet.{u}} (ht : t ∈ M.carrier) (htP : ∀ q ∈ ran t, q ∈ P.P) :
    m.event (Under P t) =ᵐ[m.μ] (⋃ q ∈ {q | q ∈ ran t}, m.c q : Set m.X) := by
  refine ae_eq_set.mpr ⟨?_, ?_⟩
  · refine measure_mono_null (t := ⋃ p ∈ {p | p ∈ P.P ∧ Under P t p},
      m.c p \ m.event (fun s ↦ ∃ q ∈ ran t, P.Le s q)) ?_ ?_
    · rintro x ⟨h1, h2⟩
      obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.mp h1
      refine Set.mem_iUnion₂.mpr ⟨p, hp, hxp, fun h ↦ h2 ?_⟩
      obtain ⟨s, ⟨hs, q, hq, hsq⟩, hxs⟩ := Set.mem_iUnion₂.mp h
      exact Set.mem_iUnion₂.mpr ⟨q, hq, m.mono _ _ hsq hxs⟩
    refine (measure_biUnion_null_iff (countable_setOf (P := P) _)).mpr fun p hp ↦ ?_
    have hle : Definable2 M.carrier P.Le := (P.delta0_le 0 1).toDefinable
    refine (measureReal_eq_zero_iff).mp (m.null_diff_event ((DefinablePred.bex'
      (P := fun q ρ ↦ P.Le (ρ 0) q) (DefTerm.ran (.const ht)) (hle.app (.var 1) (.var 0))).of_iff
        fun _ _ ↦ Iff.rfl) hp.1 fun r hr ↦ ?_)
    obtain ⟨q, hq, s, hs, hsr, hsq⟩ := hp.2.2 r hr.mem_left hr
    exact ⟨s, hsr, q, hq, hsq⟩
  · convert measure_empty (μ := m.μ)
    refine Set.sdiff_eq_empty.mpr (Set.iUnion₂_subset fun q hq ↦ m.subset_event (htP q hq)
      ⟨htP q hq, fun r hr hrq ↦ ⟨q, hq, r, hr, .refl hr, hrq⟩⟩)

end MeasureRep

end TopologyByExample.Forcing
