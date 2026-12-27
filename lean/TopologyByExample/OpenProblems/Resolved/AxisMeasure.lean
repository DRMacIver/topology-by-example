/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AxisLine
import Mathlib.Dynamics.Ergodic.EmpiricalMeasure
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Homeomorphisms of uniquely arcwise connected continua have fixed points

Let `h` be a homeomorphism without fixed points of a metric continuum in which any two points are
joined by exactly one arc. The space contains a line `φ` on which `h` acts as the unit
translation, and every point `y` has a foot `φ (τ y)` on it, with `τ (h y) = τ y + 1`. The sets
`{y | n ≤ τ y < n + 1}` for integers `n` are analytic, disjoint and cover the space, so they are
Borel. They have equal measure for an invariant probability measure, which is impossible.

The theorem is due to L. Mohler, *The fixed point property for homeomorphisms of 1-arcwise
connected continua*, Proc. Amer. Math. Soc. 52 (1975), 451–456.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter MeasureTheory unitInterval

namespace TopologyByExample.ArcAxis

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The point `y` is `φ t`, or is joined to `φ t` by an arc that meets the line only there. -/
def IsFoot (φ : ℝ → X) (y : X) (t : ℝ) : Prop :=
  y = φ t ∨ ∃ γ : C(I, X), Function.Injective γ ∧ γ 0 = y ∧ γ 1 = φ t ∧
    ∀ s : I, s < 1 → γ s ∉ range φ

theorem IsFoot.map {φ : ℝ → X} {y : X} {t c : ℝ} (g : X ≃ₜ X) (hg : ∀ t, g (φ t) = φ (t + c))
    (h : IsFoot φ y t) : IsFoot φ (g y) (t + c) := by
  rcases h with rfl | ⟨γ, h1, h2, h3, h4⟩
  · exact .inl (hg t)
  · refine .inr ⟨⟨fun s ↦ g (γ s), g.continuous.comp γ.continuous⟩, g.injective.comp h1,
      congrArg g h2, (congrArg g h3).trans (hg t), ?_⟩
    rintro s hs ⟨r, hr⟩
    refine h4 s hs ⟨r - c, g.injective ?_⟩
    rw [hg, sub_add_cancel]
    exact hr

section Hausdorff

variable [T2Space X]

