/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.ConcreteCone
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.CircleArcs
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.VietorisMetric

/-!
# Realizing cone points by subcontinua of the spiral

At positive cone height take a compact interval along the spiral or an arc on its limiting
circle. At zero height take the full limiting circle. Uniform height and angular estimates
give continuity in the Vietoris topology.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Filter Metric
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
noncomputable section

local instance : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩

theorem isClosed_support : IsClosed support := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  intro p hp
  change ¬ (_ ∨ _) at hp
  obtain ⟨hn, hd⟩ := not_or.mp hp
  have hc : Continuous (fun x : unitInterval × Phase => (x.1 : ℝ)) :=
      continuous_subtypeVal.comp continuous_fst
  have hcc := (AddCircle.continuous_mk' (2 * Real.pi)).continuousAt.comp
    ((hc.continuousAt.inv₀ hn).sub (continuousAt_const (y := (1 : ℝ))))
  filter_upwards [hc.continuousAt.eventually_ne hn,
    (continuous_snd.continuousAt.ne_iff_eventually_ne hcc).mp hd] with z h1 h2
  exact not_or.mpr ⟨h1, h2⟩

instance : CompactSpace S := isCompact_iff_compactSpace.mp isClosed_support.isCompact

/-- Move forward by `v` units of ray time. On the limiting circle this rotates the phase by `v`
radians. -/
def advance (x : S) (v : ℝ≥0) : S := by
  let H' := H x / (1 + (v : ℝ) * H x)
  have h0 : 0 ≤ H x := x.val.1.property.1
  have h1 : H x ≤ 1 := x.val.1.property.2
  have den : 0 < 1 + (v : ℝ) * H x := by positivity
  have h' : H' ∈ unitInterval := ⟨div_nonneg h0 den.le,
      (div_le_one den).mpr (h1.trans (le_add_of_nonneg_right (mul_nonneg v.property h0)))⟩
  refine ⟨(⟨H', h'⟩, θ x + ((v : ℝ) : Phase)), ?_⟩
  rcases casesS x with ⟨a, rfl⟩|⟨t, ht, rfl⟩
  · exact Or.inl (zero_div _)
  · right
    change (t : Phase) + ((v : ℝ) : Phase) =
        (((((1 + t)⁻¹ / (1 + (v : ℝ) * (1 + t)⁻¹))⁻¹ - 1) : ℝ) : Phase)
    rw [← AddCircle.coe_add, inv_div, div_inv_eq_mul]
    congr 1
    field_simp [show 1 + t ≠ 0 by linarith]
    ring

theorem advance_H (x : S) (v : ℝ≥0) : H (advance x v) = H x / (1 + (v : ℝ) * H x) := rfl
theorem advance_θ (x : S) (v : ℝ≥0) : θ (advance x v) = θ x + ((v : ℝ) : Phase) := rfl
theorem advance_cont : Continuous (Function.uncurry advance) := by
  apply Continuous.subtype_mk
  apply Continuous.prodMk
  · apply Continuous.subtype_mk
    apply (Hc.comp continuous_fst).div (continuous_const.add
      ((continuous_subtypeVal.comp continuous_snd).mul (Hc.comp continuous_fst)))
    intro p
    have : 0 ≤ H p.1 := p.1.val.1.property.1
    change 1 + (p.2 : ℝ) * H p.1 ≠ 0
    exact ne_of_gt (add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg p.2.property this))
  · exact (θc.comp continuous_fst).add ((AddCircle.continuous_mk' _).comp
      (continuous_subtypeVal.comp continuous_snd))

/-- The angular length in radians of the trace at cone radius `h`, decreasing from a full turn
to zero. -/
def L (h : unitInterval) := 2 * Real.pi * (1 - (h : ℝ))
theorem L_nonneg (h : unitInterval) : 0 ≤ L h :=
    mul_nonneg (by positivity) (sub_nonneg.mpr h.property.2)
/-- The forward displacement at fraction `s` of the trace. At positive radius `h` its initial
value is the reciprocal of `h` minus one. -/
def offset (h s : unitInterval) : ℝ≥0 :=
  ⟨max 0 ((h : ℝ)⁻¹ - 1) + L h * (s : ℝ),
      add_nonneg (le_max_left ..) (mul_nonneg (L_nonneg h) s.property.1)⟩
/-- The path obtained by advancing the starting point through its prescribed interval of
displacements. -/
def trace (p : S × unitInterval) (s : unitInterval) := advance p.1 (offset p.2 s)
theorem trace_cont (p : S × unitInterval) : Continuous (trace p) := by
  apply advance_cont.comp (continuous_const.prodMk _)
  apply Continuous.subtype_mk
  exact continuous_const.add (continuous_const.mul continuous_subtypeVal)
theorem edge_cont : Continuous edge := (continuous_const.prodMk continuous_id).subtype_mk _

/-- The subcontinuum consisting of all points visited by the trace. -/
def traced (p : S × unitInterval) : SubcontinuaHyperspace S :=
  let hc := isCompact_range (trace_cont p)
  ⟨⟨range (trace p), hc.isClosed, range_nonempty _⟩, hc, isConnected_range (trace_cont p)⟩
/-- The whole limiting circle, viewed as a subcontinuum of the compactified winding ray. -/
def fullEdge : SubcontinuaHyperspace S :=
  let hc := isCompact_range edge_cont
  ⟨⟨range edge, hc.isClosed, range_nonempty _⟩, hc, isConnected_range edge_cont⟩
/-- The map representing cone points by subcontinua. At positive radius it uses the trace, and
at the apex it takes the entire limiting circle. -/
def forward (p : S × unitInterval) :=
  if p.2 = 0 then fullEdge else traced p

theorem offset_pos_height (h s : unitInterval) (hp : 0 < (h : ℝ)) :
    (offset h s : ℝ) = (h : ℝ)⁻¹ - 1 + L h * (s : ℝ) := by
  exact congrArg (· + L h * (s : ℝ))
      (max_eq_right (sub_nonneg.mpr ((one_le_inv₀ hp).mpr h.property.2)))

theorem trace_height_le (p : S × unitInterval) (hp : 0 < (p.2 : ℝ)) (s : unitInterval) :
    H (trace p s) ≤ p.2 := by
  change H p.1 / (1 + (offset p.2 s : ℝ) * H p.1) ≤ _
  have h0 : 0 ≤ H p.1 := p.1.val.1.property.1
  have h1 : H p.1 ≤ 1 := p.1.val.1.property.2
  apply (div_le_iff₀ (show 0 < 1 + (offset p.2 s : ℝ) * H p.1 by positivity)).mpr
  rw [offset_pos_height _ _ hp]
  have eq : (p.2 : ℝ) * ((p.2 : ℝ)⁻¹ * H p.1) = H p.1 := by field_simp
  nlinarith [mul_nonneg hp.le (sub_nonneg.mpr h1),
      mul_nonneg (mul_nonneg hp.le h0) (mul_nonneg (L_nonneg p.2) s.property.1)]

theorem phase_dist (x y : ℝ) : dist (x : Phase) (y : Phase) ≤ |x - y| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, ← Real.norm_eq_abs]
  exact QuotientAddGroup.norm_mk_le_norm

