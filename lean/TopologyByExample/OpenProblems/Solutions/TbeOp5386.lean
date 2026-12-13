/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.OpenProblems.FrontierMined.Polish

/-!
# Solution to TBE-OP-5386

We prove `FrontierMined.PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact`:
there exists a compact, contractible Polish space failing the fixed-point property.

## Construction (Kinoshita, 1953)

We construct Kinoshita's compactum `K = D ∪ C ∪ S ⊆ ℝ × ℝ × ℝ`:
- the base disk `D = {(x, y, 0) | x^2 + y^2 ≤ 1}`,
- the outer cylinder `C = {(x, y, z) | x^2 + y^2 = 1, 0 ≤ z ≤ 1}`,
- the vertical spiral wall `S = {(ρ t * cos t, ρ t * sin t, z) | 0 ≤ t, 0 ≤ z ≤ 1}`,
  where `ρ t = t / (t + 1)`.

`K` is compact (closed and bounded in `ℝ³`, hence Polish) and contractible (first deform `z ↦ 0`
onto `D`, then contract `D` radially to `(0, 0, 0)`). The composite continuous self-map `g ∘ h`:
- `h` rotates/pulls the annulus `r ≥ ρ π` inward by `π` along the spiral (and rotates `C` by
  `-π`) while collapsing the inner disk `r ≤ ρ π` onto the vertical axis `{(0, 0, z)}` and
  lifting height by `1 - r / ρ π`,
- `g` fixes `D`, stretches height by `z ↦ min (2 * z) 1`, and advances the spiral/cylinder angle
  by `+3 * π * min z (1 / 2)`,
has no fixed points on `K`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5386

open Set Topology TopologicalSpace unitInterval Real

noncomputable section

/-! ### Part 1: Kinoshita's compactum `K = D ∪ C ∪ S ⊆ ℝ³` -/

/-- Ambient Euclidean 3-space `ℝ × ℝ × ℝ`. -/
private abbrev R3 : Type := ℝ × ℝ × ℝ

/-- Planar radius `√(x² + y²)`. -/
private def rad (p : R3) : ℝ := Real.sqrt (p.1 ^ 2 + p.2.1 ^ 2)

private lemma rad_nonneg (p : R3) : 0 ≤ rad p := Real.sqrt_nonneg _

private lemma continuous_rad : Continuous rad :=
  ((continuous_fst.pow 2).add ((continuous_fst.comp continuous_snd).pow 2)).sqrt

private lemma rad_sq (p : R3) : rad p ^ 2 = p.1 ^ 2 + p.2.1 ^ 2 :=
  Real.sq_sqrt (by positivity)

/-- Spiral radius profile `ρ(t) = t / (t + 1)` on `[0, ∞)`. -/
private def rho (t : ℝ) : ℝ := t / (t + 1)

private lemma rho_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ rho t :=
  div_nonneg ht (by linarith)

private lemma rho_lt_one {t : ℝ} (ht : 0 ≤ t) : rho t < 1 := by
  rw [rho, div_lt_one (by linarith)]
  linarith

private lemma rho_strictMono : StrictMonoOn rho (Ici 0) := by
  intro a ha b hb hab
  rw [rho, rho, div_lt_div_iff₀ (by linarith [mem_Ici.1 ha]) (by linarith [mem_Ici.1 hb])]
  nlinarith

/-- Point on the spiral wall at parameter `t ≥ 0` and height `z`. -/
private def spiralPt (t z : ℝ) : R3 := (rho t * Real.cos t, rho t * Real.sin t, z)

private lemma rad_spiralPt {t : ℝ} (ht : 0 ≤ t) (z : ℝ) : rad (spiralPt t z) = rho t := by
  rw [rad, spiralPt]
  have hsq : (rho t * Real.cos t) ^ 2 + (rho t * Real.sin t) ^ 2 = rho t ^ 2 := by
    calc (rho t * Real.cos t) ^ 2 + (rho t * Real.sin t) ^ 2
        = rho t ^ 2 * (Real.cos t ^ 2 + Real.sin t ^ 2) := by ring
      _ = rho t ^ 2 * 1 := by rw [Real.cos_sq_add_sin_sq]
      _ = rho t ^ 2 := mul_one _
  rw [hsq, Real.sqrt_sq (rho_nonneg ht)]

private lemma spiralPt_inj {t₁ t₂ z₁ z₂ : ℝ} (ht₁ : 0 ≤ t₁) (ht₂ : 0 ≤ t₂)
    (h : spiralPt t₁ z₁ = spiralPt t₂ z₂) : t₁ = t₂ ∧ z₁ = z₂ := by
  have hz : z₁ = z₂ := congrArg (fun p : R3 ↦ p.2.2) h
  have hr : rho t₁ = rho t₂ := by
    rw [← rad_spiralPt ht₁ z₁, ← rad_spiralPt ht₂ z₂, h]
  exact ⟨rho_strictMono.injOn ht₁ ht₂ hr, hz⟩

/-- Base disk `D = {(x, y, 0) | rad(x, y, 0) ≤ 1}`. -/
private def diskSet : Set R3 := {p | rad p ≤ 1 ∧ p.2.2 = 0}

/-- Outer cylinder `C = {(x, y, z) | rad(x, y, z) = 1, 0 ≤ z ≤ 1}`. -/
private def cylSet : Set R3 := {p | rad p = 1 ∧ p.2.2 ∈ Icc (0 : ℝ) 1}

/-- Vertical spiral wall `S`. -/
private def spiralSet : Set R3 := {p | ∃ t ≥ 0, ∃ z ∈ Icc (0 : ℝ) 1, p = spiralPt t z}

/-- The closed wall `W = C ∪ S`. -/
private def wallSet : Set R3 := cylSet ∪ spiralSet

/-- Kinoshita's compactum `K = D ∪ C ∪ S`. -/
private def kinSet : Set R3 := diskSet ∪ wallSet

private lemma isClosed_diskSet : IsClosed diskSet :=
  (isClosed_le continuous_rad continuous_const).inter
    (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const)

