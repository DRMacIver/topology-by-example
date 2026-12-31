/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSampling.Threshold
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Probability.Martingale.Convergence
import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Sampling a random subset of a well-ordered set

Let `f s t`, for finite sets `s ⊆ t` of indices, be functions with values in `[0, 1]` which are
measurable for a `σ`-algebra `𝓢`, and add up like the conditional probabilities, given `𝓢`, that
the trace on `t` of a random set of indices is `s`. The index set is countable and well-ordered,
and for each index `ξ` there is a random threshold, independent of `𝓢` and of the earlier ones. Let
`B ξ` be the event that the threshold for `ξ` lies below the upper limit of the quotients of
`f (s ∪ {ξ}) (t ∪ {ξ})` and `f s t`, where `t` runs through an increasing sequence of finite sets
which exhausts the predecessors of `ξ`, and `s` is the set of those `ζ` in `t` for which `B ζ`
occurs. Then the events `B ξ` have the given conditional probabilities.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Sampling

open MeasureTheory Filter
open scoped Topology

variable {X ι : Type*} {mS m0 : MeasurableSpace X} {μ : Measure X}

/-- The points at which exactly the events with index in `s` occur, among those with index in
`t`. -/
@[expose] def pat (B : ι → Set X) (s t : Finset ι) : Set X := {x | ∀ ζ ∈ t, x ∈ B ζ ↔ ζ ∈ s}

/-- The function `f s t` is the conditional probability of the pattern given by `s` and `t`. -/
@[expose] def Law (μ : Measure X) (mS : MeasurableSpace X) (B : ι → Set X)
    (f : Finset ι → Finset ι → X → ℝ) (t : Finset ι) : Prop :=
  ∀ s ⊆ t, ∀ C, MeasurableSet[mS] C → μ.real (C ∩ pat B s t) = ∫ x in C, f s t x ∂μ

/-- Functions which add up like conditional probabilities of patterns. -/
structure IsPatternDensity [DecidableEq ι] (μ : Measure X) (mS : MeasurableSpace X)
    (f : Finset ι → Finset ι → X → ℝ) : Prop where
  /-- The functions are measurable. -/
  meas : ∀ s t, Measurable[mS] (f s t)
  /-- The functions are nonnegative. -/
  nonneg : ∀ s t x, 0 ≤ f s t x
  /-- The functions have values at most one. -/
  le_one : ∀ s t x, f s t x ≤ 1
  /-- The empty pattern has probability one. -/
  empty : ∀ᵐ x ∂μ, f ∅ ∅ x = 1
  /-- A pattern splits in two at a new index. -/
  split : ∀ t, ∀ s ⊆ t, ∀ ξ ∉ t,
    ∀ᵐ x ∂μ, f s t x = f (insert ξ s) (insert ξ t) x + f s (insert ξ t) x

section Pattern

variable {B : ι → Set X}

/-- The event that a finite pattern occurs is measurable. -/
theorem measurableSet_pat {m : MeasurableSpace X} {t : Finset ι}
    (h : ∀ ζ ∈ t, MeasurableSet (B ζ)) (s : Finset ι) : MeasurableSet (pat B s t) := by
  classical
  have : pat B s t = ⋂ ζ ∈ t, {x | x ∈ B ζ ↔ ζ ∈ s} := by
    ext x
    simp [pat]
  rw [this]
  refine Finset.measurableSet_biInter t fun ζ hζ ↦ ?_
  by_cases hs : ζ ∈ s
  · simpa [hs] using h ζ hζ
  · simpa only [hs, iff_false] using! (h ζ hζ).compl