theorem hit_phase (p : S × unitInterval) (hp : 0 < (p.2 : ℝ)) (a : Phase) :
    ∃ s : unitInterval, dist (θ (trace p s)) a ≤ 2 * Real.pi * (p.2 : ℝ) := by
  let α := θ p.1 + ((((p.2 : ℝ)⁻¹ - 1 : ℝ)) : Phase)
  let w := AddCircle.equivIco (2 * Real.pi) 0 (a - α)
  have hw : ((w.val : ℝ) : Phase) = a - α := (AddCircle.equivIco _ _).symm_apply_apply _
  have hw0 := w.property.1
  have hw1 : w.val ≤ 2 * Real.pi := by linarith [w.property.2]
  let v := min (L p.2) w.val
  have hv : 0 ≤ v := le_min (L_nonneg _) hw0
  have hvL : v ≤ L p.2 := min_le_left ..
  obtain ⟨s, hs⟩ : ∃ s : unitInterval, L p.2 * (s : ℝ) = v := by
    by_cases hL : L p.2 = 0
    · exact ⟨0, by rw [hL] at hvL ⊢; linarith⟩
    · let s : unitInterval := ⟨v / L p.2, div_nonneg hv (L_nonneg _),
        (div_le_one (lt_of_le_of_ne (L_nonneg _) (Ne.symm hL))).mpr hvL⟩
      exact ⟨s, by change L p.2 * (v / L p.2) = v; field_simp⟩
  refine ⟨s, ?_⟩
  have he : a = α + (w.val : Phase) := by rw [hw]; abel
  change dist (θ p.1 + ((offset p.2 s : ℝ) : Phase)) a ≤ _
  rw [offset_pos_height _ _ hp, hs, AddCircle.coe_add, ← add_assoc]
  change dist (α + (v : Phase)) a ≤ _
  calc
    _ = dist (v : Phase) (w.val : Phase) := by conv_lhs => rw [he, dist_add_left]
    _ ≤ |v - w.val| := phase_dist ..
    _ ≤ _ := by
      rw [abs_of_nonpos (sub_nonpos.mpr (min_le_right ..))]
      dsimp [v, L]
      rcases le_total (2 * Real.pi * (1 - (p.2 : ℝ))) w.val with hh|hh <;>
          simp only [min_eq_left, min_eq_right, hh] <;>
        nlinarith [p.2.property.1, Real.pi_pos]