private lemma isClosed_wallSet : IsClosed wallSet := by
  rw [← isSeqClosed_iff_isClosed]
  intro u p hu htend
  have hz_mem : p.2.2 ∈ Icc (0 : ℝ) 1 := by
    have hzu : ∀ n, (u n).2.2 ∈ Icc (0 : ℝ) 1 := fun n ↦ by
      rcases hu n with ⟨_, hz⟩ | ⟨t, _, z, hz, hun⟩
      · exact hz
      · rw [hun]; exact hz
    exact isClosed_Icc.mem_of_tendsto
      ((continuous_snd.comp continuous_snd).continuousAt.tendsto.comp htend)
      (Filter.Eventually.of_forall hzu)
  have hrad_le : rad p ≤ 1 := by
    have hru : ∀ n, rad (u n) ≤ 1 := fun n ↦ by
      rcases hu n with ⟨hr, _⟩ | ⟨t, ht, z, _, hun⟩
      · exact hr.le
      · rw [hun, rad_spiralPt ht z]; exact (rho_lt_one ht).le
    exact isClosed_Iic.mem_of_tendsto (continuous_rad.continuousAt.tendsto.comp htend)
      (Filter.Eventually.of_forall hru)
  by_cases hr1 : rad p = 1
  · exact Or.inl ⟨hr1, hz_mem⟩
  · have hrlt : rad p < 1 := lt_of_le_of_ne hrad_le hr1
    have hrad_tend : Filter.Tendsto (fun n ↦ rad (u n)) Filter.atTop (𝓝 (rad p)) :=
      continuous_rad.continuousAt.tendsto.comp htend
    have hev : ∀ᶠ n in Filter.atTop, rad (u n) < 1 :=
      hrad_tend.eventually (isOpen_Iio.mem_nhds hrlt)
    let t0 : ℝ := rad p / (1 - rad p)
    have ht0 : 0 ≤ t0 := div_nonneg (rad_nonneg p) (by linarith)
    have hrho_t0 : rho t0 = rad p := by
      rw [rho]; dsimp only [t0]; field_simp [show 1 - rad p ≠ 0 by linarith]; ring
    have ht_tend : Filter.Tendsto (fun n ↦ rad (u n) / (1 - rad (u n))) Filter.atTop (𝓝 t0) :=
      hrad_tend.div (tendsto_const_nhds.sub hrad_tend) (by linarith)
    have hsp_tend : Filter.Tendsto
        (fun n ↦ spiralPt (rad (u n) / (1 - rad (u n))) (u n).2.2) Filter.atTop
        (𝓝 (spiralPt t0 p.2.2)) := by
      have hrt : Filter.Tendsto (fun n ↦ rho (rad (u n) / (1 - rad (u n)))) Filter.atTop
          (𝓝 (rho t0)) := by
        have hcont : ContinuousAt rho t0 :=
          continuousAt_id.div (continuousAt_id.add continuousAt_const) (by linarith)
        exact hcont.tendsto.comp ht_tend
      exact ((hrt.mul (Real.continuous_cos.continuousAt.tendsto.comp ht_tend)).prodMk_nhds
        ((hrt.mul (Real.continuous_sin.continuousAt.tendsto.comp ht_tend)).prodMk_nhds
          ((continuous_snd.comp continuous_snd).continuousAt.tendsto.comp htend)))
    have hev_eq : ∀ᶠ n in Filter.atTop,
        spiralPt (rad (u n) / (1 - rad (u n))) (u n).2.2 = u n := by
      refine hev.mono fun n hn ↦ ?_
      rcases hu n with ⟨hr, _⟩ | ⟨t, ht, z, _, hun⟩
      · exact (ne_of_lt hn hr).elim
      · rw [hun, rad_spiralPt ht z]
        have hteq : rho t / (1 - rho t) = t := by
          rw [rho]
          have h1 : t + 1 ≠ 0 := by linarith
          field_simp [h1]
          ring
        rw [hteq]
        rfl
    have hpeq : p = spiralPt t0 p.2.2 := tendsto_nhds_unique htend (hsp_tend.congr' hev_eq)
    exact Or.inr ⟨t0, ht0, p.2.2, hz_mem, hpeq⟩

private lemma isCompact_kinSet : IsCompact kinSet := by
  have hcl : IsClosed kinSet := isClosed_diskSet.union isClosed_wallSet
  have hsub : kinSet ⊆ Icc (-1 : ℝ) 1 ×ˢ (Icc (-1 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
    intro p hp
    have hrad : rad p ≤ 1 := by
      rcases hp with ⟨hr, _⟩ | (⟨hr, _⟩ | ⟨t, ht, z, _, rfl⟩)
      · exact hr
      · exact hr.le
      · rw [rad_spiralPt ht z]; exact (rho_lt_one ht).le
    have hsq : p.1 ^ 2 + p.2.1 ^ 2 ≤ 1 := by
      rw [← rad_sq p]
      nlinarith [rad_nonneg p]
    have hx : p.1 ∈ Icc (-1 : ℝ) 1 := ⟨by nlinarith, by nlinarith⟩
    have hy : p.2.1 ∈ Icc (-1 : ℝ) 1 := ⟨by nlinarith, by nlinarith⟩
    have hz : p.2.2 ∈ Icc (0 : ℝ) 1 := by
      rcases hp with ⟨_, hz⟩ | (⟨_, hz⟩ | ⟨_, _, _, hz, rfl⟩)
      · rw [hz]; exact ⟨le_rfl, zero_le_one⟩
      · exact hz
      · exact hz
    exact ⟨hx, hy, hz⟩
  exact (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)).of_isClosed_subset hcl hsub

/-- Kinoshita's compactum as a subtype of `ℝ³`. -/
private abbrev KinSpace : Type := {p : R3 // p ∈ kinSet}

private theorem kinSpace_compact : CompactSpace KinSpace :=
  isCompact_iff_compactSpace.1 isCompact_kinSet

private theorem kinSpace_completelyMetrizable : IsCompletelyMetrizableSpace KinSpace := by
  have _ : CompactSpace KinSpace := kinSpace_compact
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

private theorem kinSpace_separable : SeparableSpace KinSpace := inferInstance

/-! ### Part 2: Contractibility of `KinSpace` -/

private theorem kinSpace_contractible : ContractibleSpace KinSpace := by
  have h0_mem : ((0 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ kinSet :=
    Or.inl ⟨by simp [rad], rfl⟩
  let basePt : KinSpace := ⟨(0, 0, 0), h0_mem⟩
  let Hfun : I × KinSpace → R3 := fun ⟨s, p⟩ ↦
    if (s : ℝ) ≤ 1 / 2 then
      (p.val.1, p.val.2.1, (1 - 2 * (s : ℝ)) * p.val.2.2)
    else
      ((2 - 2 * (s : ℝ)) * p.val.1, (2 - 2 * (s : ℝ)) * p.val.2.1, 0)
  have hH_mem : ∀ w : I × KinSpace, Hfun w ∈ kinSet := by
    rintro ⟨s, ⟨p, hp⟩⟩
    dsimp only [Hfun]
    split_ifs with hs
    · have hmul : 1 - 2 * (s : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [s.property.1]⟩
      rcases hp with ⟨hr, hz⟩ | (⟨hr, hz⟩ | ⟨t, ht, z, hz, rfl⟩)
      · exact Or.inl ⟨by simpa [rad] using hr, by simp [hz]⟩
      · exact Or.inr (Or.inl ⟨by simpa [rad] using hr,
          mul_nonneg hmul.1 hz.1, by nlinarith [hmul.2, hz.2]⟩)
      · exact Or.inr (Or.inr ⟨t, ht, (1 - 2 * (s : ℝ)) * z,
          ⟨mul_nonneg hmul.1 hz.1, by nlinarith [hmul.2, hz.2]⟩, rfl⟩)
    · have hc : 0 ≤ 2 - 2 * (s : ℝ) ∧ 2 - 2 * (s : ℝ) ≤ 1 :=
        ⟨by linarith [s.property.2], by linarith⟩
      refine Or.inl ⟨?_, rfl⟩
      have hrad : rad p ≤ 1 := by
        rcases hp with ⟨hr, _⟩ | (⟨hr, _⟩ | ⟨t, ht, z, _, rfl⟩)
        · exact hr
        · exact hr.le
        · rw [rad_spiralPt ht z]; exact (rho_lt_one ht).le
      have hscale : rad ((2 - 2 * (s : ℝ)) * p.1, (2 - 2 * (s : ℝ)) * p.2.1, 0) =
          (2 - 2 * (s : ℝ)) * rad p := by
        rw [rad, rad]
        have heq : ((2 - 2 * (s : ℝ)) * p.1) ^ 2 + ((2 - 2 * (s : ℝ)) * p.2.1) ^ 2 =
            (2 - 2 * (s : ℝ)) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
        rw [heq, Real.sqrt_mul (by positivity), Real.sqrt_sq hc.1]
      rw [hscale]
      nlinarith [rad_nonneg p]
  have hH_cont : Continuous Hfun := by
    refine continuous_if_le (continuous_subtypeVal.comp continuous_fst) continuous_const ?_ ?_ ?_
    · exact ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk <|
        ((continuous_fst.comp (continuous_snd.comp
          (continuous_subtypeVal.comp continuous_snd))).prodMk
          ((continuous_const.sub (continuous_const.mul
            (continuous_subtypeVal.comp continuous_fst))).mul
            (continuous_snd.comp (continuous_snd.comp
              (continuous_subtypeVal.comp continuous_snd)))))).continuousOn
    · exact (((continuous_const.sub
          (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul
          (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))).prodMk <|
        (((continuous_const.sub
          (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul
          (continuous_fst.comp (continuous_snd.comp
            (continuous_subtypeVal.comp continuous_snd)))).prodMk continuous_const)).continuousOn
    · rintro ⟨s, p⟩ hs
      have hse : (s : ℝ) = 1 / 2 := hs
      simp [hse]; norm_num
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨basePt, ⟨⟨⟨fun w ↦ ⟨Hfun w, hH_mem w⟩, hH_cont.subtype_mk _⟩, ?_, ?_⟩⟩⟩
  · intro p
    apply Subtype.ext
    change Hfun (0, p) = p.val
    simp [Hfun]
  · intro p
    apply Subtype.ext
    change Hfun (1, p) = basePt.val
    simp only [Hfun, basePt, Set.Icc.coe_one]
    split_ifs with h
    · exfalso; norm_num at h
    · norm_num

/-! ### Part 3: First map `h : KinSpace → KinSpace` -/

/-- Threshold radius `r₀ = ρ(π) = π / (π + 1)`. -/
private def r0 : ℝ := rho Real.pi

private lemma r0_pos : 0 < r0 := div_pos Real.pi_pos (by linarith [Real.pi_pos])

private lemma r0_lt_one : r0 < 1 := rho_lt_one Real.pi_pos.le

/-- Pull-in radius function `Q_π(r)` on `[r₀, 1]`, corresponding to `t ↦ t - π` on the spiral. -/
private def qRad (r : ℝ) : ℝ := ((Real.pi + 1) * r - Real.pi) / (Real.pi * r + 1 - Real.pi)

private lemma qRad_denom_pos {r : ℝ} (hr : r0 ≤ r) : 0 < Real.pi * r + 1 - Real.pi := by
  have h1 : Real.pi * r0 + 1 - Real.pi = 1 / (Real.pi + 1) := by
    rw [r0, rho]
    have hne : Real.pi + 1 ≠ 0 := by linarith [Real.pi_pos]
    field_simp [hne]
    ring
  have hpos : (0 : ℝ) < 1 / (Real.pi + 1) := by positivity
  nlinarith [Real.pi_pos]

private lemma qRad_r0 : qRad r0 = 0 := by
  rw [qRad, r0, rho]
  have hne : Real.pi + 1 ≠ 0 := by linarith [Real.pi_pos]
  have hnum : (Real.pi + 1) * (Real.pi / (Real.pi + 1)) - Real.pi = 0 := by
    field_simp [hne]; ring
  rw [hnum, zero_div]

private lemma qRad_one : qRad 1 = 1 := by
  rw [qRad]
  ring_nf

private lemma qRad_nonneg {r : ℝ} (hr : r0 ≤ r) : 0 ≤ qRad r := by
  have hnum : 0 ≤ (Real.pi + 1) * r - Real.pi := by
    have h0 : (Real.pi + 1) * r0 = Real.pi := by
      rw [r0, rho]; field_simp [show Real.pi + 1 ≠ 0 by linarith [Real.pi_pos]]
    nlinarith [Real.pi_pos]
  exact div_nonneg hnum (qRad_denom_pos hr).le

private lemma qRad_lt_self {r : ℝ} (hr : r0 ≤ r) (hr1 : r < 1) : qRad r < r := by
  rw [qRad, div_lt_iff₀ (qRad_denom_pos hr)]
  have hsq : 0 < (1 - r) ^ 2 := sq_pos_of_pos (by linarith)
  nlinarith [Real.pi_pos]

private lemma qRad_rho {t : ℝ} (ht : Real.pi ≤ t) : qRad (rho t) = rho (t - Real.pi) := by
  rw [qRad, rho, rho]
  have h1 : t + 1 ≠ 0 := by linarith [Real.pi_pos]
  have h2 : t - Real.pi + 1 ≠ 0 := by linarith [Real.pi_pos]
  have h3 : Real.pi * (t / (t + 1)) + 1 - Real.pi ≠ 0 :=
    ne_of_gt (qRad_denom_pos (by
      rcases eq_or_lt_of_le ht with rfl | hlt
      · exact le_rfl
      · exact (rho_strictMono (mem_Ici.2 Real.pi_pos.le)
          (mem_Ici.2 (by linarith [Real.pi_pos])) hlt).le))
  rw [div_eq_div_iff h3 h2]
  field_simp [h1]
  ring

/-- Scalar multiplier `-qRad r / r` for `r ≥ r₀`, and `0` for `r ≤ r₀`. -/
private def hScale (r : ℝ) : ℝ := if r ≤ r0 then 0 else -(qRad r / r)

private lemma continuous_hScale : Continuous hScale := by
  refine continuous_if_le continuous_id continuous_const continuous_const.continuousOn ?_ ?_
  · have hcont : ContinuousOn (fun r : ℝ ↦ -(qRad r / r)) (Ici r0) := by
      refine ContinuousOn.neg (ContinuousOn.div ?_ continuousOn_id fun r hr ↦
        ne_of_gt (lt_of_lt_of_le r0_pos (mem_Ici.1 hr)))
      exact ((continuousOn_const.mul continuousOn_id).sub continuousOn_const).div
        (((continuousOn_const.mul continuousOn_id).add continuousOn_const).sub continuousOn_const)
        fun r hr ↦ ne_of_gt (qRad_denom_pos (mem_Ici.1 hr))
    exact hcont.mono fun r hr ↦ hr
  · intro r hr
    have hre : r = r0 := hr
    rw [hre, qRad_r0, zero_div, neg_zero]

/-- Ambient formula for the first map `h : R3 → R3`. -/
private def hAmb (p : R3) : R3 :=
  (hScale (rad p) * p.1, hScale (rad p) * p.2.1, min 1 (p.2.2 + max 0 (1 - rad p / r0)))

private lemma continuous_hAmb : Continuous hAmb := by
  have hs : Continuous fun p : R3 ↦ hScale (rad p) := continuous_hScale.comp continuous_rad
  refine (hs.mul continuous_fst).prodMk <|
    (hs.mul (continuous_fst.comp continuous_snd)).prodMk <|
    continuous_const.min <|
      (continuous_snd.comp continuous_snd).add <|
        continuous_const.max (continuous_const.sub (continuous_rad.div_const r0))

private lemma hAmb_mem_kinSet {p : R3} (hp : p ∈ kinSet) : hAmb p ∈ kinSet := by
  rcases hp with ⟨hr, hz⟩ | (⟨hr, hz⟩ | ⟨t, ht, z, hz, rfl⟩)
  · by_cases hle : rad p ≤ r0
    · refine Or.inr (Or.inr ⟨0, le_rfl, min 1 (0 + max 0 (1 - rad p / r0)), ?_, ?_⟩)
      · refine ⟨le_min zero_le_one (by linarith [le_max_left (0 : ℝ) (1 - rad p / r0)]),
          min_le_left _ _⟩
      · simp [hAmb, hScale, hle, hz, spiralPt, rho]
    · push Not at hle
      have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
        max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hle.le)
      have hz0 : min (1 : ℝ) (p.2.2 + max 0 (1 - rad p / r0)) = 0 := by
        rw [hz, hmax, add_zero, min_eq_right zero_le_one]
      have hrad' : rad (hAmb p) = qRad (rad p) := by
        rw [rad, hAmb]
        have hsc : hScale (rad p) = -(qRad (rad p) / rad p) := by
          simp only [hScale, not_le_of_gt hle, ↓reduceIte]
        rw [hsc]
        have hrpos : 0 < rad p := lt_trans r0_pos hle
        have hsq : (-(qRad (rad p) / rad p) * p.1) ^ 2 +
            (-(qRad (rad p) / rad p) * p.2.1) ^ 2 = qRad (rad p) ^ 2 := by
          calc (-(qRad (rad p) / rad p) * p.1) ^ 2 + (-(qRad (rad p) / rad p) * p.2.1) ^ 2
              = (qRad (rad p) / rad p) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
            _ = (qRad (rad p) / rad p) ^ 2 * rad p ^ 2 := by rw [← rad_sq p]
            _ = qRad (rad p) ^ 2 := by field_simp [ne_of_gt hrpos]
        rw [hsq, Real.sqrt_sq (qRad_nonneg hle.le)]
      refine Or.inl ⟨?_, hz0⟩
      rw [hrad']
      rcases eq_or_lt_of_le hr with heq | hlt
      · rw [heq, qRad_one]
      · exact (qRad_lt_self hle.le hlt).le.trans hr
  · have hnotle : ¬(rad p ≤ r0) := by rw [hr]; exact not_le_of_gt r0_lt_one
    have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
      max_eq_left (by rw [hr, sub_nonpos, one_le_div r0_pos]; exact r0_lt_one.le)
    have hsc : hScale (rad p) = -1 := by
      rw [hScale, hr]
      simp only [not_le_of_gt r0_lt_one, ↓reduceIte, qRad_one, div_one]
    have heq : hAmb p = (-p.1, -p.2.1, p.2.2) := by
      simp [hAmb, hsc, hmax, min_eq_right hz.2]
    refine Or.inr (Or.inl ⟨?_, by rw [heq]; exact hz⟩)
    rw [heq, rad]
    have : (-p.1) ^ 2 + (-p.2.1) ^ 2 = p.1 ^ 2 + p.2.1 ^ 2 := by ring
    rw [this]; exact hr
  · by_cases hle : t ≤ Real.pi
    · have hrle : rad (spiralPt t z) ≤ r0 := by
        rw [rad_spiralPt ht z, r0]
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact le_rfl
        · exact (rho_strictMono ht Real.pi_pos.le hlt).le
      refine Or.inr (Or.inr ⟨0, le_rfl,
        min 1 (z + max 0 (1 - rad (spiralPt t z) / r0)), ?_, ?_⟩)
      · exact ⟨le_min zero_le_one (add_nonneg hz.1 (le_max_left _ _)), min_le_left _ _⟩
      · have hsc0 : hScale (rad (spiralPt t z)) = 0 := by simp only [hScale, hrle, ↓reduceIte]
        rw [hAmb, hsc0]
        simp [spiralPt, rho]
    · push Not at hle
      have hrgt : r0 < rad (spiralPt t z) := by
        rw [rad_spiralPt ht z, r0]
        exact rho_strictMono Real.pi_pos.le ht hle
      have hmax : max (0 : ℝ) (1 - rad (spiralPt t z) / r0) = 0 :=
        max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hrgt.le)
      have hsc : hScale (rad (spiralPt t z)) = -(rho (t - Real.pi) / rho t) := by
        rw [hScale]
        simp only [not_le_of_gt hrgt, ↓reduceIte]
        rw [rad_spiralPt ht z, qRad_rho hle.le]
      have hrhopos : 0 < rho t := by
        rw [← rad_spiralPt ht z]; exact lt_trans r0_pos hrgt
      refine Or.inr (Or.inr ⟨t - Real.pi, by linarith, z, hz, ?_⟩)
      have hx : -(rho (t - Real.pi) / rho t) * (rho t * Real.cos t) =
          rho (t - Real.pi) * Real.cos (t - Real.pi) := by
        rw [Real.cos_sub_pi]; field_simp [ne_of_gt hrhopos]
      have hy : -(rho (t - Real.pi) / rho t) * (rho t * Real.sin t) =
          rho (t - Real.pi) * Real.sin (t - Real.pi) := by
        rw [Real.sin_sub_pi]; field_simp [ne_of_gt hrhopos]
      rw [hAmb, hsc, hmax]
      simp only [spiralPt, add_zero, min_eq_right hz.2, hx, hy]

/-- First continuous self-map `h : KinSpace → KinSpace`. -/
private def hMap (p : KinSpace) : KinSpace := ⟨hAmb p.val, hAmb_mem_kinSet p.property⟩

private lemma continuous_hMap : Continuous hMap :=
  (continuous_hAmb.comp continuous_subtypeVal).subtype_mk _

/-! ### Part 4: Second map `g : KinSpace → KinSpace` -/

/-- Angle advance `α(z) = 3 * π * min z (1 / 2)`. -/
private def alpha (z : ℝ) : ℝ := 3 * Real.pi * min z (1 / 2)

/-- Height stretch `ζ(z) = min (2 * z) 1`. -/
private def zeta (z : ℝ) : ℝ := min (2 * z) 1

private lemma alpha_nonneg {z : ℝ} (hz : 0 ≤ z) : 0 ≤ alpha z :=
  mul_nonneg (by positivity) (le_min hz (by norm_num))

private lemma continuous_alpha : Continuous alpha :=
  continuous_const.mul (continuous_id.min continuous_const)

private lemma continuous_zeta : Continuous zeta :=
  (continuous_const.mul continuous_id).min continuous_const

/-- Radial advance `R(r, α) = (r + α * (1 - r)) / (1 + α * (1 - r))` corresponding to
`t ↦ t + α`. -/
private def advRad (r a : ℝ) : ℝ := (r + a * (1 - r)) / (1 + a * (1 - r))

private lemma advRad_denom_pos {r a : ℝ} (hr : r ≤ 1) (ha : 0 ≤ a) :
    0 < 1 + a * (1 - r) := by
  have : 0 ≤ a * (1 - r) := mul_nonneg ha (by linarith)
  linarith

private lemma advRad_rho {t a : ℝ} (ht : 0 ≤ t) (ha : 0 ≤ a) :
    advRad (rho t) a = rho (t + a) := by
  rw [advRad, rho, rho]
  have h1 : t + 1 ≠ 0 := by linarith
  have h2 : t + a + 1 ≠ 0 := by linarith
  have h3 : 1 + a * (1 - t / (t + 1)) ≠ 0 :=
    ne_of_gt (advRad_denom_pos (rho_lt_one ht).le ha)
  rw [div_eq_div_iff h3 h2]
  field_simp [h1]
  ring

private lemma advRad_one (a : ℝ) : advRad 1 a = 1 := by
  simp [advRad]

/-- Outer chart formula for `g` on `wallSet ∩ {rad > 0}`. -/
private def gOuter (p : R3) : R3 :=
  let r := rad p
  let a := alpha p.2.2
  let k := advRad r a / r
  (k * (p.1 * Real.cos a - p.2.1 * Real.sin a),
   k * (p.1 * Real.sin a + p.2.1 * Real.cos a),
   zeta p.2.2)

/-- Inner chart formula for `g` on `wallSet ∩ {rad < 1/2}`. -/
private def gInner (p : R3) : R3 :=
  spiralPt (rad p / (1 - rad p) + alpha p.2.2) (zeta p.2.2)

private lemma gOuter_eq_spiralPt {t z : ℝ} (ht : 0 < t) (hz : 0 ≤ z) :
    gOuter (spiralPt t z) = spiralPt (t + alpha z) (zeta z) := by
  have hrad : rad (spiralPt t z) = rho t := rad_spiralPt ht.le z
  have hrhopos : 0 < rho t := div_pos ht (by linarith)
  have hadv : advRad (rho t) (alpha z) = rho (t + alpha z) := advRad_rho ht.le (alpha_nonneg hz)
  have hz2 : (spiralPt t z).2.2 = z := rfl
  dsimp only [gOuter]
  rw [hrad, hz2, hadv]
  simp only [spiralPt]
  refine Prod.ext ?_ (Prod.ext ?_ rfl)
  · rw [Real.cos_add]
    field_simp [ne_of_gt hrhopos]
  · rw [Real.sin_add]
    field_simp [ne_of_gt hrhopos]
    ring

private lemma gInner_eq_spiralPt {t z : ℝ} (ht : 0 ≤ t) :
    gInner (spiralPt t z) = spiralPt (t + alpha z) (zeta z) := by
  have hrad : rad (spiralPt t z) = rho t := rad_spiralPt ht z
  have hteq : rho t / (1 - rho t) = t := by
    rw [rho]
    have h1 : t + 1 ≠ 0 := by linarith
    field_simp [h1]
    ring
  have hz2 : (spiralPt t z).2.2 = z := rfl
  rw [gInner, hrad, hz2, hteq]

/-- Second map `g` on `R3` (defined piecewise on `wallSet` and `diskSet`). -/
private def gAmb (p : R3) : R3 :=
  if p.2.2 = 0 then p
  else if rad p < 1 / 2 then gInner p
  else gOuter p

private lemma gAmb_eq_on_disk {p : R3} (hp : p ∈ diskSet) : gAmb p = p := by
  simp [gAmb, hp.2]

private lemma gAmb_eq_on_spiral {t z : ℝ} (ht : 0 ≤ t) (hz : z ∈ Icc (0 : ℝ) 1) :
    gAmb (spiralPt t z) = spiralPt (t + alpha z) (zeta z) := by
  dsimp only [gAmb]
  split_ifs with hz0 hr
  · have hze : z = 0 := hz0
    subst hze
    simp [alpha, zeta]
  · exact gInner_eq_spiralPt ht
  · push Not at hr
    have htpos : 0 < t := by
      by_contra hle
      push Not at hle
      have ht0 : t = 0 := le_antisymm hle ht
      subst ht0
      rw [rad_spiralPt le_rfl z, rho, zero_div] at hr
      linarith
    exact gOuter_eq_spiralPt htpos hz.1

private lemma gAmb_eq_on_cyl {p : R3} (hp : p ∈ cylSet) :
    gAmb p = (p.1 * Real.cos (alpha p.2.2) - p.2.1 * Real.sin (alpha p.2.2),
      p.1 * Real.sin (alpha p.2.2) + p.2.1 * Real.cos (alpha p.2.2), zeta p.2.2) := by
  dsimp only [gAmb]
  split_ifs with hz0 hr
  · simp only [hz0, alpha, zeta, min_eq_left (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_zero,
      Real.cos_zero, Real.sin_zero, mul_one, sub_zero, zero_add, min_eq_left zero_le_one]
    exact Prod.ext rfl (Prod.ext rfl hz0)
  · rw [hp.1] at hr; linarith
  · simp [gOuter, hp.1, advRad_one]

private lemma gAmb_mem_kinSet {p : R3} (hp : p ∈ kinSet) : gAmb p ∈ kinSet := by
  rcases hp with hD | (hC | ⟨t, ht, z, hz, rfl⟩)
  · rw [gAmb_eq_on_disk hD]; exact Or.inl hD
  · rw [gAmb_eq_on_cyl hC]
    refine Or.inr (Or.inl ⟨?_, le_min (by linarith [hC.2.1]) zero_le_one, min_le_right _ _⟩)
    rw [rad]
    have hsq : (p.1 * Real.cos (alpha p.2.2) - p.2.1 * Real.sin (alpha p.2.2)) ^ 2 +
        (p.1 * Real.sin (alpha p.2.2) + p.2.1 * Real.cos (alpha p.2.2)) ^ 2 =
        p.1 ^ 2 + p.2.1 ^ 2 := by
      calc _ = (p.1 ^ 2 + p.2.1 ^ 2) * (Real.cos (alpha p.2.2) ^ 2 +
                Real.sin (alpha p.2.2) ^ 2) := by ring
        _ = (p.1 ^ 2 + p.2.1 ^ 2) * 1 := by rw [Real.cos_sq_add_sin_sq]
        _ = p.1 ^ 2 + p.2.1 ^ 2 := mul_one _
    rw [hsq, ← rad_sq p, Real.sqrt_sq (rad_nonneg p), hC.1]
  · rw [gAmb_eq_on_spiral ht hz]
    exact Or.inr (Or.inr ⟨t + alpha z, add_nonneg ht (alpha_nonneg hz.1), zeta z,
      ⟨le_min (by linarith [hz.1]) zero_le_one, min_le_right _ _⟩, rfl⟩)

private lemma continuousOn_gAmb_wallSet : ContinuousOn gAmb wallSet := by
  rw [continuousOn_iff_continuous_domRestrict]
  rw [continuous_iff_continuousAt]
  intro ⟨p, hp⟩
  by_cases hr_lt : rad p < 1 / 2
  · have hopen : IsOpen {q : wallSet | rad q.val < 1 / 2} :=
      isOpen_lt (continuous_rad.comp continuous_subtypeVal) continuous_const
    have hcont_inner : ContinuousOn (fun q : wallSet ↦ gInner q.val)
        {q : wallSet | rad q.val < 1 / 2} := by
      have ht_cont : ContinuousOn (fun q : wallSet ↦ rad q.val / (1 - rad q.val) + alpha q.val.2.2)
          {q : wallSet | rad q.val < 1 / 2} := by
        refine ContinuousOn.add ?_ (continuous_alpha.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
        refine (continuous_rad.comp continuous_subtypeVal).continuousOn.div
          (continuousOn_const.sub (continuous_rad.comp continuous_subtypeVal).continuousOn) ?_
        intro q hq; linarith [show rad q.val < 1 / 2 from hq]
      have hrho_cont : ContinuousOn
          (fun q : wallSet ↦ rho (rad q.val / (1 - rad q.val) + alpha q.val.2.2))
          {q : wallSet | rad q.val < 1 / 2} := by
        refine ht_cont.div (ht_cont.add continuousOn_const) fun q hq ↦ ?_
        have hqrad : rad q.val < 1 / 2 := hq
        have hqnonneg : 0 ≤ rad q.val / (1 - rad q.val) :=
          div_nonneg (rad_nonneg _) (by linarith)
        have hqz : 0 ≤ q.val.2.2 := by
          rcases q.property with ⟨_, hz⟩ | ⟨_, _, _, hz, h⟩
          · exact hz.1
          · rw [h]; exact hz.1
        linarith [alpha_nonneg hqz]
      have hcos : ContinuousOn
          (fun q : wallSet ↦ Real.cos (rad q.val / (1 - rad q.val) + alpha q.val.2.2))
          {q : wallSet | rad q.val < 1 / 2} :=
        Real.continuous_cos.comp_continuousOn ht_cont
      have hsin : ContinuousOn
          (fun q : wallSet ↦ Real.sin (rad q.val / (1 - rad q.val) + alpha q.val.2.2))
          {q : wallSet | rad q.val < 1 / 2} :=
        Real.continuous_sin.comp_continuousOn ht_cont
      have hz : ContinuousOn (fun q : wallSet ↦ zeta q.val.2.2)
          {q : wallSet | rad q.val < 1 / 2} :=
        (continuous_zeta.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
      exact (hrho_cont.mul hcos).prodMk ((hrho_cont.mul hsin).prodMk hz)
    have heq : ∀ q : wallSet, rad q.val < 1 / 2 → gAmb q.val = gInner q.val := by
      intro q hq
      rcases q.property with ⟨hr1, _⟩ | ⟨t, ht, z, hz, hqeq⟩
      · rw [hr1] at hq; linarith
      · rw [hqeq, gAmb_eq_on_spiral ht hz, gInner_eq_spiralPt ht]
    have hca : ContinuousAt (fun q : wallSet ↦ gInner q.val) ⟨p, hp⟩ :=
      hcont_inner.continuousAt (hopen.mem_nhds hr_lt)
    refine hca.congr ?_
    exact Filter.mem_of_superset (hopen.mem_nhds hr_lt) fun q hq ↦ (heq q hq).symm
  · push Not at hr_lt
    have hr_pos : 0 < rad p := by linarith
    have hopen : IsOpen {q : wallSet | 0 < rad q.val} :=
      isOpen_lt continuous_const (continuous_rad.comp continuous_subtypeVal)
    have hcont_outer : ContinuousOn (fun q : wallSet ↦ gOuter q.val)
        {q : wallSet | 0 < rad q.val} := by
      have hrad_c : ContinuousOn (fun q : wallSet ↦ rad q.val) {q : wallSet | 0 < rad q.val} :=
        (continuous_rad.comp continuous_subtypeVal).continuousOn
      have halp_c : ContinuousOn (fun q : wallSet ↦ alpha q.val.2.2)
          {q : wallSet | 0 < rad q.val} :=
        (continuous_alpha.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
      have hadv_c : ContinuousOn (fun q : wallSet ↦ advRad (rad q.val) (alpha q.val.2.2))
          {q : wallSet | 0 < rad q.val} := by
        refine (hrad_c.add (halp_c.mul (continuousOn_const.sub hrad_c))).div
          (continuousOn_const.add (halp_c.mul (continuousOn_const.sub hrad_c))) fun q _ ↦ ?_
        have hqrad : rad q.val ≤ 1 := by
          rcases q.property with ⟨hr, _⟩ | ⟨t, ht, z, _, hqeq⟩
          · exact hr.le
          · rw [hqeq, rad_spiralPt ht z]; exact (rho_lt_one ht).le
        have hqz : 0 ≤ q.val.2.2 := by
          rcases q.property with ⟨_, hz⟩ | ⟨_, _, _, hz, hqeq⟩
          · exact hz.1
          · rw [hqeq]; exact hz.1
        exact ne_of_gt (advRad_denom_pos hqrad (alpha_nonneg hqz))
      have hk_c : ContinuousOn (fun q : wallSet ↦ advRad (rad q.val) (alpha q.val.2.2) / rad q.val)
          {q : wallSet | 0 < rad q.val} :=
        hadv_c.div hrad_c fun q hq ↦ ne_of_gt hq
      have hx_c : ContinuousOn (fun q : wallSet ↦ q.val.1) {q : wallSet | 0 < rad q.val} :=
        (continuous_fst.comp continuous_subtypeVal).continuousOn
      have hy_c : ContinuousOn (fun q : wallSet ↦ q.val.2.1) {q : wallSet | 0 < rad q.val} :=
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn
      have hcos_c : ContinuousOn (fun q : wallSet ↦ Real.cos (alpha q.val.2.2))
          {q : wallSet | 0 < rad q.val} := Real.continuous_cos.comp_continuousOn halp_c
      have hsin_c : ContinuousOn (fun q : wallSet ↦ Real.sin (alpha q.val.2.2))
          {q : wallSet | 0 < rad q.val} := Real.continuous_sin.comp_continuousOn halp_c
      have hz_c : ContinuousOn (fun q : wallSet ↦ zeta q.val.2.2) {q : wallSet | 0 < rad q.val} :=
        (continuous_zeta.comp
          (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))).continuousOn
      exact (hk_c.mul ((hx_c.mul hcos_c).sub (hy_c.mul hsin_c))).prodMk <|
        (hk_c.mul ((hx_c.mul hsin_c).add (hy_c.mul hcos_c))).prodMk hz_c
    have heq : ∀ q : wallSet, 0 < rad q.val → gAmb q.val = gOuter q.val := by
      intro q hq
      rcases q.property with hC | ⟨t, ht, z, hz, hqeq⟩
      · rw [gAmb_eq_on_cyl hC]; simp [gOuter, hC.1, advRad_one]
      · have htpos : 0 < t := by
          by_contra hle
          push Not at hle
          have ht0 : t = 0 := le_antisymm hle ht
          subst ht0
          rw [hqeq, rad_spiralPt le_rfl z, rho, zero_div] at hq
          exact lt_irrefl 0 hq
        rw [hqeq, gAmb_eq_on_spiral ht hz, gOuter_eq_spiralPt htpos hz.1]
    have hca : ContinuousAt (fun q : wallSet ↦ gOuter q.val) ⟨p, hp⟩ :=
      hcont_outer.continuousAt (hopen.mem_nhds hr_pos)
    refine hca.congr ?_
    exact Filter.mem_of_superset (hopen.mem_nhds hr_pos) fun q hq ↦ (heq q hq).symm

private lemma continuousOn_gAmb_kinSet : ContinuousOn gAmb kinSet := by
  have hD : ContinuousOn gAmb diskSet :=
    continuousOn_id.congr fun p hp ↦ gAmb_eq_on_disk hp
  exact hD.union_of_isClosed continuousOn_gAmb_wallSet isClosed_diskSet isClosed_wallSet

/-- Second continuous self-map `g : KinSpace → KinSpace`. -/
private def gMap (p : KinSpace) : KinSpace := ⟨gAmb p.val, gAmb_mem_kinSet p.property⟩

private lemma continuous_gMap : Continuous gMap :=
  (continuousOn_iff_continuous_domRestrict.1 continuousOn_gAmb_kinSet).subtype_mk _

/-! ### Part 5: `gMap ∘ hMap` has no fixed points -/

private lemma zeta_eq_self_iff {z : ℝ} (hz : z ∈ Icc (0 : ℝ) 1) :
    zeta z = z ↔ z = 0 ∨ z = 1 := by
  constructor
  · intro h
    by_cases h1 : 2 * z ≤ 1
    · rw [zeta, min_eq_left h1] at h; exact Or.inl (by linarith)
    · rw [zeta, min_eq_right (le_of_not_ge h1)] at h; exact Or.inr h.symm
  · rintro (rfl | rfl) <;> simp [zeta]

private theorem kinSpace_not_fixedPointProperty : ¬FixedPointProperty KinSpace := by
  intro hFPP
  obtain ⟨⟨p, hp⟩, hfix⟩ := hFPP.out (gMap ∘ hMap) (continuous_gMap.comp continuous_hMap)
  have hpeq : gAmb (hAmb p) = p := congrArg Subtype.val hfix
  rcases hp with hD | (hC | ⟨t, ht, z, hz, rfl⟩)
  · by_cases hle : rad p ≤ r0
    · have hh : hAmb p = spiralPt 0 (1 - rad p / r0) := by
        have h1 : 1 - rad p / r0 ≤ 1 := by linarith [div_nonneg (rad_nonneg p) r0_pos.le]
        have h0 : 0 ≤ 1 - rad p / r0 := by
          rw [sub_nonneg, div_le_one r0_pos]; exact hle
        simp [hAmb, hScale, hle, hD.2, max_eq_right h0, min_eq_right h1, spiralPt, rho]
      have hz_in : 1 - rad p / r0 ∈ Icc (0 : ℝ) 1 :=
        ⟨by rw [sub_nonneg, div_le_one r0_pos]; exact hle,
         by linarith [div_nonneg (rad_nonneg p) r0_pos.le]⟩
      rw [hh, gAmb_eq_on_spiral le_rfl hz_in] at hpeq
      rcases eq_or_lt_of_le hle with hr0 | hlt
      · have hz0 : 1 - rad p / r0 = 0 := by rw [hr0, div_self (ne_of_gt r0_pos), sub_self]
        rw [hz0] at hpeq
        simp only [alpha, zeta, min_eq_left (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_zero, add_zero,
          min_eq_left zero_le_one, spiralPt, rho, zero_div, zero_mul] at hpeq
        have hrp : rad p = 0 := by rw [← hpeq]; simp [rad]
        linarith [r0_pos]
      · have hpos : 0 < 1 - rad p / r0 := by rw [sub_pos, div_lt_one r0_pos]; exact hlt
        have hz' : zeta (1 - rad p / r0) = 0 := (congrArg (fun q : R3 ↦ q.2.2) hpeq).trans hD.2
        have hzp : 0 < zeta (1 - rad p / r0) := lt_min (by linarith) zero_lt_one
        linarith
    · push Not at hle
      have hhD : hAmb p ∈ diskSet := by
        have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
          max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hle.le)
        have hz0 : min (1 : ℝ) (p.2.2 + max 0 (1 - rad p / r0)) = 0 := by
          rw [hD.2, hmax, add_zero, min_eq_right zero_le_one]
        have hsc : hScale (rad p) = -(qRad (rad p) / rad p) := by
          simp only [hScale, not_le_of_gt hle, ↓reduceIte]
        have hrpos : 0 < rad p := lt_trans r0_pos hle
        have hrad' : rad (hAmb p) = qRad (rad p) := by
          rw [rad, hAmb, hsc]
          have hsq : (-(qRad (rad p) / rad p) * p.1) ^ 2 +
              (-(qRad (rad p) / rad p) * p.2.1) ^ 2 = qRad (rad p) ^ 2 := by
            calc _ = (qRad (rad p) / rad p) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
              _ = (qRad (rad p) / rad p) ^ 2 * rad p ^ 2 := by rw [← rad_sq p]
              _ = qRad (rad p) ^ 2 := by field_simp [ne_of_gt hrpos]
          rw [hsq, Real.sqrt_sq (qRad_nonneg hle.le)]
        refine ⟨?_, hz0⟩
        rw [hrad']
        rcases eq_or_lt_of_le hD.1 with hr1 | hrlt
        · rw [hr1, qRad_one]
        · exact (qRad_lt_self hle.le hrlt).le.trans hD.1
      rw [gAmb_eq_on_disk hhD] at hpeq
      have hsc : hScale (rad p) = -(qRad (rad p) / rad p) := by
        simp only [hScale, not_le_of_gt hle, ↓reduceIte]
      rcases eq_or_lt_of_le hD.1 with hr1 | hrlt
      · have hsc1 : hScale (rad p) = -1 := by rw [hsc, hr1, qRad_one, div_one]
        have hx : -p.1 = p.1 := by simpa [hAmb, hsc1] using congrArg Prod.fst hpeq
        have hy : -p.2.1 = p.2.1 := by simpa [hAmb, hsc1] using congrArg (fun q : R3 ↦ q.2.1) hpeq
        have hx0 : p.1 = 0 := by linarith
        have hy0 : p.2.1 = 0 := by linarith
        have hr0' : rad p = 0 := by simp [rad, hx0, hy0]
        linarith
      · have hrpos : 0 < rad p := lt_trans r0_pos hle
        have hrad' : rad (hAmb p) = qRad (rad p) := by
          rw [rad, hAmb, hsc]
          have hsq : (-(qRad (rad p) / rad p) * p.1) ^ 2 +
              (-(qRad (rad p) / rad p) * p.2.1) ^ 2 = qRad (rad p) ^ 2 := by
            calc _ = (qRad (rad p) / rad p) ^ 2 * (p.1 ^ 2 + p.2.1 ^ 2) := by ring
              _ = (qRad (rad p) / rad p) ^ 2 * rad p ^ 2 := by rw [← rad_sq p]
              _ = qRad (rad p) ^ 2 := by field_simp [ne_of_gt hrpos]
          rw [hsq, Real.sqrt_sq (qRad_nonneg hle.le)]
        have hqeq : qRad (rad p) = rad p := by rw [← hrad', hpeq]
        exact ne_of_lt (qRad_lt_self hle.le hrlt) hqeq
  · have hnotle : ¬(rad p ≤ r0) := by rw [hC.1]; exact not_le_of_gt r0_lt_one
    have hmax : max (0 : ℝ) (1 - rad p / r0) = 0 :=
      max_eq_left (by rw [hC.1, sub_nonpos, one_le_div r0_pos]; exact r0_lt_one.le)
    have hsc : hScale (rad p) = -1 := by
      rw [hScale, hC.1]
      simp only [not_le_of_gt r0_lt_one, ↓reduceIte, qRad_one, div_one]
    have hhC : hAmb p = (-p.1, -p.2.1, p.2.2) := by
      simp [hAmb, hsc, hmax, min_eq_right hC.2.2]
    have hmemC : (-p.1, -p.2.1, p.2.2) ∈ cylSet := by
      refine ⟨?_, hC.2⟩
      rw [rad]
      have : (-p.1) ^ 2 + (-p.2.1) ^ 2 = p.1 ^ 2 + p.2.1 ^ 2 := by ring
      rw [this]; exact hC.1
    rw [hhC, gAmb_eq_on_cyl hmemC] at hpeq
    have hzfix : zeta p.2.2 = p.2.2 := congrArg (fun q : R3 ↦ q.2.2) hpeq
    rcases (zeta_eq_self_iff hC.2).1 hzfix with hz0 | hz1
    · have halp : alpha p.2.2 = 0 := by simp [alpha, hz0]
      have hx : -p.1 = p.1 := by simpa [halp] using congrArg Prod.fst hpeq
      have hy : -p.2.1 = p.2.1 := by simpa [halp] using congrArg (fun q : R3 ↦ q.2.1) hpeq
      have hr0' : rad p = 0 := by simp [rad, show p.1 = 0 by linarith, show p.2.1 = 0 by linarith]
      linarith [hC.1]
    · have halp : alpha p.2.2 = 3 * Real.pi / 2 := by
        rw [alpha, hz1, min_eq_right (by norm_num : (1 / 2 : ℝ) ≤ 1)]; ring
      have hcos : Real.cos (3 * Real.pi / 2) = 0 := by
        rw [show (3 * Real.pi / 2 : ℝ) = Real.pi / 2 + Real.pi by ring, Real.cos_add_pi,
          Real.cos_pi_div_two, neg_zero]
      have hsin : Real.sin (3 * Real.pi / 2) = -1 := by
        rw [show (3 * Real.pi / 2 : ℝ) = Real.pi / 2 + Real.pi by ring, Real.sin_add_pi,
          Real.sin_pi_div_two]
      have hx : -p.2.1 = p.1 := by simpa [halp, hcos, hsin] using congrArg Prod.fst hpeq
      have hy : p.1 = p.2.1 := by
        simpa [halp, hcos, hsin] using congrArg (fun q : R3 ↦ q.2.1) hpeq
      have hr0' : rad p = 0 := by simp [rad, show p.1 = 0 by linarith, show p.2.1 = 0 by linarith]
      linarith [hC.1]
  · by_cases hlt : t < Real.pi
    · have hrlt : rad (spiralPt t z) < r0 := by
        rw [rad_spiralPt ht z, r0]; exact rho_strictMono ht Real.pi_pos.le hlt
      set zh := min 1 (z + max 0 (1 - rad (spiralPt t z) / r0))
      have hh : hAmb (spiralPt t z) = spiralPt 0 zh := by
        have hsc0 : hScale (rad (spiralPt t z)) = 0 := by simp only [hScale, hrlt.le, ↓reduceIte]
        rw [hAmb, hsc0]
        simp [spiralPt, rho, zh]
      have hzh_in : zh ∈ Icc (0 : ℝ) 1 :=
        ⟨le_min zero_le_one (add_nonneg hz.1 (le_max_left _ _)), min_le_left _ _⟩
      rw [hh, gAmb_eq_on_spiral le_rfl hzh_in] at hpeq
      obtain ⟨hteq, hzeq⟩ := spiralPt_inj (add_nonneg le_rfl (alpha_nonneg hzh_in.1)) ht hpeq
      rcases eq_or_lt_of_le hz.2 with rfl | hzlt
      · have hzh1 : zh = 1 :=
          min_eq_left (by linarith [le_max_left (0 : ℝ) (1 - rad (spiralPt t 1) / r0)])
        rw [hzh1, zero_add, alpha, min_eq_right (by norm_num : (1 / 2 : ℝ) ≤ 1)] at hteq
        linarith [Real.pi_pos]
      · have hgap : 0 < 1 - rad (spiralPt t z) / r0 := by
          rw [sub_pos, div_lt_one r0_pos]; exact hrlt
        have hzh_gt : z < zh :=
          lt_min hzlt (by linarith [le_max_right (0 : ℝ) (1 - rad (spiralPt t z) / r0)])
        have hzeta_ge : zh ≤ zeta zh := by
          rw [zeta]; exact le_min (by linarith [hzh_in.1]) hzh_in.2
        linarith
    · push Not at hlt
      have hrge : r0 ≤ rad (spiralPt t z) := by
        rw [rad_spiralPt ht z, r0]
        rcases eq_or_lt_of_le hlt with rfl | hgt
        · exact le_rfl
        · exact (rho_strictMono Real.pi_pos.le ht hgt).le
      have hmax : max (0 : ℝ) (1 - rad (spiralPt t z) / r0) = 0 :=
        max_eq_left (by rw [sub_nonpos, one_le_div r0_pos]; exact hrge)
      have hh : hAmb (spiralPt t z) = spiralPt (t - Real.pi) z := by
        rcases eq_or_lt_of_le hlt with rfl | hgt
        · have hsc0 : hScale (rad (spiralPt Real.pi z)) = 0 := by
            simp only [hScale, le_refl, rad_spiralPt Real.pi_pos.le z, r0, ↓reduceIte]
          rw [hAmb, hsc0, hmax]
          simp [spiralPt, rho, min_eq_right hz.2]
        · have hrgt : r0 < rad (spiralPt t z) := by
            rw [rad_spiralPt ht z, r0]; exact rho_strictMono Real.pi_pos.le ht hgt
          have hsc : hScale (rad (spiralPt t z)) = -(rho (t - Real.pi) / rho t) := by
            rw [hScale]
            simp only [not_le_of_gt hrgt, ↓reduceIte]
            rw [rad_spiralPt ht z, qRad_rho hlt]
          have hrhopos : 0 < rho t := by
            rw [← rad_spiralPt ht z]; exact lt_trans r0_pos hrgt
          have hx : -(rho (t - Real.pi) / rho t) * (rho t * Real.cos t) =
              rho (t - Real.pi) * Real.cos (t - Real.pi) := by
            rw [Real.cos_sub_pi]; field_simp [ne_of_gt hrhopos]
          have hy : -(rho (t - Real.pi) / rho t) * (rho t * Real.sin t) =
              rho (t - Real.pi) * Real.sin (t - Real.pi) := by
            rw [Real.sin_sub_pi]; field_simp [ne_of_gt hrhopos]
          rw [hAmb, hsc, hmax]
          simp only [spiralPt, add_zero, min_eq_right hz.2, hx, hy]
      rw [hh, gAmb_eq_on_spiral (by linarith) hz] at hpeq
      obtain ⟨hteq, hzeq⟩ :=
        spiralPt_inj (add_nonneg (by linarith) (alpha_nonneg hz.1)) ht hpeq
      rcases (zeta_eq_self_iff hz).1 hzeq with rfl | rfl
      · simp only [alpha, min_eq_left (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_zero, add_zero] at hteq
        linarith [Real.pi_pos]
      · simp only [alpha, min_eq_right (by norm_num : (1 / 2 : ℝ) ≤ 1)] at hteq
        linarith [Real.pi_pos]

open FrontierMined in
/-- There exists a compact, contractible Polish space failing the fixed-point property. -/
theorem solution :
    PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact :=
  ⟨KinSpace, inferInstance, kinSpace_compact, kinSpace_completelyMetrizable,
    kinSpace_contractible, kinSpace_not_fixedPointProperty, kinSpace_separable⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5386
