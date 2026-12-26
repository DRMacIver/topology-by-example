/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.MixingSuspension
import TopologyByExample.OpenProblems.Resolved.RankOneShift
import TopologyByExample.OpenProblems.Resolved.PointedArcs
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Tactic

/-!
# The hyperspaces of subcontinua through a point do not determine a finite graph

For a continuum `X` and a point `p` let `C(p, X)` be the space of subcontinua of `X` containing
`p`. If `X` is the circle or the suspension of a minimal subshift, all the spaces `C(p, X)` are
discs: the proper subcontinua are arcs, described by the lengths of their two parts on both sides
of `p`, and they converge to `X` as one of the lengths tends to infinity (for the circle: as the
sum of the lengths tends to `1`). The suspension is indecomposable, so it is not a circle.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter
open scoped NNReal

namespace TopologyByExample.OpenProblems.Resolved.PointedHyperspace

open PointedArcs MixingSuspension MixingSystem

section Suspension

variable {Ω : Type} [TopologicalSpace Ω] [CompactSpace Ω] [T2Space Ω]
  [TotallyDisconnectedSpace Ω] [Nontrivial Ω]

private theorem susp (S : System Ω) (p : Susp S) :
    Nonempty (OnePoint Quad ≃ₜ {A : SubcontinuumHyperspace (Susp S) // p ∈ A.val.val}) := by
  obtain ⟨ω, t, rfl⟩ := pt_surjective p
  let φ (s : ℝ) : Susp S := pt S ω (t + s)
  have hφ : Continuous φ := (continuous_line ω).comp (by fun_prop)
  have hinj : Function.Injective φ := fun a b h ↦ add_left_cancel (line_injective ω h)
  have h0 : φ 0 = pt S ω t := congrArg (pt S ω) (add_zero t)
  rw [← h0]
  refine nonempty_homeomorph (l := fun z ↦ z.1) (r := fun z ↦ z.2) hφ (by fun_prop) (by fun_prop)
    (fun z ↦ (z.1).coe_nonneg) (fun z ↦ (z.2).coe_nonneg) ?_ ?_ ?_ ?_
  · intro z w h
    have h1 := hinj.image_injective h
    have h2 : -(z.1 : ℝ) ≤ z.2 := by linarith [(z.1).coe_nonneg, (z.2).coe_nonneg]
    have h3 := (Icc_eq_Icc_iff h2).1 h1
    exact Prod.ext (NNReal.coe_injective (neg_injective h3.1)) (NNReal.coe_injective h3.2)
  · intro z h
    obtain ⟨s, hs, h1⟩ : φ (z.2 + 1) ∈ φ '' Icc (-(z.1 : ℝ)) z.2 := h ▸ mem_univ _
    have := hinj h1
    linarith [hs.2]
  · intro K hK hKc hKp hKu
    obtain ⟨a, b, hab⟩ := subset_arc hK hKc.isPreconnected hKu (h0 ▸ hKp)
    have h1 : K ⊆ φ '' Icc (a - t) (b - t) := by
      intro x hx
      obtain ⟨s, hs, rfl⟩ := hab hx
      exact ⟨s - t, ⟨by linarith [hs.1], by linarith [hs.2]⟩,
        congrArg (pt S ω) (add_sub_cancel t s)⟩
    have h2 : φ '' (φ ⁻¹' K ∩ Icc (a - t) (b - t)) = K := by
      rw [image_preimage_inter, inter_eq_left.2 h1]
    obtain ⟨s, hs, hs0⟩ := h1 hKp
    obtain ⟨l, r, hl, hr, -, -, h⟩ := eq_image_Icc hφ
      (isCompact_Icc.inter_left (hK.isClosed.preimage hφ)) hinj.injOn (h2.symm ▸ hKc.isPreconnected)
      ⟨hKp, hinj hs0 ▸ hs⟩
    exact ⟨(⟨l, hl⟩, ⟨r, hr⟩), h.symm.trans h2⟩
  · intro U hU hne
    obtain ⟨x, hx⟩ := hne
    obtain ⟨ω', t', rfl⟩ := pt_surjective x
    have hV : IsOpen {ω' | pt S ω' t' ∈ U} :=
      hU.preimage (continuous_pt.comp (by fun_prop : Continuous fun ω : Ω ↦ (ω, t')))
    obtain ⟨n, hn, hnU⟩ := S.forward ω _ hV ⟨ω', hx⟩ ⌈t - t'⌉
    obtain ⟨m, hm, hmU⟩ := S.backward ω _ hV ⟨ω', hx⟩ ⌊t - t'⌋
    have hn' : t - t' ≤ n := Int.ceil_le.1 hn
    have hm' : (m : ℝ) ≤ t - t' := Int.le_floor.1 hm
    have hφn : φ (t' + n - t) ∈ U := by
      change pt S ω (t + (t' + n - t)) ∈ U
      rw [add_sub_cancel, ← pt_s]; exact hnU
    have hφm : φ (t' + m - t) ∈ U := by
      change pt S ω (t + (t' + m - t)) ∈ U
      rw [add_sub_cancel, ← pt_s]; exact hmU
    refine ⟨Real.toNNReal (t' + n - t) + Real.toNNReal (t - t' - m), fun z hz ↦ ?_⟩
    rcases hz with hz | hz
    · have h1 : t - t' - m ≤ z.1 := by
        refine (Real.le_coe_toNNReal _).trans (NNReal.coe_le_coe.2 (le_trans ?_ hz))
        exact le_add_self
      exact ⟨_, ⟨_, ⟨by linarith, by linarith [(z.2).coe_nonneg]⟩, rfl⟩, hφm⟩
    · have h1 : t' + n - t ≤ z.2 := by
        refine (Real.le_coe_toNNReal _).trans (NNReal.coe_le_coe.2 (le_trans ?_ hz))
        exact le_self_add
      exact ⟨_, ⟨_, ⟨by linarith [(z.1).coe_nonneg], by linarith⟩, rfl⟩, hφn⟩

end Suspension

section Circle

private theorem coe_injOn {q a b s t : ℝ} (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) (hab : b < a + 1)
    (h : ((q + s : ℝ) : UnitAddCircle) = ((q + t : ℝ) : UnitAddCircle)) : s = t := by
  obtain ⟨n, hn⟩ := coe_eq h
  have h1 : (n : ℝ) < 1 := by linarith [hs.2, ht.1]
  have h2 : (-1 : ℝ) < n := by linarith [hs.1, ht.2]
  have h3 : n < 1 := by exact_mod_cast h1
  have h4 : -1 < n := by exact_mod_cast h2
  have h5 : n = 0 := by omega
  rw [h5, Int.cast_zero] at hn
  linarith

private theorem circle (q : UnitAddCircle) :
    Nonempty (OnePoint Quad ≃ₜ {A : SubcontinuumHyperspace UnitAddCircle // q ∈ A.val.val}) := by
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective q
  let φ (s : ℝ) : UnitAddCircle := ((q + s : ℝ) : UnitAddCircle)
  have hφ : Continuous φ := (AddCircle.continuous_mk' 1).comp (by fun_prop)
  have h0 : φ 0 = (q : UnitAddCircle) := congrArg _ (add_zero q)
  have hφ1 (s : ℝ) (n : ℤ) : φ (s + n) = φ s := by
    have : ((n : ℝ) : UnitAddCircle) = 0 := (AddCircle.coe_eq_zero_iff 1).2 ⟨n, by simp⟩
    change ((q + (s + n) : ℝ) : UnitAddCircle) = _
    rw [← add_assoc, AddCircle.coe_add, this, add_zero]
  have hpos (z : Quad) : (0 : ℝ) < 1 + z.1 + z.2 := by linarith [(z.1).coe_nonneg, (z.2).coe_nonneg]
  let l (z : Quad) : ℝ := z.1 / (1 + z.1 + z.2)
  let r (z : Quad) : ℝ := z.2 / (1 + z.1 + z.2)
  have hl0 (z) : 0 ≤ l z := div_nonneg (z.1).coe_nonneg (hpos z).le
  have hr0 (z) : 0 ≤ r z := div_nonneg (z.2).coe_nonneg (hpos z).le
  have hlr (z) : l z + r z = 1 - 1 / (1 + z.1 + z.2) := by
    have := (hpos z).ne'
    simp only [l, r]; field_simp; ring
  have hlt (z) : l z + r z < 1 := by
    rw [hlr]; linarith [one_div_pos.2 (hpos z)]
  change Nonempty (OnePoint Quad ≃ₜ
    {A : SubcontinuumHyperspace UnitAddCircle // (q : UnitAddCircle) ∈ A.val.val})
  rw [← h0]
  refine nonempty_homeomorph (l := l) (r := r) hφ
    (Continuous.div (by fun_prop) (by fun_prop) fun z ↦ (hpos z).ne')
    (Continuous.div (by fun_prop) (by fun_prop) fun z ↦ (hpos z).ne') hl0 hr0 ?_ ?_ ?_ ?_
  · -- the lengths are determined by the arc
    have key (z w : Quad) (h : φ '' Icc (-l z) (r z) = φ '' Icc (-l w) (r w)) :
        r z ≤ r w ∧ l z ≤ l w := by
      have aux : ∀ s ∈ Icc (-l z) (r z), ∃ t ∈ Icc (-l w) (r w), ∃ n : ℤ, s = t + n := by
        intro s hs
        obtain ⟨t, ht, h1⟩ : φ s ∈ φ '' Icc (-l w) (r w) := h ▸ ⟨s, hs, rfl⟩
        obtain ⟨n, hn⟩ := coe_eq h1.symm
        exact ⟨t, ht, n, by linarith⟩
      constructor
      · by_contra! hlt'
        obtain ⟨s, hs1, hs2⟩ := exists_between (show r w < min (r z) (1 - l w) from
          lt_min hlt' (by linarith [hlt w]))
        obtain ⟨t, ht, n, hn⟩ := aux s ⟨by linarith [hr0 w, hl0 z], hs2.le.trans (min_le_left _ _)⟩
        have h1 := hs2.trans_le (min_le_right _ _)
        have h2 : (0 : ℝ) < n := by linarith [ht.2]
        have h3 : (n : ℝ) < 1 := by linarith [ht.1]
        have h4 : 0 < n := by exact_mod_cast h2
        have h5 : n < 1 := by exact_mod_cast h3
        omega
      · by_contra! hlt'
        obtain ⟨s, hs1, hs2⟩ := exists_between (show l w < min (l z) (1 - r w) from
          lt_min hlt' (by linarith [hlt w]))
        obtain ⟨t, ht, n, hn⟩ := aux (-s) ⟨by linarith [hs2.le.trans (min_le_left _ _)],
          by linarith [hr0 z, hl0 w]⟩
        have h1 := hs2.trans_le (min_le_right _ _)
        have h2 : (n : ℝ) < 0 := by linarith [ht.1]
        have h3 : (-1 : ℝ) < n := by linarith [ht.2]
        have h4 : n < 0 := by exact_mod_cast h2
        have h5 : -1 < n := by exact_mod_cast h3
        omega
    intro z w h
    have h1 : r z = r w := (key z w h).1.antisymm (key w z h.symm).1
    have h2 : l z = l w := (key z w h).2.antisymm (key w z h.symm).2
    have h3 : (1 + z.1 + z.2 : ℝ) = 1 + w.1 + w.2 := by
      have h4 := hlr z
      rw [h1, h2, hlr w] at h4
      have h5 : 1 / (1 + z.1 + z.2 : ℝ) = 1 / (1 + w.1 + w.2) := by linarith
      rw [one_div, one_div] at h5
      exact inv_injective h5
    have hz1 : (z.1 : ℝ) = l z * (1 + z.1 + z.2) := (div_mul_cancel₀ _ (hpos z).ne').symm
    have hz2 : (z.2 : ℝ) = r z * (1 + z.1 + z.2) := (div_mul_cancel₀ _ (hpos z).ne').symm
    have hw1 : (w.1 : ℝ) = l w * (1 + w.1 + w.2) := (div_mul_cancel₀ _ (hpos w).ne').symm
    have hw2 : (w.2 : ℝ) = r w * (1 + w.1 + w.2) := (div_mul_cancel₀ _ (hpos w).ne').symm
    refine Prod.ext (NNReal.coe_injective ?_) (NNReal.coe_injective ?_)
    · rw [hz1, hw1, h2, h3]
    · rw [hz2, hw2, h1, h3]
  · intro z h
    obtain ⟨s, hs1, hs2⟩ := exists_between (show r z < 1 - l z by linarith [hlt z])
    obtain ⟨t, ht, h1⟩ : φ s ∈ φ '' Icc (-l z) (r z) := h ▸ mem_univ _
    obtain ⟨n, hn⟩ := coe_eq h1
    have h2 : (n : ℝ) < 0 := by linarith [ht.2]
    have h3 : (-1 : ℝ) < n := by linarith [ht.1]
    have h4 : n < 0 := by exact_mod_cast h2
    have h5 : -1 < n := by exact_mod_cast h3
    omega
  · intro K hK hKc hKp hKu
    obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem K).1 hKu
    obtain ⟨y, rfl⟩ := QuotientAddGroup.mk_surjective y
    let c := Int.fract (y - q)
    have hyc : φ c = (y : UnitAddCircle) := by
      have h1 : c = (y - q) + (-⌊y - q⌋ : ℤ) := by
        push_cast; rw [← sub_eq_add_neg, Int.self_sub_floor]
      rw [h1, hφ1]
      exact congrArg _ (add_sub_cancel q y)
    have hcK : φ c ∉ K := hyc ▸ hy
    have hcK' : φ (c - 1) ∉ K := by
      have := hφ1 c (-1)
      push_cast at this
      rw [sub_eq_add_neg, this]; exact hcK
    have hc0 : 0 ≤ c := Int.fract_nonneg _
    have hc1 : c < 1 := Int.fract_lt_one _
    set S := φ ⁻¹' K ∩ Icc (c - 1) c with hS
    have hSc : IsCompact S := isCompact_Icc.inter_left (hK.isClosed.preimage hφ)
    have hSo : S ⊆ Ioo (c - 1) c := by
      rintro s ⟨hs, hs1, hs2⟩
      refine ⟨lt_of_le_of_ne hs1 ?_, lt_of_le_of_ne hs2 ?_⟩
      · rintro rfl; exact hcK' hs
      · rintro rfl; exact hcK hs
    have hinj : InjOn φ S := by
      intro s hs t ht h
      have hs' := hSo hs
      have ht' := hSo ht
      exact coe_injOn (a := min s t) (b := max s t) ⟨min_le_left _ _, le_max_left _ _⟩
        ⟨min_le_right _ _, le_max_right _ _⟩ (by
          rw [← sub_lt_iff_lt_add', max_sub_min_eq_abs, abs_lt]
          constructor <;> linarith [hs'.1, hs'.2, ht'.1, ht'.2]) h
    have hSK : φ '' S = K := by
      rw [image_preimage_inter]
      refine inter_eq_left.2 fun x _ ↦ ?_
      obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective x
      let d := Int.fract (x - q - c)
      have h1 : d + (c - 1) = (x - q) + (-⌊x - q - c⌋ - 1 : ℤ) := by
        have : d = x - q - c - ⌊x - q - c⌋ := (Int.self_sub_floor _).symm
        rw [this]; push_cast; ring
      refine ⟨d + (c - 1), ⟨by linarith [Int.fract_nonneg (x - q - c)],
        by linarith [Int.fract_lt_one (x - q - c)]⟩, ?_⟩
      rw [h1, hφ1]
      exact congrArg _ (add_sub_cancel q x)
    obtain ⟨a, b, ha, hb, haS, hbS, h⟩ := eq_image_Icc hφ hSc hinj (hSK.symm ▸ hKc.isPreconnected)
      ⟨hKp, by linarith, hc0⟩
    have hab : 0 < 1 - a - b := by linarith [(hSo haS).1, (hSo hbS).2]
    refine ⟨(⟨a / (1 - a - b), div_nonneg ha hab.le⟩, ⟨b / (1 - a - b), div_nonneg hb hab.le⟩), ?_⟩
    have h1 : 1 + a / (1 - a - b) + b / (1 - a - b) = 1 / (1 - a - b) := by
      field_simp; ring
    have h2 : a / (1 - a - b) / (1 + a / (1 - a - b) + b / (1 - a - b)) = a := by
      rw [h1]; field_simp
    have h3 : b / (1 - a - b) / (1 + a / (1 - a - b) + b / (1 - a - b)) = b := by
      rw [h1]; field_simp
    change φ '' Icc (-(a / (1 - a - b) / (1 + a / (1 - a - b) + b / (1 - a - b))))
      (b / (1 - a - b) / (1 + a / (1 - a - b) + b / (1 - a - b))) = K
    rw [h2, h3, ← h, hSK]
  · intro U hU hne
    obtain ⟨x, hx⟩ := hne
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective x
    let c := Int.fract (x - q)
    have hc : φ c ∈ U := by
      have h1 : c = (x - q) + (-⌊x - q⌋ : ℤ) := by
        push_cast; rw [← sub_eq_add_neg, Int.self_sub_floor]
      rw [h1, hφ1]
      have : φ (x - q) = (x : UnitAddCircle) := congrArg _ (add_sub_cancel q x)
      rw [this]; exact hx
    have hc0 : 0 ≤ c := Int.fract_nonneg _
    have hc1 : c < 1 := Int.fract_lt_one _
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 (hU.preimage hφ) c hc
    refine ⟨Real.toNNReal (1 / ε), fun z hz ↦ ?_⟩
    have h1 : 1 / ε < 1 + z.1 + z.2 := by
      have := Real.le_coe_toNNReal (1 / ε)
      rcases hz with hz | hz
      · linarith [NNReal.coe_le_coe.2 hz, (z.2).coe_nonneg]
      · linarith [NNReal.coe_le_coe.2 hz, (z.1).coe_nonneg]
    have h2 : 1 - ε < l z + r z := by
      rw [hlr]
      have := (one_div_lt hε (hpos z)).1 h1
      linarith
    by_cases h3 : c ≤ r z
    · exact ⟨_, ⟨c, ⟨by linarith [hl0 z], h3⟩, rfl⟩, hc⟩
    by_cases h4 : 1 - c ≤ l z
    · refine ⟨_, ⟨c - 1, ⟨by linarith, by linarith [hr0 z]⟩, rfl⟩, ?_⟩
      have := hφ1 c (-1)
      push_cast at this
      rw [sub_eq_add_neg, this]; exact hc
    · refine ⟨_, ⟨r z, ⟨by linarith [hl0 z, hr0 z], le_rfl⟩, rfl⟩, hεU ?_⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith

private theorem isMetricContinuum_circle : IsMetricContinuum UnitAddCircle :=
  ⟨⟨⟨0, ((1 / 2 : ℝ) : UnitAddCircle), fun h ↦ by
    have := coe_injOn (q := 0) (a := 0) (b := 1 / 2) (s := 0) (t := 1 / 2) ⟨le_rfl, by norm_num⟩
      ⟨by norm_num, le_rfl⟩ (by norm_num) (by simpa using h)
    norm_num at this⟩, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- The half of the circle starting at `i / 2`. -/
private noncomputable def half (i : Fin 2) (s : unitInterval) : UnitAddCircle :=
  (((i.val : ℝ) / 2 + s / 2 : ℝ) : UnitAddCircle)

private theorem continuous_half (i : Fin 2) : Continuous (half i) :=
  (AddCircle.continuous_mk' 1).comp (by fun_prop)

private theorem iUnion_half : ⋃ i, range (half i) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective x
  have h1 : ((Int.fract x : ℝ) : UnitAddCircle) = x := by
    have : ((⌊x⌋ : ℝ) : UnitAddCircle) = 0 := (AddCircle.coe_eq_zero_iff 1).2 ⟨⌊x⌋, by simp⟩
    rw [← Int.self_sub_floor, AddCircle.coe_sub, this, sub_zero]
  have h2 := Int.fract_nonneg x
  have h3 := Int.fract_lt_one x
  change (x : UnitAddCircle) ∈ _
  rw [← h1, mem_iUnion]
  by_cases h : Int.fract x ≤ 1 / 2
  · refine ⟨0, ⟨2 * Int.fract x, by linarith, by linarith⟩, ?_⟩
    refine congrArg (fun a : ℝ ↦ (a : UnitAddCircle)) ?_
    simp
  · refine ⟨1, ⟨2 * Int.fract x - 1, by linarith, by linarith⟩, ?_⟩
    refine congrArg (fun a : ℝ ↦ (a : UnitAddCircle)) ?_
    simp only [Fin.val_one, Nat.cast_one]; ring

private theorem isFiniteGraphSpace_circle : Opit2Ch18To37.IsFiniteGraphSpace UnitAddCircle := by
  refine ⟨isMetricContinuum_circle, 2, half, fun i ↦ ?_, ?_, ?_⟩
  · refine (Continuous.isClosedEmbedding (continuous_half i) fun s t h ↦ ?_).isEmbedding
    have := coe_injOn (a := 0) (b := 1 / 2) ⟨by linarith [s.property.1], by linarith [s.property.2]⟩
      ⟨by linarith [t.property.1], by linarith [t.property.2]⟩ (by norm_num) h
    exact Subtype.ext (by linarith)
  · exact iUnion_half
  · have key (s t : unitInterval) (h : half 0 s = half 1 t) :
        (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1) := by
      obtain ⟨n, hn⟩ := coe_eq h
      simp only [Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one] at hn
      have hs := s.property
      have ht := t.property
      have h1 : (n : ℝ) ≤ 0 := by linarith [hs.2, ht.1]
      have h2 : (-1 : ℝ) ≤ n := by linarith [hs.1, ht.2]
      have h3 : n ≤ 0 := by exact_mod_cast h1
      have h4 : -1 ≤ n := by exact_mod_cast h2
      obtain rfl | rfl : n = 0 ∨ n = -1 := by omega
      · push_cast at hn
        exact ⟨Or.inr (Subtype.ext (le_antisymm hs.2 (by
          change (1 : ℝ) ≤ s.val; linarith [ht.1]))), Or.inl (Subtype.ext (le_antisymm (by
          change t.val ≤ (0 : ℝ); linarith [hs.2]) ht.1))⟩
      · push_cast at hn
        exact ⟨Or.inl (Subtype.ext (le_antisymm (by
          change s.val ≤ (0 : ℝ); linarith [ht.2]) hs.1)), Or.inr (Subtype.ext (le_antisymm ht.2 (by
          change (1 : ℝ) ≤ t.val; linarith [hs.1])))⟩
    intro i j hij s t h
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact key s t h
    · exact (key t s h.symm).symm
    · exact absurd rfl hij

private theorem isDecomposable_circle : IsDecomposableContinuum UnitAddCircle := by
  have hI : IsConnected (univ : Set unitInterval) := isConnected_univ
  have hne (i j : Fin 2) (hij : i ≠ j) : range (half i) ≠ univ := by
    intro h
    obtain ⟨s, hs⟩ : half j ⟨1 / 2, by norm_num, by norm_num⟩ ∈ range (half i) := h ▸ mem_univ _
    obtain ⟨n, hn⟩ := coe_eq hs
    have hs1 := s.property.1
    have hs2 := s.property.2
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · simp at hn
      have h1 : (n : ℝ) < 0 := by linarith
      have h2 : (-1 : ℝ) < n := by linarith
      have h3 : n < 0 := by exact_mod_cast h1
      have h4 : -1 < n := by exact_mod_cast h2
      omega
    · simp at hn
      have h1 : (0 : ℝ) < n := by linarith
      have h2 : (n : ℝ) < 1 := by linarith
      have h3 : 0 < n := by exact_mod_cast h1
      have h4 : n < 1 := by exact_mod_cast h2
      omega
    · exact absurd rfl hij
  refine ⟨isMetricContinuum_circle.1, range (half 0), range (half 1),
    isCompact_range (continuous_half 0), isConnected_range (continuous_half 0),
    hne 0 1 (by decide), isCompact_range (continuous_half 1),
    isConnected_range (continuous_half 1), hne 1 0 (by decide), ?_⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (iUnion_half ▸ mem_univ x)
  fin_cases i
  · exact Or.inl hi
  · exact Or.inr hi

end Circle

private theorem isDecomposable_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hY : IsContinuum Y) (hX : IsDecomposableContinuum X) :
    IsDecomposableContinuum Y := by
  obtain ⟨-, A, B, hA, hAc, hAu, hB, hBc, hBu, hAB⟩ := hX
  have hu {C : Set X} (hC : C ≠ univ) : h '' C ≠ univ := fun h1 ↦ hC (by
    rw [← h.preimage_image C, h1, preimage_univ])
  exact ⟨hY, h '' A, h '' B, hA.image h.continuous, hAc.image _ h.continuous.continuousOn, hu hAu,
    hB.image h.continuous, hBc.image _ h.continuous.continuousOn, hu hBu, by
      rw [← image_union, hAB, image_univ, h.surjective.range_eq]⟩

/-- **TBE-OP-4457.** The circle and the suspension of a minimal subshift are not homeomorphic, but
for both of them every space of subcontinua through a point is a disc. -/
public theorem op4457 : Opit2Ch18To37.PellicerCovarrubiasFiniteGraphUniqueKSpace := by
  let S := RankOneShift.system
  have hX := isIndecomposableContinuum S
  have key (p : Susp S) (q : UnitAddCircle) :
      Nonempty ({A : SubcontinuumHyperspace (Susp S) // p ∈ A.val.val} ≃ₜ
        {B : SubcontinuumHyperspace UnitAddCircle // q ∈ B.val.val}) := by
    obtain ⟨f⟩ := susp S p
    obtain ⟨g⟩ := circle q
    exact ⟨f.symm.trans g⟩
  obtain ⟨⟨p₀, -, -⟩, -⟩ := hX.1
  refine ⟨UnitAddCircle, Susp S, inferInstance, inferInstance, isFiniteGraphSpace_circle,
    isMetricContinuum S, ?_, fun p ↦ ⟨0, key p 0⟩, fun q ↦ ⟨p₀, key p₀ q⟩⟩
  rintro ⟨h⟩
  exact hX.2 (isDecomposable_of_homeomorph h.symm hX.1 isDecomposable_circle)

end TopologyByExample.OpenProblems.Resolved.PointedHyperspace