theorem IsFoot.le (hu : UniqueArcs X) {φ : ℝ → X} (hφc : Continuous φ)
    (hφi : Function.Injective φ) {y : X} {t t' : ℝ} (h : IsFoot φ y t) (h' : IsFoot φ y t') :
    t' ≤ t := by
  have hext (γ : C(I, X)) (hγ : Function.Injective γ) :
      InjOn (fun s ↦ γ (projIcc 0 1 zero_le_one s)) (Icc (0 : ℝ) 1) := fun s hs r hr hsr ↦ by
    have h1 := hγ hsr
    rw [projIcc_of_mem _ hs, projIcc_of_mem _ hr] at h1
    exact congrArg Subtype.val h1
  have hoff {γ : C(I, X)} (hγ : ∀ s : I, s < 1 → γ s ∉ range φ) :
      ∀ s ∈ Ico (0 : ℝ) 1, γ (projIcc 0 1 zero_le_one s) ∉ range φ := fun s hs ↦ by
    rw [projIcc_of_mem _ ⟨hs.1, hs.2.le⟩]
    exact hγ _ (Subtype.coe_lt_coe.mp hs.2)
  rcases h with rfl | ⟨γ, h1, h2, h3, h4⟩
  · rcases h' with h' | ⟨γ, h1, h2, h3, h4⟩
    · exact (hφi h').ge
    · exact (h4 0 zero_lt_one ⟨t, h2.symm⟩).elim
  · rcases h' with rfl | ⟨γ', h1', h2', h3', h4'⟩
    · exact (h4 0 zero_lt_one ⟨t', h2.symm⟩).elim
    · refine approach_unique hu hφc hφi (γ.continuous.comp continuous_projIcc) (hext γ h1)
        (γ'.continuous.comp continuous_projIcc) (hext γ' h1') ?_ ?_ ?_ (hoff h4) (hoff h4')
      · simp only [projIcc_left, Function.comp_apply]
        exact h2.trans h2'.symm
      · simp only [projIcc_right, Function.comp_apply]
        exact h3
      · simp only [projIcc_right, Function.comp_apply]
        exact h3'

theorem exists_isFoot [ArcConnectedSpace X] (hu : UniqueArcs X) {h : X ≃ₜ X}
    (hfix : ∀ x, h x ≠ x) {φ : ℝ → X} (hφc : Continuous φ) (hφi : Function.Injective φ)
    (hφ : ∀ t, h (φ t) = φ (t + 1)) (y : X) : ∃ t, IsFoot φ y t := by
  by_cases hy : y ∈ range φ
  · obtain ⟨t, rfl⟩ := hy
    exact ⟨t, .inl rfl⟩
  · obtain ⟨γ, h1, h2, h3, ⟨t, ht⟩, h4⟩ := exists_approach hu hfix hφc hφi hφ hy
    refine ⟨t, .inr ⟨⟨fun s ↦ γ s, h1.comp continuous_subtypeVal⟩, fun s r hsr ↦ ?_, h3, ht.symm,
      fun s hs ↦ h4 s ⟨s.property.1, hs⟩⟩⟩
    exact Subtype.ext (h2 s.property r.property hsr)

end Hausdorff

/-- The points whose foot has parameter in `[n, n + 1)`. -/
def footSet (φ : ℝ → X) (n : ℤ) : Set X := {y | ∃ t, ⌊t⌋ = n ∧ IsFoot φ y t}

section Analytic

variable {M : Type u} [MetricSpace M]

/-- The paths satisfying a closed condition for some parameter in a compact space form a closed
set. -/
theorem isClosed_exists {K : Type*} [TopologicalSpace K] [CompactSpace K]
    {C : Set (C(I, M) × K)} (hC : IsClosed C) : IsClosed {γ : C(I, M) | ∃ k, (γ, k) ∈ C} := by
  have h : {γ : C(I, M) | ∃ k, (γ, k) ∈ C} = Prod.fst '' C := by
    ext γ
    simp only [mem_ofPred_eq, mem_image, Prod.exists, exists_and_right, exists_eq_right]
  rw [h]
  exact isClosedMap_fst_of_compactSpace _ hC

variable [MeasurableSpace C(I, M)] [BorelSpace C(I, M)]

theorem measurableSet_injective : MeasurableSet {γ : C(I, M) | Function.Injective γ} := by
  let K (n : ℕ) : Set (I × I) := {p | 1 / ((n : ℝ) + 1) ≤ dist p.1 p.2}
  have hK (n : ℕ) : CompactSpace (K n) :=
    isCompact_iff_compactSpace.mp (isClosed_le continuous_const continuous_dist).isCompact
  let C (n : ℕ) : Set (C(I, M) × K n) := {q | q.1 q.2.val.1 = q.1 q.2.val.2}
  have h : {γ : C(I, M) | Function.Injective γ} =
      ⋂ n, {γ : C(I, M) | ∃ k, (γ, k) ∈ C n}ᶜ := by
    ext γ
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, not_exists]
    constructor
    · rintro hγ n ⟨⟨s, t⟩, hst⟩ heq
      have h1 : s = t := hγ heq
      have h2 : 1 / ((n : ℝ) + 1) ≤ dist s t := hst
      rw [h1, dist_self] at h2
      exact absurd h2 (not_le.mpr (by positivity))
    · intro hγ s t hst
      by_contra hne
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
      exact hγ n ⟨(s, t), hn.le⟩ hst
  rw [h]
  refine MeasurableSet.iInter fun n ↦ (isClosed_exists (isClosed_eq ?_ ?_)).measurableSet.compl
  · exact continuous_eval.comp
      (continuous_fst.prodMk (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)))
  · exact continuous_eval.comp
      (continuous_fst.prodMk (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)))

theorem measurableSet_avoid {φ : ℝ → M} (hφ : Continuous φ) :
    MeasurableSet {γ : C(I, M) | ∀ s : I, s < 1 → γ s ∉ range φ} := by
  let K (n : ℕ) : Set I := {s | (s : ℝ) ≤ 1 - 1 / ((n : ℝ) + 1)}
  have hK (n : ℕ) : CompactSpace (K n) :=
    isCompact_iff_compactSpace.mp (isClosed_le continuous_subtypeVal continuous_const).isCompact
  let C (n m : ℕ) : Set (C(I, M) × (K n × Icc (-(m : ℝ)) m)) := {q | q.1 q.2.1 = φ q.2.2}
  have h : {γ : C(I, M) | ∀ s : I, s < 1 → γ s ∉ range φ} =
      ⋂ n, ⋂ m, {γ : C(I, M) | ∃ k, (γ, k) ∈ C n m}ᶜ := by
    ext γ
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, not_exists]
    constructor
    · rintro hγ n m ⟨⟨s, hs⟩, t, ht⟩ heq
      refine hγ s (Subtype.coe_lt_coe.mp ?_) ⟨t, Eq.symm heq⟩
      have h1 : (s : ℝ) ≤ 1 - 1 / ((n : ℝ) + 1) := hs
      have h2 : 0 < 1 / ((n : ℝ) + 1) := by positivity
      rw [Icc.coe_one]
      linarith
    · rintro hγ s hs ⟨t, ht⟩
      have hs' : (0 : ℝ) < 1 - s := sub_pos.mpr (Subtype.coe_lt_coe.mpr hs)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hs'
      obtain ⟨m, hm⟩ := exists_nat_ge |t|
      have h1 : (s : ℝ) ≤ 1 - 1 / ((n : ℝ) + 1) := by linarith
      exact hγ n m (⟨s, h1⟩, ⟨t, abs_le.mp hm⟩) ht.symm
  rw [h]
  refine MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun m ↦
    (isClosed_exists (isClosed_eq ?_ ?_)).measurableSet.compl
  · exact continuous_eval.comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)))
  · exact hφ.comp (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))

