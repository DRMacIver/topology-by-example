/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SierpinskiTuples
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# A clopen refinement of the Sierpiński set

A closed subset of the line defines a basic open if its interior misses at most
a quadratic amount of length from small balls about each point of the trace.
This permits deleting intervals about the terms of an ordinary convergent
sequence without deleting the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set MeasureTheory Filter Topology TopologicalSpace Metric
open scoped ENNReal

namespace TopologyByExample.SierpinskiDensity

/-- A quantitative density-one condition at a point. -/
def Thick (D : Set ℝ) (x : ℝ) : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ r in 𝓝[>] (0 : ℝ),
    volume (closedBall x r \ interior D) ≤ ENNReal.ofReal (C * r ^ 2)

/-- Interior points satisfy the bound with constant zero. -/
theorem thick_of_interior {D : Set ℝ} {x : ℝ} (h : x ∈ interior D) : Thick D x := by
  obtain ⟨δ, hd, hsub⟩ := nhds_basis_closedBall.mem_iff.mp (isOpen_interior.mem_nhds h)
  refine ⟨0, le_rfl, ?_⟩
  filter_upwards [eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds hd)] with r hr
  rw [sdiff_eq_empty.mpr ((closedBall_subset_closedBall (le_of_lt hr)).trans hsub), measure_empty]
  exact zero_le

