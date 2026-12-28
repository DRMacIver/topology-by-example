/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.WhitneyLevels
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic

/-!
# Replacing a point of a continuum by a triod

Let `wave` be a path of period three in a simple triod, which goes from the centre to the end point
of the first leg, back to the centre, and then in the same way through the other legs. For a point
`p` of a compact metric space `P` let the points `z ≠ p` carry the value of the path at the time
`1 / dist z p`, and let `p` carry all points of the triod. In this way we obtain a compact space
`Body p` with a map onto `P`, which has only one fibre with more than one point. A connected closed
set whose image has more than one point is the full preimage of its image (`mem_of_mem_image`).
Every subcontinuum near the triod with legs of length `1/2` is contained in the triod
(`eventually_subset_triod`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.TriodBlowUp

open OpenProblems

/-- A path of period three through the legs of a triod. -/
@[expose] noncomputable def wave (θ : ℝ) (i : Fin 3) : ℝ :=
  max 0 (1 - 6 * ‖(((θ - i) / 3 : ℝ) : UnitAddCircle)‖)

theorem continuous_wave : Continuous wave := by
  refine continuous_pi fun i ↦ continuous_const.max (continuous_const.sub (continuous_const.mul ?_))
  exact continuous_norm.comp ((AddCircle.continuous_mk' 1).comp (by fun_prop))

theorem periodic_wave : Function.Periodic wave 3 := by
  intro θ
  funext i
  have h1 : (((θ + 3 - i) / 3 : ℝ) : UnitAddCircle) = (((θ - i) / 3 : ℝ) : UnitAddCircle) := by
    rw [show (θ + 3 - (i : ℝ)) / 3 = (θ - i) / 3 + 1 by ring]
    exact AddCircle.coe_add_period 1 _
  unfold wave
  rw [h1]

theorem wave_nonneg (θ : ℝ) (i : Fin 3) : 0 ≤ wave θ i := le_max_left _ _

/-- The path is in a leg only near the times at which it reaches the end of the leg. -/
theorem exists_near {θ : ℝ} {i : Fin 3} (h : 0 < wave θ i) :
    ∃ n : ℤ, |θ - (3 * n + (i : ℕ) : ℤ)| < 1 / 2 := by
  have h1 := (lt_max_iff.mp h).resolve_left (lt_irrefl _)
  rw [UnitAddCircle.norm_eq] at h1
  refine ⟨round ((θ - i) / 3), ?_⟩
  push_cast
  have h2 : θ - (3 * (round ((θ - i) / 3) : ℝ) + (i : ℕ)) =
      3 * ((θ - i) / 3 - round ((θ - i) / 3)) := by ring
  rw [h2, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 3)]
  linarith

theorem wave_peak (n : ℤ) (i : Fin 3) : wave ((3 * n + (i : ℕ) : ℤ) : ℝ) i = 1 := by
  unfold wave
  rw [UnitAddCircle.norm_eq]
  have h1 : (((3 * n + (i : ℕ) : ℤ) : ℝ) - i) / 3 = n := by
    push_cast
    ring
  rw [h1, round_intCast]
  norm_num

/-- The points at height `1/2`. -/
private theorem wave_half (i : Fin 3) : wave ((i : ℕ) + 1 / 4) i = 1 / 2 := by
  unfold wave
  have h1 : (((i : ℕ) : ℝ) + 1 / 4 - i) / 3 = 1 / 12 := by ring
  rw [h1, (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr (by norm_num [abs_of_pos])]
  norm_num [abs_of_pos]

private theorem wave_eq_zero {θ : ℝ} {n : ℤ} {i j : Fin 3} (hij : i ≠ j)
    (h : |θ - (3 * n + (i : ℕ) : ℤ)| < 1 / 2) : wave θ j = 0 := by
  refine le_antisymm (not_lt.mp fun h1 ↦ ?_) (wave_nonneg _ _)
  obtain ⟨m, hm⟩ := exists_near h1
  have h2 : |((3 * n + (i : ℕ) : ℤ) : ℝ) - ((3 * m + (j : ℕ) : ℤ) : ℝ)| < 1 := by
    rw [abs_lt] at h hm ⊢
    constructor <;> linarith [h.1, h.2, hm.1, hm.2]
  have h3 : |(3 * n + (i : ℕ) : ℤ) - (3 * m + (j : ℕ) : ℤ)| < 1 := by exact_mod_cast h2
  have h4 := Int.abs_lt_one_iff.mp h3
  have h5 := i.isLt
  have h6 := j.isLt
  exact hij (Fin.ext (by omega))

/-- The points of the small triod are points of the triod. -/
private theorem exists_half (θ : ℝ) : ∃ θ', wave θ' = fun i ↦ min (1 / 2) (wave θ i) := by
  by_cases h : ∃ i, 1 / 2 < wave θ i
  · obtain ⟨i, hi⟩ := h
    obtain ⟨n, hn⟩ := exists_near ((by norm_num : (0 : ℝ) < 1 / 2).trans hi)
    refine ⟨(i : ℕ) + 1 / 4, funext fun j ↦ ?_⟩
    by_cases hij : i = j
    · subst hij
      rw [wave_half, min_eq_left hi.le]
    · have h2 : wave ((i : ℕ) + 1 / 4) j = 0 := wave_eq_zero (n := 0) hij (by
        push_cast
        rw [abs_lt]
        constructor <;> linarith)
      rw [h2, wave_eq_zero hij hn, min_eq_right (by norm_num)]
  · push Not at h
    exact ⟨θ, funext fun i ↦ (min_eq_right (h i)).symm⟩

/-- A part of the path which meets all legs reaches the end of a leg. -/
theorem exists_peak {S : Set ℝ} (hS : S.OrdConnected) (h : ∀ i, ∃ s ∈ S, 0 < wave s i) :
    ∃ s ∈ S, ∃ i, wave s i = 1 := by
  choose s hs hs' using h
  choose n hn using fun i ↦ exists_near (hs' i)
  -- the middle one of the three times
  have key (i j k : Fin 3) (h1 : 3 * n i + (i : ℕ) < 3 * n j + (j : ℕ))
      (h2 : 3 * n j + (j : ℕ) < 3 * n k + (k : ℕ)) : ∃ s ∈ S, ∃ i, wave s i = 1 := by
    refine ⟨_, hS.out (hs i) (hs k) ⟨?_, ?_⟩, j, wave_peak (n j) j⟩
    · have h3 : ((3 * n i + (i : ℕ) : ℤ) : ℝ) + 1 ≤ (3 * n j + (j : ℕ) : ℤ) := by exact_mod_cast h1
      linarith [(abs_lt.mp (hn i)).2]
    · have h3 : ((3 * n j + (j : ℕ) : ℤ) : ℝ) + 1 ≤ (3 * n k + (k : ℕ) : ℤ) := by exact_mod_cast h2
      linarith [(abs_lt.mp (hn k)).1]
  by_contra hc
  have k01 : ¬ (3 * n 0 + 0 < 3 * n 1 + 1 ∧ 3 * n 1 + 1 < 3 * n 2 + 2) := fun h ↦
    hc (key 0 1 2 h.1 h.2)
  have k02 : ¬ (3 * n 0 + 0 < 3 * n 2 + 2 ∧ 3 * n 2 + 2 < 3 * n 1 + 1) := fun h ↦
    hc (key 0 2 1 h.1 h.2)
  have k10 : ¬ (3 * n 1 + 1 < 3 * n 0 + 0 ∧ 3 * n 0 + 0 < 3 * n 2 + 2) := fun h ↦
    hc (key 1 0 2 h.1 h.2)
  have k12 : ¬ (3 * n 1 + 1 < 3 * n 2 + 2 ∧ 3 * n 2 + 2 < 3 * n 0 + 0) := fun h ↦
    hc (key 1 2 0 h.1 h.2)
  have k20 : ¬ (3 * n 2 + 2 < 3 * n 0 + 0 ∧ 3 * n 0 + 0 < 3 * n 1 + 1) := fun h ↦
    hc (key 2 0 1 h.1 h.2)
  have k21 : ¬ (3 * n 2 + 2 < 3 * n 1 + 1 ∧ 3 * n 1 + 1 < 3 * n 0 + 0) := fun h ↦
    hc (key 2 1 0 h.1 h.2)
  omega

section Space

variable {P : Type*} [MetricSpace P] (p : P)

/-- The points of `P`, with the point `p` replaced by a triod. -/
@[expose] def carrier : Set (P × (Fin 3 → ℝ)) :=
  {z | z.2 ∈ range wave ∧ (z.1 = p ∨ z.2 = wave (dist z.1 p)⁻¹)}

/-- The space `P`, with the point `p` replaced by a triod. -/
abbrev Body : Type _ := ↥(carrier p)

theorem isCompact_carrier [CompactSpace P] : IsCompact (carrier p) := by
  have h1 : IsCompact (range wave) := by
    rw [← periodic_wave.image_Icc (by norm_num) 0]
    exact isCompact_Icc.image continuous_wave
  refine (isCompact_univ.prod h1).of_isClosed_subset ?_ fun z hz ↦ ⟨mem_univ _, hz.1⟩
  have h0 : IsClosed {z : P × (Fin 3 → ℝ) | z.2 ∈ range wave} :=
    h1.isClosed.preimage continuous_snd
  suffices h : IsClosed {z : P × (Fin 3 → ℝ) | z.1 = p ∨ z.2 = wave (dist z.1 p)⁻¹} from h0.inter h
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hz1 : z.1 ≠ p := fun h ↦ hz (.inl h)
  have hz2 : z.2 ≠ wave (dist z.1 p)⁻¹ := fun h ↦ hz (.inr h)
  have h2 : ContinuousAt (fun z : P × (Fin 3 → ℝ) ↦ wave (dist z.1 p)⁻¹) z :=
    continuous_wave.continuousAt.comp
      (f := fun z : P × (Fin 3 → ℝ) ↦ (dist z.1 p)⁻¹)
      ((continuous_fst.dist continuous_const).continuousAt.inv₀ (dist_ne_zero.mpr hz1))
  filter_upwards [continuous_fst.continuousAt.eventually_ne hz1,
    (continuous_snd.continuousAt.ne_iff_eventually_ne h2).mp hz2] with y hy hy'
  exact fun h ↦ h.elim hy hy'

instance [CompactSpace P] : CompactSpace (Body p) :=
  isCompact_iff_compactSpace.mp (isCompact_carrier p)

variable {p}

/-- The points of the triod. -/
@[expose] noncomputable def tip (θ : ℝ) : Body p := ⟨(p, wave θ), ⟨θ, rfl⟩, .inl rfl⟩

theorem eq_tip {z : Body p} (hz : z.val.1 = p) : ∃ θ, z = tip θ := by
  obtain ⟨θ, hθ⟩ := z.property.1
  exact ⟨θ, Subtype.ext (Prod.ext hz hθ.symm)⟩

theorem continuous_tip : Continuous (tip : ℝ → Body p) :=
  (continuous_const.prodMk continuous_wave).subtype_mk _

theorem surjective_fst : Function.Surjective fun z : Body p ↦ z.val.1 :=
  fun x ↦ ⟨⟨(x, wave (dist x p)⁻¹), ⟨_, rfl⟩, .inr rfl⟩, rfl⟩

theorem eq_of_fst_eq {y z : Body p} (h : y.val.1 = z.val.1) (hz : z.val.1 ≠ p) : y = z := by
  refine Subtype.ext (Prod.ext h ?_)
  rw [y.property.2.resolve_left (h ▸ hz), z.property.2.resolve_left hz, h]

instance [CompactSpace P] [ConnectedSpace P] : ConnectedSpace (Body p) := by
  have hc : Continuous fun z : Body p ↦ z.val.1 := continuous_fst.comp continuous_subtypeVal
  have h1 (x : P) : IsConnected ((fun z : Body p ↦ z.val.1) ⁻¹' {x}) := by
    by_cases hx : x = p
    · subst hx
      convert! isConnected_range (continuous_tip (p := x)) using 1
      ext z
      constructor
      · intro hz
        obtain ⟨θ, rfl⟩ := eq_tip hz
        exact ⟨θ, rfl⟩
      · rintro ⟨θ, rfl⟩
        rfl
    · obtain ⟨z, hz⟩ := surjective_fst (p := p) x
      have h2 : (fun z : Body p ↦ z.val.1) ⁻¹' {x} = {z} := by
        ext y
        exact ⟨fun hy ↦ eq_of_fst_eq (hy.trans hz.symm) fun h ↦ hx (hz.symm.trans h),
          fun hy ↦ hy ▸ hz⟩
      rw [h2]
      exact isConnected_singleton
  have h2 : IsQuotientMap fun z : Body p ↦ z.val.1 :=
    hc.isClosedMap.isQuotientMap hc surjective_fst
  obtain ⟨z, -⟩ := surjective_fst (p := p) p
  refine connectedSpace_iff_connectedComponent.mpr ⟨z, ?_⟩
  rw [← h2.preimage_connectedComponent h1, PreconnectedSpace.connectedComponent_eq_univ,
    preimage_univ]

/-- A closed connected set whose image has more than one point is the preimage of its image. -/
theorem mem_of_mem_image {C : Set (Body p)} (hC : IsClosed C) (hCp : IsPreconnected C)
    (hn : ((fun z : Body p ↦ z.val.1) '' C).Nontrivial) {z : Body p}
    (hz : z.val.1 ∈ (fun z : Body p ↦ z.val.1) '' C) : z ∈ C := by
  classical
  obtain ⟨y, hy, hyz⟩ := hz
  have hyz : y.val.1 = z.val.1 := hyz
  by_cases hzp : z.val.1 = p
  · obtain ⟨θ, rfl⟩ := eq_tip hzp
    obtain ⟨_, ⟨x, hx, rfl⟩, hxp⟩ := hn.exists_ne p
    have h1 : IsPreconnected ((fun z : Body p ↦ dist z.val.1 p) '' C) :=
      hCp.image _ (by fun_prop)
    have h2 : Icc 0 (dist x.val.1 p) ⊆ (fun z : Body p ↦ dist z.val.1 p) '' C :=
      h1.ordConnected.out ⟨y, hy, by simp only [hyz, hzp, dist_self]⟩ ⟨x, hx, rfl⟩
    -- times at which the path is at the given point
    let r (n : ℕ) : ℝ := (θ + n * 3)⁻¹
    have hr : Tendsto (fun n : ℕ ↦ θ + n * 3) atTop atTop :=
      tendsto_atTop_add_const_left _ _
        (tendsto_natCast_atTop_atTop.atTop_mul_const (by norm_num))
    have hr0 : Tendsto r atTop (𝓝 0) := tendsto_inv_atTop_zero.comp hr
    have h3 : ∀ᶠ n in atTop, ∃ c ∈ C, dist c.val.1 p = r n ∧ 0 < r n := by
      filter_upwards [hr.eventually_gt_atTop 0,
        hr0.eventually (Iio_mem_nhds (dist_pos.mpr hxp))] with n h3 h4
      have h5 : 0 < r n := inv_pos.mpr h3
      obtain ⟨c, hc, hce⟩ := h2 ⟨h5.le, le_of_lt h4⟩
      exact ⟨c, hc, hce, h5⟩
    refine hC.mem_of_frequently_of_tendsto (f := fun n ↦ if h : ∃ c ∈ C, dist c.val.1 p = r n ∧
      0 < r n then h.choose else y) (b := atTop) (Eventually.frequently ?_) ?_
    · filter_upwards [h3] with n h
      rw [dite_eq_left h]
      exact h.choose_spec.1
    · rw [tendsto_subtype_rng, nhds_prod_eq, tendsto_prod_iff']
      constructor
      · refine tendsto_iff_dist_tendsto_zero.mpr (hr0.congr' ?_)
        filter_upwards [h3] with n h
        rw [dite_eq_left h]
        exact h.choose_spec.2.1.symm
      · refine tendsto_const_nhds.congr' ?_
        filter_upwards [h3] with n h
        rw [dite_eq_left h]
        obtain ⟨-, h4, h5⟩ := h.choose_spec
        have h6 : h.choose.val.1 ≠ p := dist_ne_zero.mp (h4.trans_ne h5.ne')
        rw [h.choose.property.2.resolve_left h6, h4, inv_inv]
        exact ((periodic_wave.nat_mul n) θ).symm
  · exact eq_of_fst_eq hyz hzp ▸ hy

variable (p) in
/-- The triod. -/
@[expose] noncomputable def triod : SubcontinuumHyperspace (Body p) :=
  ⟨⟨{z | z.val.1 = p}, isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const,
    ⟨tip 0, rfl⟩⟩, by
      convert! isConnected_range (continuous_tip (p := p)) using 1
      ext z
      constructor
      · intro hz
        obtain ⟨θ, rfl⟩ := eq_tip hz
        exact ⟨θ, rfl⟩
      · rintro ⟨θ, rfl⟩
        rfl⟩

/-- A point of the triod with legs of length `1/2`. -/
private noncomputable def halfTip (θ : ℝ) : Body p :=
  ⟨(p, fun i ↦ min (1 / 2) (wave θ i)), exists_half θ, .inl rfl⟩

private theorem continuous_halfTip : Continuous (halfTip : ℝ → Body p) :=
  (continuous_const.prodMk (continuous_pi fun i ↦ continuous_const.min
    ((continuous_apply i).comp continuous_wave))).subtype_mk _

variable (p) in
/-- Every subcontinuum near a certain subcontinuum of the triod is contained in the triod. -/
theorem eventually_subset_triod : ∃ D : SubcontinuumHyperspace (Body p),
    D.val.val ⊆ (triod p).val.val ∧ ∀ᶠ K in 𝓝 D, K.val.val ⊆ (triod p).val.val := by
  have hc : IsCompact (range (halfTip : ℝ → Body p)) := by
    have h1 : Function.Periodic (halfTip : ℝ → Body p) 3 := fun θ ↦ by
      unfold halfTip
      simp only [periodic_wave θ]
    rw [← h1.image_Icc (by norm_num) 0]
    exact isCompact_Icc.image continuous_halfTip
  let D : SubcontinuumHyperspace (Body p) :=
    ⟨⟨range halfTip, hc.isClosed, range_nonempty _⟩, isConnected_range continuous_halfTip⟩
  have hcoord (i : Fin 3) : Continuous fun z : Body p ↦ z.val.2 i :=
    (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)
  have h1 (i : Fin 3) : ∀ᶠ K : SubcontinuumHyperspace (Body p) in 𝓝 D,
      (K.val.val ∩ {z | 0 < z.val.2 i}).Nonempty := by
    refine ((Resolved.Hyperspaces.isOpen_meets (isOpen_lt continuous_const (hcoord i))).preimage
      continuous_subtypeVal).mem_nhds ⟨halfTip ((3 * 0 + (i : ℕ) : ℤ) : ℝ), ⟨_, rfl⟩, ?_⟩
    change 0 < min (1 / 2) (wave _ i)
    rw [wave_peak]
    norm_num
  have h2 (i : Fin 3) : ∀ᶠ K : SubcontinuumHyperspace (Body p) in 𝓝 D,
      K.val.val ⊆ {z | z.val.2 i < 1} := by
    refine ((Resolved.Hyperspaces.isOpen_subset (isOpen_lt (hcoord i) continuous_const)).preimage
      continuous_subtypeVal).mem_nhds ?_
    rintro _ ⟨θ, rfl⟩
    exact (min_le_left _ _).trans_lt (by norm_num)
  refine ⟨D, by rintro _ ⟨θ, rfl⟩; rfl, ?_⟩
  filter_upwards [eventually_all.mpr h1, eventually_all.mpr h2] with K hK1 hK2 z hz
  by_contra hzp
  have hzp : z.val.1 ≠ p := hzp
  by_cases hp : p ∈ (fun z : Body p ↦ z.val.1) '' K.val.val
  · have h3 : (tip ((3 * 0 + ((0 : Fin 3) : ℕ) : ℤ) : ℝ) : Body p) ∈ K.val.val :=
      mem_of_mem_image K.val.property.1 K.property.isPreconnected
        ⟨_, ⟨z, hz, rfl⟩, p, hp, hzp⟩ hp
    exact absurd (hK2 0 h3) (by
      change ¬ wave _ 0 < 1
      rw [wave_peak]
      exact lt_irrefl _)
  · have h3 (y : Body p) (hy : y ∈ K.val.val) : y.val.1 ≠ p := fun h ↦ hp ⟨y, hy, h⟩
    have h4 (y : Body p) (hy : y ∈ K.val.val) : y.val.2 = wave (dist y.val.1 p)⁻¹ :=
      y.property.2.resolve_left (h3 y hy)
    have h5 : IsPreconnected ((fun y : Body p ↦ (dist y.val.1 p)⁻¹) '' K.val.val) :=
      K.property.isPreconnected.image _ (ContinuousOn.inv₀ (by fun_prop)
        fun y hy ↦ dist_ne_zero.mpr (h3 y hy))
    obtain ⟨_, ⟨y, hy, rfl⟩, i, hi⟩ := exists_peak h5.ordConnected fun i ↦ by
      obtain ⟨y, hy, hyi⟩ := hK1 i
      exact ⟨_, ⟨y, hy, rfl⟩, by rw [← h4 y hy]; exact hyi⟩
    refine absurd (hK2 i hy) ?_
    change ¬ y.val.2 i < 1
    rw [h4 y hy, hi]
    exact lt_irrefl _

end Space

end TopologyByExample.TriodBlowUp
