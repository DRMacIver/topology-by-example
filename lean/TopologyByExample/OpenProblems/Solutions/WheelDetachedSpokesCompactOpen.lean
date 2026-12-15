/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.MetricSpace.Thickening
public import TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen
public import TopologyByExample.Spaces.WheelDetachedSpokes

/-!
# The compact-open homeomorphism group of the wheel with detached spokes

TBE-OP-6015: for the wheel with detached spokes, composition of homeomorphisms is not continuous
for the compact-open topology.

Write `r p` for the Euclidean length of a point `p` of the plane and `p / r p` for its direction.
Given a homeomorphism `φ` of the line fixing every point outside `(A, B)`, `1 / 4 ≤ A`, `B ≤ 1`,
and a sector of directions within `δ` of the direction `uₘ` of a spoke, the map
`p ↦ φ (r p) • (p / r p)` on the sector, the identity elsewhere, restricts to a homeomorphism of
the wheel (`WheelDetachedSpokesCompactOpen.Data.lift`), provided the sector misses the first spoke
and no spoke has its direction at distance exactly `δ` from `uₘ`: every other spoke contains all
the radii in `[1 / 4, 1]`, and the wheel meets the boundary of the sector only at the origin.

Take `x = u₀ / 2`, the inner end of the first spoke, spokes `uₙₖ → u₀`, `L` the point `x` together
with the points `uₙₖ / 2`, and `U` the set of points of length greater than `7 / 16`. Given a
compact set `K` and an open neighbourhood `V` of `x`, containing the points of the wheel within `ε`
of `x`, the compact segment of points `t u₀` with `5 / 16 ≤ t < 1 / 2` misses the wheel, so it has
a neighbourhood missing `K`. On a spoke `uₙₖ` close enough to `u₀`, a first reparametrisation,
moving only points within `ε` of `x`, takes `uₙₖ / 2` to radius `1 / 2 - e`; a second one,
supported in that neighbourhood and therefore fixing `K`, takes it on to radius `13 / 32`, out of
`U` (`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.WheelDetachedSpokesCompactOpen

open WheelDetachedSpokes CompactOpenPush
open SineCurveCompactOpen (FixedOff fixedOff_push)

/-! ### Length and direction in the plane -/

/-- The Euclidean length of a point of the plane. -/
noncomputable def rad (p : ℝ × ℝ) : ℝ := √(sqNorm p)

theorem continuous_rad : Continuous rad := Real.continuous_sqrt.comp continuous_sqNorm

theorem sqNorm_smul (s : ℝ) (p : ℝ × ℝ) : sqNorm (s • p) = s ^ 2 * sqNorm p := by
  simp only [sqNorm, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

theorem rad_pos {p : ℝ × ℝ} (hp : 0 < sqNorm p) : 0 < rad p := Real.sqrt_pos.2 hp

theorem rad_smul_direction {p : ℝ × ℝ} (hp : 0 < sqNorm p) : rad p • direction p = p := by
  have h := (rad_pos hp).ne'
  ext <;> simp only [direction, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [← rad] <;>
    field_simp

theorem sqNorm_direction {p : ℝ × ℝ} (hp : 0 < sqNorm p) : sqNorm (direction p) = 1 := by
  have h1 : direction p = (rad p)⁻¹ • p := by
    ext <;> simp [direction, rad]
  rw [h1, sqNorm_smul, inv_pow, rad, Real.sq_sqrt hp.le, inv_mul_cancel₀ hp.ne']

theorem rad_smul {s : ℝ} (hs : 0 < s) {u : ℝ × ℝ} (hu : sqNorm u = 1) : rad (s • u) = s := by
  rw [rad, sqNorm_smul, hu, mul_one, Real.sqrt_sq hs.le]

theorem direction_smul {s : ℝ} (hs : 0 < s) {u : ℝ × ℝ} (hu : sqNorm u = 1) :
    direction (s • u) = u := by
  have h := rad_smul hs hu
  rw [rad] at h
  ext <;> simp only [direction, h, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> field_simp

theorem pt_eq_smul (n : ℕ) (t : ℝ) : pt n t = t • dir n := by
  simp [pt, dir, Prod.smul_mk]

theorem sqNorm_dir (n : ℕ) : sqNorm (dir n) = 1 := by
  simpa [pt_eq_smul] using sqNorm_pt n 1

theorem norm_dir_le (n : ℕ) : ‖dir n‖ ≤ 1 := by
  simp only [dir, Prod.norm_def, Real.norm_eq_abs]
  exact max_le (Real.abs_cos_le_one _) (Real.abs_sin_le_one _)

theorem rad_pt {n : ℕ} {t : ℝ} (ht : 0 < t) : rad (pt n t) = t := by
  rw [pt_eq_smul, rad_smul ht (sqNorm_dir n)]

/-- Points `t u₀` with `0 < t < 1 / 2` are not in the wheel. -/
theorem smul_dir_zero_notMem {t : ℝ} (ht0 : 0 < t) (ht : t < 1 / 2) : t • dir 0 ∉ wheel := by
  rintro (h | h)
  · have := congrArg sqNorm h
    rw [sqNorm_smul, sqNorm_dir] at this
    simp only [sqNorm, Prod.fst_zero, Prod.snd_zero] at this
    nlinarith
  · obtain ⟨m, s, ⟨hs, -⟩, he⟩ := mem_iUnion.1 h
    have hs0 : 0 < s := (half_pow_pos m).trans_le hs
    have hd := direction_of_mem_spoke (n := m) ⟨s, ⟨hs, by
      have := congrArg rad he
      rw [rad_pt hs0, rad_smul ht0 (sqNorm_dir 0)] at this
      linarith⟩, he⟩
    rw [direction_smul ht0 (sqNorm_dir 0)] at hd
    have hm : m = 0 := dir_injective hd.symm
    subst hm
    have := congrArg rad he
    rw [rad_pt hs0, rad_smul ht0 (sqNorm_dir 0)] at this
    norm_num at hs
    linarith

/-! ### Radial reparametrisation in a sector -/

/-- A homeomorphism `φ` of the line fixing every point outside `(A, B)`, with `1 / 4 ≤ A` and
`B ≤ 1`, and a sector of directions within `δ` of `uₘ` that misses `u₀` and whose boundary
contains no direction of a spoke. -/
structure Data where
  /-- The homeomorphism of the radii. -/
  φ : ℝ ≃ₜ ℝ
  /-- The left end. -/
  A : ℝ
  /-- The right end. -/
  B : ℝ
  fixed : FixedOff φ A B
  quarter_le : 1 / 4 ≤ A
  le_one : B ≤ 1
  /-- The spoke in the middle of the sector. -/
  m : ℕ
  /-- The width of the sector. -/
  δ : ℝ
  δ_pos : 0 < δ
  generic : ∀ n, dist (dir n) (dir m) ≠ δ
  lt_dist : δ < dist (dir 0) (dir m)

namespace Data

variable (D : Data)

/-- The inverse reparametrisation. -/
noncomputable def symm : Data :=
  ⟨D.φ.symm, D.A, D.B, D.fixed.symm, D.quarter_le, D.le_one, D.m, D.δ, D.δ_pos, D.generic,
    D.lt_dist⟩

theorem symm_symm : D.symm.symm = D := rfl

/-- The open sector. -/
def sector : Set (ℝ × ℝ) := {p | 0 < sqNorm p ∧ dist (direction p) (dir D.m) < D.δ}

theorem isOpen_sector : IsOpen D.sector :=
  continuousOn_direction.isOpen_inter_preimage (isOpen_lt continuous_const continuous_sqNorm)
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const)

open Classical in
/-- The map of the plane. -/
noncomputable def planeFun (p : ℝ × ℝ) : ℝ × ℝ :=
  if p ∈ D.sector then D.φ (rad p) • direction p else p

theorem φ_pos {t : ℝ} (ht : 0 < t) : 0 < D.φ t := by
  rcases le_or_gt t D.A with h | h
  · rw [D.fixed t (Or.inl h)]
    exact ht
  · linarith [D.fixed.gt h, D.quarter_le]

theorem φ_lt {t : ℝ} (ht : t < D.B) : D.φ t < D.B := by
  by_contra! h'
  have h2 : D.φ t = t := D.φ.injective (D.fixed (D.φ t) (Or.inr h'))
  rw [h2] at h'
  linarith

theorem planeFun_of_mem {p : ℝ × ℝ} (hp : p ∈ D.sector) :
    D.planeFun p = D.φ (rad p) • direction p := by
  simp only [planeFun, hp, ↓reduceIte]

theorem planeFun_of_notMem {p : ℝ × ℝ} (hp : p ∉ D.sector) : D.planeFun p = p := by
  simp only [planeFun, hp, ↓reduceIte]

theorem planeFun_props {p : ℝ × ℝ} (hp : p ∈ D.sector) :
    D.planeFun p ∈ D.sector ∧ rad (D.planeFun p) = D.φ (rad p) ∧
      direction (D.planeFun p) = direction p := by
  have hs := D.φ_pos (rad_pos hp.1)
  have hu := sqNorm_direction hp.1
  rw [D.planeFun_of_mem hp, rad_smul hs hu, direction_smul hs hu]
  refine ⟨⟨?_, ?_⟩, rfl, rfl⟩
  · rw [sqNorm_smul, hu]
    positivity
  · rw [direction_smul hs hu]
    exact hp.2

theorem planeFun_of_rad {p : ℝ × ℝ} (h : rad p ≤ D.A ∨ D.B ≤ rad p) : D.planeFun p = p := by
  by_cases hp : p ∈ D.sector
  · rw [D.planeFun_of_mem hp, D.fixed _ h, rad_smul_direction hp.1]
  · exact D.planeFun_of_notMem hp

/-- The map either fixes a point or moves it within the sector, between the radii `A` and `B`. -/
theorem planeFun_eq_or (p : ℝ × ℝ) :
    D.planeFun p = p ∨ (p ∈ D.sector ∧ D.A < rad p ∧ rad p < D.B ∧
      D.planeFun p ∈ D.sector ∧ D.A < rad (D.planeFun p) ∧ rad (D.planeFun p) < D.B) := by
  by_cases h : rad p ≤ D.A ∨ D.B ≤ rad p
  · exact Or.inl (D.planeFun_of_rad h)
  · push Not at h
    by_cases hp : p ∈ D.sector
    · obtain ⟨h1, h2, -⟩ := D.planeFun_props hp
      refine Or.inr ⟨hp, h.1, h.2, h1, ?_, ?_⟩
      · rw [h2]
        exact D.fixed.gt h.1
      · rw [h2]
        exact D.φ_lt h.2
    · exact Or.inl (D.planeFun_of_notMem hp)

theorem symm_planeFun (p : ℝ × ℝ) : D.symm.planeFun (D.planeFun p) = p := by
  by_cases hp : p ∈ D.sector
  · obtain ⟨h1, h2, h3⟩ := D.planeFun_props hp
    rw [D.symm.planeFun_of_mem h1, h2, h3]
    change D.φ.symm (D.φ (rad p)) • direction p = p
    rw [Homeomorph.symm_apply_apply, rad_smul_direction hp.1]
  · rw [D.planeFun_of_notMem hp, D.symm.planeFun_of_notMem hp]

theorem planeFun_smul {s : ℝ} (hs : 0 < s) : D.planeFun (s • dir D.m) = D.φ s • dir D.m := by
  have hu := sqNorm_dir D.m
  have hmem : s • dir D.m ∈ D.sector := by
    refine ⟨by rw [sqNorm_smul, hu]; positivity, ?_⟩
    rw [direction_smul hs hu, dist_self]
    exact D.δ_pos
  rw [D.planeFun_of_mem hmem, rad_smul hs hu, direction_smul hs hu]

theorem mapsTo_wheel : MapsTo D.planeFun wheel wheel := by
  intro p hp
  by_cases hs : p ∈ D.sector
  · obtain ⟨n, hn⟩ := exists_mem_spoke hp hs.1
    obtain ⟨t, ⟨ht, ht1⟩, rfl⟩ := hn
    have ht0 : 0 < t := (half_pow_pos n).trans_le ht
    have hd : direction (pt n t) = dir n := direction_of_mem_spoke ⟨t, ⟨ht, ht1⟩, rfl⟩
    have hn0 : n ≠ 0 := by
      rintro rfl
      have := hs.2
      rw [hd] at this
      exact lt_asymm this D.lt_dist
    have hq : (1 / 2 : ℝ) ^ (n + 1) ≤ 1 / 4 := by
      calc (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2) ^ 2 :=
            pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
        _ = 1 / 4 := by norm_num
    have hφ : D.φ t ∈ Icc ((1 / 2 : ℝ) ^ (n + 1)) 1 := by
      by_cases h : t ≤ D.A ∨ D.B ≤ t
      · rw [D.fixed t h]
        exact ⟨ht, ht1⟩
      · push Not at h
        exact ⟨by linarith [D.fixed.gt h.1, D.quarter_le], by linarith [D.φ_lt h.2, D.le_one]⟩
    rw [D.planeFun_of_mem hs, hd, rad_pt ht0, ← pt_eq_smul]
    exact Or.inr (mem_iUnion.2 ⟨n, _, hφ, rfl⟩)
  · rw [D.planeFun_of_notMem hs]
    exact hp

theorem continuousAt_planeFun {p : ℝ × ℝ} (hp : p ∈ wheel) : ContinuousAt D.planeFun p := by
  by_cases hs : p ∈ D.sector
  · have hc : ContinuousAt (fun q ↦ D.φ (rad q) • direction q) p :=
      ((D.φ.continuous.comp continuous_rad).continuousAt).smul
        (continuousOn_direction.continuousAt
          ((isOpen_lt continuous_const continuous_sqNorm).mem_nhds hs.1))
    refine hc.congr ?_
    filter_upwards [D.isOpen_sector.mem_nhds hs] with q hq
    exact (D.planeFun_of_mem hq).symm
  · by_cases h0 : 0 < sqNorm p
    · obtain ⟨n, hn⟩ := exists_mem_spoke hp h0
      have hd := direction_of_mem_spoke hn
      have hgt : D.δ < dist (direction p) (dir D.m) := by
        rw [hd]
        refine lt_of_le_of_ne ?_ (D.generic n).symm
        by_contra! h
        exact hs ⟨h0, hd ▸ h⟩
      have ho : IsOpen ({q : ℝ × ℝ | 0 < sqNorm q} ∩
          direction ⁻¹' {u | D.δ < dist u (dir D.m)}) :=
        continuousOn_direction.isOpen_inter_preimage
          (isOpen_lt continuous_const continuous_sqNorm)
          (isOpen_lt continuous_const (continuous_id.dist continuous_const))
      refine continuousAt_id.congr ?_
      filter_upwards [ho.mem_nhds ⟨h0, hgt⟩] with q hq
      refine (D.planeFun_of_notMem fun hq' ↦ ?_).symm
      exact lt_asymm hq.2 hq'.2
    · have hp0 : rad p < D.A := by
        have : sqNorm p = 0 := le_antisymm (not_lt.1 h0)
          (by unfold sqNorm; positivity)
        rw [rad, this, Real.sqrt_zero]
        linarith [D.quarter_le]
      refine continuousAt_id.congr ?_
      filter_upwards [(isOpen_lt continuous_rad continuous_const).mem_nhds hp0] with q hq
      exact (D.planeFun_of_rad (Or.inl (le_of_lt hq))).symm

/-- The map of the wheel. -/
noncomputable def liftFun (z : WheelDetachedSpokes) : WheelDetachedSpokes :=
  ⟨D.planeFun z, D.mapsTo_wheel z.property⟩

theorem continuous_liftFun : Continuous D.liftFun :=
  Continuous.subtype_mk (continuous_iff_continuousAt.2 fun z ↦
    (D.continuousAt_planeFun z.property).comp continuous_subtypeVal.continuousAt) _

/-- The homeomorphism of the wheel. -/
noncomputable def lift : WheelDetachedSpokes ≃ₜ WheelDetachedSpokes where
  toFun := D.liftFun
  invFun := D.symm.liftFun
  left_inv z := Subtype.ext (D.symm_planeFun z)
  right_inv z := Subtype.ext (D.symm.symm_planeFun z)
  continuous_toFun := D.continuous_liftFun
  continuous_invFun := D.symm.continuous_liftFun

theorem val_lift (z : WheelDetachedSpokes) : (D.lift z : ℝ × ℝ) = D.planeFun z := rfl

/-- A point of the sector of length at most `1` is within `δ + |r p - s|` of `s uₘ`. -/
theorem dist_le {p : ℝ × ℝ} (hp : p ∈ D.sector) (h1 : rad p ≤ 1) (s : ℝ) :
    dist p (s • dir D.m) ≤ D.δ + |rad p - s| := by
  have h0 := (rad_pos hp.1).le
  calc dist p (s • dir D.m)
      ≤ dist p (rad p • dir D.m) + dist (rad p • dir D.m) (s • dir D.m) := dist_triangle _ _ _
    _ ≤ D.δ + |rad p - s| := by
        gcongr
        · nth_rw 1 [← rad_smul_direction hp.1]
          rw [dist_smul₀, Real.norm_of_nonneg h0]
          calc rad p * dist (direction p) (dir D.m) ≤ 1 * D.δ := by
                gcongr
                exact hp.2.le
            _ = D.δ := one_mul _
        · rw [dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs]
          exact mul_le_of_le_one_right (abs_nonneg _) (norm_dir_le _)

end Data

/-! ### The main argument -/

theorem pt_one (n : ℕ) : pt n 1 = dir n := by simp [pt_eq_smul]

theorem half_mem (m : ℕ) : (1 / 2 : ℝ) ∈ Icc ((1 / 2 : ℝ) ^ (m + 1)) 1 := by
  refine ⟨?_, by norm_num⟩
  have := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
    (by omega : 1 ≤ m + 1)
  simpa using this

/-- TBE-OP-6015: composition of homeomorphisms of the wheel with detached spokes is not
continuous for the compact-open topology. -/
theorem op6015 : ¬ CompactOpenQuestions.CompactOpenGroupWheelDetachedSpokes := by
  change ¬ CompactOpenHomeoGroup WheelDetachedSpokes
  -- spokes approaching the first spoke
  have hseq : ∀ k : ℕ, ∃ m, 1 ≤ m ∧ dist (dir m) (dir 0) < 1 / ((k : ℝ) + 1) := fun k ↦ by
    obtain ⟨m, hm, h⟩ := exists_ge_dist_lt 0 1 zero_le_one le_rfl
      (ε := 1 / ((k : ℝ) + 1)) (by positivity)
    exact ⟨m, hm, by simpa [pt_one] using h⟩
  choose n hn1 hnd using hseq
  set x : WheelDetachedSpokes := ptW 0 (1 / 2) (half_mem 0) with hx
  have hxv : (x : ℝ × ℝ) = (1 / 2 : ℝ) • dir 0 := pt_eq_smul _ _
  let a : ℕ → WheelDetachedSpokes := fun k ↦ ptW (n k) (1 / 2) (half_mem (n k))
  have hav : ∀ k, (a k : ℝ × ℝ) = (1 / 2 : ℝ) • dir (n k) := fun k ↦ pt_eq_smul _ _
  have hdist : ∀ k, dist (a k) x ≤ 1 / ((k : ℝ) + 1) := fun k ↦ by
    change dist (a k : ℝ × ℝ) x ≤ _
    rw [hav, hxv, dist_smul₀, Real.norm_of_nonneg (by norm_num)]
    linarith [hnd k, dist_nonneg (x := dir (n k)) (y := dir 0)]
  have ha : Tendsto a atTop (𝓝 x) :=
    tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ ↦ dist_nonneg) hdist
      tendsto_one_div_add_atTop_nhds_zero_nat)
  let U : Set WheelDetachedSpokes := {z | 7 / 16 < rad z}
  have hU : IsOpen U := isOpen_lt continuous_const (continuous_rad.comp continuous_subtypeVal)
  have hLU : insert x (range a) ⊆ U := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · change 7 / 16 < rad (x : ℝ × ℝ)
      rw [hxv, rad_smul (by norm_num) (sqNorm_dir 0)]
      norm_num
    · change 7 / 16 < rad (a k : ℝ × ℝ)
      rw [hav, rad_smul (by norm_num) (sqNorm_dir _)]
      norm_num
  refine not_compactOpenHomeoGroup_of_comp_escape x ha.isCompact_insert_range hU hLU ?_
  intro K V hK hV hxV
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV x hxV
  set e := min ε (1 / 16) / 8 with he_def
  have he : 0 < e := by positivity
  have heε : e ≤ ε / 8 := by
    have := min_le_left ε (1 / 16)
    rw [he_def]
    linarith
  have he16 : e ≤ 1 / 128 := by
    have := min_le_right ε (1 / 16)
    rw [he_def]
    linarith
  -- the segment of points `t u₀`, `5 / 16 ≤ t ≤ 1 / 2 - e / 2`, has a neighbourhood missing `K`
  set S := (fun t : ℝ ↦ t • dir 0) '' Icc (5 / 16) (1 / 2 - e / 2) with hS
  have hSc : IsCompact S := isCompact_Icc.image (by fun_prop)
  have hKc : IsClosed (Subtype.val '' K) := (hK.image continuous_subtypeVal).isClosed
  have hdisj : Disjoint S (Subtype.val '' K) := by
    rw [Set.disjoint_left]
    rintro _ ⟨t, ⟨ht1, ht2⟩, rfl⟩ ⟨y, -, hy⟩
    have hw : t • dir 0 ∈ wheel := by
      simp only at hy
      rw [← hy]
      exact y.property
    exact smul_dir_zero_notMem (t := t) (by linarith) (by linarith) hw
  obtain ⟨δ1, hδ1, hth⟩ := hdisj.exists_thickenings hSc hKc
  -- the spoke
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (lt_min (half_pos hδ1) (by positivity : 0 < ε / 8))
  have hdk : dist (dir 0) (dir (n k)) < min (δ1 / 2) (ε / 8) := by
    rw [dist_comm]
    exact (hnd k).trans hk
  have hdk1 := hdk.trans_le (min_le_left _ _)
  have hdk2 := hdk.trans_le (min_le_right _ _)
  have hdk0 : 0 < dist (dir 0) (dir (n k)) :=
    dist_pos.2 fun h ↦ by have := dir_injective h; have := hn1 k; omega
  obtain ⟨δ, hδS, hδ⟩ := ((countable_range fun j ↦ dist (dir j) (dir (n k))).dense_compl ℝ)
    |>.exists_between (half_lt_self hdk0)
  have hgen : ∀ j, dist (dir j) (dir (n k)) ≠ δ := fun j h ↦ hδS ⟨j, h⟩
  have hδ0 : 0 < δ := (half_pos hdk0).trans hδ.1
  -- the first reparametrisation, near `x`
  have hRf : 0 < 2 * e := by positivity
  have hvf : ‖e‖ < 2 * e := by rw [Real.norm_of_nonneg he.le]; linarith
  let DF : Data := ⟨_, _, _, (fixedOff_push (1 / 2 - e) hRf e hvf).symm, by linarith,
    by linarith, n k, δ, hδ0, hgen, hδ.2⟩
  -- the second reparametrisation, along the segment
  have hRg : 0 < 3 / 32 - e / 2 := by linarith
  have hvg : ‖3 / 32 - e‖ < 3 / 32 - e / 2 := by
    rw [Real.norm_of_nonneg (by linarith)]
    linarith
  let DG : Data := ⟨_, _, _, (fixedOff_push (13 / 32) hRg _ hvg).symm, by linarith,
    by linarith, n k, δ, hδ0, hgen, hδ.2⟩
  refine ⟨DF.lift, DG.lift, ?_, ?_, a k, mem_insert_of_mem _ ⟨k, rfl⟩, ?_⟩
  · -- `f` passes the test
    have hnear : ∀ p : WheelDetachedSpokes, (p : ℝ × ℝ) ∈ DF.sector →
        DF.A < rad p → rad p < DF.B → p ∈ V := by
      intro p hp hA hB
      have hA' : DF.A = 1 / 2 - e - 2 * e := rfl
      have hB' : DF.B = 1 / 2 - e + 2 * e := rfl
      refine hball ?_
      rw [mem_ball]
      change dist (p : ℝ × ℝ) x < ε
      have h1 := DF.dist_le hp (by linarith) (1 / 2)
      have h2 : dist ((1 / 2 : ℝ) • dir (n k)) (x : ℝ × ℝ) ≤ dist (dir 0) (dir (n k)) := by
        rw [hxv, dist_smul₀, Real.norm_of_nonneg (by norm_num), dist_comm]
        linarith [dist_nonneg (x := dir 0) (y := dir (n k))]
      have h3 : |rad p - 1 / 2| ≤ 3 * e := abs_le.2 ⟨by linarith, by linarith⟩
      have h4 : DF.δ = δ := rfl
      have := dist_triangle (p : ℝ × ℝ) ((1 / 2 : ℝ) • dir (n k)) x
      linarith [hδ.2]
    intro y _
    rcases DF.planeFun_eq_or y with h | ⟨hs, hA, hB, hs', hA', hB'⟩
    · exact Or.inl (Subtype.ext h)
    · exact Or.inr ⟨hnear y hs hA hB, hnear (DF.lift y) hs' hA' hB'⟩
  · -- `g` fixes `K`
    intro y hyK
    left
    rcases DG.planeFun_eq_or y with h | ⟨hs, hA, hB, -⟩
    · exact Subtype.ext h
    · exfalso
      have hA' : DG.A = 13 / 32 - (3 / 32 - e / 2) := rfl
      have hB' : DG.B = 13 / 32 + (3 / 32 - e / 2) := rfl
      set t := rad (y : ℝ × ℝ)
      have h1 := DG.dist_le hs (by linarith) t
      rw [sub_self, abs_zero, add_zero] at h1
      have h2 : dist (t • dir (n k)) (t • dir 0) ≤ dist (dir 0) (dir (n k)) := by
        rw [dist_smul₀, Real.norm_of_nonneg (by linarith), dist_comm]
        exact mul_le_of_le_one_left dist_nonneg (by linarith)
      have h4 : DG.δ = δ := rfl
      have hy1 : (y : ℝ × ℝ) ∈ thickening δ1 S := mem_thickening_iff.2
        ⟨t • dir 0, ⟨t, ⟨by linarith, by linarith⟩, rfl⟩, by
          linarith [dist_triangle (y : ℝ × ℝ) (t • dir (n k)) (t • dir 0), hδ.2]⟩
      exact Set.disjoint_left.1 hth hy1 (self_subset_thickening hδ1 _ ⟨y, hyK, rfl⟩)
  · -- the composite sends `a k` out of `U`
    have hf : (DF.lift (a k) : ℝ × ℝ) = (1 / 2 - e) • dir (n k) := by
      rw [DF.val_lift, hav, DF.planeFun_smul (by norm_num)]
      congr 1
      change (push (1 / 2 - e) hRf e hvf).symm (1 / 2) = 1 / 2 - e
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    have hg : (DG.lift (DF.lift (a k)) : ℝ × ℝ) = (13 / 32 : ℝ) • dir (n k) := by
      rw [DG.val_lift, hf, DG.planeFun_smul (by linarith)]
      congr 1
      change (push (13 / 32) hRg _ hvg).symm (1 / 2 - e) = 13 / 32
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    intro hUk
    change 7 / 16 < rad (DG.lift (DF.lift (a k)) : ℝ × ℝ) at hUk
    rw [hg, rad_smul (by norm_num) (sqNorm_dir _)] at hUk
    norm_num at hUk

end TopologyByExample.OpenProblems.Solutions.WheelDetachedSpokesCompactOpen
