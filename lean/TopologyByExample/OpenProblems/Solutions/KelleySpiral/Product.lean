/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.ProductK
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# The doubled spiral continuum times an interval is neither Kelley nor semi-Kelley

Let `K ⊆ X × [0, 1]` be the subcontinuum of `KelleySpiral.ProductK` and `O` its open
`1/40`-thickening.
For `n ≥ 1` the *strip* `St_n` is the set of points `((θ, s), t)` with `s < 0` and
`|-1/s - t - n| < 1/4`. A point of `O` with `s < 0` lies within `1/40` of a point of `K`, which
has `s < 1/2` and so lies on the helix over its own `t`-coordinate; hence the angle `-1/s` of the
point is within `1/20` of `t` modulo `1`, and the point lies in exactly one strip. So the strips
split `O ∩ {s < 0}` into relatively clopen pieces, and a connected subset of `O` meeting `St_n`
lies in `St_n`, where `s < 0`.

* Not Kelley (the argument of J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the
  Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1):
  the points `y_n = ((n, -1/n), 0)` of `St_n` converge to `x = ((0, 0), 0) ∈ K`, and a subcontinuum
  through `y_n` inside `O` cannot reach the region `s > 1/2`, which `K` meets.
* Not semi-Kelley (the argument of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property of being
  semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58 (2017)
  359–369, Theorem 2.2 (2)): the copies `M_n = {((n + t, -1/(n + t)), t)} ⊆ St_n` of the helix
  `M` converge to `M`; any limit of subcontinua `s'_n ⊇ M_n` lying in `K` lies in `K ∩ {s = 0} = M`,
  so `M` is a maximal limit continuum in `K`; so is its mirror image `L` under `τ × id`, and `M`,
  `L` are disjoint.

The strip argument uses the thickening of `K` itself in place of the preimage of a neighbourhood
of the projection of `K` used in the papers; this departure is our own. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Product

/-- The open `1/40`-thickening of `K`. -/
def Oset : Set P := thickening (1 / 40) Kset

/-- The function `-1/s - t - n`, continuous where `s ≠ 0`. -/
def fn (n : ℕ) (p : P) : ℝ := -1 / sP p - tP p - n

/-- The open half-space `s < 0`. -/
def Neg : Set P := {p | sP p < 0}

/-- The half-space `s < 0` is open. -/
theorem isOpen_Neg : IsOpen Neg := isOpen_lt continuous_sP continuous_const

/-- `-1/s - t - n` is continuous on `s < 0`. -/
theorem continuousOn_fn (n : ℕ) : ContinuousOn (fn n) Neg := by
  refine ((continuousOn_const.div continuous_sP.continuousOn fun p hp => ?_).sub
    continuous_tP.continuousOn).sub continuousOn_const
  exact (show sP p < 0 from hp).ne

/-- The strip `St_n`. -/
def St (n : ℕ) : Set P := Neg ∩ fn n ⁻¹' Ioo (-1 / 4) (1 / 4)

