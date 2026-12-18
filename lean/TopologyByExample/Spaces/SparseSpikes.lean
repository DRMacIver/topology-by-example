/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Calculus.Darboux
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.TypeStar

/-!
# The real line refined by thin spikes

A set `N` of reals is thin at `p` when `N ∩ (p - r, p + r)` has outer measure `o(r)`. A spike at
`p` is a real function vanishing at `p`, continuous at every other point, whose nonzero set is thin
at `p`. We give the reals the initial topology of the identity and all spikes.

* The evaluation in the power of the reals indexed by the identity and the spikes is a closed
  embedding: at a limit point with first coordinate `a`, every coordinate continuous at `a` is
  forced, and a spike `f` at `a` factors as `|t - a| * g t` with `g` another spike at `a`, so it is
  forced to vanish. Hence the space is realcompact.
* Every compact set is finite: an infinite compact set contains points whose usual coordinates
  converge fast to some `p`, and a spike at `p` equal to `1` at them has no cluster value.
* The space is connected: a basic neighbourhood of a point is a usual neighbourhood minus a set
  thin at the point. For a clopen partition into `A` and `B`, the outer measure of `B ∩ [a, t]`
  has derivative the indicator of `B` everywhere, by Carathéodory additivity along intervals,
  which contradicts Darboux's theorem.

The declarations are in the namespace `TopologyByExample.SparseSpikes`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.SparseSpikes

/-- A set of reals is thin at `p` when its outer measure near `p` is little-o of the radius. -/
def Thin (p : ℝ) (N : Set ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ r, 0 < r → r < δ →
    volume (N ∩ Ioo (p - r) (p + r)) ≤ ENNReal.ofReal (ε * r)

/-- Subsets of thin sets are thin. -/
theorem thinMono {p : ℝ} {N M : Set ℝ} (hNM : N ⊆ M) (hM : Thin p M) : Thin p N := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := hM ε hε
  exact ⟨δ, hδ, fun r hr hrδ ↦ (measure_mono (inter_subset_inter_left _ hNM)).trans (h r hr hrδ)⟩

/-- The empty set is thin. -/
theorem thinEmpty (p : ℝ) : Thin p ∅ :=
  fun _ _ ↦ ⟨1, one_pos, fun r _ _ ↦ by simp⟩

/-- Thinness in filter form. -/
theorem thinIff {p : ℝ} {N : Set ℝ} : Thin p N ↔ ∀ ε > 0, ∀ᶠ r in 𝓝[>] (0 : ℝ),
    volume (N ∩ Ioo (p - r) (p + r)) ≤ ENNReal.ofReal (ε * r) := by
  refine forall₂_congr fun ε _ ↦ ?_
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff]
  constructor
  · rintro ⟨δ, hδ, h⟩
    refine ⟨δ, hδ, fun r hr hrpos ↦ h r hrpos ?_⟩
    rw [Real.dist_eq, sub_zero] at hr
    exact (le_abs_self r).trans_lt hr
  · rintro ⟨δ, hδ, h⟩
    refine ⟨δ, hδ, fun r hr hrδ ↦ h ?_ hr⟩
    rw [Real.dist_eq, sub_zero, abs_of_pos hr]
    exact hrδ