/-- The quadratic error bounds add under intersection. -/
theorem Thick.inter {D E : Set ℝ} {x : ℝ} (h : Thick D x) (k : Thick E x) :
    Thick (D ∩ E) x := by
  obtain ⟨C, hc, hC⟩ := h
  obtain ⟨A, ha, hA⟩ := k
  refine ⟨C + A, add_nonneg hc ha, ?_⟩
  filter_upwards [hC, hA] with r hr hr'
  rw [interior_inter, sdiff_inter, add_mul, ENNReal.ofReal_add (by positivity) (by positivity)]
  exact (measure_union_le _ _).trans (add_le_add hr hr')

/-- The points of the refinement, indexed by countable ordinals. -/
structure Space (s : System) where
  /-- Index of this point in the chosen sequence. -/
  idx : OmegaOne

/-- The density refinement associated with a choice of sequence under CH. -/
noncomputable abbrev CHSpace (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :=
  Space (Classical.choice (exists_system h))

variable {s : System}

/-- The corresponding real number. -/
def val (p : Space s) : ℝ := s.x p.idx

/-- Distinct indices represent distinct reals. -/
theorem val_injective : Function.Injective (val (s := s)) :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg Space.mk (s.inj h)

instance : Nontrivial (Space s) :=
  (Function.Injective.nontrivial (f := Space.mk (s := s)) fun _ _ h ↦ congrArg Space.idx h)

/-- A closed set of the line whose trace is a basic open set in the refinement. -/
def Basic (s : System) (D : Set ℝ) : Prop :=
  IsClosed D ∧ ∀ a, s.x a ∈ D → Thick D (s.x a)

instance : TopologicalSpace (Space s) where
  IsOpen U := ∀ p ∈ U, ∃ D, Basic s D ∧ val p ∈ D ∧ val ⁻¹' D ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, ⟨isClosed_univ, fun _ _ ↦ thick_of_interior (by simp)⟩,
    trivial, subset_univ _⟩
  isOpen_inter _ _ hu hv p hp := by
    obtain ⟨D, hd, hm, hD⟩ := hu p hp.1
    obtain ⟨E, he, hn, hE⟩ := hv p hp.2
    exact ⟨D ∩ E, ⟨hd.1.inter he.1, fun a ha ↦ (hd.2 a ha.1).inter (he.2 a ha.2)⟩,
      ⟨hm, hn⟩, fun _ h ↦ ⟨hD h.1, hE h.2⟩⟩
  isOpen_sUnion U hu p hp := by
    obtain ⟨V, hv, hm⟩ := mem_sUnion.mp hp
    obtain ⟨D, hd, h, hD⟩ := hu _ hv p hm
    exact ⟨D, hd, h, hD.trans (subset_sUnion_of_mem hv)⟩

private theorem basic_open {D : Set ℝ} (hd : Basic s D) :
    IsOpen ((val (s := s)) ⁻¹' D) :=
  fun _ hp ↦ ⟨D, hd, hp, Subset.rfl⟩

/-- Intervals with rational endpoints refine the ordinary topology on the sequence. -/
theorem continuous_val : Continuous (val (s := s)) := by
  refine continuous_def.mpr fun V hv p hp ↦ ?_
  obtain ⟨ε, he, hsub⟩ := Metric.isOpen_iff.mp hv (val p) hp
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (sub_lt_self (val p) he)
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (lt_add_of_pos_right (val p) he)
  refine ⟨Icc (a : ℝ) b, ⟨isClosed_Icc, ?_⟩, ⟨ha'.le, hb.le⟩, preimage_mono ?_⟩
  · intro i h
    apply thick_of_interior
    rw [interior_Icc]
    exact ⟨lt_of_le_of_ne h.1 (s.avoids i a).symm, lt_of_le_of_ne h.2 (s.avoids i b)⟩
  · rw [Real.ball_eq_Ioo] at hsub
    exact fun _ h ↦ hsub ⟨ha.trans_le h.1, h.2.trans_lt hb'⟩

instance : T2Space (Space s) := T2Space.of_injective_continuous val_injective continuous_val

instance : ZeroDimensionalSpace (Space s) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun p V hp hv ↦ ?_
  obtain ⟨D, hd, hm, hD⟩ := hv p hp
  exact ⟨_, ⟨hd.1.preimage continuous_val, basic_open hd⟩, hm, hD⟩

/-- Each refined neighbourhood admits an ordinary open subset of substantial density. -/
theorem shadow {U : Set (Space s)} (ho : IsOpen U) {p : Space s} (hp : p ∈ U) :
    ∃ V : Set ℝ, IsOpen V ∧ (val (s := s)) ⁻¹' V ⊆ U ∧
      ∀ᶠ r in 𝓝[>] (0 : ℝ), ENNReal.ofReal r ≤ volume (V ∩ closedBall (val p) r) := by
  obtain ⟨D, hd, hm, hD⟩ := ho _ hp
  obtain ⟨C, hc, hC⟩ := hd.2 p.idx hm
  refine ⟨interior D, isOpen_interior, (preimage_mono interior_subset).trans hD, ?_⟩
  have he : ∀ᶠ r in 𝓝[>] (0 : ℝ), C * r < 1 :=
    eventually_nhdsWithin_of_eventually_nhds <|
      (continuous_const.mul continuous_id).continuousAt.eventually (gt_mem_nhds (by simp))
  filter_upwards [hC, he, self_mem_nhdsWithin] with r hr h hpos
  change 0 < r at hpos
  have hle : volume (closedBall (val p) r \ interior D) ≤ ENNReal.ofReal r :=
    hr.trans (ENNReal.ofReal_le_ofReal (by nlinarith [mul_le_mul_of_nonneg_right h.le hpos.le]))
  have htot : volume (closedBall (val p) r) ≤
      volume (interior D ∩ closedBall (val p) r) + ENNReal.ofReal r := by
    refine le_trans (measure_mono ?_) ((measure_union_le _ _).trans (add_le_add le_rfl hle))
    exact fun x hx ↦ (em (x ∈ interior D)).imp (fun h ↦ ⟨h, hx⟩) (fun h ↦ ⟨hx, h⟩)
  rw [Real.volume_closedBall, two_mul, ENNReal.ofReal_add hpos.le hpos.le] at htot
  exact (ENNReal.add_le_add_iff_left ENNReal.ofReal_ne_top).mp
    (by rwa [add_comm (ENNReal.ofReal r) (volume _)])

private theorem hole {y x : ℝ} (hy : y ≠ x) (n : ℕ) :
    ∃ a b : ℚ, y ∈ Ioo (a : ℝ) b ∧
      (∀ z ∈ Icc (a : ℝ) b, dist y x ≤ 2 * dist z x ∧ dist z x ≤ 2 * dist y x) ∧
      (b : ℝ) - a ≤ (2⁻¹ : ℝ) ^ n * dist y x ^ 2 := by
  let δ := min (dist y x / 2) ((2⁻¹ : ℝ) ^ n * dist y x ^ 2 / 2)
  have hd : 0 < dist y x := dist_pos.mpr hy
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (sub_lt_self y hδ)
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (lt_add_of_pos_right y hδ)
  refine ⟨a, b, ⟨ha', hb⟩, ?_, ?_⟩
  · rintro z ⟨h₁, h₂⟩
    have hz : dist z y ≤ dist y x / 2 := by
      rw [Real.dist_eq, abs_le]
      have : δ ≤ dist y x / 2 := min_le_left _ _
      constructor <;> linarith
    constructor
    · linarith [dist_triangle x z y, dist_comm x z, dist_comm x y]
    · linarith [dist_triangle z y x]
  · have : δ ≤ (2⁻¹ : ℝ) ^ n * dist y x ^ 2 / 2 := min_le_right _ _
    linarith

private theorem omit_sequence (s : System) {x : ℝ} {y : ℕ → ℝ}
    (ht : Tendsto y atTop (𝓝 x)) (hy : ∀ i, y i ≠ x) :
    ∃ D, Basic s D ∧ x ∈ D ∧ ∀ i, y i ∉ D := by
  choose a b hmem hdist hlen using fun n ↦ hole (hy n) n
  let V (i : ℕ) := Ioo (a i : ℝ) (b i : ℝ)
  let W (i : ℕ) := Icc (a i : ℝ) (b i : ℝ)
  let D := (⋃ i, V i)ᶜ
  have hi (z : ℝ) (hz : z ≠ x) (hout : ∀ i, z ∉ W i) : z ∈ interior D := by
    have hd : 0 < dist z x := dist_pos.mpr hz
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually
      (Metric.ball_mem_nhds x (by positivity : 0 < dist z x / 4)))
    have hfin : ∀ᶠ t in 𝓝 z, ∀ i ∈ Finset.range N, t ∉ W i :=
      (Finset.range N).eventually_all.mpr fun i _ ↦ isClosed_Icc.isOpen_compl.mem_nhds (hout i)
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [hfin, ball_mem_nhds z (by positivity : 0 < dist z x / 2)] with t h ht
    intro he
    obtain ⟨i, hit⟩ := mem_iUnion.mp he
    have him : t ∈ W i := Ioo_subset_Icc_self hit
    rcases lt_or_ge i N with hlt|hle
    · exact h i (Finset.mem_range.mpr hlt) him
    · linarith [(hdist i t him).2, dist_triangle z t x, dist_comm z t,
        Metric.mem_ball.mp ht, Metric.mem_ball.mp (hN i hle)]
  have hx : x ∈ D := by
    intro he
    obtain ⟨i, hit⟩ := mem_iUnion.mp he
    have hd := (hdist i x (Ioo_subset_Icc_self hit)).1
    simp only [dist_self, mul_zero] at hd
    exact (dist_pos.mpr (hy i)).not_ge hd
  refine ⟨D, ⟨(isOpen_iUnion fun _ ↦ isOpen_Ioo).isClosed_compl, ?_⟩, hx,
    fun i he ↦ he <| mem_iUnion.mpr ⟨i, hmem i⟩⟩
  intro j hj
  by_cases he : s.x j = x
  · rw [he]
    refine ⟨8, by norm_num, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with r hr
    change 0 < r at hr
    have hsub : closedBall x r \ interior D ⊆ insert x (⋃ i, W i ∩ closedBall x r) := by
      intro z hz
      rcases eq_or_ne z x with rfl|h
      · exact Or.inl rfl
      · by_contra ha
        exact hz.2 <| hi z h fun i hzi ↦ ha (Or.inr (mem_iUnion.mpr ⟨i, hzi, hz.1⟩))
    have hb (i : ℕ) : volume (W i ∩ closedBall x r) ≤
        (2⁻¹ : ℝ≥0∞) ^ i * ENNReal.ofReal (4 * r ^ 2) := by
      rcases (W i ∩ closedBall x r).eq_empty_or_nonempty with hh|⟨z, hz, hzr⟩
      · rw [hh, measure_empty]; exact zero_le
      have hle : dist (y i) x ≤ 2 * r :=
        (hdist i z hz).1.trans (by gcongr; exact Metric.mem_closedBall.mp hzr)
      have hsq : dist (y i) x ^ 2 ≤ 4 * r ^ 2 := by
        nlinarith [sq_le_sq' (by linarith [dist_nonneg (x := y i) (y := x)] :
          -(2 * r) ≤ dist (y i) x) hle]
      refine le_trans (measure_mono inter_subset_left) ?_
      dsimp only [W]
      rw [Real.volume_Icc, ← ENNReal.ofReal_ofNat (n := 2),
        ← ENNReal.ofReal_inv_of_pos (by norm_num : (0 : ℝ) < 2),
        ← ENNReal.ofReal_pow (by norm_num), ← ENNReal.ofReal_mul (by positivity)]
      exact ENNReal.ofReal_le_ofReal ((hlen i).trans (by gcongr))
    refine le_trans (measure_mono hsub) ?_
    rw [← singleton_union]
    refine (measure_union_le _ _).trans ?_
    rw [measure_singleton, zero_add]
    refine (measure_iUnion_le _).trans ((tsum_le_tsum hb).trans ?_)
    rw [ENNReal.tsum_mul_right, ENNReal.tsum_geometric_two, ← ENNReal.ofReal_ofNat (n := 2),
      ← ENNReal.ofReal_mul (by norm_num)]
    apply ENNReal.ofReal_le_ofReal
    linarith
  · apply thick_of_interior
    apply hi _ he
    rintro i ⟨hl, hr⟩
    exact hj (mem_iUnion.mpr ⟨i, lt_of_le_of_ne hl (s.avoids j _).symm,
      lt_of_le_of_ne hr (s.avoids j _)⟩)

/-- On a compact subset the continuous injection into the line would preserve convergence. -/
theorem anticompact : AnticompactSpace (Space s) where
  finite_of_isCompact K hK := by
    by_contra hi
    let e := Set.Infinite.natEmbedding K hi
    let u (i : ℕ) := val (e i).val
    have hinj : Function.Injective u := val_injective.comp (Subtype.val_injective.comp e.injective)
    have hu (i : ℕ) : u i ∈ val '' K := ⟨_, (e i).property, rfl⟩
    obtain ⟨x, _, φ, hφ, ht⟩ := (hK.image continuous_val).tendsto_subseq hu
    have hne : ∀ᶠ n in atTop, (u ∘ φ) n ≠ x := by
      rw [← Nat.cofinite_eq_atTop]
      exact (hinj.comp hφ.injective).tendsto_cofinite.eventually (eventually_cofinite_ne x)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hne
    have hshift : Tendsto (fun n : ℕ ↦ n + N) atTop atTop := tendsto_add_atTop_nat N
    obtain ⟨D, hd, hx, hD⟩ := omit_sequence s (ht.comp hshift) (fun _ ↦ hN _ (Nat.le_add_left _ _))
    have hc := ((hK.inter_right (basic_open hd).isClosed_compl).image continuous_val).isClosed
    obtain ⟨p, hp, he⟩ := hc.mem_of_tendsto (ht.comp hshift) (Eventually.of_forall fun n ↦
      ⟨_, ⟨(e _).property, hD n⟩, rfl⟩)
    exact hp.2 (show val p ∈ D from he.symm ▸ hx)

end TopologyByExample.SierpinskiDensity