theorem parametric_compact_family {B Z : Type} [TopologicalSpace B] [TopologicalSpace Z]
    (g : B → unitInterval → Z) (hg : Continuous (Function.uncurry g)) (V : B → VietorisHyperspace Z)
    (hh : ∀ b, (V b).val = range (g b)) : Continuous V := by
  apply Solutions.JonesTContinuous.continuous_vietoris_iff.mpr
  constructor <;> intro U hU
  · have h1 := isClosedMap_fst_of_compactSpace _ (hU.isClosed_compl.preimage hg)
    convert h1.isOpen_compl using 1
    ext b
    change (V b).val ⊆ U ↔ b ∉ Prod.fst '' ((Function.uncurry g) ⁻¹' Uᶜ)
    rw [hh]
    simp [range_subset_iff, Set.mem_image, Prod.exists, Function.uncurry]
  · have h1 := isOpenMap_fst _ (hU.preimage hg)
    convert h1 using 1
    ext b
    change ((V b).val ∩ U).Nonempty ↔ b ∈ Prod.fst '' ((Function.uncurry g) ⁻¹' U)
    rw [hh]
    constructor
    · rintro ⟨_, ⟨s, rfl⟩, hs⟩
      exact ⟨(b, s), hs, rfl⟩
    · rintro ⟨⟨_, s⟩, hs, rfl⟩
      exact ⟨_, mem_range_self s, hs⟩

theorem forward_cont_off : ContinuousOn forward {p | p.2 ≠ 0} := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  let B := {p : S × unitInterval // p.2 ≠ 0}
  let g (p : B) := trace p.val
  have hc : Continuous (Function.uncurry g) := by
    apply advance_cont.comp (Continuous.prodMk _ _)
    · exact continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)
    · apply Continuous.subtype_mk
      have hH : Continuous (fun z : B × unitInterval => (z.1.val.2 : ℝ)) :=
        continuous_subtypeVal.comp (continuous_snd.comp (continuous_subtypeVal.comp continuous_fst))
      have hn (z : B × unitInterval) : (z.1.val.2 : ℝ) ≠ 0 :=
          fun hh => z.1.property (Subtype.ext hh)
      exact (continuous_const.max ((hH.inv₀ hn).sub continuous_const)).add
        ((continuous_const.mul (continuous_const.sub hH)).mul
            (continuous_subtypeVal.comp continuous_snd))
  apply Continuous.subtype_mk
  apply parametric_compact_family g hc _
  intro p
  change (forward p.val).val.val = range (trace p.val)
  rw [forward, ite_eq_right p.property]
  rfl

theorem near_edge (p : S × unitInterval) {ε : ℝ} (he : 0 < ε)
    (hs : (1 + 2 * Real.pi) * (p.2 : ℝ) < ε) : CloseTo ε (forward p).val.val fullEdge.val.val := by
  by_cases h : p.2 = 0
  · simp only [forward, h, ite_true]
    exact ⟨self_subset_thickening he _, self_subset_thickening he _⟩
  have h0 : 0 < (p.2 : ℝ) := lt_of_le_of_ne p.2.property.1 (fun e => h (Subtype.ext e.symm))
  have ha : (p.2 : ℝ) < ε := by nlinarith [mul_pos Real.pi_pos h0]
  have hb : 2 * Real.pi * (p.2 : ℝ) < ε := by linarith
  simp only [forward, h, ite_false]
  constructor
  · rintro _ ⟨s, rfl⟩
    let z := trace p s
    apply mem_thickening_iff.mpr
    refine ⟨edge (θ z), mem_range_self _, ?_⟩
    rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
    constructor
    · change dist (H z) 0 < ε
      rw [Real.dist_0_eq_abs, abs_of_nonneg (show 0 ≤ H z from z.val.1.property.1)]
      exact (trace_height_le p h0 s).trans_lt ha
    · simpa [z, θ, edge] using he
  · rintro _ ⟨a, rfl⟩
    obtain ⟨s, hphase⟩ := hit_phase p h0 a
    apply mem_thickening_iff.mpr
    refine ⟨trace p s, mem_range_self _, ?_⟩
    rw [dist_comm, Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
    constructor
    · change dist (H (trace p s)) 0 < ε
      rw [Real.dist_0_eq_abs,
          abs_of_nonneg (show 0 ≤ H (trace p s) from (trace p s).val.1.property.1)]
      exact (trace_height_le p h0 s).trans_lt ha
    · exact hphase.trans_lt hb

theorem forward_cont : Continuous forward := by
  rw [continuous_iff_continuousAt]
  intro p
  by_cases h : p.2 = 0
  · have ind : IsInducing (Subtype.val : SubcontinuaHyperspace S → VietorisHyperspace S) := ⟨rfl⟩
    apply ind.continuousAt_iff.mpr
    rw [ContinuousAt, TopologicalSpace.tendsto_nhds_generateFrom_iff]
    intro O hO hpt
    have ho : IsOpen O := TopologicalSpace.GenerateOpen.basic _ hO
    change (forward p).val ∈ O at hpt
    rw [forward, ite_eq_left h] at hpt
    obtain ⟨ε, he, hε⟩ := exists_closeTo_mem ho fullEdge.property.1 hpt
    have hc : Continuous (fun x : S × unitInterval => (1 + 2 * Real.pi) * (x.2 : ℝ)) :=
      continuous_const.mul (continuous_subtypeVal.comp continuous_snd)
    have hεp : (1 + 2 * Real.pi) * (p.2 : ℝ) < ε := by
        simpa only [h, Set.Icc.coe_zero, mul_zero] using he
    filter_upwards [hc.continuousAt.eventually_lt continuousAt_const hεp] with q hq
    exact hε _ (near_edge q he hq)
  · exact forward_cont_off.continuousAt
      (isClosed_singleton.isOpen_compl.preimage continuous_snd |>.mem_nhds h)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.Winding
