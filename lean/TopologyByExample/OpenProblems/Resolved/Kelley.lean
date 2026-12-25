/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.SlopeFan
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# Approximately right invertible maps and the property of Kelley

The fan over a compact countable set of slopes has the property of Kelley. The fan over the
slopes `-1`, `0` and `1 / (n + 1)` has an approximately right invertible map onto a planar fan
with one leg of length `1` which is approached by legs of length `1 / 2` only. The latter does
not have the property of Kelley. This answers a question of L. Boxer in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.KelleyFans

open SlopeFan

/-- The union of a fixed set with a continuously moving path depends continuously on the
parameter. -/
private theorem continuous_union_path {V X : Type} [TopologicalSpace V] [TopologicalSpace X]
    (A : Set X) (Φ : V × I → X) (hΦ : Continuous Φ) (K : V → SubcontinuumHyperspace X)
    (hK : ∀ v, (K v).val.val = A ∪ range fun t ↦ Φ (v, t)) : Continuous K := by
  refine continuous_induced_rng.2 (continuous_generateFrom_iff.2 ?_)
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : {v | (K v).val.val ⊆ U} =
        {v | A ⊆ U ∧ ∀ t, Φ (v, t) ∈ U} := by
      ext v
      change (K v).val.val ⊆ U ↔ _
      rw [hK, union_subset_iff, range_subset_iff]; rfl
    change IsOpen {v | (K v).val.val ⊆ U}
    rw [this]
    rw [show {v | A ⊆ U ∧ ∀ t, Φ (v, t) ∈ U} = {_v : V | A ⊆ U} ∩ {v | ∀ t, Φ (v, t) ∈ U} from rfl]
    refine isOpen_const.inter ?_
    have h2 := (isClosedMap_fst_of_compactSpace (X := V) (Y := I) _
      (hU.preimage hΦ).isClosed_compl).isOpen_compl
    convert! h2 using 1
    ext v
    simp only [mem_ofPred_eq, mem_compl_iff, mem_image, mem_preimage, Prod.exists,
      exists_and_right, exists_eq_right, not_exists, not_not]
  · have : {v | ((K v).val.val ∩ U).Nonempty} =
        {v | (A ∩ U).Nonempty} ∪ Prod.fst '' (Φ ⁻¹' U) := by
      ext v
      change ((K v).val.val ∩ U).Nonempty ↔ _
      rw [hK, union_inter_distrib_right, union_nonempty]
      refine or_congr Iff.rfl ⟨?_, ?_⟩
      · rintro ⟨_, ⟨t, rfl⟩, ht⟩; exact ⟨(v, t), ht, rfl⟩
      · rintro ⟨⟨_, t⟩, ht, rfl⟩; exact ⟨_, ⟨t, rfl⟩, ht⟩
    change IsOpen {v | ((K v).val.val ∩ U).Nonempty}
    rw [this]
    exact isOpen_const.union (isOpenMap_fst _ (hU.preimage hΦ))

/-- If through each point near `x` there passes a continuum depending continuously on the point and
equal to `K` at `x`, the condition of Kelley holds for `x` and `K`. -/
private theorem kelley_at {X : Type} [TopologicalSpace X] [T2Space X] {x : X}
    {K : SubcontinuumHyperspace X} {W : Set X} (hW : IsOpen W) (hxW : x ∈ W) (A : Set X)
    (hA : IsClosed A) (Φ : W × I → X) (hΦ : Continuous Φ)
    (hconn : ∀ y : W, IsConnected (A ∪ range fun t ↦ Φ (y, t)))
    (hmem : ∀ y : W, y.val ∈ A ∪ range fun t ↦ Φ (y, t))
    (hxK : A ∪ range (fun t ↦ Φ (⟨x, hxW⟩, t)) = K.val.val)
    {𝒰 : Set (SubcontinuumHyperspace X)} (h𝒰 : IsOpen 𝒰) (hK : K ∈ 𝒰) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, ∃ L ∈ 𝒰, y ∈ L.val.val := by
  let L (y : W) : SubcontinuumHyperspace X :=
    ⟨⟨A ∪ range fun t ↦ Φ (y, t), hA.union (isCompact_range (by fun_prop)).isClosed,
      (hconn y).nonempty⟩, hconn y⟩
  have hL : Continuous L := continuous_union_path A Φ hΦ L fun _ ↦ rfl
  have hLx : L ⟨x, hxW⟩ = K := Subtype.ext (Subtype.ext hxK)
  refine ⟨Subtype.val '' (L ⁻¹' 𝒰), hW.isOpenMap_subtypeVal _ (h𝒰.preimage hL),
    ⟨⟨x, hxW⟩, by rw [mem_preimage, hLx]; exact hK, rfl⟩, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨L y, hy, hmem y⟩

section Fan

variable {S : Set ℝ}

private theorem slope_mem {p : Fan S} (hp : 0 < p.val.1) : p.val.2 / p.val.1 ∈ S := by
  obtain ⟨-, -, s, hs, h⟩ := p.property
  rwa [h, mul_div_cancel_left₀ _ hp.ne']

private theorem const (hS : S.Countable) {C : Set (Fan S)} (hC : IsPreconnected C)
    (hpos : ∀ p ∈ C, 0 < p.val.1) {p q : Fan S}
    (hp : p ∈ C) (hq : q ∈ C) : p.val.2 / p.val.1 = q.val.2 / q.val.1 := by
  refine slope_const hS (hC.image _ continuous_subtypeVal.continuousOn) ?_
    (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  rintro _ ⟨r, hr, rfl⟩
  exact ⟨hpos r hr, slope_mem (hpos r hr)⟩

private theorem eq_of_fst {p q : Fan S} (h : p.val.1 = q.val.1)
    (h' : p.val.2 / p.val.1 = q.val.2 / q.val.1) (hp : 0 < p.val.1) : p = q := by
  refine Subtype.ext (Prod.ext h ?_)
  rw [← h, div_left_inj₀ hp.ne'] at h'
  exact h'

/-- Scaling towards the vertex. -/
private noncomputable def scale (p : Fan S × I) : Fan S :=
  ⟨(p.2.val * p.1.val.1, p.2.val * p.1.val.2), by
    obtain ⟨h0, h1, s, hs, h⟩ := p.1.property
    refine ⟨mul_nonneg p.2.property.1 h0, (mul_le_of_le_one_left h0 p.2.property.2).trans h1, s,
      hs, ?_⟩
    simp only [h]; ring⟩

private theorem continuous_scale : Continuous (scale (S := S)) := by unfold scale; fun_prop

/-- A subcontinuum containing the vertex and `x` contains the segment between them. -/
private theorem segment_subset (hS : S.Countable) {K : Set (Fan S)} (hK : IsClosed K)
    (hKc : IsPreconnected K) {v x : Fan S} (hv : v ∈ K) (hv0 : v.val.1 = 0) (hx : x ∈ K) (t : I) :
    scale (x, t) ∈ K := by
  by_contra hnot
  have ht0 := t.property.1
  have ht1 := t.property.2
  have vertex {p : Fan S} (hp : p.val.1 = 0) : p = v := by
    obtain ⟨-, -, s, -, h1⟩ := p.property
    obtain ⟨-, -, s', -, h2⟩ := v.property
    refine Subtype.ext (Prod.ext (hp.trans hv0.symm) ?_)
    rw [h1, h2, hp, hv0, zero_mul, zero_mul]
  have hx0 : 0 < x.val.1 := by
    refine lt_of_le_of_ne x.property.1 fun h ↦ hnot ?_
    have h1 : scale (x, t) = v := vertex (by change t.val * x.val.1 = 0; rw [← h, mul_zero])
    rwa [h1]
  have htpos : 0 < t.val := by
    refine lt_of_le_of_ne ht0 fun h ↦ hnot ?_
    have h1 : scale (x, t) = v := vertex (by change t.val * x.val.1 = 0; rw [← h, zero_mul])
    rwa [h1]
  set r := t.val * x.val.1 with hr
  have hr0 : 0 < r := mul_pos htpos hx0
  have hrx : r ≤ x.val.1 := mul_le_of_le_one_left hx0.le ht1
  set s := x.val.2 / x.val.1 with hs
  have hx2 : x.val.2 = x.val.1 * s := (mul_div_cancel₀ _ hx0.ne').symm
  -- the points of abscissa `r` and slope near `s` are not in `K`
  obtain ⟨U, hU, hUK⟩ := isOpen_induced_iff.1 hK.isOpen_compl
  have hcont : Continuous fun z : ℝ ↦ (r, r * z) := by fun_prop
  have hmem : (fun z : ℝ ↦ (r, r * z)) ⁻¹' U ∈ 𝓝 s := by
    refine hcont.continuousAt.preimage_mem_nhds (hU.mem_nhds ?_)
    have h1 : scale (x, t) ∈ Subtype.val ⁻¹' U := by rw [hUK]; exact hnot
    have h2 : (scale (x, t)).val = (r, r * s) := by
      refine Prod.ext rfl ?_
      change t.val * x.val.2 = _
      rw [hx2, hr]; ring
    rw [mem_preimage, h2] at h1
    exact h1
  obtain ⟨δ, hδ, hb⟩ := Metric.mem_nhds_iff.1 hmem
  -- two values near `s` which are not slopes
  have avoid (a b : ℝ) (hab : a < b) : ∃ c ∈ Ioo a b, c ∉ S := by
    by_contra! h
    exact Cardinal.Real.Ioo_countable_iff.1 (hS.mono h) |>.not_gt hab
  obtain ⟨a, ⟨ha1, ha2⟩, haS⟩ := avoid (s - δ) s (by linarith)
  obtain ⟨b, ⟨hb1, hb2⟩, hbS⟩ := avoid s (s + δ) (by linarith)
  let O : Set (Fan S) := {p | r < p.val.1 ∧ a * p.val.1 < p.val.2 ∧ p.val.2 < b * p.val.1}
  let F : Set (Fan S) := {p | r ≤ p.val.1 ∧ a * p.val.1 ≤ p.val.2 ∧ p.val.2 ≤ b * p.val.1}
  have hO : IsOpen O := by
    have h1 : Continuous fun p : Fan S ↦ p.val.1 := by fun_prop
    have h2 : Continuous fun p : Fan S ↦ p.val.2 := by fun_prop
    exact (isOpen_lt continuous_const h1).inter ((isOpen_lt (h1.const_mul a) h2).inter
      (isOpen_lt h2 (h1.const_mul b)))
  have hF : IsClosed F := by
    have h1 : Continuous fun p : Fan S ↦ p.val.1 := by fun_prop
    have h2 : Continuous fun p : Fan S ↦ p.val.2 := by fun_prop
    exact (isClosed_le continuous_const h1).inter ((isClosed_le (h1.const_mul a) h2).inter
      (isClosed_le h2 (h1.const_mul b)))
  have hFO : ∀ p ∈ K, p ∈ F → p ∈ O := by
    rintro p hp ⟨h1, h2, h3⟩
    have hp0 : 0 < p.val.1 := hr0.trans_le h1
    obtain ⟨-, -, z, hz, h⟩ := p.property
    rw [h, mul_comm a] at h2
    rw [h, mul_comm b] at h3
    have h2' : a < z := lt_of_le_of_ne (le_of_mul_le_mul_left h2 hp0) fun h ↦ haS (h ▸ hz)
    have h3' : z < b := lt_of_le_of_ne (le_of_mul_le_mul_left h3 hp0) fun h ↦ hbS (h ▸ hz)
    refine ⟨lt_of_le_of_ne h1 fun h4 ↦ ?_, ?_, ?_⟩
    · have h5 : z ∈ Metric.ball s δ := by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith
      have h6 : p ∈ Subtype.val ⁻¹' U := by
        have : p.val = (r, r * z) := Prod.ext h4.symm (by rw [h, ← h4])
        rw [mem_preimage, this]; exact hb h5
      rw [hUK] at h6
      exact h6 hp
    · rw [h, mul_comm a]; exact mul_lt_mul_of_pos_left h2' hp0
    · rw [h, mul_comm b]; exact mul_lt_mul_of_pos_left h3' hp0
  have hxF : x ∈ F := by
    refine ⟨hrx, ?_, ?_⟩
    · rw [hx2, mul_comm a]; exact mul_le_mul_of_nonneg_left ha2.le hx0.le
    · rw [hx2, mul_comm b]; exact mul_le_mul_of_nonneg_left hb1.le hx0.le
  have hvF : v ∉ F := fun h ↦ by
    have := h.1; rw [hv0] at this; exact this.not_gt hr0
  obtain ⟨p, hp, hpO, hpF⟩ := hKc O Fᶜ hO hF.isOpen_compl
    (fun p hp ↦ by
      by_cases h : p ∈ F
      · exact Or.inl (hFO p hp h)
      · exact Or.inr h) ⟨x, hx, hFO x hx hxF⟩ ⟨v, hv, hvF⟩
  exact hpF ⟨hpO.1.le, hpO.2.1.le, hpO.2.2.le⟩

/-- The point of abscissa `(1 - t) min a y₁ + t max b y₁` on the segment through `y`. -/
private noncomputable def along (a b : I) (p : {p : Fan S | 0 < p.val.1} × I) : Fan S :=
  let r := (1 - p.2.val) * min a.val p.1.val.val.1 + p.2.val * max b.val p.1.val.val.1
  ⟨(r, r * (p.1.val.val.2 / p.1.val.val.1)), by
    have h0 := p.2.property.1
    have h1 := p.2.property.2
    have h2 := p.1.val.property.1
    have h3 := p.1.val.property.2.1
    have h4 : 0 ≤ min a.val p.1.val.val.1 := le_min a.property.1 h2
    have h5 : min a.val p.1.val.val.1 ≤ 1 := (min_le_right _ _).trans h3
    have h6 : 0 ≤ max b.val p.1.val.val.1 := le_max_of_le_right h2
    have h7 : max b.val p.1.val.val.1 ≤ 1 := max_le b.property.2 h3
    exact ⟨add_nonneg (mul_nonneg (by linarith) h4) (mul_nonneg h0 h6), by
      change (1 - p.2.val) * min a.val p.1.val.val.1 + p.2.val * max b.val p.1.val.val.1 ≤ 1
      nlinarith, _, slope_mem p.1.property, rfl⟩⟩

private theorem continuous_along (a b : I) : Continuous (along (S := S) a b) := by
  have h : Continuous fun p : {p : Fan S | 0 < p.val.1} × I ↦ p.1.val.val.2 / p.1.val.val.1 :=
    Continuous.div (by fun_prop) (by fun_prop) fun p ↦ p.1.property.ne'
  refine Continuous.subtype_mk (Continuous.prodMk ?_ (Continuous.mul ?_ h)) _ <;> fun_prop

private theorem exists_param {m M r : ℝ} (h : m ≤ r) (h' : r ≤ M) :
    ∃ t : I, (1 - t.val) * m + t.val * M = r := by
  have h0 : r ∈ Icc m M := ⟨h, h'⟩
  rw [← segment_eq_Icc (h.trans h'), segment_eq_image] at h0
  obtain ⟨t, ht, h1⟩ := h0
  exact ⟨⟨t, ht⟩, by simpa using h1⟩

/-- The fan over a compact countable set of slopes has the property of Kelley. -/
private theorem kelley_fan (hS : IsCompact S) (hS' : S.Countable) (hne : S.Nonempty) :
    HasPropertyOfKelley (Fan S) := by
  have hcont := isMetricContinuum_fan hS hne
  have hcomp : CompactSpace (Fan S) := hcont.1.2.1
  refine ⟨hcont.1, fun x K hx 𝒰 h𝒰 hK ↦ ?_⟩
  by_cases hv : ∃ v ∈ K.val.val, v.val.1 = 0
  · obtain ⟨v, hv, hv0⟩ := hv
    refine kelley_at isOpen_univ (mem_univ x) K.val.val K.val.property.1
      (fun p ↦ scale (p.1.val, p.2)) (continuous_scale.comp (by fun_prop)) (fun y ↦ ?_) (fun y ↦ ?_)
      ?_ h𝒰 hK
    · refine IsConnected.union ⟨v, hv, 0, ?_⟩ K.property (isConnected_range
        (continuous_scale.comp (by fun_prop)))
      obtain ⟨-, -, s, -, h⟩ := v.property
      refine Subtype.ext (Prod.ext ?_ ?_)
      · change (0 : ℝ) * _ = _; rw [hv0, zero_mul]
      · change (0 : ℝ) * _ = _; rw [h, hv0, zero_mul, zero_mul]
    · refine Or.inr ⟨1, Subtype.ext (Prod.ext ?_ ?_)⟩ <;> exact one_mul _
    · refine union_eq_left.2 (range_subset_iff.2 fun t ↦ ?_)
      exact segment_subset hS' K.val.property.1 K.property.isPreconnected hv hv0 hx t
  · push Not at hv
    have hpos : ∀ p ∈ K.val.val, 0 < p.val.1 := fun p hp ↦
      lt_of_le_of_ne p.property.1 (hv p hp).symm
    have hc : IsCompact K.val.val := K.val.property.1.isCompact
    have hfst : ContinuousOn (fun p : Fan S ↦ p.val.1) K.val.val := by fun_prop
    obtain ⟨p, hp, hpm⟩ := hc.exists_isMinOn K.val.property.2 hfst
    obtain ⟨q, hq, hqm⟩ := hc.exists_isMaxOn K.val.property.2 hfst
    have hpx : p.val.1 ≤ x.val.1 := hpm hx
    have hxq : x.val.1 ≤ q.val.1 := hqm hx
    let a : I := ⟨p.val.1, p.property.1, p.property.2.1⟩
    let b : I := ⟨q.val.1, q.property.1, q.property.2.1⟩
    refine kelley_at (W := {p : Fan S | 0 < p.val.1})
      (isOpen_lt continuous_const (by fun_prop)) (hpos x hx) ∅ isClosed_empty
      (along a b) (continuous_along a b) (fun y ↦ ?_) (fun y ↦ ?_) ?_ h𝒰 hK
    · rw [empty_union]
      exact isConnected_range ((continuous_along a b).comp (by fun_prop))
    · obtain ⟨t, ht⟩ := exists_param (min_le_right a.val y.val.val.1) (le_max_right b.val _)
      refine Or.inr ⟨t, Subtype.ext (Prod.ext ht ?_)⟩
      change ((1 - t.val) * _ + t.val * _) * _ = _
      rw [ht, mul_div_cancel₀ _ y.property.ne']
    · rw [empty_union]
      have hsub := (K.property.isPreconnected.image _ hfst).Icc_subset (mem_image_of_mem _ hp)
        (mem_image_of_mem _ hq)
      apply Subset.antisymm
      · rintro _ ⟨t, rfl⟩
        have h1 : ((along a b (⟨x, hpos x hx⟩, t)).val.1) ∈ Icc p.val.1 q.val.1 := by
          change (1 - t.val) * min p.val.1 x.val.1 + t.val * max q.val.1 x.val.1 ∈ _
          rw [min_eq_left hpx, max_eq_left hxq]
          have h0 := t.property.1
          have h1 := t.property.2
          constructor <;> nlinarith
        obtain ⟨c, hc, hc1⟩ := hsub h1
        have : c = along a b (⟨x, hpos x hx⟩, t) := by
          refine eq_of_fst hc1 ?_ (hpos c hc)
          rw [const hS' K.property.isPreconnected hpos hc hx]
          exact (mul_div_cancel_left₀ _ ((hpos p hp).trans_le h1.1).ne').symm
        change along a b (⟨x, hpos x hx⟩, t) ∈ K.val.val
        rwa [← this]
      · intro c hc
        obtain ⟨t, ht⟩ := exists_param (hpm hc : p.val.1 ≤ c.val.1) (hqm hc : c.val.1 ≤ q.val.1)
        have ht' : (along a b (⟨x, hpos x hx⟩, t)).val.1 = c.val.1 := by
          change (1 - t.val) * min p.val.1 x.val.1 + t.val * max q.val.1 x.val.1 = _
          rw [min_eq_left hpx, max_eq_left hxq, ht]
        refine ⟨t, eq_of_fst ht' ?_ (ht' ▸ hpos c hc)⟩
        rw [const hS' K.property.isPreconnected hpos hc hx]
        exact mul_div_cancel_left₀ _ (ht' ▸ hpos c hc).ne'

end Fan

/-- The set of slopes of the domain. -/
private noncomputable def T : Set ℝ := insert (-1) harmonic

private theorem isCompact_T : IsCompact T := isCompact_harmonic.insert _

/-- The map which doubles the leg of slope `-1` onto the horizontal axis and halves the others. -/
private noncomputable def fold (p : ℝ × ℝ) : ℝ × ℝ :=
  (p.1 / 2 + max (-p.2) 0 / 2, max p.2 0 / 2)

private theorem continuous_fold : Continuous fold := by unfold fold; fun_prop

private theorem harmonic_nonneg {s : ℝ} (hs : s ∈ harmonic) : 0 ≤ s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact le_rfl
  · positivity

private theorem fold_neg (t : ℝ) (ht : 0 ≤ t) : fold (t, -t) = (t, 0) := by
  simp only [fold, neg_neg, max_eq_left ht, max_eq_right (neg_nonpos.2 ht)]
  exact Prod.ext (by simp only; ring) (by simp)

private theorem fold_nonneg {t y : ℝ} (hy : 0 ≤ y) : fold (t, y) = (t / 2, y / 2) := by
  simp [fold, max_eq_left hy, max_eq_right (neg_nonpos.2 hy)]

/-- The image fan. -/
private abbrev Y : Type := fold '' fanSet T

private theorem mem_Y {p : ℝ × ℝ} (hp : p ∈ fold '' fanSet T) :
    0 ≤ p.1 ∧ p.1 ≤ 1 ∧ (p.2 = 0 ∨ (p.1 ≤ 1 / 2 ∧ ∃ s ∈ harmonic, p.2 = p.1 * s)) := by
  obtain ⟨⟨t, y⟩, ⟨h0, h1, s, hs, h⟩, rfl⟩ := hp
  simp only at h0 h1 h
  rcases hs with rfl | hs
  · rw [h, mul_neg_one, fold_neg t h0]
    exact ⟨h0, h1, Or.inl rfl⟩
  · have hy : 0 ≤ y := h ▸ mul_nonneg h0 (harmonic_nonneg hs)
    rw [fold_nonneg hy]
    refine ⟨by positivity, by simp only; linarith, Or.inr ⟨by simp only; linarith, s, hs, ?_⟩⟩
    simp only [h]; ring

private theorem axis_mem {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : (t, (0 : ℝ)) ∈ fold '' fanSet T :=
  ⟨(t, -t), ⟨h0, h1, -1, mem_insert _ _, by simp⟩, fold_neg t h0⟩

private theorem leg_mem {t s : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1 / 2) (hs : s ∈ harmonic) :
    (t, t * s) ∈ fold '' fanSet T := by
  refine ⟨(2 * t, 2 * t * s), ⟨by simpa using h0, by simp only; linarith, s, Or.inr hs, rfl⟩, ?_⟩
  rw [fold_nonneg (mul_nonneg (by linarith) (harmonic_nonneg hs))]
  exact Prod.ext (by simp only; ring) (by simp only; ring)

private theorem isMetricContinuum_Y : IsMetricContinuum Y := by
  have hX := isMetricContinuum_fan isCompact_T ⟨-1, mem_insert _ _⟩
  have hconn : IsConnected (fanSet T) := isConnected_iff_connectedSpace.2 hX.1.2.2.1
  refine ⟨⟨⟨⟨_, axis_mem le_rfl zero_le_one⟩, ⟨_, axis_mem zero_le_one le_rfl⟩, fun h ↦ ?_⟩,
    isCompact_iff_compactSpace.1 ((isCompact_fanSet isCompact_T).image continuous_fold),
    isConnected_iff_connectedSpace.1 (hconn.image _ continuous_fold.continuousOn),
    inferInstance⟩, inferInstance⟩
  exact zero_ne_one (congrArg (fun p : Y ↦ p.val.1) h)

/-- The map onto the image fan. -/
private noncomputable def f (p : Fan T) : Y := ⟨fold p.val, mem_image_of_mem _ p.property⟩

private theorem continuous_f : Continuous f :=
  (continuous_fold.comp continuous_subtypeVal).subtype_mk _

private theorem isAri_f : PearlTopologyProceedings2.IsAriMap f := by
  classical
  refine ⟨continuous_f, ?_, fun ε hε ↦ ?_⟩
  · rintro ⟨_, p, hp, rfl⟩; exact ⟨⟨p, hp⟩, rfl⟩
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  -- a number between two slopes
  let c : ℝ := 1 / (N + 3 / 2)
  have hc0 : 0 < c := by positivity
  have hcε : c < ε := (one_div_lt_one_div_of_lt (by positivity) (by linarith)).trans hN
  have hcS : c ∉ harmonic := by
    rintro (h | ⟨n, h⟩)
    · exact hc0.ne' h
    · have h1 : (n : ℝ) + 1 = N + 3 / 2 := by
        have := congrArg (·⁻¹) h
        simpa [c] using this
      have h2 : (2 * n + 2 : ℝ) = 2 * N + 3 := by linarith
      have h3 : 2 * n + 2 = 2 * N + 3 := by exact_mod_cast h2
      omega
  let G (p : ℝ × ℝ) : ℝ × ℝ := if c * p.1 ≤ p.2 then (2 * p.1, 2 * p.2) else (p.1, -p.1)
  have hG : ∀ y : Y, G y.val ∈ fanSet T := by
    rintro ⟨p, hp⟩
    obtain ⟨h0, h1, h⟩ := mem_Y hp
    by_cases hcp : c * p.1 ≤ p.2
    · simp only [G, hcp, ite_true]
      rcases h with h | ⟨h2, s, hs, h⟩
      · have hp0 : p.1 = 0 := by
          rw [h] at hcp
          exact le_antisymm (nonpos_of_mul_nonpos_right hcp hc0) h0
        exact ⟨by simp [hp0], by simp [hp0], -1, mem_insert _ _, by simp [hp0, h]⟩
      · exact ⟨by simpa using h0, by simp only; linarith, s, Or.inr hs, by simp only [h]; ring⟩
    · simp only [G, hcp, ite_false]
      exact ⟨h0, h1, -1, mem_insert _ _, by simp⟩
  have hGc : Continuous fun y : Y ↦ G y.val := by
    refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) ?_
    rintro ⟨p, hp⟩ hcp
    obtain ⟨h0, h1, h⟩ := mem_Y hp
    simp only at hcp ⊢
    have hp0 : p.1 = 0 := by
      by_contra hne
      rcases h with h | ⟨h2, s, hs, h⟩
      · rw [h] at hcp
        exact (mul_ne_zero hc0.ne' hne) hcp
      · rw [h, mul_comm] at hcp
        exact hcS (mul_left_cancel₀ hne hcp ▸ hs)
    have hp2 : p.2 = 0 := by rw [← hcp, hp0, mul_zero]
    rw [hp0, hp2]; simp
  refine ⟨fun y ↦ ⟨G y.val, hG y⟩, hGc.subtype_mk _, ?_⟩
  rintro ⟨p, hp⟩
  obtain ⟨h0, h1, h⟩ := mem_Y hp
  have hp2 : 0 ≤ p.2 := by
    rcases h with h | ⟨h2, s, hs, h⟩
    · exact h.ge
    · exact h ▸ mul_nonneg h0 (harmonic_nonneg hs)
  change dist (fold (G p)) p < ε
  by_cases hcp : c * p.1 ≤ p.2
  · have : fold (G p) = p := by
      simp only [G, hcp, ite_true]
      rw [fold_nonneg (by linarith)]
      exact Prod.ext (by simp only; ring) (by simp only; ring)
    rw [this, dist_self]
    exact hε
  · simp only [G, hcp, ite_false]
    rw [fold_neg _ h0, Prod.dist_eq, max_lt_iff]
    refine ⟨by simpa using hε, ?_⟩
    simp only [Real.dist_eq, zero_sub, abs_neg, abs_of_nonneg hp2]
    have := not_le.1 hcp
    nlinarith

private theorem not_kelley_Y : ¬ HasPropertyOfKelley Y := by
  rintro ⟨-, H⟩
  let x : Y := ⟨(1 / 2, 0), axis_mem (by norm_num) (by norm_num)⟩
  let path (t : I) : Y := ⟨(1 / 2 + t.val / 2, 0), axis_mem (by linarith [t.property.1])
    (by linarith [t.property.2])⟩
  have hpath : Continuous path := by fun_prop
  let K : SubcontinuumHyperspace Y := ⟨⟨range path, (isCompact_range hpath).isClosed,
    range_nonempty _⟩, isConnected_range hpath⟩
  let U₁ : Set Y := {p | 1 / 4 < p.val.1}
  let U₂ : Set Y := {p | 3 / 4 < p.val.1}
  have hU₁ : IsOpen U₁ := isOpen_lt continuous_const (by fun_prop)
  have hU₂ : IsOpen U₂ := isOpen_lt continuous_const (by fun_prop)
  let 𝒰 : Set (SubcontinuumHyperspace Y) :=
    {L | L.val.val ⊆ U₁} ∩ {L | (L.val.val ∩ U₂).Nonempty}
  have h𝒰 : IsOpen 𝒰 := by
    refine IsOpen.inter ?_ ?_
    · have h : IsOpen {F : VietorisHyperspace Y | F.val ⊆ U₁} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨U₁, hU₁, rfl⟩)
      exact h.preimage continuous_subtypeVal
    · have h : IsOpen {F : VietorisHyperspace Y | (F.val ∩ U₂).Nonempty} :=
        TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨U₂, hU₂, rfl⟩)
      exact h.preimage continuous_subtypeVal
  have hK : K ∈ 𝒰 := by
    refine ⟨?_, path 1, ⟨1, rfl⟩, ?_⟩
    · rintro _ ⟨t, rfl⟩
      change (1 : ℝ) / 4 < 1 / 2 + t.val / 2
      linarith [t.property.1]
    · change (3 : ℝ) / 4 < 1 / 2 + 1 / 2
      norm_num
  obtain ⟨V, hV, hxV, hVL⟩ := H x K ⟨0, Subtype.ext (by simp [path, x])⟩ 𝒰 h𝒰 hK
  have hs (n : ℕ) : 1 / ((n : ℝ) + 1) ∈ harmonic := Or.inr ⟨n, rfl⟩
  let y (n : ℕ) : Y := ⟨(1 / 2, 1 / 2 * (1 / ((n : ℝ) + 1))),
    leg_mem (by norm_num) le_rfl (hs n)⟩
  have hy : Tendsto y atTop (𝓝 x) := by
    rw [tendsto_subtype_rng]
    refine tendsto_const_nhds.prodMk_nhds ?_
    simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (1 / 2 : ℝ)
  obtain ⟨n, hn⟩ := (hy.eventually (hV.mem_nhds hxV)).exists
  obtain ⟨L, ⟨hL₁, q, hqL, hq⟩, hyL⟩ := hVL _ hn
  have h := slope_const countable_harmonic
    (L.property.isPreconnected.image _ continuous_subtypeVal.continuousOn) (by
      rintro _ ⟨p, hp, rfl⟩
      have hp1 : 1 / 4 < p.val.1 := hL₁ hp
      refine ⟨by linarith, ?_⟩
      obtain ⟨-, -, h | ⟨-, s, hs, h⟩⟩ := mem_Y p.property
      · rw [h, zero_div]; exact mem_insert _ _
      · rwa [h, mul_div_cancel_left₀ _ (by linarith)])
    (mem_image_of_mem _ hyL) (mem_image_of_mem _ hqL)
  have hq1 : 3 / 4 < q.val.1 := hq
  obtain ⟨-, -, h0 | ⟨h0, -⟩⟩ := mem_Y q.property
  · rw [h0, zero_div] at h
    have : 0 < 1 / ((n : ℝ) + 1) := by positivity
    simp only [y] at h
    rw [mul_div_cancel_left₀ _ (by norm_num)] at h
    exact this.ne' h
  · linarith

/-- An approximately right invertible image of a continuum with the property of Kelley need not
have the property of Kelley. -/
public theorem op4486 :
    ¬ PearlTopologyProceedings2.Lewis57BoxerAriMapsPreservePropertyOfKelley := by
  intro H
  exact not_kelley_Y (H (Fan T) Y f (isMetricContinuum_fan isCompact_T ⟨-1, mem_insert _ _⟩)
    isMetricContinuum_Y
    (kelley_fan isCompact_T (countable_harmonic.insert _) ⟨-1, mem_insert _ _⟩)
    isAri_f)

end TopologyByExample.OpenProblems.Resolved.KelleyFans