end Analytic

theorem analyticSet_footSet {M : Type u} [MetricSpace M] [CompactSpace M] {φ : ℝ → M}
    (hφ : Continuous φ) (n : ℤ) : AnalyticSet (footSet φ n) := by
  borelize M
  borelize C(I, M)
  let T : Set (C(I, M) × ℝ) := {q | ⌊q.2⌋ = n ∧ Function.Injective q.1 ∧ q.1 1 = φ q.2 ∧
    ∀ s : I, s < 1 → q.1 s ∉ range φ}
  have hfl : MeasurableSet {t : ℝ | ⌊t⌋ = n} := by
    have : {t : ℝ | ⌊t⌋ = n} = Ico (n : ℝ) (n + 1) := Set.ext fun t ↦ Int.floor_eq_iff
    rw [this]
    exact measurableSet_Ico
  have hT : MeasurableSet T := by
    have hTe : T = Prod.snd ⁻¹' {t : ℝ | ⌊t⌋ = n} ∩
        (Prod.fst ⁻¹' {γ : C(I, M) | Function.Injective γ} ∩
          ({q : C(I, M) × ℝ | q.1 1 = φ q.2} ∩
            Prod.fst ⁻¹' {γ : C(I, M) | ∀ s : I, s < 1 → γ s ∉ range φ})) :=
      Set.ext fun _ ↦ Iff.rfl
    rw [hTe]
    refine (measurable_snd hfl).inter ((measurable_fst measurableSet_injective).inter
      (MeasurableSet.inter ?_ (measurable_fst (measurableSet_avoid hφ))))
    exact (isClosed_eq (continuous_eval.comp (continuous_fst.prodMk continuous_const))
      (hφ.comp continuous_snd)).measurableSet
  have hev : Continuous fun q : C(I, M) × ℝ ↦ q.1 0 :=
    continuous_eval.comp (continuous_fst.prodMk continuous_const)
  have h : footSet φ n = ⋃ b : Bool, bif b then φ '' {t : ℝ | ⌊t⌋ = n} else
      (fun q : C(I, M) × ℝ ↦ q.1 0) '' T := by
    ext y
    simp only [footSet, IsFoot, mem_ofPred_eq, mem_iUnion, Bool.exists_bool, Bool.cond_false,
      Bool.cond_true, mem_image]
    constructor
    · rintro ⟨t, ht, rfl | ⟨γ, h1, h2, h3, h4⟩⟩
      · exact .inr ⟨t, ht, rfl⟩
      · exact .inl ⟨(γ, t), ⟨ht, h1, h3, h4⟩, h2⟩
    · rintro (⟨⟨γ, t⟩, ⟨ht, h1, h3, h4⟩, h2⟩ | ⟨t, ht, rfl⟩)
      · exact ⟨t, ht, .inr ⟨γ, h1, h2, h3, h4⟩⟩
      · exact ⟨t, ht, .inl rfl⟩
  rw [h]
  refine AnalyticSet.iUnion fun b ↦ ?_
  cases b
  · exact hT.analyticSet_image hev.measurable
  · exact hfl.analyticSet_image hφ.measurable

omit [TopologicalSpace X] in
/-- No invariant probability measure exists when the space is the union of disjoint measurable
sets indexed by the integers that are shifted by the map. -/
theorem false_of_shift [MeasurableSpace X] {μ : Measure X} [IsProbabilityMeasure μ] {h : X → X}
    (hμ : MeasurePreserving h μ μ) {B : ℤ → Set X} (hB : ∀ n, MeasurableSet (B n))
    (hd : Pairwise (Function.onFun Disjoint B)) (hU : ⋃ n, B n = univ)
    (hs : ∀ n, h ⁻¹' B (n + 1) = B n) : False := by
  have h1 (n : ℤ) : μ (B (n + 1)) = μ (B n) := by
    rw [← hs n, hμ.measure_preimage (hB _).nullMeasurableSet]
  have h2 (n : ℤ) : μ (B n) = μ (B 0) := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ n ih => rw [h1, ih]
    | pred n ih =>
      rw [← ih, ← h1]
      congr 2
      ring
  have h3 : μ (⋃ n, B n) = ∑' _ : ℤ, μ (B 0) := by
    rw [measure_iUnion hd hB]
    exact tsum_congr h2
  rw [hU, measure_univ] at h3
  by_cases h0 : μ (B 0) = 0
  · rw [h0, tsum_zero] at h3
    exact one_ne_zero h3
  · rw [ENNReal.tsum_const_eq_top_of_ne_zero h0] at h3
    exact ENNReal.one_ne_top h3

/-- A homeomorphism of a compact metric space in which any two points are joined by exactly one
arc has a fixed point. -/
theorem exists_fixedPoint {M : Type u} [MetricSpace M] [CompactSpace M] [Nonempty M]
    [ArcConnectedSpace M] (hu : UniqueArcs M) (h : M ≃ₜ M) : ∃ x, h x = x := by
  by_contra! hfix
  obtain ⟨φ, hφc, hφi, hφ⟩ := exists_line hu h hfix
  borelize M
  obtain ⟨μ, hμ, -, hp⟩ := exists_measurePreserving_probabilityMeasure h.continuous
  have hdis : Pairwise (Function.onFun Disjoint (footSet φ)) := by
    refine fun n m hnm ↦ disjoint_left.mpr ?_
    rintro y ⟨t, rfl, ht⟩ ⟨t', rfl, ht'⟩
    exact hnm (by rw [le_antisymm (ht'.le hu hφc hφi ht) (ht.le hu hφc hφi ht')])
  have hU : ⋃ n, footSet φ n = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨t, ht⟩ := exists_isFoot hu hfix hφc hφi hφ y
    exact mem_iUnion.mpr ⟨⌊t⌋, t, rfl, ht⟩
  have hB (n : ℤ) : MeasurableSet (footSet φ n) := by
    refine (analyticSet_footSet hφc n).measurableSet_of_compl ?_
    have hc : (footSet φ n)ᶜ = ⋃ m : {m : ℤ // m ≠ n}, footSet φ m := by
      ext y
      simp only [mem_compl_iff, mem_iUnion]
      constructor
      · intro hy
        obtain ⟨m, hm⟩ := mem_iUnion.mp (hU.ge (mem_univ y))
        exact ⟨⟨m, fun hmn ↦ hy (hmn ▸ hm)⟩, hm⟩
      · rintro ⟨m, hm⟩ hy
        exact disjoint_left.mp (hdis m.property) hm hy
    rw [hc]
    exact AnalyticSet.iUnion fun m ↦ analyticSet_footSet hφc m
  have hsymm (t : ℝ) : h.symm (φ t) = φ (t + -1) := by
    rw [h.symm_apply_eq, hφ, neg_add_cancel_right]
  refine false_of_shift hμ hB hdis hU fun n ↦ ?_
  ext y
  constructor
  · rintro ⟨t, ht, hf⟩
    have h1 := hf.map h.symm hsymm
    rw [h.symm_apply_apply] at h1
    refine ⟨t + -1, ?_, h1⟩
    rw [← sub_eq_add_neg, Int.floor_sub_one, ht, add_sub_cancel_right]
  · rintro ⟨t, ht, hf⟩
    exact ⟨t + 1, by rw [Int.floor_add_one, ht], hf.map h hφ⟩

end TopologyByExample.ArcAxis

namespace TopologyByExample.OpenProblems.Resolved.UniqueArcHomeos

/-- Every homeomorphism of a uniquely arcwise connected metric continuum has a fixed point. -/
theorem op1182 : ContinuaAndDimension.UniquelyArcwiseConnectedContinuumHomeoFPP := by
  intro X _ hX _ hu h
  obtain ⟨⟨hn, _, _, _⟩, _⟩ := hX
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : Nonempty X := hn.to_nonempty
  exact ArcAxis.exists_fixedPoint hu h

end TopologyByExample.OpenProblems.Resolved.UniqueArcHomeos