/-- The complement region used to separate the strip `St_n` inside `O`. -/
def Vn (n : ℕ) : Set P :=
  {p | -1 / ((n : ℝ) + 2) < sP p} ∪ (Neg ∩ fn n ⁻¹' ({x | 1 / 2 < |x|}))

/-- The strip `St_n` is open. -/
theorem isOpen_St (n : ℕ) : IsOpen (St n) :=
  (continuousOn_fn n).isOpen_inter_preimage isOpen_Neg isOpen_Ioo

/-- The separating region `Vn n` is open. -/
theorem isOpen_Vn (n : ℕ) : IsOpen (Vn n) := by
  refine (isOpen_lt continuous_const continuous_sP).union ?_
  exact (continuousOn_fn n).isOpen_inter_preimage isOpen_Neg
    (isOpen_lt continuous_const continuous_abs)

/-- The strips lie in `s < 0`. -/
theorem St_subset_Neg (n : ℕ) : St n ⊆ Neg := inter_subset_left

/-- The strip `St_n` and the separating region `Vn n` are disjoint. -/
theorem disjoint_St_Vn (n : ℕ) : Disjoint (St n) (Vn n) := by
  rw [Set.disjoint_left]
  rintro p ⟨hneg, hf⟩ (hv | ⟨_, hv⟩)
  · have hs : sP p < 0 := hneg
    have hf' : |fn n p| < 1 / 4 := abs_lt.2 ⟨by have := hf.1; linarith, hf.2⟩
    have ht : tP p ≤ 1 := p.2.property.2
    have ht0 : 0 ≤ tP p := p.2.property.1
    have hφ : -1 / sP p < n + 2 := by
      simp only [fn] at hf'
      have := (abs_lt.1 hf').2
      linarith
    have hpos : 0 < -1 / sP p := div_pos_of_neg_of_neg (by norm_num) hs
    have h2 : (0 : ℝ) < n + 2 := by positivity
    -- `s = -1/φ` with `0 < φ < n + 2`, so `s < -1/(n + 2)`.
    have key : sP p < -1 / ((n : ℝ) + 2) := by
      have e : -sP p = 1 / (-1 / sP p) := by field_simp
      have := one_div_lt_one_div_of_lt hpos hφ
      rw [neg_div]
      linarith
    linarith [show sP p > -1 / ((n : ℝ) + 2) from hv]
  · have hf' : |fn n p| < 1 / 4 := abs_lt.2 ⟨by have := hf.1; linarith, hf.2⟩
    have : 1 / 2 < |fn n p| := hv
    linarith

/-- A point of `O` with `s < 0` has angle `-1/s` within `1/20` of its `t`-coordinate, modulo
`1`. -/
theorem abs_sub_round_lt {p : P} (hp : p ∈ Oset) (hs : sP p < 0) :
    |(-1 / sP p - tP p) - round (-1 / sP p - tP p)| < 1 / 20 := by
  obtain ⟨k, hk, hpk⟩ := mem_thickening_iff.1 hp
  obtain ⟨ha, hsk, ht⟩ := coord_lt_of_dist_lt hpk
  have hk0 := sP_nonneg_of_mem hk
  have hks : sP k < 1 / 2 := by
    have := (abs_lt.1 hsk).1
    linarith
  have hak := aP_eq_of_mem hk hks
  have hap : aP p = ((-1 / sP p : ℝ) : UnitAddCircle) := ang_eq_of_sc_neg hs
  rw [← UnitAddCircle.norm_eq, AddCircle.coe_sub, ← dist_eq_norm]
  rw [hap, hak] at ha
  have h2 := dist_coe_le (tP k) (tP p)
  have h3 : |tP k - tP p| < 1 / 40 := by rw [abs_sub_comm]; exact ht
  calc dist ((-1 / sP p : ℝ) : UnitAddCircle) (tP p : UnitAddCircle)
      ≤ dist ((-1 / sP p : ℝ) : UnitAddCircle) (tP k : UnitAddCircle) +
        dist (tP k : UnitAddCircle) (tP p : UnitAddCircle) := dist_triangle _ _ _
    _ < 1 / 40 + 1 / 40 := add_lt_add_of_lt_of_le ha (h2.trans h3.le)
    _ = 1 / 20 := by norm_num

/-- `O` is covered by the strip `St_n` and the separating region `Vn n`. -/
theorem Oset_subset (n : ℕ) : Oset ⊆ St n ∪ Vn n := by
  intro p hp
  by_cases hv : -1 / ((n : ℝ) + 2) < sP p
  · exact Or.inr (Or.inl hv)
  have hs : sP p < 0 := by
    have : -1 / ((n : ℝ) + 2) < 0 := div_neg_of_neg_of_pos (by norm_num) (by positivity)
    linarith [not_lt.1 hv]
  have hr := abs_sub_round_lt hp hs
  set x := -1 / sP p - tP p with hx
  have hfn : fn n p = x - n := rfl
  by_cases hm : round x = (n : ℤ)
  · left
    refine ⟨hs, ?_⟩
    rw [hm] at hr
    push_cast at hr
    rw [mem_preimage, hfn]
    exact ⟨by linarith [(abs_lt.1 hr).1], by linarith [(abs_lt.1 hr).2]⟩
  · right; right
    refine ⟨hs, ?_⟩
    rw [mem_preimage, hfn]
    have h1 : 1 ≤ |((round x : ℤ) : ℝ) - ((n : ℤ) : ℝ)| := by
      have : 1 ≤ |round x - (n : ℤ)| := Int.one_le_abs (sub_ne_zero.mpr hm)
      exact_mod_cast this
    push_cast at h1
    have := abs_sub_abs_le_abs_sub (((round x : ℤ) : ℝ) - n) (x - n)
    have e : ((round x : ℤ) : ℝ) - n - (x - n) = -(x - round x) := by ring
    rw [e, abs_neg] at this
    change 1 / 2 < |x - n|
    linarith

/-- The strip lemma: a preconnected subset of `O` meeting `St_n` lies in `St_n`. -/
theorem subset_St {C : Set P} (hC : IsPreconnected C) (hCO : C ⊆ Oset) {n : ℕ}
    (hn : (C ∩ St n).Nonempty) : C ⊆ St n :=
  hC.subset_left_of_subset_union (isOpen_St n) (isOpen_Vn n) (disjoint_St_Vn n)
    (hCO.trans (Oset_subset n)) hn

/-! ### The hyperspace points -/

/-- The subcontinuum `K`. -/
def Kh : SubcontinuumHyperspace P :=
  ⟨⟨Kset, isClosed_Kset, isConnected_Kset.nonempty⟩, isConnected_Kset⟩

/-- The helix `M`, as a subcontinuum. -/
def Mh : SubcontinuumHyperspace P :=
  ⟨⟨Mset, isCompact_Mset.isClosed, isConnected_Mset.nonempty⟩, isConnected_Mset⟩

/-- `M_{n+1}` is connected. -/
theorem isConnected_range_mnPt (n : ℕ) : IsConnected (range (mnPt n)) :=
  isConnected_range (continuous_mnPt n)

/-- The copy `M_{n+1}` of the helix on the inner spiral, as a subcontinuum. -/
def Mnh (n : ℕ) : SubcontinuumHyperspace P :=
  ⟨⟨range (mnPt n), (isCompact_range (continuous_mnPt n)).isClosed,
    (isConnected_range_mnPt n).nonempty⟩, isConnected_range_mnPt n⟩

/-- `M_{n+1}` lies in the strip `St_{n+1}`. -/
theorem mnPt_mem_St (n : ℕ) (t : unitInterval) : mnPt n t ∈ St (n + 1) := by
  have h1 := one_le_add n t
  have hs : sP (mnPt n t) = -1 / ((n : ℝ) + 1 + t) := rfl
  have hneg : sP (mnPt n t) < 0 := by
    rw [hs]; exact div_neg_of_neg_of_pos (by norm_num) (by linarith)
  refine ⟨hneg, ?_⟩
  have : fn (n + 1) (mnPt n t) = 0 := by
    change -1 / sP (mnPt n t) - (t : ℝ) - ((n + 1 : ℕ) : ℝ) = 0
    rw [hs]
    push_cast
    field_simp
    ring
  rw [mem_preimage, this]
  norm_num

/-- `M_n → M` in the hyperspace. -/
theorem tendsto_Mnh : Tendsto Mnh atTop (𝓝 Mh) := by
  refine tendsto_of_closeTo isCompact_Mset fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt' hε
  filter_upwards [eventually_ge_atTop N] with n hn
  have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  constructor
  · rintro _ ⟨t, rfl⟩
    exact mem_thickening_iff.2 ⟨mPt t, ⟨t, rfl⟩,
      ((dist_mnPt_mPt n t).trans hle).trans_lt hN⟩
  · rintro _ ⟨t, rfl⟩
    refine mem_thickening_iff.2 ⟨mnPt n t, ⟨t, rfl⟩, ?_⟩
    rw [dist_comm]
    exact ((dist_mnPt_mPt n t).trans hle).trans_lt hN

/-! ### Not Kelley -/

/-- The open region `s > 1/2`. -/
def Wset : Set P := {p | 1 / 2 < sP p}

/-- The Vietoris-open set of subcontinua inside `O` meeting `s > 1/2`. -/
def Uset : Set (SubcontinuumHyperspace P) :=
  {L | L.val.val ⊆ Oset ∧ (L.val.val ∩ Wset).Nonempty}

/-- The set `Uset` is Vietoris-open. -/
theorem isOpen_Uset : IsOpen Uset :=
  continuous_subtypeVal.isOpen_preimage _
    ((isOpen_upper isOpen_thickening).inter
      (isOpen_lower (isOpen_lt continuous_const continuous_sP)))

/-- `K` belongs to `Uset`. -/
theorem Kh_mem_Uset : Kh ∈ Uset := by
  refine ⟨self_subset_thickening (by norm_num) _, bPt 0 0, ?_, ?_⟩
  · exact subset_closure (Or.inl (Or.inl (mem_iUnion.2 ⟨0, Or.inr (mem_range_self _)⟩)))
  · change 1 / 2 < 1 / ((0 : ℕ) + 1 : ℝ)
    norm_num

/-- The points `((n + 1, -1/(n + 1)), 0)` converge to `((0, 0), 0)`. -/
theorem tendsto_mnPt_zero : Tendsto (fun n => mnPt n 0) atTop (𝓝 (mPt 0)) := by
  rw [tendsto_iff_dist_tendsto_zero]
  exact squeeze_zero (fun _ => dist_nonneg) (fun n => dist_mnPt_mPt n 0)
    tendsto_one_div_add_atTop_nhds_zero_nat

/-- A subcontinuum of `O` meeting a strip has `s < 0` throughout. -/
theorem sP_neg_of_subset {L : SubcontinuumHyperspace P} (hLO : L.val.val ⊆ Oset) {n : ℕ}
    (hn : (L.val.val ∩ St n).Nonempty) {w : P} (hw : w ∈ L.val.val) : sP w < 0 :=
  St_subset_Neg n (subset_St L.property.isPreconnected hLO hn hw)

end Product

open Product in
/-- `X × [0, 1]` does not have the property of Kelley. -/
theorem not_hasPropertyOfKelley_prod : ¬ HasPropertyOfKelley (X × unitInterval) := by
  rintro ⟨-, h⟩
  obtain ⟨V, hV, hxV, hVL⟩ :=
    h (mPt 0) Kh (Mset_subset_Kset ⟨0, rfl⟩) Uset isOpen_Uset Kh_mem_Uset
  obtain ⟨n, hn⟩ := (tendsto_mnPt_zero.eventually (hV.mem_nhds hxV)).exists
  obtain ⟨L, ⟨hLO, w, hwL, hwW⟩, hyL⟩ := hVL _ hn
  have := sP_neg_of_subset hLO ⟨_, hyL, mnPt_mem_St n 0⟩ hwL
  have hw : 1 / 2 < sP w := hwW
  linarith

namespace Product

/-- `M` is a maximal limit continuum in `K` (the predicate of `IsSemiKelleyContinuum`). -/
def IsMaxLimitIn (K M : SubcontinuumHyperspace P) : Prop :=
  (M.val.val ⊆ K.val.val ∧ ∃ s : ℕ → SubcontinuumHyperspace P, Tendsto s atTop (𝓝 M)) ∧
    ∃ s : ℕ → SubcontinuumHyperspace P, Tendsto s atTop (𝓝 M) ∧
      ∀ (s' : ℕ → SubcontinuumHyperspace P) (M' : SubcontinuumHyperspace P),
        (∀ n, (s n).val.val ⊆ (s' n).val.val) → Tendsto s' atTop (𝓝 M') →
        M'.val.val ⊆ K.val.val → M' = M

/-- The helix `M` is a maximal limit continuum in `K`. -/
theorem isMaxLimitIn_Mh : IsMaxLimitIn Kh Mh := by
  refine ⟨⟨Mset_subset_Kset, fun _ => Mh, tendsto_const_nhds⟩, Mnh, tendsto_Mnh,
    fun s' M' hss' hs' hM'K => ?_⟩
  apply Subtype.ext; apply Subtype.ext
  refine Subset.antisymm ?_ (subset_of_tendsto_of_subset tendsto_Mnh hs' hss')
  intro z hz
  have hzK : z ∈ Kset := hM'K hz
  rcases (sP_nonneg_of_mem hzK).lt_or_eq with hpos | h0
  · exfalso
    have h1 := eventually_subset_of_tendsto hs' (isOpen_thickening (δ := 1 / 40) (E := Kset))
      (hM'K.trans (self_subset_thickening (by norm_num) _))
    have h2 := eventually_inter_nonempty_of_tendsto hs'
      (isOpen_lt continuous_const continuous_sP) ⟨z, hz, hpos⟩
    obtain ⟨n, hn1, w, hw, hw0⟩ := (h1.and h2).exists
    have := sP_neg_of_subset hn1 ⟨mnPt n 0, hss' n ⟨0, rfl⟩, mnPt_mem_St n 0⟩ hw
    have hw0' : 0 < sP w := hw0
    linarith
  · exact mem_Mset_of_mem hzK h0.symm

/-- Maximal limit continua in `K` are carried to maximal limit continua in `K` by a
homeomorphism preserving `K`. -/
theorem isMaxLimitIn_hyperMap {K M : SubcontinuumHyperspace P} (h : P ≃ₜ P)
    (hK : h '' K.val.val ⊆ K.val.val) (hK' : h.symm '' K.val.val ⊆ K.val.val)
    (hM : IsMaxLimitIn K M) : IsMaxLimitIn K (hyperMap h M) := by
  obtain ⟨⟨hMK, -⟩, s, hs, hmax⟩ := hM
  refine ⟨⟨(image_mono hMK).trans hK, fun _ => hyperMap h M, tendsto_const_nhds⟩,
    fun n => hyperMap h (s n), tendsto_hyperMap h hs, fun s' M' hss' hs' hM'K => ?_⟩
  have key := hmax (fun n => hyperMap h.symm (s' n)) (hyperMap h.symm M')
    (fun n x hx => ⟨h x, hss' n ⟨x, hx, rfl⟩, h.symm_apply_apply x⟩)
    (tendsto_hyperMap h.symm hs') ((image_mono hM'K).trans hK')
  rw [← key]
  apply Subtype.ext; apply Subtype.ext
  simp [hyperMap_val, image_image]

/-- Points of the helix have `s = 0`. -/
theorem sP_of_mem_Mset {p : P} (hp : p ∈ Mset) : sP p = 0 := by
  obtain ⟨t, rfl⟩ := hp; rfl

end Product

open Product in
/-- `X × [0, 1]` is not semi-Kelley. -/
theorem not_isSemiKelleyContinuum_prod :
    ¬ PearlTopologyProceedings1.IsSemiKelleyContinuum (X × unitInterval) := by
  rintro ⟨-, h⟩
  have hM := isMaxLimitIn_Mh
  have hL := isMaxLimitIn_hyperMap tauP tauP_image_Kset tauP_symm_image_Kset hM
  rcases h Kh Mh (hyperMap tauP Mh) hM hL with hsub | hsub
  · obtain ⟨q, hq, hq'⟩ := hsub (show mPt 0 ∈ Mset from ⟨0, rfl⟩)
    have e1 := congrArg sP hq'
    rw [sP_tauP, sP_of_mem_Mset hq, sP_of_mem_Mset ⟨0, rfl⟩] at e1
    norm_num at e1
  · have := sP_of_mem_Mset (hsub ⟨mPt 0, ⟨0, rfl⟩, rfl⟩)
    rw [sP_tauP, sP_of_mem_Mset ⟨0, rfl⟩] at this
    norm_num at this

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