/-- A finite union of thin sets is thin. -/
theorem thinBiUnion {ι : Type*} {p : ℝ} (I : Finset ι) (N : ι → Set ℝ)
    (h : ∀ i ∈ I, Thin p (N i)) : Thin p (⋃ i ∈ I, N i) := by
  rw [thinIff]
  intro ε hε
  have hε' : 0 < ε / (I.card + 1) := div_pos hε (by positivity)
  have hall : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ i ∈ I,
      volume (N i ∩ Ioo (p - r) (p + r)) ≤ ENNReal.ofReal (ε / (I.card + 1) * r) :=
    (I.eventually_all).2 fun i hi ↦ thinIff.1 (h i hi) _ hε'
  filter_upwards [hall, self_mem_nhdsWithin] with r hr hrpos
  rw [iUnion₂_inter]
  refine (measure_biUnion_finset_le I _).trans ?_
  refine (Finset.sum_le_sum hr).trans ?_
  rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul
    (Nat.cast_nonneg _)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hr0 : 0 < r := hrpos
  have hc : (I.card : ℝ) * (ε / (I.card + 1)) ≤ ε := by
    rw [mul_div_assoc']
    refine (div_le_iff₀ (by positivity)).2 ?_
    nlinarith
  calc (I.card : ℝ) * (ε / (I.card + 1) * r) = (I.card * (ε / (I.card + 1))) * r := by ring
    _ ≤ ε * r := mul_le_mul_of_nonneg_right hc hr0.le

/-- A spike at some point: vanishing there, continuous elsewhere, with thin nonzero set. -/
def IsSpike (f : ℝ → ℝ) : Prop :=
  ∃ p, f p = 0 ∧ (∀ t, t ≠ p → ContinuousAt f t) ∧ Thin p {t | f t ≠ 0}

/-- The coordinates: the identity and the spikes. -/
abbrev Coord : Type := Option {f : ℝ → ℝ // IsSpike f}

/-- The function attached to a coordinate. -/
def coord : Coord → ℝ → ℝ
  | none => id
  | some f => f.val

/-- The reals refined by thin spikes. -/
@[ext] structure Sp where
  /-- The underlying real number. -/
  x : ℝ

/-- The evaluation of all coordinates. -/
def embed (a : Sp) : Coord → ℝ := fun c ↦ coord c a.x

/-- The initial topology of the coordinates. -/
instance : TopologicalSpace Sp := TopologicalSpace.induced embed inferInstance

/-- The evaluation is continuous. -/
theorem continuousEmbed : Continuous embed := continuous_induced_dom

/-- Each coordinate is continuous. -/
theorem continuousCoord (c : Coord) : Continuous fun a : Sp ↦ coord c a.x :=
  (continuous_apply c).comp continuousEmbed

/-- The usual coordinate is continuous. -/
theorem continuousX : Continuous fun a : Sp ↦ a.x := continuousCoord none

/-- The evaluation is an embedding. -/
theorem isEmbeddingEmbed : Topology.IsEmbedding embed :=
  ⟨⟨rfl⟩, fun _ _ h ↦ Sp.ext (congrFun h none)⟩

/-- The quotient of a spike at `a` by the distance to `a`. -/
noncomputable def quot (f : ℝ → ℝ) (a : ℝ) (t : ℝ) : ℝ := by
  classical
  exact if t = a then 0 else f t / |t - a|

/-- Dividing a spike at `a` by the distance to `a` gives a spike at `a`. -/
theorem quotSpike {f : ℝ → ℝ} {a : ℝ} (hc : ∀ t, t ≠ a → ContinuousAt f t)
    (hthin : Thin a {t | f t ≠ 0}) : IsSpike (quot f a) := by
  classical
  refine ⟨a, by simp [quot], fun t ht ↦ ?_, thinMono (fun t ht ↦ ?_) hthin⟩
  · have hev : (fun s ↦ f s / |s - a|) =ᶠ[𝓝 t] quot f a := by
      filter_upwards [isOpen_ne.mem_nhds ht] with s hs
      simp only [quot, hs, ↓reduceIte]
    refine ContinuousAt.congr ?_ hev
    exact (hc t ht).div (continuous_abs.continuousAt.comp (continuousAt_id.sub continuousAt_const))
      (abs_ne_zero.2 (sub_ne_zero.2 ht))
  · intro hf
    apply ht
    simp only [quot, mem_ofPred_eq] at ht ⊢
    split_ifs at ht with h
    · exact (ht rfl).elim
    · simp only [hf, zero_div, ne_eq, not_true_eq_false] at ht

/-- A spike at `a` is the distance to `a` times its quotient. -/
theorem quotMul {f : ℝ → ℝ} {a : ℝ} (hfa : f a = 0) (t : ℝ) : f t = |t - a| * quot f a t := by
  classical
  by_cases ht : t = a
  · simp only [ht, hfa, sub_self, abs_zero, quot, ↓reduceIte, mul_zero]
  · simp only [quot, ht, ↓reduceIte]
    rw [mul_div_cancel₀ _ (abs_ne_zero.2 (sub_ne_zero.2 ht))]

/-- The set of all evaluations is closed. -/
theorem isClosedRange : IsClosed (range embed) := by
  refine isClosed_of_closure_subset fun φ hφ ↦ ?_
  set a := φ none
  have key : ∀ c, φ c = coord c a := by
    intro c
    rcases c with _ | ⟨f, p, hfp, hcont, hthin⟩
    · rfl
    by_contra hne
    by_cases hpa : a = p
    · subst hpa
      set g : {f : ℝ → ℝ // IsSpike f} := ⟨quot f a, quotSpike hcont hthin⟩
      have hval : coord (some ⟨f, a, hfp, hcont, hthin⟩) a = 0 := hfp
      rw [hval] at hne
      set c := |φ (some ⟨f, a, hfp, hcont, hthin⟩)| / 2
      have hc : 0 < c := by positivity
      set M := |φ (some g)| + 1
      have hM : 0 < M := by positivity
      set W : Set (Coord → ℝ) := (fun ψ ↦ ψ none) ⁻¹' Metric.ball a (c / M) ∩
        (fun ψ ↦ ψ (some g)) ⁻¹' Metric.ball (φ (some g)) 1 ∩
        (fun ψ ↦ ψ (some ⟨f, a, hfp, hcont, hthin⟩)) ⁻¹'
          Metric.ball (φ (some ⟨f, a, hfp, hcont, hthin⟩)) c
      have hW : IsOpen W :=
        (((continuous_apply (none : Coord)).isOpen_preimage _ Metric.isOpen_ball).inter
          ((continuous_apply (some g)).isOpen_preimage _ Metric.isOpen_ball)).inter
          ((continuous_apply (some ⟨f, a, hfp, hcont, hthin⟩ : Coord)).isOpen_preimage _
            Metric.isOpen_ball)
      obtain ⟨_, ⟨⟨h1, h2⟩, h3⟩, ⟨b, rfl⟩⟩ := mem_closure_iff.1 hφ W hW
        ⟨⟨Metric.mem_ball_self (by positivity), Metric.mem_ball_self one_pos⟩,
          Metric.mem_ball_self hc⟩
      simp only [mem_preimage, Metric.mem_ball, Real.dist_eq, embed, coord] at h1 h2 h3
      have hg : |quot f a b.x| < M := by
        have := abs_sub_abs_le_abs_sub (quot f a b.x) (φ (some g))
        change |quot f a b.x - φ (some g)| < 1 at h2
        simp only [M]
        linarith
      have hf : |f b.x| < c := by
        rw [quotMul hfp b.x, abs_mul, abs_abs]
        calc |b.x - a| * |quot f a b.x| ≤ |b.x - a| * M :=
              mul_le_mul_of_nonneg_left hg.le (abs_nonneg _)
          _ < c / M * M := mul_lt_mul_of_pos_right h1 hM
          _ = c := div_mul_cancel₀ c hM.ne'
      have := abs_sub_abs_le_abs_sub (φ (some ⟨f, a, hfp, hcont, hthin⟩)) (f b.x)
      rw [abs_sub_comm] at this
      simp only [c] at hf h3
      linarith
    · have hfc := hcont a hpa
      set c := |φ (some ⟨f, p, hfp, hcont, hthin⟩) - f a| / 2
      have hc : 0 < c := by
        have : φ (some ⟨f, p, hfp, hcont, hthin⟩) - f a ≠ 0 := sub_ne_zero.2 hne
        positivity
      obtain ⟨δ, hδ, hfδ⟩ := Metric.continuousAt_iff.1 hfc c hc
      set W : Set (Coord → ℝ) := (fun ψ ↦ ψ none) ⁻¹' Metric.ball a δ ∩
        (fun ψ ↦ ψ (some ⟨f, p, hfp, hcont, hthin⟩)) ⁻¹'
          Metric.ball (φ (some ⟨f, p, hfp, hcont, hthin⟩)) c
      have hW : IsOpen W :=
        ((continuous_apply (none : Coord)).isOpen_preimage _ Metric.isOpen_ball).inter
          ((continuous_apply (some ⟨f, p, hfp, hcont, hthin⟩ : Coord)).isOpen_preimage _
            Metric.isOpen_ball)
      obtain ⟨_, ⟨h1, h2⟩, ⟨b, rfl⟩⟩ := mem_closure_iff.1 hφ W hW
        ⟨Metric.mem_ball_self hδ, Metric.mem_ball_self hc⟩
      simp only [mem_preimage, Metric.mem_ball, Real.dist_eq, embed, coord] at h1 h2
      have h3 := hfδ (show dist b.x a < δ by rw [Real.dist_eq]; exact h1)
      rw [Real.dist_eq] at h3
      have := abs_sub_le (φ (some ⟨f, p, hfp, hcont, hthin⟩)) (f b.x) (f a)
      rw [abs_sub_comm] at h2
      simp only [c] at h2 h3
      linarith
  exact ⟨⟨a⟩, funext fun c ↦ (key c).symm⟩

/-- The refined line is realcompact. -/
theorem realcompactSpace : RealcompactSpace Sp :=
  RealcompactSpace.of_isClosedEmbedding ⟨isEmbeddingEmbed, isClosedRange⟩

/-- Around a point of an open set, the open set contains a usual neighbourhood minus a set thin at
the point. -/
theorem localThin {O : Set Sp} (hO : IsOpen O) {a : Sp} (ha : a ∈ O) :
    ∃ δ > 0, ∃ N, Thin a.x N ∧ ∀ t, |t - a.x| < δ → t ∉ N → (⟨t⟩ : Sp) ∈ O := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
  have hVn : V ∈ 𝓝 (embed a) := hV.mem_nhds ha
  rw [nhds_pi, Filter.mem_pi] at hVn
  obtain ⟨I, hI, t, ht, hsub⟩ := hVn
  have good : ∀ i : Coord, ∃ N, Thin a.x N ∧ ∀ᶠ s in 𝓝 a.x, s ∉ N → coord i s ∈ t i := by
    intro i
    rcases i with _ | ⟨f, p, hfp, hcont, hthin⟩
    · refine ⟨∅, thinEmpty _, ?_⟩
      filter_upwards [ht none] with s hs _
      exact hs
    · by_cases hpa : a.x = p
      · refine ⟨{s | f s ≠ 0}, hpa ▸ hthin, Eventually.of_forall fun s hs ↦ ?_⟩
        have hs0 : f s = 0 := by simpa only [ne_eq, mem_ofPred_eq, Decidable.not_not] using hs
        have hmem : embed a (some ⟨f, p, hfp, hcont, hthin⟩) ∈ t (some ⟨f, p, hfp, hcont, hthin⟩) :=
          mem_of_mem_nhds (ht _)
        have e : f s = embed a (some ⟨f, p, hfp, hcont, hthin⟩) := by
          change f s = f a.x
          rw [hs0, hpa]
          exact hfp.symm
        change f s ∈ t (some ⟨f, p, hfp, hcont, hthin⟩)
        rw [e]
        exact hmem
      · refine ⟨∅, thinEmpty _, ?_⟩
        filter_upwards [hcont a.x hpa (ht (some ⟨f, p, hfp, hcont, hthin⟩))] with s hs _
        exact hs
  choose N hN hev using good
  have hall := (Filter.eventually_all_finite hI).2 fun i _ ↦ hev i
  obtain ⟨δ, hδ, hδall⟩ := Metric.eventually_nhds_iff.1 hall
  refine ⟨δ, hδ, ⋃ i ∈ hI.toFinset, N i, thinBiUnion _ _ fun i _ ↦ hN i, fun s hs hsN ↦ ?_⟩
  refine hsub fun i hi ↦ hδall (by rwa [Real.dist_eq]) i hi fun hsi ↦ hsN ?_
  exact mem_iUnion₂.2 ⟨i, hI.mem_toFinset.2 hi, hsi⟩

/-- The outer measure of the part of `B` between `a` and `t`. -/
noncomputable def mass (B : Set ℝ) (a t : ℝ) : ℝ := (volume (B ∩ Icc a t)).toReal

/-- Increments of the mass are outer measures of the part in a half-open interval. -/
theorem massSub (B : Set ℝ) {a t t' : ℝ} (hat : a ≤ t) (htt : t ≤ t') :
    mass B a t' - mass B a t = (volume (B ∩ Ioc t t')).toReal := by
  have hsplit := measure_inter_add_sdiff (μ := volume) (B ∩ Icc a t')
    (measurableSet_Icc (a := a) (b := t))
  have e1 : B ∩ Icc a t' ∩ Icc a t = B ∩ Icc a t := by
    ext s
    simp only [mem_inter_iff, mem_Icc]
    constructor
    · rintro ⟨⟨hB, -, -⟩, h⟩
      exact ⟨hB, h⟩
    · rintro ⟨hB, h1, h2⟩
      exact ⟨⟨hB, h1, h2.trans htt⟩, h1, h2⟩
  have e2 : (B ∩ Icc a t') \ Icc a t = B ∩ Ioc t t' := by
    ext s
    simp only [Set.mem_sdiff, mem_inter_iff, mem_Icc, mem_Ioc]
    constructor
    · rintro ⟨⟨hB, h1, h2⟩, h⟩
      exact ⟨hB, lt_of_not_ge fun h' ↦ h ⟨h1, h'⟩, h2⟩
    · rintro ⟨hB, h1, h2⟩
      exact ⟨⟨hB, hat.trans h1.le, h2⟩, fun h ↦ (not_le.2 h1) h.2⟩
  rw [e1, e2] at hsplit
  have hfin1 : volume (B ∩ Icc a t) ≠ ⊤ :=
    ((measure_mono inter_subset_right).trans_lt (by simp)).ne
  have hfin2 : volume (B ∩ Ioc t t') ≠ ⊤ :=
    ((measure_mono inter_subset_right).trans_lt (by simp)).ne
  unfold mass
  rw [← hsplit, ENNReal.toReal_add hfin1 hfin2]
  ring

/-- The slopes of the mass. -/
theorem slopeMass (B : Set ℝ) {a x y : ℝ} (hx : a ≤ x) (hy : a ≤ y) (hxy : y ≠ x) :
    slope (mass B a) x y = (volume (B ∩ Ioc (min x y) (max x y))).toReal / |y - x| := by
  rw [slope_def_field]
  rcases lt_or_gt_of_ne hxy with h | h
  · rw [min_eq_right h.le, max_eq_left h.le, abs_of_neg (sub_neg.2 h), ← massSub B hy h.le]
    rw [div_neg, ← neg_div, neg_sub]
  · rw [min_eq_left h.le, max_eq_right h.le, abs_of_pos (sub_pos.2 h), massSub B hx h.le]

/-- The length of the interval between two points. -/
theorem volumeJ {x y : ℝ} : volume (Ioc (min x y) (max x y)) = ENNReal.ofReal |y - x| := by
  rw [Real.volume_Ioc, max_sub_min_eq_abs', abs_sub_comm]

/-- Points between `x` and `y` are within `|y - x|` of `x`. -/
theorem subsetJ {x y s : ℝ} (hs : s ∈ Ioc (min x y) (max x y)) : |s - x| ≤ |y - x| := by
  obtain ⟨h1, h2⟩ := hs
  rcases le_total x y with h | h
  · rw [min_eq_left h] at h1
    rw [max_eq_right h] at h2
    rw [abs_of_pos (sub_pos.2 h1), abs_of_nonneg (sub_nonneg.2 h)]
    linarith
  · rw [min_eq_right h] at h1
    rw [max_eq_left h] at h2
    rw [abs_of_nonpos (by linarith), abs_of_nonpos (sub_nonpos.2 h)]
    linarith

/-- Inside a clopen set the mass of its complement has derivative given by the indicator. -/
theorem hasDerivMass {A : Set Sp} (hA : IsClopen A) {a b x : ℝ} (hx : x ∈ Icc a b) :
    HasDerivWithinAt (mass {s | (⟨s⟩ : Sp) ∉ A} a)
      (by classical exact if (⟨x⟩ : Sp) ∈ A then 0 else 1) (Icc a b) x := by
  classical
  set B : Set ℝ := {s | (⟨s⟩ : Sp) ∉ A}
  rw [hasDerivWithinAt_iff_tendsto_slope, Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  have hε4 : 0 < ε / 4 := by positivity
  by_cases hxA : (⟨x⟩ : Sp) ∈ A
  · obtain ⟨δ, hδ, N, hN, hNA⟩ := localThin hA.isOpen hxA
    obtain ⟨δ', hδ', hN'⟩ := hN (ε / 4) hε4
    refine ⟨min δ (δ' / 2), lt_min hδ (by positivity), fun y hy hyd ↦ ?_⟩
    rw [Real.dist_eq] at hyd
    have hyx : y ≠ x := hy.2
    have hh : 0 < |y - x| := abs_pos.2 (sub_ne_zero.2 hyx)
    have hif : (if (⟨x⟩ : Sp) ∈ A then (0 : ℝ) else 1) = 0 := by simp only [hxA, ↓reduceIte]
    rw [hif, slopeMass B hx.1 hy.1.1 hyx, Real.dist_eq, sub_zero]
    have hsub : B ∩ Ioc (min x y) (max x y) ⊆
        N ∩ Ioo (x - 2 * |y - x|) (x + 2 * |y - x|) := by
      rintro s ⟨hsB, hsJ⟩
      have hs := subsetJ hsJ
      refine ⟨?_, ?_, ?_⟩
      · by_contra hsN
        exact hsB (hNA s (hs.trans_lt (hyd.trans_le (min_le_left _ _))) hsN)
      · have := neg_abs_le (s - x)
        linarith
      · have := le_abs_self (s - x)
        linarith
    have hle := (measure_mono hsub).trans (hN' (2 * |y - x|) (by positivity)
      (by linarith [hyd.trans_le (min_le_right δ (δ' / 2))]))
    have hreal := ENNReal.toReal_le_of_le_ofReal (by positivity) hle
    rw [abs_of_nonneg (div_nonneg ENNReal.toReal_nonneg hh.le), div_lt_iff₀ hh]
    nlinarith
  · obtain ⟨δ, hδ, N, hN, hNA⟩ := localThin hA.isClosed.isOpen_compl (show (⟨x⟩ : Sp) ∈ Aᶜ from hxA)
    obtain ⟨δ', hδ', hN'⟩ := hN (ε / 4) hε4
    refine ⟨min δ (δ' / 2), lt_min hδ (by positivity), fun y hy hyd ↦ ?_⟩
    rw [Real.dist_eq] at hyd
    have hyx : y ≠ x := hy.2
    have hh : 0 < |y - x| := abs_pos.2 (sub_ne_zero.2 hyx)
    have hif : (if (⟨x⟩ : Sp) ∈ A then (0 : ℝ) else 1) = 1 := by simp only [hxA, ↓reduceIte]
    rw [hif, slopeMass B hx.1 hy.1.1 hyx, Real.dist_eq]
    have hcover : Ioc (min x y) (max x y) ⊆ (B ∩ Ioc (min x y) (max x y)) ∪
        (N ∩ Ioo (x - 2 * |y - x|) (x + 2 * |y - x|)) := by
      intro s hsJ
      have hs := subsetJ hsJ
      by_cases hsN : s ∈ N
      · refine Or.inr ⟨hsN, ?_, ?_⟩
        · have := neg_abs_le (s - x)
          linarith
        · have := le_abs_self (s - x)
          linarith
      · exact Or.inl ⟨hNA s (hs.trans_lt (hyd.trans_le (min_le_left _ _))) hsN, hsJ⟩
    have hNle := hN' (2 * |y - x|) (by positivity)
      (by linarith [hyd.trans_le (min_le_right δ (δ' / 2))])
    have hJ : ENNReal.ofReal |y - x| ≤ volume (B ∩ Ioc (min x y) (max x y)) +
        ENNReal.ofReal (ε / 4 * (2 * |y - x|)) := by
      rw [← volumeJ]
      exact (measure_mono hcover).trans ((measure_union_le _ _).trans (add_le_add le_rfl hNle))
    have hBJ : volume (B ∩ Ioc (min x y) (max x y)) ≤ ENNReal.ofReal |y - x| := by
      rw [← volumeJ]
      exact measure_mono inter_subset_right
    have hfin : volume (B ∩ Ioc (min x y) (max x y)) ≠ ⊤ :=
      (hBJ.trans_lt ENNReal.ofReal_lt_top).ne
    have hup := ENNReal.toReal_le_of_le_ofReal hh.le hBJ
    have hlow := ENNReal.toReal_mono (ENNReal.add_ne_top.2 ⟨hfin, ENNReal.ofReal_ne_top⟩) hJ
    rw [ENNReal.toReal_add hfin ENNReal.ofReal_ne_top, ENNReal.toReal_ofReal hh.le,
      ENNReal.toReal_ofReal (by positivity)] at hlow
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, div_lt_iff₀ hh, lt_div_iff₀ hh]
    constructor <;> nlinarith

/-- A clopen set containing a point contains every larger point. -/
theorem noSplit {A : Set Sp} (hA : IsClopen A) {a b : ℝ} (hab : a < b) (ha : (⟨a⟩ : Sp) ∈ A)
    (hb : (⟨b⟩ : Sp) ∉ A) : False := by
  classical
  have hm := exists_hasDerivWithinAt_eq_of_gt_of_lt hab.le (fun x hx ↦ hasDerivMass hA hx)
    (m := 1 / 2) (by simp [ha]) (by simp [hb]; norm_num)
  obtain ⟨y, -, hy⟩ := hm
  simp only at hy
  split_ifs at hy <;> norm_num at hy

/-- The refined line is connected. -/
theorem preconnectedSpace : PreconnectedSpace Sp := by
  refine preconnectedSpace_iff_clopen.2 fun A hA ↦ ?_
  by_contra hne
  push Not at hne
  obtain ⟨u, hu⟩ := hne.1
  obtain ⟨v, hvA⟩ := (ne_univ_iff_exists_notMem _).1 hne.2
  rcases lt_trichotomy u.x v.x with h | h | h
  · exact noSplit hA h hu hvA
  · exact hvA (Sp.ext h ▸ hu)
  · exact noSplit hA.compl h hvA (fun h' ↦ h' hu)

/-- A spike at `p` equal to `1` on a set `Z`. -/
noncomputable def spikeFn (p : ℝ) (Z : Set ℝ) (t : ℝ) : ℝ := by
  classical
  exact if t = p then 0 else max 0 (1 - Metric.infDist t Z / (t - p) ^ 2)

/-- The spike equals `1` on `Z` away from `p`. -/
theorem spikeFnOne {p : ℝ} {Z : Set ℝ} {z : ℝ} (hz : z ∈ Z) (hzp : z ≠ p) :
    spikeFn p Z z = 1 := by
  simp only [spikeFn, hzp, ↓reduceIte, Metric.infDist_zero_of_mem hz, zero_div, sub_zero,
      zero_le_one, sup_of_le_right]

/-- The nonzero set of the spike lies near the points of `Z`. -/
theorem spikeNear {p : ℝ} {Z : Set ℝ} (hZ : Z.Nonempty) {t : ℝ} (ht : spikeFn p Z t ≠ 0) :
    t ≠ p ∧ ∃ z ∈ Z, |t - z| < (t - p) ^ 2 := by
  classical
  by_cases htp : t = p
  · simp only [spikeFn, htp, ↓reduceIte, ne_eq, not_true_eq_false] at ht
  refine ⟨htp, ?_⟩
  simp only [spikeFn, htp, ↓reduceIte] at ht
  have hpos : 0 < (t - p) ^ 2 := by
    have : t - p ≠ 0 := sub_ne_zero.2 htp
    positivity
  have hlt : Metric.infDist t Z < (t - p) ^ 2 := by
    by_contra hge
    push Not at hge
    apply ht
    refine max_eq_left ?_
    rw [sub_nonpos, le_div_iff₀ hpos, one_mul]
    exact hge
  obtain ⟨z, hz, hd⟩ := (Metric.infDist_lt_iff hZ).1 hlt
  exact ⟨z, hz, by rwa [Real.dist_eq] at hd⟩

/-- A spike equal to `1` along a sequence converging fast to `p`. -/
theorem spikeIsSpike {p : ℝ} {s : ℕ → ℝ} (hs0 : ∀ k, 0 < |s k - p|)
    (hs : ∀ k, |s k - p| ≤ (1 / 4) ^ (k + 1)) : IsSpike (spikeFn p (range s)) := by
  classical
  refine ⟨p, by simp [spikeFn], fun t ht ↦ ?_, ?_⟩
  · have hev : (fun t' ↦ max 0 (1 - Metric.infDist t' (range s) / (t' - p) ^ 2)) =ᶠ[𝓝 t]
        spikeFn p (range s) := by
      filter_upwards [isOpen_ne.mem_nhds ht] with t' ht'
      simp only [spikeFn, ht', ↓reduceIte]
    refine ContinuousAt.congr ?_ hev
    have hne : (t - p) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.2 ht)
    exact continuousAt_const.max (continuousAt_const.sub
      ((Metric.continuous_infDist_pt _).continuousAt.div (by fun_prop) hne))
  rw [thinIff]
  intro ε hε
  obtain ⟨K, hK⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 4 : ℝ) < 1)
  have hfar : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ k ∈ Finset.range K, 2 * r < |s k - p| := by
    refine (Finset.range K).eventually_all.2 fun k _ ↦ ?_
    have h0 : Tendsto (fun r : ℝ ↦ 2 * r) (𝓝 0) (𝓝 0) := by
      have hc : Continuous fun r : ℝ ↦ 2 * r := by fun_prop
      simpa only [mul_zero] using hc.tendsto 0
    exact (h0.mono_left nhdsWithin_le_nhds).eventually (gt_mem_nhds (hs0 k))
  have hsmall : ∀ᶠ r in 𝓝[>] (0 : ℝ), r < 1 / 4 :=
    (nhdsWithin_le_nhds (s := Ioi (0 : ℝ))) (gt_mem_nhds (by norm_num))
  filter_upwards [hfar, hsmall, self_mem_nhdsWithin] with r hr hr4 hr0
  have hr0' : 0 < r := hr0
  have hsub : {t | spikeFn p (range s) t ≠ 0} ∩ Ioo (p - r) (p + r) ⊆
      ⋃ j, Metric.ball (s (K + j)) (2 * r * |s (K + j) - p|) := by
    rintro t ⟨ht, htr⟩
    obtain ⟨htp, _, ⟨k, rfl⟩, hk⟩ := spikeNear (range_nonempty s) ht
    have htr' : |t - p| < r := abs_sub_lt_iff.2 ⟨by linarith [htr.2], by linarith [htr.1]⟩
    have hsq : (t - p) ^ 2 = |t - p| * |t - p| := by rw [abs_mul_abs_self, sq]
    have htp0 : 0 < |t - p| := abs_pos.2 (sub_ne_zero.2 htp)
    have htri : |s k - p| ≤ |s k - t| + |t - p| := abs_sub_le _ _ _
    have htri' : |t - p| ≤ |t - s k| + |s k - p| := abs_sub_le _ _ _
    have hsq_le : (t - p) ^ 2 ≤ |t - p| * r := by
      rw [hsq]
      exact mul_le_mul_of_nonneg_left htr'.le htp0.le
    have hA : |s k - t| < |t - p| * r := by
      rw [abs_sub_comm]
      linarith
    have hB : |t - p| * r < r * r := mul_lt_mul_of_pos_right htr' hr0'
    have hB' : r * r < r := by nlinarith
    have hkr : |s k - p| < 2 * r := by linarith
    have hkK : K ≤ k := by
      by_contra hlt
      push Not at hlt
      exact absurd (hr k (Finset.mem_range.2 hlt)) (not_lt.2 hkr.le)
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hkK
    refine mem_iUnion.2 ⟨j, ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have hC : |t - p| * r ≤ |t - p| / 4 := by nlinarith
    have h43 : |t - p| < 4 / 3 * |s (K + j) - p| := by linarith
    have hD : |t - p| * r < 4 / 3 * |s (K + j) - p| * r := mul_lt_mul_of_pos_right h43 hr0'
    have hE : 0 ≤ |s (K + j) - p| * r := by positivity
    linarith
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ?_)
  simp only [Real.volume_ball]
  have hterm : ∀ j : ℕ, ENNReal.ofReal (2 * (2 * r * |s (K + j) - p|)) ≤
      ENNReal.ofReal (4 * r * (1 / 4) ^ (K + 1) * (1 / 4) ^ j) := by
    intro j
    refine ENNReal.ofReal_le_ofReal ?_
    have h1 := hs (K + j)
    rw [show K + j + 1 = (K + 1) + j by ring, pow_add] at h1
    nlinarith
  refine (tsum_le_tsum hterm).trans ?_
  have hsum : Summable fun j : ℕ ↦ 4 * r * (1 / 4) ^ (K + 1) * (1 / 4 : ℝ) ^ j :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  rw [← ENNReal.ofReal_tsum_of_nonneg (fun j ↦ by positivity) hsum, tsum_mul_left,
    tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hK' : (1 / 4 : ℝ) ^ (K + 1) = (1 / 4) ^ K * (1 / 4) := pow_succ _ _
  rw [hK']
  have : (1 / 4 : ℝ) ^ K * r ≤ ε / 2 * r := mul_le_mul_of_nonneg_right hK.le hr0'.le
  norm_num
  nlinarith

/-- Every compact subset of the refined line is finite. -/
theorem anticompactSpace : AnticompactSpace Sp := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  let u : ℕ → Sp := fun n ↦ (Set.Infinite.natEmbedding K hinf n : Sp)
  have huK : ∀ n, u n ∈ K := fun n ↦ (Set.Infinite.natEmbedding K hinf n).property
  have huinj : Function.Injective u :=
    Subtype.val_injective.comp (Set.Infinite.natEmbedding K hinf).injective
  obtain ⟨p, -, φ, hφ, hlim⟩ := (hK.image continuousX).tendsto_subseq
    (x := fun n ↦ (u n).x) (fun n ↦ mem_image_of_mem _ (huK n))
  have hne : ∀ᶠ n in atTop, (u (φ n)).x ≠ p := by
    have hsub : {n | ¬ (u (φ n)).x ≠ p}.Subsingleton := fun m hm n hn ↦ by
      simp only [ne_eq, not_not, mem_ofPred_eq] at hm hn
      exact hφ.injective (huinj (Sp.ext (hm.trans hn.symm)))
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.eventually_cofinite.2 hsub.finite
  have hsmall : ∀ k, ∀ᶠ n in atTop,
      0 < |(u (φ n)).x - p| ∧ |(u (φ n)).x - p| ≤ (1 / 4) ^ (k + 1) := by
    intro k
    filter_upwards [hne, hlim.eventually (Metric.closedBall_mem_nhds p (by positivity :
      (0 : ℝ) < (1 / 4) ^ (k + 1)))] with n hn hn'
    refine ⟨abs_pos.2 (sub_ne_zero.2 hn), ?_⟩
    simpa only [one_div, inv_pow, Function.comp_apply, Real.dist_eq] using hn'
  obtain ⟨ψ, hψ, hP⟩ := Filter.extraction_forall_of_eventually hsmall
  set w : ℕ → Sp := fun k ↦ u (φ (ψ k))
  set s : ℕ → ℝ := fun k ↦ (w k).x
  have hf : IsSpike (spikeFn p (range s)) := spikeIsSpike (fun k ↦ (hP k).1) (fun k ↦ (hP k).2)
  obtain ⟨q, -, hq⟩ := hK.exists_clusterPt (f := map w atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall fun k ↦ huK _)))
  have hslim : Tendsto s atTop (𝓝 p) := hlim.comp hψ.tendsto_atTop
  have hqx : q.x = p := by
    have h1 := hq.map continuousX.continuousAt tendsto_map
    have h2 : map (fun a : Sp ↦ a.x) (map w atTop) ≤ 𝓝 p := by
      rw [map_map]
      exact hslim
    exact eq_of_nhds_neBot (h1.neBot.mono (inf_le_inf_left _ h2))
  have h1 := hq.map (continuousCoord (some ⟨_, hf⟩)).continuousAt tendsto_map
  have h2 : map (fun a : Sp ↦ coord (some ⟨_, hf⟩) a.x) (map w atTop) ≤ 𝓝 1 := by
    rw [map_map]
    have : (fun a : Sp ↦ coord (some ⟨_, hf⟩) a.x) ∘ w = fun _ ↦ 1 := by
      funext k
      exact spikeFnOne (mem_range_self k) (sub_ne_zero.1 (abs_pos.1 (hP k).1))
    rw [this, Filter.map_const]
    exact pure_le_nhds 1
  have h3 := eq_of_nhds_neBot (h1.neBot.mono (inf_le_inf_left _ h2))
  have h4 : coord (some ⟨_, hf⟩) q.x = 0 := by
    change spikeFn p (range s) q.x = 0
    rw [hqx]
    simp only [spikeFn, ↓reduceIte]
  rw [h4] at h3
  exact zero_ne_one h3

/-- The refined line is not totally disconnected. -/
theorem notTotallyDisconnectedSpace : ¬ TotallyDisconnectedSpace Sp := by
  intro h
  have := h.isTotallyDisconnected_univ univ subset_rfl (preconnectedSpace.isPreconnected_univ)
  have h01 := this (mem_univ (⟨0⟩ : Sp)) (mem_univ (⟨1⟩ : Sp))
  exact zero_ne_one (congrArg Sp.x h01)

end TopologyByExample.SparseSpikes