/-- Two distinct patterns on the same indices cannot both occur. -/
theorem pat_disjoint {s s' t : Finset ι} (hs : s ⊆ t) (hs' : s' ⊆ t) (h : s ≠ s') :
    Disjoint (pat B s t) (pat B s' t) := by
  refine Set.disjoint_left.mpr fun x hx hx' ↦ h (Finset.ext fun ζ ↦ ?_)
  exact ⟨fun hζ ↦ (hx' ζ (hs hζ)).mp ((hx ζ (hs hζ)).mpr hζ),
    fun hζ ↦ (hx ζ (hs' hζ)).mp ((hx' ζ (hs' hζ)).mpr hζ)⟩

open Classical in
/-- Each point has a trace. -/
theorem mem_pat_filter (x : X) (t : Finset ι) : x ∈ pat B (t.filter fun ζ ↦ x ∈ B ζ) t :=
  fun ζ hζ ↦ by simp [hζ]

open Classical in
/-- A point in a pattern determines its exact set of positive indices. -/
theorem eq_filter {x : X} {s t : Finset ι} (hs : s ⊆ t) (hx : x ∈ pat B s t) :
    s = t.filter fun ζ ↦ x ∈ B ζ := by
  ext ζ
  rw [Finset.mem_filter]
  exact ⟨fun h ↦ ⟨hs h, (hx ζ (hs h)).mpr h⟩, fun h ↦ (hx ζ h.1).mp h.2⟩

variable [DecidableEq ι]

/-- A pattern is the disjoint union of the patterns on a larger set which extend it. -/
theorem pat_eq_biUnion {s t t' : Finset ι} (hs : s ⊆ t) (h : t ⊆ t') :
    pat B s t = ⋃ s' ∈ t'.powerset.filter (fun s' ↦ s' ∩ t = s), pat B s' t' := by
  classical
  ext x
  simp only [Set.mem_iUnion, Finset.mem_filter, Finset.mem_powerset, exists_prop]
  constructor
  · intro hx
    refine ⟨_, ⟨Finset.filter_subset (fun ζ ↦ x ∈ B ζ) t', ?_⟩, mem_pat_filter x t'⟩
    ext ζ
    simp only [Finset.mem_inter, Finset.mem_filter]
    exact ⟨fun ⟨h1, h2⟩ ↦ (hx ζ h2).mp h1.2, fun h1 ↦ ⟨⟨h (hs h1), (hx ζ (hs h1)).mpr h1⟩, hs h1⟩⟩
  · rintro ⟨s', ⟨-, rfl⟩, hx⟩ ζ hζ
    rw [hx ζ (h hζ), Finset.mem_inter]
    exact ⟨fun h ↦ ⟨h, hζ⟩, fun h ↦ h.1⟩

end Pattern

section Density

variable [DecidableEq ι] {f : Finset ι → Finset ι → X → ℝ}

/-- The densities of the extensions of a pattern to a larger set add up to its density. -/
theorem IsPatternDensity.sum (hf : IsPatternDensity μ mS f) {s t t' : Finset ι} (hs : s ⊆ t)
    (h : t ⊆ t') : ∀ᵐ x ∂μ, f s t x =
      ∑ s' ∈ t'.powerset.filter (fun s' ↦ s' ∩ t = s), f s' t' x := by
  obtain ⟨d, hd, rfl⟩ : ∃ d, Disjoint t d ∧ t ∪ d = t' :=
    ⟨t' \ t, Finset.disjoint_sdiff, Finset.union_sdiff_of_subset h⟩
  clear h
  simp_rw [Finset.sum_filter]
  induction d using Finset.induction_on with
  | empty =>
    refine .of_forall fun x ↦ ?_
    rw [Finset.union_empty, ← Finset.sum_filter, Finset.sum_eq_single s]
    · intro s' hs' hne
      obtain ⟨h1, h2⟩ := Finset.mem_filter.mp hs'
      exact (hne (by rwa [Finset.inter_eq_left.mpr (Finset.mem_powerset.mp h1)] at h2)).elim
    · exact fun h ↦ (h (Finset.mem_filter.mpr
        ⟨Finset.mem_powerset.mpr hs, Finset.inter_eq_left.mpr hs⟩)).elim
  | insert ξ d hξ ih =>
    rw [Finset.disjoint_insert_right] at hd
    have hξ' : ξ ∉ t ∪ d := by simp [hξ, hd.1]
    have h2 : ∀ᵐ x ∂μ, ∀ s' ∈ (t ∪ d).powerset, f s' (t ∪ d) x =
        f (insert ξ s') (insert ξ (t ∪ d)) x + f s' (insert ξ (t ∪ d)) x :=
      (ae_ball_iff (Finset.countable_toSet _)).mpr fun s' hs' ↦
        hf.split _ s' (Finset.mem_powerset.mp hs') ξ hξ'
    filter_upwards [ih hd.2, h2] with x h1 h2
    rw [Finset.union_insert, Finset.sum_powerset_insert hξ', h1, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun s' hs' ↦ ?_
    rw [Finset.insert_inter_of_notMem hd.1, h2 s' hs']
    split_ifs <;> ring

end Density

section Step

variable [DecidableEq ι] {f : Finset ι → Finset ι → X → ℝ} {B : ι → Set X}

/-- The quotient of the densities of a pattern with a new index and of the pattern. -/
@[expose] noncomputable def quo (f : Finset ι → Finset ι → X → ℝ) (ξ : ι) (s t : Finset ι)
    (x : X) : ℝ := min 1 (f (insert ξ s) (insert ξ t) x / f s t x)

/-- The conditional quotient is nonnegative. -/
theorem quo_nonneg (hf : IsPatternDensity μ mS f) (ξ : ι) (s t : Finset ι) (x : X) :
    0 ≤ quo f ξ s t x :=
  le_min zero_le_one (div_nonneg (hf.nonneg _ _ _) (hf.nonneg _ _ _))

/-- The conditional quotient is measurable in the conditioning σ-algebra. -/
theorem measurable_quo (hf : IsPatternDensity μ mS f) (ξ : ι) (s t : Finset ι) :
    Measurable[mS] (quo f ξ s t) :=
  measurable_const.min ((hf.meas _ _).div (hf.meas _ _))

/-- Weighting the quotient by its pattern density recovers the extended density. -/
theorem quo_mul (hf : IsPatternDensity μ mS f) {ξ : ι} {s t : Finset ι} (hs : s ⊆ t)
    (hξ : ξ ∉ t) : ∀ᵐ x ∂μ, quo f ξ s t x * f s t x = f (insert ξ s) (insert ξ t) x := by
  filter_upwards [hf.split t s hs ξ hξ] with x h
  have h1 := hf.nonneg (insert ξ s) (insert ξ t) x
  have h2 := hf.nonneg s (insert ξ t) x
  rcases (hf.nonneg s t x).eq_or_lt with h0 | h0
  · rw [← h0, mul_zero]
    linarith
  · rw [quo, min_eq_right ((div_le_one h0).mpr (by linarith)), div_mul_cancel₀ _ h0.ne']

/-- The quotient belonging to the trace of a point on a finite set. -/
noncomputable def traceQuo (f : Finset ι → Finset ι → X → ℝ) (B : ι → Set X) (ξ : ι)
    (t : Finset ι) (x : X) : ℝ := ∑ s ∈ t.powerset, (pat B s t).indicator (quo f ξ s t) x

/-- On each pattern the trace quotient agrees with that pattern’s quotient. -/
theorem traceQuo_eq {ξ : ι} {s t : Finset ι} (hs : s ⊆ t) {x : X} (hx : x ∈ pat B s t) :
    traceQuo f B ξ t x = quo f ξ s t x := by
  rw [traceQuo, Finset.sum_eq_single s, Set.indicator_of_mem hx]
  · exact fun s' hs' hne ↦ Set.indicator_of_notMem
      (fun h ↦ (pat_disjoint (Finset.mem_powerset.mp hs') hs hne).le_bot ⟨h, hx⟩) _
  · exact fun h ↦ (h (Finset.mem_powerset.mpr hs)).elim

/-- The trace quotient takes values in the unit interval. -/
theorem traceQuo_mem (hf : IsPatternDensity μ mS f) (ξ : ι) (t : Finset ι) (x : X) :
    0 ≤ traceQuo f B ξ t x ∧ traceQuo f B ξ t x ≤ 1 := by
  classical
  rw [traceQuo_eq (Finset.filter_subset _ _) (mem_pat_filter x t)]
  exact ⟨quo_nonneg hf _ _ _ _, min_le_left _ _⟩

variable [IsProbabilityMeasure μ]

/-- The law of a pattern extends to integrals of functions. -/
theorem Law.setIntegral (hm : mS ≤ m0) (hf : IsPatternDensity μ mS f) {t : Finset ι}
    (h : Law μ mS B f t) (hB : ∀ ζ ∈ t, MeasurableSet (B ζ)) {s : Finset ι} (hs : s ⊆ t)
    {q : X → ℝ} (hq : Measurable[mS] q) (h0 : ∀ x, 0 ≤ q x) (h1 : ∀ x, q x ≤ 1) {C : Set X}
    (hC : MeasurableSet[mS] C) :
    ∫ x in C ∩ pat B s t, q x ∂μ = ∫ x in C, q x * f s t x ∂μ := by
  have hp : MeasurableSet (pat B s t) := measurableSet_pat hB s
  have hqb : ∀ᵐ x ∂μ, ‖q x‖ ≤ 1 := .of_forall fun x ↦ by
    rw [Real.norm_eq_abs, abs_of_nonneg (h0 x)]
    exact h1 x
  have hi : Integrable ((pat B s t).indicator fun _ ↦ (1 : ℝ)) μ :=
    (integrable_const _).indicator hp
  have hfi : Integrable (f s t) μ :=
    .of_bound ((hf.meas s t).mono hm le_rfl).aestronglyMeasurable 1 (.of_forall fun x ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (hf.nonneg s t x)]
      exact hf.le_one s t x)
  have hc : f s t =ᵐ[μ] μ[(pat B s t).indicator fun _ ↦ (1 : ℝ) | mS] := by
    refine ae_eq_condExp_of_forall_setIntegral_eq hm hi (fun _ _ _ ↦ hfi.integrableOn)
      (fun D hD _ ↦ ?_) (hf.meas s t).aestronglyMeasurable
    rw [← h s hs D hD, setIntegral_indicator hp]
    simp
  have hqi : Integrable (q * (pat B s t).indicator fun _ ↦ (1 : ℝ)) μ :=
    hi.bdd_mul (hq.mono hm le_rfl).aestronglyMeasurable hqb
  have hpull := condExp_mul_of_aestronglyMeasurable_left (m := mS)
    hq.aestronglyMeasurable hqi hi
  calc _ = ∫ x in C, (q * (pat B s t).indicator fun _ ↦ (1 : ℝ)) x ∂μ := by
        rw [← setIntegral_indicator hp]
        refine integral_congr_ae (.of_forall fun x ↦ ?_)
        by_cases hx : x ∈ pat B s t <;> simp [hx]
    _ = ∫ x in C, (μ[q * (pat B s t).indicator fun _ ↦ (1 : ℝ) | mS]) x ∂μ :=
        (setIntegral_condExp hm hqi hC).symm
    _ = _ := by
        refine integral_congr_ae (ae_restrict_of_ae ?_)
        filter_upwards [hpull, hc] with x h1 h2
        rw [h1, Pi.mul_apply, h2]

/-- The integral of the quotient over a pattern. -/
theorem setIntegral_traceQuo (hm : mS ≤ m0) (hf : IsPatternDensity μ mS f) {t t' : Finset ι}
    (h : Law μ mS B f t') (hB : ∀ ζ ∈ t', MeasurableSet (B ζ)) (ht : t ⊆ t') {ξ : ι}
    (hξ : ξ ∉ t') {s : Finset ι} (hs : s ⊆ t) {C : Set X} (hC : MeasurableSet[mS] C) :
    ∫ x in C ∩ pat B s t, traceQuo f B ξ t' x ∂μ =
      ∫ x in C, f (insert ξ s) (insert ξ t) x ∂μ := by
  have hfi (s t : Finset ι) : Integrable (f s t) μ :=
    .of_bound ((hf.meas s t).mono hm le_rfl).aestronglyMeasurable 1 (.of_forall fun x ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (hf.nonneg s t x)]
      exact hf.le_one s t x)
  have hqi (s : Finset ι) : Integrable (quo f ξ s t') μ :=
    .of_bound ((measurable_quo hf ξ s t').mono hm le_rfl).aestronglyMeasurable 1
      (.of_forall fun x ↦ by
        rw [Real.norm_eq_abs, abs_of_nonneg (quo_nonneg hf ξ s t' x)]
        exact min_le_left _ _)
  have hpm (s : Finset ι) : MeasurableSet (C ∩ pat B s t') :=
    (hm _ hC).inter (measurableSet_pat hB s)
  set S := t'.powerset.filter fun s' ↦ s' ∩ t = s
  have hS {s' : Finset ι} (h : s' ∈ S) : s' ⊆ t' :=
    Finset.mem_powerset.mp (Finset.mem_filter.mp h).1
  have hcongr {s' : Finset ι} (h : s' ⊆ t') : Set.EqOn (traceQuo f B ξ t') (quo f ξ s' t')
    (C ∩ pat B s' t') := fun x hx ↦ traceQuo_eq h hx.2
  rw [pat_eq_biUnion hs ht, Set.inter_iUnion₂, integral_biUnion_finset _ (fun s' _ ↦ hpm s')
    (fun s₁ h1 s₂ h2 hne ↦ ((pat_disjoint (hS h1) (hS h2) hne).mono Set.inter_subset_right
      Set.inter_subset_right)) fun s' hs' ↦ ((hqi s').integrableOn).congr_fun
        (hcongr (hS hs')).symm (hpm s')]
  have hsplit := hf.sum (μ := μ) (Finset.insert_subset_insert ξ hs)
    (Finset.insert_subset_insert ξ ht)
  calc _ = ∑ s' ∈ S, ∫ x in C, f (insert ξ s') (insert ξ t') x ∂μ := by
        refine Finset.sum_congr rfl fun s' hs' ↦ ?_
        rw [setIntegral_congr_fun (hpm s') (hcongr (hS hs')), h.setIntegral hm hf hB (hS hs')
          (measurable_quo hf ξ s' t') (quo_nonneg hf ξ s' t') (fun _ ↦ min_le_left _ _) hC]
        exact integral_congr_ae (ae_restrict_of_ae (quo_mul hf (hS hs') hξ))
    _ = ∫ x in C, ∑ s' ∈ S, f (insert ξ s') (insert ξ t') x ∂μ :=
        (integral_finsetSum _ fun s' _ ↦ (hfi _ _).integrableOn).symm
    _ = _ := by
        refine integral_congr_ae (ae_restrict_of_ae ?_)
        filter_upwards [hsplit] with x hx
        rw [hx]
        simp only [S, Finset.sum_filter]
        rw [Finset.sum_powerset_insert hξ]
        have hs0 (s' : Finset ι) (h : s' ∈ t'.powerset) : ¬ s' ∩ insert ξ t = insert ξ s := by
          intro h'
          have := h' ▸ Finset.mem_insert_self ξ s
          exact hξ (Finset.mem_powerset.mp h (Finset.mem_inter.mp this).1)
        rw [Finset.sum_eq_zero fun s' h ↦ ite_eq_right (hs0 s' h), zero_add]
        refine Finset.sum_congr rfl fun s' h' ↦ ?_
        have h1 : insert ξ s' ∩ insert ξ t = insert ξ (s' ∩ t) := by
          rw [Finset.insert_inter_distrib]
        have h2 : insert ξ (s' ∩ t) = insert ξ s ↔ s' ∩ t = s := by
          refine ⟨fun h ↦ ?_, fun h ↦ by rw [h]⟩
          have hn : ξ ∉ s' ∩ t := fun h ↦ hξ (ht (Finset.mem_inter.mp h).2)
          rw [← Finset.erase_insert hn, h, Finset.erase_insert fun h ↦ hξ (ht (hs h))]
        simp only [h1, h2]

omit [DecidableEq ι] in
/-- An event which depends on a `σ`-algebra and finitely many events agrees on each pattern with an
event of the `σ`-algebra. -/
private theorem exists_trace {t : Finset ι} {D : Set X}
    (hD : MeasurableSet[mS ⊔ MeasurableSpace.generateFrom (B '' t)] D) :
    ∃ c : Finset ι → Set X, (∀ s, MeasurableSet[mS] (c s)) ∧
      ∀ s ⊆ t, D ∩ pat B s t = c s ∩ pat B s t := by
  classical
  let m' : MeasurableSpace X :=
    { MeasurableSet' := fun D ↦ ∃ c : Finset ι → Set X, (∀ s, MeasurableSet[mS] (c s)) ∧
        ∀ s ⊆ t, D ∩ pat B s t = c s ∩ pat B s t
      measurableSet_empty := ⟨fun _ ↦ ∅, fun _ ↦ .empty, fun _ _ ↦ by simp⟩
      measurableSet_compl := fun D ⟨c, hc, h⟩ ↦ ⟨fun s ↦ (c s)ᶜ, fun s ↦ (hc s).compl,
        fun s hs ↦ by
          ext x
          have := congrArg (x ∈ ·) (h s hs)
          simp only [Set.mem_inter_iff, Set.mem_compl_iff, eq_iff_iff] at this ⊢
          tauto⟩
      measurableSet_iUnion := fun D h ↦ by
        choose c hc h using h
        exact ⟨fun s ↦ ⋃ n, c n s, fun s ↦ .iUnion fun n ↦ hc n s, fun s hs ↦ by
          rw [Set.iUnion_inter, Set.iUnion_inter]
          exact Set.iUnion_congr fun n ↦ h n s hs⟩ }
  refine (show mS ⊔ MeasurableSpace.generateFrom (B '' t) ≤ m' by
    refine sup_le (fun C hC ↦ ⟨fun _ ↦ C, fun _ ↦ hC, fun _ _ ↦ rfl⟩)
      (MeasurableSpace.generateFrom_le ?_)
    rintro _ ⟨ζ, hζ, rfl⟩
    refine ⟨fun s ↦ if ζ ∈ s then Set.univ else ∅, fun s ↦ ?_, fun s _ ↦ ?_⟩
    · by_cases hs : ζ ∈ s
      · simp only [hs, ite_true]
        exact @MeasurableSet.univ _ mS
      · simp only [hs, ite_false]
        exact @MeasurableSet.empty _ mS
    · ext x
      by_cases hs : ζ ∈ s
      · simp only [hs, ite_true, Set.mem_inter_iff, Set.mem_univ, true_and, and_iff_right_iff_imp]
        exact fun hx ↦ (hx ζ hζ).mpr hs
      · simp only [hs, ite_false, Set.mem_inter_iff, Set.mem_empty_iff_false, false_and, iff_false,
          not_and]
        exact fun h hx ↦ hs ((hx ζ hζ).mp h)) D hD

omit [DecidableEq ι] [IsProbabilityMeasure μ] in
/-- Functions with equal integrals over patterns have equal integrals over all events which depend
on the `σ`-algebra and finitely many of the given events. -/
private theorem setIntegral_eq_of_pat (hm : mS ≤ m0) {t : Finset ι}
    (hB : ∀ ζ ∈ t, MeasurableSet (B ζ)) {u v : X → ℝ} (hu : Integrable u μ) (hv : Integrable v μ)
    (h : ∀ s ⊆ t, ∀ C, MeasurableSet[mS] C →
      ∫ x in C ∩ pat B s t, u x ∂μ = ∫ x in C ∩ pat B s t, v x ∂μ) {D : Set X}
    (hD : MeasurableSet[mS ⊔ MeasurableSpace.generateFrom (B '' t)] D) :
    ∫ x in D, u x ∂μ = ∫ x in D, v x ∂μ := by
  classical
  obtain ⟨c, hc, hcD⟩ := exists_trace hD
  have hpm (s : Finset ι) : MeasurableSet (c s ∩ pat B s t) :=
    (hm _ (hc s)).inter (measurableSet_pat hB s)
  have hDU : D = ⋃ s ∈ t.powerset, c s ∩ pat B s t := by
    ext x
    simp only [Set.mem_iUnion, exists_prop, Finset.mem_powerset]
    constructor
    · intro hx
      have hsub : t.filter (x ∈ B ·) ⊆ t := Finset.filter_subset _ _
      refine ⟨_, hsub, ?_⟩
      rw [← hcD _ hsub]
      exact ⟨hx, mem_pat_filter x t⟩
    · rintro ⟨s, hs, hx⟩
      exact ((hcD s hs).symm.subset hx).1
  have hdis : (t.powerset : Set (Finset ι)).Pairwise
      (Function.onFun Disjoint fun s ↦ c s ∩ pat B s t) := fun s h1 s' h2 hne ↦
    (pat_disjoint (Finset.mem_powerset.mp h1) (Finset.mem_powerset.mp h2) hne).mono
      Set.inter_subset_right Set.inter_subset_right
  rw [hDU, integral_biUnion_finset _ (fun s _ ↦ hpm s) hdis fun _ _ ↦ hu.integrableOn,
    integral_biUnion_finset _ (fun s _ ↦ hpm s) hdis fun _ _ ↦ hv.integrableOn]
  exact Finset.sum_congr rfl fun s hs ↦ h s (Finset.mem_powerset.mp hs) _ (hc s)

/-- The quotients along an increasing sequence of finite sets converge almost everywhere, and the
integrals of the limit over the patterns are those of the densities. -/
theorem setIntegral_limsup (hm : mS ≤ m0) (hf : IsPatternDensity μ mS f) {F : ℕ → Finset ι}
    (hF : Monotone F) (h : ∀ n, Law μ mS B f (F n)) (hB : ∀ n, ∀ ζ ∈ F n, MeasurableSet (B ζ))
    {ξ : ι} (hξ : ∀ n, ξ ∉ F n) {n : ℕ} {s t : Finset ι} (hs : s ⊆ t) (ht : t ⊆ F n) {C : Set X}
    (hC : MeasurableSet[mS] C) :
    ∫ x in C ∩ pat B s t, limsup (fun n ↦ traceQuo f B ξ (F n) x) atTop ∂μ =
      ∫ x in C, f (insert ξ s) (insert ξ t) x ∂μ := by
  have hgen (n : ℕ) : mS ⊔ MeasurableSpace.generateFrom (B '' F n) ≤ m0 :=
    sup_le hm (MeasurableSpace.generateFrom_le fun _ ⟨ζ, hζ, h⟩ ↦ h ▸ hB n ζ hζ)
  let 𝓖 : Filtration ℕ m0 :=
    { seq := fun n ↦ mS ⊔ MeasurableSpace.generateFrom (B '' F n)
      mono' := fun a b hab ↦ sup_le_sup_left (MeasurableSpace.generateFrom_mono
        (Set.image_mono (Finset.coe_subset.mpr (hF hab)))) _
      le' := hgen }
  have hmeas (n : ℕ) : Measurable[𝓖 n] (traceQuo f B ξ (F n)) := by
    have hle : mS ≤ 𝓖 n := le_sup_left
    refine Finset.measurable_fun_sum _ fun s _ ↦ ?_
    refine ((measurable_quo hf ξ s (F n)).mono hle le_rfl).indicator ?_
    exact measurableSet_pat (fun ζ hζ ↦ (le_sup_right : _ ≤ 𝓖 n) _
      (MeasurableSpace.measurableSet_generateFrom ⟨ζ, hζ, rfl⟩)) s
  have hbd (n : ℕ) (x : X) : ‖traceQuo f B ξ (F n) x‖ ≤ 1 := by
    obtain ⟨h0, h1⟩ := traceQuo_mem (B := B) hf ξ (F n) x
    rwa [Real.norm_eq_abs, abs_of_nonneg h0]
  have hint (n : ℕ) : Integrable (traceQuo f B ξ (F n)) μ :=
    .of_bound ((hmeas n).mono (hgen n) le_rfl).aestronglyMeasurable 1 (.of_forall (hbd n))
  have hmart : Martingale (fun n ↦ traceQuo f B ξ (F n)) 𝓖 μ :=
    martingale_of_setIntegral_eq_succ (fun n ↦ (hmeas n).stronglyMeasurable) hint
      fun n D hD ↦ setIntegral_eq_of_pat hm (hB n) (hint n) (hint (n + 1))
        (fun s hs C hC ↦ by
          rw [setIntegral_traceQuo hm hf (h n) (hB n) subset_rfl (hξ n) hs hC,
            setIntegral_traceQuo hm hf (h (n + 1)) (hB (n + 1)) (hF n.le_succ) (hξ _) hs hC]) hD
  have hlim : ∀ᵐ x ∂μ, Tendsto (fun n ↦ traceQuo f B ξ (F n) x) atTop
      (𝓝 (limsup (fun n ↦ traceQuo f B ξ (F n) x) atTop)) := by
    filter_upwards [hmart.submartingale.exists_ae_tendsto_of_bdd
      ((iSup_le fun n ↦ eLpNorm_le_of_ae_bound (C := 1) (hint n).aestronglyMeasurable
        (.of_forall (hbd n))).trans_lt (by simp))] with x ⟨c, hc⟩
    rwa [hc.limsup_eq]
  refine tendsto_nhds_unique (tendsto_integral_of_dominated_convergence (fun _ ↦ 1)
    (fun n ↦ (hint n).aestronglyMeasurable.restrict) (integrable_const _)
    (fun n ↦ .of_forall (hbd n)) (ae_restrict_of_ae hlim))
    (tendsto_const_nhds.congr' ((eventually_ge_atTop n).mono fun k hk ↦ ?_))
  exact (setIntegral_traceQuo hm hf (h k) (hB k) (ht.trans (hF hk)) (hξ k) hs hC).symm

end Step

section Law

variable [LinearOrder ι] [WellFoundedLT ι] {f : Finset ι → Finset ι → X → ℝ} {B : ι → Set X}
  [IsProbabilityMeasure μ] {F : ι → ℕ → Finset ι} {mp : ι → MeasurableSpace X}
  {d : ι → ℕ → ℕ → Set X}

open Classical in
/-- **The law of the sample.** Let the events `B ξ` be chosen by random thresholds from densities
which add up like conditional probabilities. Then the densities are the conditional probabilities of
the patterns of the events. -/
theorem law_of_threshold (hmS : mS ≤ m0) (hf : IsPatternDensity μ mS f)
    (hF : ∀ ξ, Monotone (F ξ))
    (hFlt : ∀ ξ ζ, ζ < ξ ↔ ∃ n, ζ ∈ F ξ n) (hmp : ∀ ξ, mS ≤ mp ξ) (hm : ∀ ξ, mp ξ ≤ m0)
    (hd : ∀ ξ, IsScale μ (mp ξ) (d ξ)) (hB : ∀ ξ, ∀ ζ < ξ, MeasurableSet[mp ξ] (B ζ))
    (hBm : ∀ ξ, MeasurableSet (B ξ))
    (h2 : ∀ ξ, ∀ᵐ x ∂μ, ∀ m i, x ∈ d ξ m i → (∃ᶠ n in atTop,
      dya m i * f ((F ξ n).filter (x ∈ B ·)) (F ξ n) x <
        f (insert ξ ((F ξ n).filter (x ∈ B ·))) (insert ξ (F ξ n)) x) → x ∈ B ξ)
    (h3 : ∀ ξ, ∀ᵐ x ∂μ, x ∈ B ξ → ∃ m i, x ∈ d ξ m i ∧ ∃ᶠ n in atTop,
      dya m i * f ((F ξ n).filter (x ∈ B ·)) (F ξ n) x ≤
        f (insert ξ ((F ξ n).filter (x ∈ B ·))) (insert ξ (F ξ n)) x) (t : Finset ι) :
    Law μ mS B f t := by
  have hemp : Law μ mS B f ∅ := by
    intro s hs C _
    obtain rfl := Finset.subset_empty.mp hs
    have : pat B ∅ ∅ = Set.univ := Set.eq_univ_of_forall fun x ζ hζ ↦ by simp at hζ
    rw [this, Set.inter_univ, integral_congr_ae (ae_restrict_of_ae hf.empty)]
    simp
  suffices H : ∀ ξ, ∀ t : Finset ι, (∀ ζ ∈ t, ζ ≤ ξ) → Law μ mS B f t by
    rcases t.eq_empty_or_nonempty with rfl | ht
    · exact hemp
    · exact H (t.max' ht) t fun ζ hζ ↦ t.le_max' ζ hζ
  intro ξ
  induction ξ using WellFoundedLT.induction with
  | ind ξ ih =>
  -- the law below `ξ`
  have hlt (t : Finset ι) (ht : ∀ ζ ∈ t, ζ < ξ) : Law μ mS B f t := by
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact hemp
    · exact ih _ (ht _ (t.max'_mem hne)) t fun ζ hζ ↦ t.le_max' ζ hζ
  have hFξ (n : ℕ) (ζ : ι) (h : ζ ∈ F ξ n) : ζ < ξ := (hFlt ξ ζ).mpr ⟨n, h⟩
  have hξF (n : ℕ) : ξ ∉ F ξ n := fun h ↦ (hFξ n ξ h).false
  have hLF (n : ℕ) : Law μ mS B f (F ξ n) := hlt _ (hFξ n)
  let g (x : X) := limsup (fun n ↦ traceQuo f B ξ (F ξ n) x) atTop
  have hbdd (x : X) : IsBoundedUnder (· ≤ ·) atTop fun n ↦ traceQuo f B ξ (F ξ n) x :=
    isBoundedUnder_of ⟨1, fun n ↦ (traceQuo_mem hf ξ _ x).2⟩
  have hcob (x : X) : IsCoboundedUnder (· ≤ ·) atTop fun n ↦ traceQuo f B ξ (F ξ n) x :=
    (isBoundedUnder_of ⟨0, fun n ↦ (traceQuo_mem hf ξ _ x).1⟩).isCoboundedUnder_flip
  have hgm : Measurable[mp ξ] g := by
    refine Measurable.limsup fun n ↦ Finset.measurable_fun_sum _ fun s _ ↦ ?_
    exact ((measurable_quo hf ξ s _).mono (hmp ξ) le_rfl).indicator
      (measurableSet_pat (fun ζ hζ ↦ hB ξ ζ (hFξ n ζ hζ)) s)
  have hg0 (x : X) : 0 ≤ g x := le_limsup_of_frequently_le
    (.of_forall fun n ↦ (traceQuo_mem hf ξ _ x).1) (hbdd x)
  have hg1 (x : X) : g x ≤ 1 := limsup_le_of_le (hcob x)
    (.of_forall fun n ↦ (traceQuo_mem hf ξ _ x).2)
  -- the density of the trace of almost every point is positive
  have hpos : ∀ᵐ x ∂μ, ∀ n, 0 < f ((F ξ n).filter (x ∈ B ·)) (F ξ n) x := by
    refine ae_all_iff.mpr fun n ↦ ?_
    have : ∀ᵐ x ∂μ, ∀ s ∈ (F ξ n).powerset, x ∈ pat B s (F ξ n) → f s (F ξ n) x ≠ 0 := by
      refine (ae_ball_iff (Finset.countable_toSet _)).mpr fun s hs ↦ ?_
      have hN : MeasurableSet[mS] {x | f s (F ξ n) x = 0} := hf.meas s _ (measurableSet_singleton 0)
      have h0 := hLF n s (Finset.mem_powerset.mp hs) _ hN
      rw [setIntegral_congr_fun (hmS _ hN) (g := fun _ ↦ 0) fun x hx ↦ hx, integral_zero,
        measureReal_eq_zero_iff] at h0
      filter_upwards [measure_eq_zero_iff_ae_notMem.mp h0] with x hx hxs h using hx ⟨h, hxs⟩
    filter_upwards [this] with x hx
    exact (hf.nonneg _ _ _).lt_of_ne' (hx _ (Finset.mem_powerset.mpr (Finset.filter_subset _ _))
      (mem_pat_filter x _))
  have htq (n : ℕ) (x : X) : traceQuo f B ξ (F ξ n) x =
      quo f ξ ((F ξ n).filter (x ∈ B ·)) (F ξ n) x :=
    traceQuo_eq (Finset.filter_subset _ _) (mem_pat_filter x _)
  -- the law with `ξ` in the pattern
  have key (t : Finset ι) (ht : ∀ ζ ∈ t, ζ < ξ) (s : Finset ι) (hs : s ⊆ t) (C : Set X)
      (hC : MeasurableSet[mS] C) : μ.real (C ∩ pat B s t ∩ B ξ) =
        ∫ x in C, f (insert ξ s) (insert ξ t) x ∂μ := by
    obtain ⟨n, hn⟩ : ∃ n, t ⊆ F ξ n := by
      choose! k hk using fun ζ (hζ : ζ ∈ t) ↦ (hFlt ξ ζ).mp (ht ζ hζ)
      exact ⟨t.sup k, fun ζ hζ ↦ hF ξ (Finset.le_sup hζ) (hk ζ hζ)⟩
    rw [← setIntegral_limsup hmS hf (hF ξ) hLF (fun n ζ _ ↦ hBm ζ) hξF hs hn hC]
    refine (hd ξ).measureReal_inter (hm ξ) hgm hg0 hg1 (hBm ξ) ((hmp ξ _ hC).inter
      (measurableSet_pat (fun ζ hζ ↦ hB ξ ζ (ht ζ hζ)) s)) ?_ ?_
    · filter_upwards [h2 ξ, hpos] with x h2 hpos _ m i hxd hlt
      refine h2 m i hxd ((frequently_lt_of_lt_limsup (hcob x) hlt).mono fun n hn ↦ ?_)
      rw [htq, quo, lt_min_iff] at hn
      exact (lt_div_iff₀ (hpos n)).mp hn.2
    · have hle : ∀ᵐ x ∂μ, ∀ n, ∀ s ∈ (F ξ n).powerset,
          f (insert ξ s) (insert ξ (F ξ n)) x ≤ f s (F ξ n) x := by
        refine ae_all_iff.mpr fun n ↦ (ae_ball_iff (Finset.countable_toSet _)).mpr fun s hs ↦ ?_
        filter_upwards [hf.split _ s (Finset.mem_powerset.mp hs) ξ (hξF n)] with x hx
        have := hf.nonneg s (insert ξ (F ξ n)) x
        linarith
      filter_upwards [h3 ξ, hpos, hle] with x h3 hpos hle _ hx
      obtain ⟨m, i, hxd, h⟩ := h3 hx
      refine ⟨m, i, hxd, le_limsup_of_frequently_le (h.mono fun n hn ↦ ?_) (hbdd x)⟩
      have h1 := hle n _ (Finset.mem_powerset.mpr (Finset.filter_subset (x ∈ B ·) _))
      rw [htq, quo]
      exact le_min (le_of_mul_le_mul_right (by linarith) (hpos n)) ((le_div_iff₀ (hpos n)).mpr hn)
  intro t ht s hs C hC
  by_cases hξt : ξ ∈ t
  · have ht' (ζ : ι) (h : ζ ∈ t.erase ξ) : ζ < ξ :=
      (ht ζ (Finset.mem_of_mem_erase h)).lt_of_ne (Finset.ne_of_mem_erase h)
    have hti : insert ξ (t.erase ξ) = t := Finset.insert_erase hξt
    by_cases hξs : ξ ∈ s
    · have hsi : insert ξ (s.erase ξ) = s := Finset.insert_erase hξs
      have := key _ ht' _ (Finset.erase_subset_erase ξ hs) C hC
      rw [hti, hsi] at this
      rw [← this, Set.inter_assoc]
      congr 2
      ext x
      simp only [pat, Set.mem_ofPred, Set.mem_inter_iff, Finset.mem_erase, and_imp]
      refine ⟨fun h ↦ ⟨fun ζ h1 h2 ↦ by simp [h ζ h2, h1], (h ξ hξt).mpr hξs⟩, fun h ζ hζ ↦ ?_⟩
      by_cases h1 : ζ = ξ
      · subst h1
        simp [h.2, hξs]
      · simp [h.1 ζ h1 hζ, h1]
    · have hs' : s ⊆ t.erase ξ := Finset.subset_erase.mpr ⟨hs, hξs⟩
      have h1 := key _ ht' s hs' C hC
      have h2 := hlt _ ht' s hs' C hC
      have hpm : MeasurableSet (C ∩ pat B s (t.erase ξ)) :=
        (hmS _ hC).inter (measurableSet_pat (fun ζ _ ↦ hBm ζ) s)
      have h3 := measureReal_sdiff_add_inter (μ := μ) (s := C ∩ pat B s (t.erase ξ)) (hBm ξ)
      have h4 : C ∩ pat B s t = (C ∩ pat B s (t.erase ξ)) \ B ξ := by
        rw [Set.inter_sdiff_assoc]
        congr 1
        ext x
        simp only [pat, Set.mem_ofPred, Set.mem_sdiff, Finset.mem_erase, and_imp]
        refine ⟨fun h ↦ ⟨fun ζ _ h2 ↦ h ζ h2, fun hx ↦ hξs ((h ξ hξt).mp hx)⟩, fun h ζ hζ ↦ ?_⟩
        by_cases h1 : ζ = ξ
        · subst h1
          simp [h.2, hξs]
        · exact h.1 ζ h1 hζ
      have hfi (s t : Finset ι) : IntegrableOn (f s t) C μ :=
        (Integrable.of_bound ((hf.meas s t).mono hmS le_rfl).aestronglyMeasurable 1
          (.of_forall fun x ↦ by
            rw [Real.norm_eq_abs, abs_of_nonneg (hf.nonneg s t x)]
            exact hf.le_one s t x)).integrableOn
      have h5 : ∫ x in C, f s (t.erase ξ) x ∂μ =
          ∫ x in C, f (insert ξ s) t x ∂μ + ∫ x in C, f s t x ∂μ := by
        rw [← integral_add (hfi _ _) (hfi _ _)]
        refine integral_congr_ae (ae_restrict_of_ae ?_)
        have := hf.split _ s hs' ξ (Finset.notMem_erase ξ t)
        rwa [hti] at this
      rw [hti] at h1
      rw [h4]
      linarith
  · exact hlt t (fun ζ hζ ↦ (ht ζ hζ).lt_of_ne fun h ↦ hξt (h ▸ hζ)) s hs C hC

end Law

end TopologyByExample.Forcing.Sampling
