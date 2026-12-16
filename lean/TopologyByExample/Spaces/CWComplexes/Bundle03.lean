/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWComplexes.Bundle02
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Polish.Bundle04

/-!
# `TopologyByExample.Spaces.CWComplexes.Bundle03`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CWStar
section _Consolidated_001

/-!
# CW-stars: countable and uncountable wedges of unit intervals

For any index type `ι`, `CWStar ι` is the CW-wedge `⋁_{i : ι} [0, 1]` of copies of the unit
interval joined at `0`, with the weak (inductive-limit) topology induced by the spoke inclusions
`spoke i : I → CWStar ι`.

We instantiate two landmark spaces for the connected CW-complexes study:
* `CountableStar := CWStar ℕ`: connected, contractible, 1-dimensional, separable,
  non-locally-compact CW-complex with the fixed-point property, finitely many orbits, and a
  compact-open topological homeomorphism group.
* `UncountableStar := CWStar OmegaOne`: the same profile except non-separable (`¬SeparableSpace`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample

/-- The CW-star with spokes indexed by `ι`: `center` is the central wedge point and
`pt i r` (`r ∈ (0, 1]`) is the point at distance `r` along spoke `i`. -/
inductive CWStar (ι : Type*) : Type _
  | center : CWStar ι
  | pt (i : ι) (r : Ioc (0 : ℝ) 1) : CWStar ι

/-- The countable CW-star `⋁_{n : ℕ} [0, 1]`. -/
abbrev CountableStar : Type := CWStar ℕ

/-- The uncountable CW-star `⋁_{α : ω₁} [0, 1]`. -/
abbrev UncountableStar : Type := CWStar OmegaOne

namespace CWStar

variable {ι : Type*}

/-- The point at parameter `t ∈ [0, 1]` along spoke `i`. -/
def spoke (i : ι) (t : I) : CWStar ι :=
  if h : t.val = 0 then center
  else pt i ⟨t.val, lt_of_le_of_ne t.property.1 (Ne.symm h), t.property.2⟩

lemma spoke_zero (i : ι) : spoke i 0 = center := by
  simp [spoke]

lemma spoke_of_pos (i : ι) {t : I} (ht : 0 < t.val) :
    spoke i t = pt i ⟨t.val, ht, t.property.2⟩ := by
  simp [spoke, ht.ne']

lemma spoke_injective (i : ι) : Injective (spoke i) := by
  intro t₁ t₂ h
  by_cases h1 : t₁.val = 0 <;> by_cases h2 : t₂.val = 0
  · exact Subtype.ext (h1.trans h2.symm)
  · simp [spoke, h1, h2] at h
  · simp [spoke, h1, h2] at h
  · simp only [spoke, h1, h2, ↓reduceDIte, pt.injEq, Subtype.mk.injEq] at h
    exact Subtype.ext h.2

/-- The tip `(i, 1)` of spoke `i`. -/
def tip (i : ι) : CWStar ι := spoke i 1

lemma tip_eq (i : ι) : tip i = pt i ⟨1, zero_lt_one, le_rfl⟩ := by
  simp [tip, spoke]

/-- The CW (weak) topology on `CWStar ι` coinduced by all spoke inclusions `spoke i`. -/
instance instTopologicalSpace : TopologicalSpace (CWStar ι) :=
  ⨆ i : ι, TopologicalSpace.coinduced (spoke i) inferInstance

lemma isOpen_iff (U : Set (CWStar ι)) :
    IsOpen U ↔ ∀ i : ι, IsOpen (spoke i ⁻¹' U) := by
  simp [isOpen_iSup_iff, isOpen_coinduced]

lemma isClosed_iff (F : Set (CWStar ι)) :
    IsClosed F ↔ ∀ i : ι, IsClosed (spoke i ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

lemma continuous_spoke (i : ι) : Continuous (spoke i) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff U).mp hU i

lemma continuous_iff {Z : Type*} [TopologicalSpace Z] (f : CWStar ι → Z) :
    Continuous f ↔ ∀ i : ι, Continuous (f ∘ spoke i) := by
  constructor
  · intro hf i; exact hf.comp (continuous_spoke i)
  · intro hf
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    intro i
    exact (hf i).isOpen_preimage U hU

/-- Retraction of `CWStar ι` onto spoke `i₀`, collapsing all other spokes to `0`. -/
def retract (i₀ : ι) : CWStar ι → I
  | center => 0
  | pt i r =>
    letI := Classical.decEq ι
    if i = i₀ then ⟨r.val, r.property.1.le, r.property.2⟩ else 0

lemma retract_spoke_self (i₀ : ι) (t : I) : retract i₀ (spoke i₀ t) = t := by
  classical
  by_cases ht : t.val = 0
  · simp only [spoke, ht, ↓reduceDIte, retract]; exact Subtype.ext ht.symm
  · simp [spoke, ht, retract]

lemma retract_spoke_ne {i₀ i : ι} (h : i ≠ i₀) (t : I) : retract i₀ (spoke i t) = 0 := by
  classical
  by_cases ht : t.val = 0
  · simp [spoke, ht, retract]
  · simp [spoke, ht, retract, h]

lemma continuous_retract (i₀ : ι) : Continuous (retract i₀) := by
  classical
  rw [continuous_iff]
  intro i
  by_cases hi : i = i₀
  · subst hi
    have : retract i ∘ spoke i = id := funext (retract_spoke_self i)
    rw [this]; exact continuous_id
  · have : retract i₀ ∘ spoke i = fun _ ↦ 0 := funext (retract_spoke_ne hi)
    rw [this]; exact continuous_const

/-- `CWStar ι` is Hausdorff: separated by `retract i`. -/
instance : T2Space (CWStar ι) := by
  classical
  refine T2Space.of_injective_continuous (f := fun x : CWStar ι ↦ fun i : ι ↦ retract i x) ?_
    (continuous_pi continuous_retract)
  intro x y hxy
  cases x with
  | center =>
    cases y with
    | center => rfl
    | pt j s =>
      have h1 := congrArg Subtype.val (congrFun hxy j)
      simp only [retract, ↓reduceIte, Set.Icc.coe_zero] at h1
      exact (s.property.1.ne' h1.symm).elim
  | pt i r =>
    cases y with
    | center =>
      have h1 := congrArg Subtype.val (congrFun hxy i)
      simp only [retract, ↓reduceIte, Set.Icc.coe_zero] at h1
      exact (r.property.1.ne' h1).elim
    | pt j s =>
      by_cases hij : i = j
      · subst hij
        have h1 := congrArg Subtype.val (congrFun hxy i)
        simp only [retract, ↓reduceIte] at h1
        exact congrArg (pt i) (Subtype.ext h1)
      · have h1 := congrArg Subtype.val (congrFun hxy i)
        simp only [retract, ↓reduceIte, Ne.symm hij, Set.Icc.coe_zero] at h1
        exact (r.property.1.ne' h1).elim

/-- The open spoke `{pt i r | r ∈ (0, 1]}` is open in `CWStar ι`. -/
lemma isOpen_openSpoke (i : ι) : IsOpen {x : CWStar ι | ∃ r, x = pt i r} := by
  classical
  rw [isOpen_iff]
  intro j
  by_cases hj : j = i
  · subst hj
    have heq : spoke j ⁻¹' {x : CWStar ι | ∃ r, x = pt j r} = {t : I | 0 < t.val} := by
      ext t
      simp only [mem_preimage, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hr⟩
        by_contra hle
        have h0 : t.val = 0 := le_antisymm (not_lt.mp hle) t.property.1
        simp [spoke, h0] at hr
      · intro ht
        exact ⟨⟨t.val, ht, t.property.2⟩, spoke_of_pos j ht⟩
    rw [heq]
    exact isOpen_Ioi.preimage continuous_subtypeVal
  · have heq : spoke j ⁻¹' {x : CWStar ι | ∃ r, x = pt i r} = ∅ := by
      ext t
      simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
      intro r hr
      by_cases ht : t.val = 0
      · simp [spoke, ht] at hr
      · simp [spoke, ht, hj] at hr
    rw [heq]; exact isOpen_empty

/-- Star neighbourhood around `center` with per-spoke radii `δ : ι → ℝ`. -/
def starNbhd (δ : ι → ℝ) : Set (CWStar ι) :=
  {x | match x with | center => True | pt i r => r.val < δ i}

lemma isOpen_starNbhd {δ : ι → ℝ} (hδ : ∀ i, 0 < δ i) : IsOpen (starNbhd δ) := by
  rw [isOpen_iff]
  intro i
  have heq : spoke i ⁻¹' starNbhd δ = {t : I | t.val < δ i} := by
    ext t
    simp only [mem_preimage, starNbhd, mem_ofPred_eq]
    by_cases ht : t.val = 0
    · simp [spoke, ht, hδ i]
    · simp [spoke, ht]
  rw [heq]
  exact isOpen_Iio.preimage continuous_subtypeVal

lemma exists_starNbhd_subset {U : Set (CWStar ι)} (hUo : IsOpen U) (hc : center ∈ U) :
    ∃ δ : ι → ℝ, (∀ i, 0 < δ i) ∧ starNbhd δ ⊆ U := by
  have h1 : ∀ i : ι, ∃ d : ℝ, 0 < d ∧ ∀ t : I, t.val < d → spoke i t ∈ U := fun i ↦ by
    have hopen : IsOpen (spoke i ⁻¹' U) := (isOpen_iff U).mp hUo i
    have h0 : (0 : I) ∈ spoke i ⁻¹' U := by simpa [spoke_zero] using hc
    obtain ⟨d, hdpos, hball⟩ := Metric.isOpen_iff.mp hopen 0 h0
    refine ⟨d, hdpos, fun t ht ↦ hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |t.val - 0| < d
    rw [sub_zero, abs_of_nonneg t.property.1]
    exact ht
  choose δ hδpos hδsub using h1
  refine ⟨δ, hδpos, fun x hx ↦ ?_⟩
  cases x with
  | center => exact hc
  | pt i r =>
    have hp : r.val < δ i := hx
    have hsp : spoke i ⟨r.val, r.property.1.le, r.property.2⟩ = pt i r :=
      spoke_of_pos i r.property.1
    rw [← hsp]
    exact hδsub i _ hp

/-! ### Contractibility, H-space, and Fixed-Point Property -/

/-- Radial scaling of `CWStar ι` by `s ∈ [0, 1]`. -/
def scale (s : I) : CWStar ι → CWStar ι
  | center => center
  | pt i r => spoke i ⟨s.val * r.val,
      mul_nonneg s.property.1 r.property.1.le,
      (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2⟩

lemma scale_spoke (s : I) (i : ι) (t : I) :
    scale s (spoke i t) = spoke i ⟨s.val * t.val,
      mul_nonneg s.property.1 t.property.1,
      (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩ := by
  by_cases ht : t.val = 0
  · simp [spoke, ht, scale]
  · simp [spoke, ht, scale]

lemma continuous_scale : Continuous (fun p : I × CWStar ι ↦ scale p.1 p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨s₀, x₀⟩
  rw [ContinuousAt, tendsto_def]
  intro U hU
  obtain ⟨W, hWU, hWo, hmem⟩ := mem_nhds_iff.mp hU
  cases x₀ with
  | center =>
    have hc : center ∈ W := hmem
    obtain ⟨δ, hδpos, hsub⟩ := exists_starNbhd_subset hWo hc
    refine Filter.mem_of_superset
      (prod_mem_nhds Filter.univ_mem ((isOpen_starNbhd hδpos).mem_nhds trivial)) ?_
    rintro ⟨s, x⟩ ⟨_, hx⟩
    apply hWU; apply hsub
    cases x with
    | center => trivial
    | pt i r =>
      have hp : r.val < δ i := hx
      by_cases hs : s.val = 0
      · simp [scale, spoke, hs, starNbhd]
      · have hpos : 0 < s.val * r.val :=
          mul_pos (lt_of_le_of_ne s.property.1 (Ne.symm hs)) r.property.1
        simp only [scale, spoke, hpos.ne', ↓reduceDIte, starNbhd]
        exact lt_of_le_of_lt (mul_le_of_le_one_left r.property.1.le s.property.2) hp
  | pt i r =>
    have hcont_i : Continuous (fun q : I × I ↦ scale q.1 (spoke i q.2)) := by
      have hfun : (fun q : I × I ↦ scale q.1 (spoke i q.2)) =
          fun q ↦ spoke i ⟨q.1.val * q.2.val,
            mul_nonneg q.1.property.1 q.2.property.1,
            (mul_le_of_le_one_left q.2.property.1 q.1.property.2).trans q.2.property.2⟩ := by
        funext q; exact scale_spoke q.1 i q.2
      rw [hfun]
      exact (continuous_spoke i).comp
        (((continuous_subtypeVal.comp continuous_fst).mul
          (continuous_subtypeVal.comp continuous_snd)).subtype_mk _)
    let rI : I := ⟨r.val, r.property.1.le, r.property.2⟩
    have hopen : IsOpen ((fun q : I × I ↦ scale q.1 (spoke i q.2)) ⁻¹' W) :=
      hWo.preimage hcont_i
    have hmem' : (s₀, rI) ∈ (fun q : I × I ↦ scale q.1 (spoke i q.2)) ⁻¹' W := by
      have hsp : spoke i rI = pt i r := spoke_of_pos i r.property.1
      change scale s₀ (spoke i rI) ∈ W
      rw [hsp]; exact hmem
    rw [isOpen_prod_iff] at hopen
    obtain ⟨A, B, hAo, hBo, hs₀A, hrB, hAB⟩ := hopen s₀ rI hmem'
    let V : Set (CWStar ι) :=
      {x : CWStar ι | ∃ t, x = pt i t} ∩ (retract i ⁻¹' B)
    have hVo : IsOpen V := (isOpen_openSpoke i).inter (hBo.preimage (continuous_retract i))
    have hx₀V : pt i r ∈ V := by
      refine ⟨⟨r, rfl⟩, ?_⟩
      change retract i (pt i r) ∈ B
      have hret : retract i (pt i r) = rI := by classical simp [retract, rI]
      rw [hret]; exact hrB
    refine Filter.mem_of_superset (prod_mem_nhds (hAo.mem_nhds hs₀A) (hVo.mem_nhds hx₀V)) ?_
    rintro ⟨s, x⟩ ⟨hs, ⟨t, rfl⟩, htB⟩
    have ht_eq : retract i (pt i t) = ⟨t.val, t.property.1.le, t.property.2⟩ := by
      classical simp [retract]
    change retract i (pt i t) ∈ B at htB
    rw [ht_eq] at htB
    have hsp : spoke i ⟨t.val, t.property.1.le, t.property.2⟩ = pt i t :=
      spoke_of_pos i t.property.1
    apply hWU
    have := hAB (Set.mk_mem_prod hs htB)
    change scale s (spoke i ⟨t.val, t.property.1.le, t.property.2⟩) ∈ W at this
    rwa [hsp] at this

/-- `CWStar ι` is contractible (by radial contraction to `center`). -/
theorem contractibleSpace : ContractibleSpace (CWStar ι) :=
  ⟨⟨{
    toFun := ContinuousMap.const (CWStar ι) ()
    invFun := ContinuousMap.const Unit center
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ scale p.1 p.2, continuous_scale⟩
      map_zero_left := fun x ↦ by cases x <;> simp [scale, spoke]
      map_one_left := fun x ↦ by
        cases x with
        | center => rfl
        | pt i r => simp [scale, spoke, r.property.1.ne']
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩
  }⟩⟩

/-- `CWStar ι` admits an H-space structure (strong contraction fixing `center`). -/
theorem admitsHSpaceStructure : AdmitsHSpaceStructure (CWStar ι) :=
  CWComplexes.admitsHSpaceStructure_of_strongContractible center {
    toContinuousMap := ⟨fun p ↦ scale p.1 p.2, continuous_scale⟩
    map_zero_left := fun x ↦ by cases x <;> simp [scale, spoke]
    map_one_left := fun x ↦ by
      cases x with
      | center => rfl
      | pt i r => simp [scale, spoke, r.property.1.ne']
    prop' := fun _ x hx ↦ by rw [mem_singleton_iff] at hx; subst hx; rfl
  }

/-- Every `CWStar ι` has the fixed-point property! -/
theorem fixedPointProperty : FixedPointProperty (CWStar ι) := by
  refine ⟨fun f hf ↦ ?_⟩
  cases hfc : f center with
  | center => exact ⟨center, hfc⟩
  | pt i₀ r₀ =>
    let g : I → I := fun t ↦ retract i₀ (f (spoke i₀ t))
    have hg : Continuous g := (continuous_retract i₀).comp (hf.comp (continuous_spoke i₀))
    have h0 : (0 : ℝ) ≤ (g 0 : ℝ) - (0 : ℝ) := by simp [(g 0).property.1]
    have h1 : (g 1 : ℝ) - (1 : ℝ) ≤ 0 := by linarith [(g 1).property.2]
    have hcont : Continuous (fun t : I ↦ (g t : ℝ) - (t : ℝ)) :=
      (continuous_subtypeVal.comp hg).sub continuous_subtypeVal
    have hmem : (0 : ℝ) ∈ Icc ((g 1 : ℝ) - (1 : ℝ)) ((g 0 : ℝ) - (0 : ℝ)) := ⟨h1, h0⟩
    obtain ⟨t₀, _, ht₀⟩ := intermediate_value_Icc' (zero_le_one' I) hcont.continuousOn hmem
    have hfix_g : g t₀ = t₀ := Subtype.ext (sub_eq_zero.mp ht₀)
    refine ⟨spoke i₀ t₀, ?_⟩
    cases hfx : f (spoke i₀ t₀) with
    | center =>
      have ht0 : t₀ = 0 := by rw [← hfix_g]; simp [g, hfx, retract]
      subst ht0
      rw [spoke_zero, hfc] at hfx
      cases hfx
    | pt j s =>
      by_cases hji : j = i₀
      · subst hji
        have hs_eq : (⟨s.val, s.property.1.le, s.property.2⟩ : I) = t₀ := by
          rw [← hfix_g]; classical simp [g, hfx, retract]
        rw [← hs_eq, spoke_of_pos j s.property.1]
      · have ht0 : t₀ = 0 := by
          rw [← hfix_g]; classical simp [g, hfx, retract, hji]
        subst ht0
        rw [spoke_zero, hfc] at hfx
        exact (hji (pt.inj hfx.symm).1).elim

/-! ### CW-complex structure -/

private def StarCell (ι : Type*) : ℕ → Type _
  | 0 => Option ι
  | 1 => ι
  | _ + 2 => PEmpty

private def starMap0 : Option ι → PartialEquiv (Fin 0 → ℝ) (CWStar ι)
  | none =>
    { toFun := fun _ ↦ center
      invFun := fun _ ↦ Fin.elim0
      source := Metric.ball 0 1
      target := {center}
      map_source' := fun _ _ ↦ rfl
      map_target' := fun _ _ ↦ by
        rw [Subsingleton.elim (Fin.elim0 : Fin 0 → ℝ) 0]
        exact Metric.mem_ball_self zero_lt_one
      left_inv' := fun v _ ↦ by ext i; exact i.elim0
      right_inv' := fun x hx ↦ hx.symm }
  | some i =>
    { toFun := fun _ ↦ tip i
      invFun := fun _ ↦ Fin.elim0
      source := Metric.ball 0 1
      target := {tip i}
      map_source' := fun _ _ ↦ rfl
      map_target' := fun _ _ ↦ by
        rw [Subsingleton.elim (Fin.elim0 : Fin 0 → ℝ) 0]
        exact Metric.mem_ball_self zero_lt_one
      left_inv' := fun v _ ↦ by ext i; exact i.elim0
      right_inv' := fun x hx ↦ hx.symm }

private def starTo1 (i : ι) (v : Fin 1 → ℝ) : CWStar ι :=
  spoke i (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))

private def starInv1 (i : ι) (x : CWStar ι) : Fin 1 → ℝ :=
  fun _ ↦ 2 * (retract i x : ℝ) - 1

private def starMap1 (i : ι) : PartialEquiv (Fin 1 → ℝ) (CWStar ι) where
  toFun := starTo1 i
  invFun := starInv1 i
  source := Metric.ball 0 1
  target := {x | ∃ r : Ioc (0 : ℝ) 1, r.val < 1 ∧ x = pt i r}
  map_source' := fun v hv ↦ by
    have hv0 : |v 0| < 1 := by
      have := Metric.mem_ball.mp hv
      rw [dist_zero_right] at this
      exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
    rcases abs_lt.mp hv0 with ⟨h1, h2⟩
    have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    have hpos : 0 < (v 0 + 1) / 2 := by linarith
    have hlt1 : (v 0 + 1) / 2 < 1 := by linarith
    refine ⟨⟨(v 0 + 1) / 2, hpos, hlt1.le⟩, hlt1, ?_⟩
    simp only [starTo1, Set.projIcc_of_mem zero_le_one hmem]
    exact spoke_of_pos i (t := ⟨(v 0 + 1) / 2, hmem⟩) hpos
  map_target' := fun x ⟨r, hr1, hxr⟩ ↦ by
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro j
    have hret : (retract i x : ℝ) = r.val := by rw [hxr]; simp [retract]
    change |2 * (retract i x : ℝ) - 1| < 1
    rw [hret]
    exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith⟩
  left_inv' := fun v hv ↦ by
    ext j
    have hj : j = 0 := Subsingleton.elim j 0
    subst hj
    have hv0 : |v 0| < 1 := by
      have := Metric.mem_ball.mp hv
      rw [dist_zero_right] at this
      exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
    rcases abs_lt.mp hv0 with ⟨h1, h2⟩
    have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    change 2 * (retract i (starTo1 i v) : ℝ) - 1 = v 0
    simp only [starTo1, retract_spoke_self, Set.projIcc_of_mem zero_le_one hmem]
    ring
  right_inv' := fun x ⟨r, _, hxr⟩ ↦ by
    have hret : (retract i x : ℝ) = r.val := by rw [hxr]; simp [retract]
    have heq : (starInv1 i x 0 + 1) / 2 = r.val := by
      change (2 * (retract i x : ℝ) - 1 + 1) / 2 = r.val
      rw [hret]; ring
    have hmem : r.val ∈ Icc (0 : ℝ) 1 := ⟨r.property.1.le, r.property.2⟩
    change starTo1 i (starInv1 i x) = x
    rw [starTo1, heq, Set.projIcc_of_mem zero_le_one hmem, hxr]
    exact spoke_of_pos i (t := ⟨r.val, hmem⟩) r.property.1

private def starMapCell : (n : ℕ) → StarCell ι n → PartialEquiv (Fin n → ℝ) (CWStar ι)
  | 0 => starMap0
  | 1 => starMap1
  | _ + 2 => fun c ↦ c.elim

private lemma starClosed1 (i : ι) : starMap1 i '' Metric.closedBall 0 1 = range (spoke i) := by
  ext x
  constructor
  · rintro ⟨v, _, rfl⟩; exact ⟨_, rfl⟩
  · rintro ⟨t, rfl⟩
    refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
      intro _
      exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
    · change starTo1 i (fun _ ↦ 2 * t.val - 1) = spoke i t
      have heq : ((2 * t.val - 1) + 1) / 2 = t.val := by ring
      have hmem : t.val ∈ Icc (0 : ℝ) 1 := t.property
      simp only [starTo1, heq, Set.projIcc_of_mem zero_le_one hmem]

/-- `CWStar ι` is a CW-complex with 0-cells `{center}` and `{tip i}`, and 1-cells the open spokes
`spoke i '' (0, 1)`. -/
theorem cwComplexSpace : CWComplexSpace (CWStar ι) := by
  classical
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk
    (cell := StarCell ι)
    (map := starMapCell)
    (source_eq := fun n c ↦ by cases n with
      | zero => cases c <;> rfl
      | succ n => cases n with | zero => rfl | succ n => exact c.elim)
    (continuousOn := fun n c ↦ by cases n with
      | zero => cases c <;> exact continuousOn_const
      | succ n => cases n with
        | zero =>
          exact ((continuous_spoke c).comp (continuous_projIcc.comp
            (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
        | succ n => exact c.elim)
    (continuousOn_symm := fun n c ↦ by cases n with
      | zero => cases c <;> exact continuousOn_const
      | succ n => cases n with
        | zero =>
          exact (continuous_pi fun _ ↦ (continuous_const.mul
            (continuous_subtypeVal.comp (continuous_retract c))).sub continuous_const).continuousOn
        | succ n => exact c.elim)
    (pairwiseDisjoint' := by
      rintro ⟨n₁, c₁⟩ _ ⟨n₂, c₂⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      rintro x ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx₂⟩
      cases n₁ with
      | zero =>
        cases n₂ with
        | zero =>
          cases c₁ with
          | none =>
            cases c₂ with
            | none => exact hne rfl
            | some j =>
              have hEq : tip j = center := hx₂
              rw [tip_eq] at hEq; cases hEq
          | some i =>
            cases c₂ with
            | none =>
              have hEq : center = tip i := hx₂
              rw [tip_eq] at hEq; cases hEq
            | some j =>
              have hEq : tip j = tip i := hx₂
              rw [tip_eq, tip_eq] at hEq
              exact hne (by rw [(pt.inj hEq).1])
        | succ n₂ =>
          cases n₂ with
          | zero =>
            obtain ⟨r, hr1, hr⟩ := (starMap1 c₂).map_source hv₂
            have hEq : starMap1 c₂ v₂ = starMap0 c₁ v₁ := hx₂
            rw [hr] at hEq
            cases c₁ with
            | none => cases hEq
            | some i =>
              change pt c₂ r = tip i at hEq
              rw [tip_eq] at hEq
              have hval : r.val = 1 := congrArg Subtype.val (pt.inj hEq).2
              linarith
          | succ _ => exact c₂.elim
      | succ n₁ =>
        cases n₁ with
        | zero =>
          obtain ⟨r₁, hr₁1, hr₁⟩ := (starMap1 c₁).map_source hv₁
          cases n₂ with
          | zero =>
            have hEq : starMap0 c₂ v₂ = starMap1 c₁ v₁ := hx₂
            rw [hr₁] at hEq
            cases c₂ with
            | none => cases hEq
            | some j =>
              change tip j = pt c₁ r₁ at hEq
              rw [tip_eq] at hEq
              have hval : 1 = r₁.val := congrArg Subtype.val (pt.inj hEq).2
              linarith
          | succ n₂ =>
            cases n₂ with
            | zero =>
              obtain ⟨r₂, _, hr₂⟩ := (starMap1 c₂).map_source hv₂
              have hEq : starMap1 c₂ v₂ = starMap1 c₁ v₁ := hx₂
              rw [hr₁, hr₂] at hEq
              exact hne (by rw [(pt.inj hEq).1])
            | succ _ => exact c₂.elim
        | succ _ => exact c₁.elim)
    (mapsTo' := fun n c ↦ by
      cases n with
      | zero =>
        refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
        have hv0 : v = 0 := Subsingleton.elim v 0
        subst hv0
        simp [Pi.norm_def] at hv
      | succ n =>
        cases n with
        | zero =>
          let J : (m : ℕ) → Finset (StarCell ι m)
            | 0 => {none, some c}
            | _ + 1 => ∅
          refine ⟨J, fun v hv ↦ ?_⟩
          have hnorm : ‖v‖ = 1 := by simpa [Metric.mem_sphere, dist_zero_right] using hv
          have hv0 : |v 0| = 1 := by
            have hle1 : |v 0| ≤ ‖v‖ := by simpa [Real.norm_eq_abs] using norm_le_pi_norm v 0
            have hle2 : ‖v‖ ≤ |v 0| := (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun j ↦ by
              have hj : j = 0 := Fin.ext (by omega)
              rw [hj]; simp [Real.norm_eq_abs]
            linarith [le_antisymm hle2 hle1]
          rcases abs_eq zero_le_one |>.mp hv0 with hpos | hneg
          · refine Set.mem_iUnion₂.mpr ⟨0, zero_lt_one,
              Set.mem_iUnion₂.mpr ⟨some c,
                Finset.mem_insert_of_mem (Finset.mem_singleton_self _), ?_⟩⟩
            refine ⟨Fin.elim0, ?_, ?_⟩
            · rw [Subsingleton.elim (Fin.elim0 : Fin 0 → ℝ) 0]
              exact Metric.mem_closedBall_self zero_le_one
            · change tip c = starTo1 c v
              have h1 : (v 0 + 1) / 2 = 1 := by linarith
              simp [starTo1, h1, tip]
          · refine Set.mem_iUnion₂.mpr ⟨0, zero_lt_one,
              Set.mem_iUnion₂.mpr ⟨none, Finset.mem_insert_self _ _, ?_⟩⟩
            refine ⟨Fin.elim0, ?_, ?_⟩
            · rw [Subsingleton.elim (Fin.elim0 : Fin 0 → ℝ) 0]
              exact Metric.mem_closedBall_self zero_le_one
            · change center = starTo1 c v
              have h0 : (v 0 + 1) / 2 = 0 := by linarith
              simp [starTo1, h0, spoke_zero]
        | succ _ => exact c.elim)
    (closed' := fun A _ hA ↦ by
      rw [isClosed_iff]
      intro i
      have h1 : IsClosed (A ∩ range (spoke i)) := by
        rw [← starClosed1 i]; exact hA 1 i
      have heq : spoke i ⁻¹' A = spoke i ⁻¹' (A ∩ range (spoke i)) := by ext t; simp
      rw [heq]
      exact h1.preimage (continuous_spoke i))
    (union' := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      cases x with
      | center =>
        refine ⟨0, none, Fin.elim0, ?_, rfl⟩
        rw [Subsingleton.elim (Fin.elim0 : Fin 0 → ℝ) 0]
        exact Metric.mem_closedBall_self zero_le_one
      | pt i r =>
        refine ⟨1, i, fun _ ↦ 2 * r.val - 1, ?_, ?_⟩
        · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
          intro _
          exact abs_le.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
        · change starTo1 i (fun _ ↦ 2 * r.val - 1) = pt i r
          have heq : ((2 * r.val - 1) + 1) / 2 = r.val := by ring
          have hmem : r.val ∈ Icc (0 : ℝ) 1 := ⟨r.property.1.le, r.property.2⟩
          simp only [starTo1, heq, Set.projIcc_of_mem zero_le_one hmem]
          exact spoke_of_pos i (t := ⟨r.val, hmem⟩) r.property.1)⟩⟩

/-! ### Covering dimension ≤ 1 -/

/-- Helper for `coveringDimLe_one`: refine a finite open cover on a single spoke `i` away from
`center`, keeping non-`j₀` sets above `4/5 * δ' i`. -/
private lemma spoke_dim_refinement {m : ℕ} (U : Fin m → Set (CWStar ι))
    (hUo : ∀ j, IsOpen (U j)) (hcov : (⋃ j, U j) = univ) (j₀ : Fin m)
    {δ δ' : ι → ℝ} (hδsub : starNbhd δ ⊆ U j₀)
    (hδ'pos : ∀ i, 0 < δ' i) (hδ'lt : ∀ i, δ' i < δ i) (hδ'le : ∀ i, δ' i ≤ 1 / 2)
    (i : ι) :
    ∃ V : Fin m → Set (Ioc (0 : ℝ) 1),
      (∀ j, IsOpen (V j)) ∧
      (∀ j, (fun r : Ioc (0 : ℝ) 1 ↦ pt i r) '' V j ⊆ U j) ∧
      (∀ r : Ioc (0 : ℝ) 1, (4 / 5 : ℝ) * δ' i ≤ r.val → ∃ j, r ∈ V j) ∧
      (∀ r : Ioc (0 : ℝ) 1, {j : Fin m | r ∈ V j}.ncard ≤ 2) ∧
      (∀ j (r : Ioc (0 : ℝ) 1), j ≠ j₀ → r ∈ V j → (4 / 5 : ℝ) * δ' i < r.val) ∧
      (∀ j (r : Ioc (0 : ℝ) 1), r ∈ V j → (3 / 4 : ℝ) * δ' i < r.val) := by
  classical
  let a : ℝ := (3 / 4 : ℝ) * δ' i
  let b : ℝ := (4 / 5 : ℝ) * δ' i
  have ha0 : 0 < a := by dsimp only [a]; linarith [hδ'pos i]
  have hab : a < b := by dsimp only [a, b]; linarith [hδ'pos i]
  have hb1 : b < 1 := by dsimp only [b]; linarith [hδ'le i]
  have ha1 : a < 1 := lt_trans hab hb1
  let emb : I → Ioc (0 : ℝ) 1 := fun t ↦
    ⟨a + (1 - a) * t.val, by nlinarith [t.property.1], by nlinarith [t.property.2]⟩
  have hemb : Continuous emb :=
    (continuous_const.add (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  let f : I → CWStar ι := fun t ↦ pt i (emb t)
  have hf : Continuous f := by
    have hfun : f = fun t ↦ spoke i ⟨(emb t).val, (emb t).property.1.le, (emb t).property.2⟩ := by
      funext t
      exact (spoke_of_pos i (t := ⟨(emb t).val, (emb t).property.1.le, (emb t).property.2⟩)
        (emb t).property.1).symm
    rw [hfun]
    exact (continuous_spoke i).comp ((continuous_subtypeVal.comp hemb).subtype_mk _)
  let U' (j : Fin m) : Set I :=
    if j = j₀ then f ⁻¹' U j else (f ⁻¹' U j) ∩ {t : I | b < (emb t).val}
  have hU'o : ∀ j, IsOpen (U' j) := fun j ↦ by
    dsimp only [U']
    split_ifs
    · exact (hUo j).preimage hf
    · exact ((hUo j).preimage hf).inter (isOpen_Ioi.preimage (continuous_subtypeVal.comp hemb))
  have hU'cov : (⋃ j, U' j) = univ := eq_univ_of_forall fun t ↦ by
    by_cases htb : (emb t).val ≤ b
    · refine mem_iUnion.mpr ⟨j₀, ?_⟩
      simp only [U', ↓reduceIte, mem_preimage]
      apply hδsub
      change (emb t).val < δ i
      dsimp only [b] at htb
      linarith [hδ'lt i, hδ'pos i]
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (f t))
      refine mem_iUnion.mpr ⟨j, ?_⟩
      dsimp only [U']
      split_ifs
      · exact hj
      · exact ⟨hj, not_le.mp htb⟩
  obtain ⟨W, hWo, hWsub, hWcov, hWord⟩ :=
    PolishSpaces.unitInterval_dimAtMostOne.out m U' hU'o hU'cov
  let invI : Ioc (0 : ℝ) 1 → I := fun r ↦ Set.projIcc 0 1 zero_le_one ((r.val - a) / (1 - a))
  have hinvI : Continuous invI :=
    continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)
  have hemb_inv : ∀ r : Ioc (0 : ℝ) 1, a ≤ r.val → emb (invI r) = r := fun r hr ↦ by
    apply Subtype.ext
    have hmem : (r.val - a) / (1 - a) ∈ Icc (0 : ℝ) 1 :=
      ⟨div_nonneg (by linarith) (by linarith),
        (div_le_one (by linarith)).mpr (by linarith [r.property.2])⟩
    change a + (1 - a) * (Set.projIcc 0 1 zero_le_one ((r.val - a) / (1 - a)) : ℝ) = r.val
    rw [Set.projIcc_of_mem zero_le_one hmem]
    have hne : 1 - a ≠ 0 := by linarith
    field_simp; ring
  let V (j : Fin m) : Set (Ioc (0 : ℝ) 1) := {r | a < r.val} ∩ (invI ⁻¹' W j)
  refine ⟨V, fun j ↦ (isOpen_Ioi.preimage continuous_subtypeVal).inter ((hWo j).preimage hinvI),
    ?_, ?_, ?_, ?_, fun j r hr ↦ hr.1⟩
  · rintro j _ ⟨r, ⟨hrgt, hrW⟩, rfl⟩
    have hf_eq : f (invI r) = pt i r := by simp [f, hemb_inv r hrgt.le]
    have hmem := hWsub j hrW
    dsimp only [U'] at hmem
    split_ifs at hmem
    · simpa [hf_eq] using hmem
    · simpa [hf_eq] using hmem.1
  · intro r hr
    have hrgt : a < r.val := lt_of_lt_of_le hab hr
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hWcov.symm ▸ mem_univ (invI r))
    exact ⟨j, hrgt, hj⟩
  · intro r
    refine le_trans (Set.ncard_le_ncard (fun j hj ↦ hj.2) (Set.toFinite _)) (hWord (invI r))
  · intro j r hne ⟨hrgt, hrW⟩
    have hmem := hWsub j hrW
    simp only [U', hne, ↓reduceIte, mem_inter_iff, mem_ofPred_eq] at hmem
    rw [hemb_inv r hrgt.le] at hmem
    exact hmem.2

/-- `CWStar ι` has covering dimension at most 1 (a 1-dimensional CW-complex). -/
theorem coveringDimLe_one : CoveringDimLe (CWStar ι) 1 := by
  classical
  intro m U hUo hcov
  have hc : center ∈ ⋃ j, U j := hcov.symm ▸ mem_univ _
  obtain ⟨j₀, hj₀⟩ := mem_iUnion.mp hc
  obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset (hUo j₀) hj₀
  let δ' (i : ι) : ℝ := min (δ i / 2) (1 / 2)
  have hδ'pos : ∀ i, 0 < δ' i := fun i ↦ lt_min (half_pos (hδpos i)) (by norm_num)
  have hδ'lt : ∀ i, δ' i < δ i := fun i ↦ lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos i))
  have hδ'le : ∀ i, δ' i ≤ 1 / 2 := fun i ↦ min_le_right _ _
  choose Vf hVfo hVfsub hVfcov hVford hVfne hVfgt using
    spoke_dim_refinement U hUo hcov j₀ hδsub hδ'pos hδ'lt hδ'le
  let W (j : Fin m) : Set (CWStar ι) :=
    (if j = j₀ then starNbhd (fun i ↦ (4 / 5 : ℝ) * δ' i) else ∅) ∪
      ⋃ i : ι, (fun r : Ioc (0 : ℝ) 1 ↦ pt i r) '' Vf i j
  have hWo : ∀ j, IsOpen (W j) := fun j ↦ by
    refine IsOpen.union ?_ ?_
    · split_ifs
      · exact isOpen_starNbhd fun i ↦ by linarith [hδ'pos i]
      · exact isOpen_empty
    · rw [isOpen_iff]
      intro i
      let g : I → Ioc (0 : ℝ) 1 := fun t ↦
        ⟨max t.val ((3 / 4 : ℝ) * δ' i), lt_of_lt_of_le (by linarith [hδ'pos i]) (le_max_right _ _),
          max_le t.property.2 (by linarith [hδ'le i])⟩
      have hg : Continuous g := (continuous_subtypeVal.max continuous_const).subtype_mk _
      have heq : spoke i ⁻¹' (⋃ k : ι, (fun r : Ioc (0 : ℝ) 1 ↦ pt k r) '' Vf k j) =
          {t : I | (3 / 4 : ℝ) * δ' i < t.val} ∩ (g ⁻¹' Vf i j) := by
        ext t
        simp only [mem_preimage, mem_iUnion, mem_image, mem_inter_iff, mem_ofPred_eq]
        constructor
        · rintro ⟨k, r, hr, hsp⟩
          by_cases ht : t.val = 0
          · simp [spoke, ht] at hsp
          · simp only [spoke, ht, ↓reduceDIte, pt.injEq] at hsp
            rcases hsp with ⟨rfl, hr_eq⟩
            have hgt : (3 / 4 : ℝ) * δ' k < t.val := (congrArg Subtype.val hr_eq) ▸ hVfgt k j r hr
            refine ⟨hgt, ?_⟩
            have hg_eq : g t = r :=
              Subtype.ext ((max_eq_left hgt.le).trans (congrArg Subtype.val hr_eq).symm)
            rwa [hg_eq]
        · rintro ⟨hgt, hmem⟩
          have hpos : 0 < t.val := lt_trans (by linarith [hδ'pos i]) hgt
          have hg_eq : g t = ⟨t.val, hpos, t.property.2⟩ := Subtype.ext (max_eq_left hgt.le)
          rw [hg_eq] at hmem
          exact ⟨i, ⟨t.val, hpos, t.property.2⟩, hmem, (spoke_of_pos i hpos).symm⟩
      rw [heq]
      exact (isOpen_Ioi.preimage continuous_subtypeVal).inter ((hVfo i j).preimage hg)
  refine ⟨W, hWo, ?_, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · intro j x hx
    rcases hx with hx1 | hx2
    · by_cases hj : j = j₀
      · subst hj
        simp only [↓reduceIte] at hx1
        apply hδsub
        cases x with
        | center => trivial
        | pt i r =>
          have hp : r.val < (4 / 5 : ℝ) * δ' i := hx1
          change r.val < δ i
          linarith [hδ'lt i, hδ'pos i]
      · simp [hj] at hx1
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx2
      obtain ⟨r, hr, rfl⟩ := hi
      exact hVfsub i j ⟨r, hr, rfl⟩
  · cases x with
    | center => exact mem_iUnion.mpr ⟨j₀, Or.inl (by simp [starNbhd])⟩
    | pt i r =>
      by_cases hlt : r.val < (4 / 5 : ℝ) * δ' i
      · exact mem_iUnion.mpr ⟨j₀, Or.inl (by simp [starNbhd, hlt])⟩
      · obtain ⟨j, hj⟩ := hVfcov i r (not_lt.mp hlt)
        exact mem_iUnion.mpr ⟨j, Or.inr (mem_iUnion.mpr ⟨i, r, hj, rfl⟩)⟩
  · intro x
    cases x with
    | center =>
      have hsub : {j : Fin m | center ∈ W j} ⊆ {j₀} := fun j hj ↦ by
        simp only [mem_ofPred_eq, mem_singleton_iff] at hj ⊢
        by_contra hne
        rcases hj with h1 | h2
        · simp [hne] at h1
        · obtain ⟨i, hi⟩ := mem_iUnion.mp h2
          obtain ⟨r, _, hEq⟩ := hi
          cases hEq
      exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (by simp)
    | pt i r =>
      by_cases hle : r.val ≤ (4 / 5 : ℝ) * δ' i
      · have hsub : {j : Fin m | pt i r ∈ W j} ⊆ {j₀} := fun j hj ↦ by
          simp only [mem_ofPred_eq, mem_singleton_iff] at hj ⊢
          by_contra hne
          rcases hj with h1 | h2
          · simp [hne] at h1
          · obtain ⟨k, hk⟩ := mem_iUnion.mp h2
            obtain ⟨s, hs, hEq⟩ := hk
            rcases pt.inj hEq with ⟨rfl, rfl⟩
            exact not_lt_of_ge hle (hVfne k j s hne hs)
        exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (by simp)
      · have hsub : {j : Fin m | pt i r ∈ W j} ⊆ {j : Fin m | r ∈ Vf i j} := fun j hj ↦ by
          rcases hj with h1 | h2
          · exfalso
            split_ifs at h1
            · exact hle (le_of_lt h1)
            · exact h1
          · obtain ⟨k, hk⟩ := mem_iUnion.mp h2
            obtain ⟨s, hs, hEq⟩ := hk
            rcases pt.inj hEq with ⟨rfl, rfl⟩
            exact hs
        exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hVford i r)

/-! ### Nonempty, nontrivial, compact subsets, non-local-compactness, orbits, and Homeo group -/

/-- `CWStar ι` has covering dimension at most 1 (as a `DimAtMostOneSpace` instance). -/
theorem dimAtMostOneSpace : DimAtMostOneSpace (CWStar ι) :=
  ⟨coveringDimLe_one⟩

/-- `CWStar ι` is nonempty. -/
theorem nonempty : Nonempty (CWStar ι) := ⟨center⟩

/-- `CWStar ι` is nontrivial whenever `ι` is nonempty. -/
theorem nontrivial [Nonempty ι] : Nontrivial (CWStar ι) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ⟨⟨center, tip i, fun h ↦ by rw [tip_eq] at h; cases h⟩⟩

/-- `CWStar ι` is not a subsingleton whenever `ι` is nonempty. -/
theorem not_subsingleton [Nonempty ι] : ¬Subsingleton (CWStar ι) :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- Every compact subset of `CWStar ι` meets only finitely many open spokes. -/
theorem isCompact_finite_spokes {K : Set (CWStar ι)} (hK : IsCompact K) :
    {i : ι | ∃ r : Ioc (0 : ℝ) 1, pt i r ∈ K}.Finite := by
  classical
  let S : Set ι := {i : ι | ∃ r : Ioc (0 : ℝ) 1, pt i r ∈ K}
  have hex : ∀ i : S, ∃ r : Ioc (0 : ℝ) 1, pt i.val r ∈ K := fun i ↦ i.property
  choose rf hrf using hex
  let D : Set (CWStar ι) := range fun i : S ↦ pt i.val (rf i)
  have hD_closed : ∀ T : Set (CWStar ι), T ⊆ D → IsClosed T := fun T hT ↦ by
    rw [isClosed_iff]
    intro i
    have hsub : (spoke i ⁻¹' T).Subsingleton := fun t₁ ht₁ t₂ ht₂ ↦ by
      obtain ⟨j₁, hj₁⟩ := hT ht₁
      obtain ⟨j₂, hj₂⟩ := hT ht₂
      have h1 : t₁.val ≠ 0 := fun h ↦ by simp [spoke, h] at hj₁
      have h2 : t₂.val ≠ 0 := fun h ↦ by simp [spoke, h] at hj₂
      simp only [spoke, h1, h2, ↓reduceDIte, pt.injEq] at hj₁ hj₂
      have hji : j₁ = j₂ := Subtype.ext (hj₁.1.trans hj₂.1.symm)
      subst hji
      exact Subtype.ext ((congrArg Subtype.val hj₁.2).symm.trans (congrArg Subtype.val hj₂.2))
    exact hsub.finite.isClosed
  have hD_cmp : IsCompact D := hK.of_isClosed_subset (hD_closed D subset_rfl)
    (range_subset_iff.mpr hrf)
  have hcov : D ⊆ ⋃ i : S, (D \ {pt i.val (rf i)})ᶜ := fun y hy ↦ by
    obtain ⟨i, rfl⟩ := hy
    exact mem_iUnion.mpr ⟨i, fun h ↦ h.2 rfl⟩
  obtain ⟨F, hF⟩ := hD_cmp.elim_finite_subcover (fun i : S ↦ (D \ {pt i.val (rf i)})ᶜ)
    (fun i ↦ (hD_closed _ sdiff_subset).isOpen_compl) hcov
  have hS_eq : (Set.univ : Set S) ⊆ (F : Set S) := fun i _ ↦ by
    have hmem := hF (mem_range_self i)
    simp only [mem_iUnion] at hmem
    obtain ⟨j, hjF, hnot⟩ := hmem
    have heq : pt i.val (rf i) = pt j.val (rf j) := by
      by_contra hne; exact hnot ⟨mem_range_self i, hne⟩
    have hij : i = j := Subtype.ext (pt.inj heq).1
    exact hij ▸ hjF
  have hfinS : (Set.univ : Set S).Finite := F.finite_toSet.subset hS_eq
  have : Finite S := Set.finite_univ_iff.mp hfinS
  exact Set.toFinite S

/-- When `ι` is infinite, `CWStar ι` is not locally compact at `center`. -/
theorem not_locallyCompactSpace [Infinite ι] : ¬LocallyCompactSpace (CWStar ι) := by
  intro hlc
  obtain ⟨K, hKcmp, hKmem⟩ := exists_compact_mem_nhds (center : CWStar ι)
  obtain ⟨U, hUK, hUo, hcU⟩ := _root_.mem_nhds_iff.mp hKmem
  obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset hUo hcU
  obtain ⟨i, hi⟩ := (isCompact_finite_spokes hKcmp).exists_notMem
  apply hi
  let r : Ioc (0 : ℝ) 1 :=
    ⟨min (δ i / 2) 1, lt_min (half_pos (hδpos i)) zero_lt_one, min_le_right _ _⟩
  refine ⟨r, hUK (hδsub ?_)⟩
  change r.val < δ i
  exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos i))

/-- Permuting spokes induces an autohomeomorphism of `CWStar ι`. -/
def permHomeo (e : ι ≃ ι) : CWStar ι ≃ₜ CWStar ι where
  toFun
    | center => center
    | pt i r => pt (e i) r
  invFun
    | center => center
    | pt i r => pt (e.symm i) r
  left_inv x := by cases x <;> simp
  right_inv x := by cases x <;> simp
  continuous_toFun := by
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match spoke i t with | center => center | pt j r => pt (e j) r) =
        spoke (e i) := by
      funext t; by_cases ht : t.val = 0 <;> simp [spoke, ht]
    change Continuous (fun t : I ↦ match spoke i t with | center => center | pt j r => pt (e j) r)
    rw [hfun]; exact continuous_spoke (e i)
  continuous_invFun := by
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match spoke i t with
        | center => center | pt j r => pt (e.symm j) r) = spoke (e.symm i) := by
      funext t; by_cases ht : t.val = 0 <;> simp [spoke, ht]
    change Continuous (fun t : I ↦ match spoke i t with
        | center => center | pt j r => pt (e.symm j) r)
    rw [hfun]; exact continuous_spoke (e.symm i)

/-- Re-parametrizing every spoke by the same endpoint-fixing homeomorphism of `I`. -/
def radialHomeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) : CWStar ι ≃ₜ CWStar ι where
  toFun
    | center => center
    | pt i r => spoke i (φ ⟨r.val, r.property.1.le, r.property.2⟩)
  invFun
    | center => center
    | pt i r => spoke i (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩)
  left_inv x := by
    cases x with
    | center => rfl
    | pt i r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2⟩
      have hpos : 0 < (φ rI).val := by
        have hne : φ rI ≠ 0 := fun h ↦ by
          have : rI = 0 := φ.injective (h.trans h0.symm)
          exact r.property.1.ne' (congrArg Subtype.val this)
        exact lt_of_le_of_ne (φ rI).property.1 (Ne.symm fun h ↦ hne (Subtype.ext h))
      dsimp only
      rw [spoke_of_pos i (t := φ rI) hpos]
      dsimp only
      have hsub : (⟨(φ rI).val, hpos.le, (φ rI).property.2⟩ : I) = φ rI := Subtype.ext rfl
      rw [hsub, φ.symm_apply_apply]
      exact spoke_of_pos i (t := rI) r.property.1
  right_inv x := by
    cases x with
    | center => rfl
    | pt i r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2⟩
      have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
      have hpos : 0 < (φ.symm rI).val := by
        have hne : φ.symm rI ≠ 0 := fun h ↦ by
          have : rI = 0 := φ.symm.injective (h.trans h0'.symm)
          exact r.property.1.ne' (congrArg Subtype.val this)
        exact lt_of_le_of_ne (φ.symm rI).property.1 (Ne.symm fun h ↦ hne (Subtype.ext h))
      dsimp only
      rw [spoke_of_pos i (t := φ.symm rI) hpos]
      dsimp only
      have hsub : (⟨(φ.symm rI).val, hpos.le, (φ.symm rI).property.2⟩ : I) = φ.symm rI :=
        Subtype.ext rfl
      rw [hsub, φ.apply_symm_apply]
      exact spoke_of_pos i (t := rI) r.property.1
  continuous_toFun := by
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match spoke i t with
        | center => center | pt j r => spoke j (φ ⟨r.val, r.property.1.le, r.property.2⟩)) =
        fun t ↦ spoke i (φ t) := by
      funext t
      by_cases ht : t.val = 0
      · have ht0 : t = 0 := Subtype.ext ht
        subst ht0; simp [spoke, h0]
      · simp [spoke, ht]
    change Continuous (fun t : I ↦ match spoke i t with
        | center => center | pt j r => spoke j (φ ⟨r.val, r.property.1.le, r.property.2⟩))
    rw [hfun]; exact (continuous_spoke i).comp φ.continuous
  continuous_invFun := by
    have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match spoke i t with
        | center => center | pt j r => spoke j (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩)) =
        fun t ↦ spoke i (φ.symm t) := by
      funext t
      by_cases ht : t.val = 0
      · have ht0 : t = 0 := Subtype.ext ht
        subst ht0; simp [spoke, h0']
      · simp [spoke, ht]
    change Continuous (fun t : I ↦ match spoke i t with
        | center => center | pt j r => spoke j (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩))
    rw [hfun]; exact (continuous_spoke i).comp φ.symm.continuous

private def intervalStretchVal (r t : ℝ) : ℝ :=
  if t ≤ 1 / 2 then 2 * r * t else r + 2 * (1 - r) * (t - 1 / 2)

private def intervalStretchInvVal (r s : ℝ) : ℝ :=
  if s ≤ r then s / (2 * r) else 1 / 2 + (s - r) / (2 * (1 - r))

/-- Piecewise-linear homeomorphism of `I` fixing `0` and `1`, sending `1/2 ↦ r` (`0 < r < 1`). -/
private def intervalStretch (r : ℝ) (hr0 : 0 < r) (hr1 : r < 1) : I ≃ₜ I where
  toFun t := ⟨intervalStretchVal r t.val, by
    unfold intervalStretchVal; split_ifs
    · nlinarith [t.property.1]
    · nlinarith [t.property.2], by
    unfold intervalStretchVal; split_ifs
    · nlinarith [t.property.1]
    · nlinarith [t.property.2]⟩
  invFun s := ⟨intervalStretchInvVal r s.val, by
    unfold intervalStretchInvVal; split_ifs
    · exact div_nonneg s.property.1 (by linarith)
    · have : 0 ≤ (s.val - r) / (2 * (1 - r)) := div_nonneg (by linarith) (by linarith)
      linarith, by
    unfold intervalStretchInvVal; split_ifs
    · exact (div_le_one (by linarith)).mpr (by linarith)
    · have : (s.val - r) / (2 * (1 - r)) ≤ 1 / 2 :=
        (div_le_div_iff₀ (by linarith) zero_lt_two).mpr (by linarith [s.property.2])
      linarith⟩
  left_inv t := by
    apply Subtype.ext
    change intervalStretchInvVal r (intervalStretchVal r t.val) = t.val
    unfold intervalStretchVal intervalStretchInvVal
    by_cases ht : t.val ≤ 1 / 2
    · simp only [ht, ↓reduceIte]
      have hle : 2 * r * t.val ≤ r := by nlinarith
      simp only [hle, ↓reduceIte]; field_simp
    · simp only [ht, ↓reduceIte]
      have hgt : ¬(r + 2 * (1 - r) * (t.val - 1 / 2) ≤ r) := by nlinarith
      simp only [hgt, ↓reduceIte]; field_simp; ring
  right_inv s := by
    apply Subtype.ext
    change intervalStretchVal r (intervalStretchInvVal r s.val) = s.val
    unfold intervalStretchVal intervalStretchInvVal
    by_cases hs : s.val ≤ r
    · simp only [hs, ↓reduceIte]
      have hle : s.val / (2 * r) ≤ 1 / 2 :=
        (div_le_div_iff₀ (by linarith) zero_lt_two).mpr (by linarith)
      simp only [hle, ↓reduceIte]; field_simp
    · simp only [hs, ↓reduceIte]
      have hgt : ¬(1 / 2 + (s.val - r) / (2 * (1 - r)) ≤ 1 / 2) := by
        have : 0 < (s.val - r) / (2 * (1 - r)) := div_pos (by linarith) (by linarith)
        linarith
      simp only [hgt, ↓reduceIte]; field_simp; ring
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    unfold intervalStretchVal
    exact Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal continuous_const
      fun t ht ↦ by rw [ht]; ring
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    unfold intervalStretchInvVal
    exact Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal continuous_const
      fun s hs ↦ by have hrne : r ≠ 0 := hr0.ne'; rw [hs]; field_simp; ring

/-- `CWStar ι` has finitely many homeomorphism orbits (at most 3: center, tips, and open spoke
interiors). -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (CWStar ι) := by
  classical
  by_cases hemp : IsEmpty ι
  · refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
      ⟨{center}, Set.finite_singleton center, fun x ↦ ?_⟩
    cases x with
    | center => exact ⟨center, rfl, ⟨Homeomorph.refl _, rfl⟩⟩
    | pt i _ => exact hemp.elim i
  · rw [not_isEmpty_iff] at hemp
    obtain ⟨i₀⟩ := hemp
    let mid : CWStar ι := pt i₀ ⟨1 / 2, by norm_num, by norm_num⟩
    refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
      ⟨{center, tip i₀, mid}, by simp, fun x ↦ ?_⟩
    cases x with
    | center => exact ⟨center, by simp, ⟨Homeomorph.refl _, rfl⟩⟩
    | pt i r =>
      by_cases hr1 : r.val = 1
      · refine ⟨tip i₀, by simp, ⟨permHomeo (Equiv.swap i₀ i), ?_⟩⟩
        rw [tip_eq]
        change pt (Equiv.swap i₀ i i₀) ⟨1, zero_lt_one, le_rfl⟩ = pt i r
        have hr_eq : (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1) = r := Subtype.ext hr1.symm
        rw [Equiv.swap_apply_left, hr_eq]
      · have hrlt1 : r.val < 1 := lt_of_le_of_ne r.property.2 hr1
        let φ := intervalStretch r.val r.property.1 hrlt1
        have hφ0 : φ 0 = 0 := Subtype.ext (by simp [φ, intervalStretch, intervalStretchVal])
        let h : CWStar ι ≃ₜ CWStar ι := (radialHomeo φ hφ0).trans (permHomeo (Equiv.swap i₀ i))
        refine ⟨mid, by simp, ⟨h, ?_⟩⟩
        have hφmid : φ ⟨1 / 2, by norm_num, by norm_num⟩ = ⟨r.val, r.property.1.le, r.property.2⟩ :=
          Subtype.ext (by simp [φ, intervalStretch, intervalStretchVal]; ring)
        change permHomeo (Equiv.swap i₀ i) (radialHomeo φ hφ0 mid) = pt i r
        change permHomeo (Equiv.swap i₀ i) (spoke i₀ (φ ⟨1 / 2, by norm_num, by norm_num⟩)) = pt i r
        rw [hφmid, spoke_of_pos i₀ (t := ⟨r.val, r.property.1.le, r.property.2⟩) r.property.1]
        simp [permHomeo]

/-- When `ι` is infinite, `CWStar ι` is not homogeneous. -/
theorem not_homogeneousSpace [Infinite ι] : ¬HomogeneousSpace (CWStar ι) := by
  intro hhom
  have := cwComplexSpace (ι := ι)
  have : FiniteDimensionalSpace (CWStar ι) := ⟨1, coveringDimLe_one⟩
  exact not_locallyCompactSpace
    (CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact (X := CWStar ι))

/-- Every autohomeomorphism of `CWStar ι` (with `Infinite ι`) fixes `center`. -/
private lemma homeo_fixes_center [Infinite ι] (h : CWStar ι ≃ₜ CWStar ι) :
    h center = center := by
  by_contra hne
  cases hx : h center with
  | center => exact hne hx
  | pt i r =>
    have hK_nhds : range (spoke i) ∈ 𝓝 (pt i r) := by
      refine Filter.mem_of_superset ((isOpen_openSpoke i).mem_nhds ⟨r, rfl⟩) ?_
      rintro _ ⟨s, rfl⟩
      exact ⟨⟨s.val, s.property.1.le, s.property.2⟩, spoke_of_pos i s.property.1⟩
    have hK_cmp : IsCompact (range (spoke i)) := isCompact_range (continuous_spoke i)
    have hpre_nhds : h ⁻¹' range (spoke i) ∈ 𝓝 (center : CWStar ι) := by
      have := h.continuous.continuousAt (x := center)
      rw [ContinuousAt, hx] at this
      exact this hK_nhds
    have hpre_cmp : IsCompact (h ⁻¹' range (spoke i)) := by
      have heq : h ⁻¹' range (spoke i) = h.symm '' range (spoke i) := by
        ext x
        constructor
        · intro hx; exact ⟨h x, hx, h.symm_apply_apply x⟩
        · rintro ⟨y, hy, rfl⟩; simpa using hy
      rw [heq]
      exact hK_cmp.image h.symm.continuous
    obtain ⟨U, hUK, hUo, hcU⟩ := _root_.mem_nhds_iff.mp hpre_nhds
    obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset hUo hcU
    obtain ⟨j, hj⟩ := (isCompact_finite_spokes hpre_cmp).exists_notMem
    apply hj
    let s : Ioc (0 : ℝ) 1 :=
      ⟨min (δ j / 2) 1, lt_min (half_pos (hδpos j)) zero_lt_one, min_le_right _ _⟩
    refine ⟨s, hUK (hδsub ?_)⟩
    change s.val < δ j
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos j))

/-- Helper: every open spoke `{pt i r}` is connected. -/
private lemma isConnected_openSpoke (i : ι) :
    IsConnected {x : CWStar ι | ∃ r, x = pt i r} := by
  have heq : {x : CWStar ι | ∃ r, x = pt i r} =
      (fun t : ℝ ↦ if h : 0 < t ∧ t ≤ 1 then pt i ⟨t, h.1, h.2⟩ else center) '' Ioc 0 1 := by
    ext x
    simp only [mem_ofPred_eq, mem_image, mem_Ioc]
    constructor
    · rintro ⟨r, rfl⟩
      exact ⟨r.val, r.property,
        by rw [dite_eq_left (⟨r.property.1, r.property.2⟩ : 0 < r.val ∧ r.val ≤ 1)]⟩
    · rintro ⟨t, ht, rfl⟩
      exact ⟨⟨t, ht⟩, by rw [dite_eq_left (⟨ht.1, ht.2⟩ : 0 < t ∧ t ≤ 1)]⟩
  have hcontOn : ContinuousOn
      (fun t : ℝ ↦ if h : 0 < t ∧ t ≤ 1 then pt i ⟨t, h.1, h.2⟩ else center) (Ioc 0 1) := by
    have hcont : Continuous (fun t : ℝ ↦ spoke i (Set.projIcc 0 1 zero_le_one t)) :=
      (continuous_spoke i).comp continuous_projIcc
    refine hcont.continuousOn.congr fun t ht ↦ ?_
    rw [dite_eq_left (⟨ht.1, ht.2⟩ : 0 < t ∧ t ≤ 1)]
    dsimp only
    have hmem : t ∈ Icc (0 : ℝ) 1 := ⟨ht.1.le, ht.2⟩
    rw [Set.projIcc_of_mem zero_le_one hmem]
    exact (spoke_of_pos i (t := ⟨t, hmem⟩) ht.1).symm
  rw [heq]
  have hconn : IsConnected (Ioc (0 : ℝ) 1) := ⟨⟨1, zero_lt_one, le_rfl⟩, isPreconnected_Ioc⟩
  exact hconn.image _ hcontOn

/-- Helper: if a homeomorphism sends `tip i` into open spoke `j`, then it maps `range (spoke i)`
into `range (spoke j)`. -/
private lemma homeo_image_spoke_subset [Infinite ι] (h : CWStar ι ≃ₜ CWStar ι) {i j : ι}
    {r₀ : Ioc (0 : ℝ) 1} (htip : h (tip i) = pt j r₀) :
    h '' range (spoke i) ⊆ range (spoke j) := by
  rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
  by_cases ht : t.val = 0
  · have ht0 : t = 0 := Subtype.ext ht
    subst ht0; rw [spoke_zero, homeo_fixes_center h]; exact ⟨0, spoke_zero j⟩
  · let S : Set (CWStar ι) := {x | ∃ r, x = pt i r}
    have himg : IsConnected (h '' S) := (isConnected_openSpoke i).image h h.continuous.continuousOn
    let Uj : Set (CWStar ι) := {x | ∃ r, x = pt j r}
    let Vj : Set (CWStar ι) := ⋃ k ∈ ({j}ᶜ : Set ι), {x | ∃ r, x = pt k r}
    have hUjo : IsOpen Uj := isOpen_openSpoke j
    have hVjo : IsOpen Vj := isOpen_biUnion fun k _ ↦ isOpen_openSpoke k
    have hcov : h '' S ⊆ Uj ∪ Vj := by
      rintro _ ⟨x, hxS, rfl⟩
      have hne : h x ≠ center := fun hc ↦ by
        have hx0 : x = center := h.injective (hc.trans (homeo_fixes_center h).symm)
        rcases hxS with ⟨r, rfl⟩; cases hx0
      cases hhx : h x with
      | center => exact (hne hhx).elim
      | pt k s =>
        by_cases hkj : k = j
        · subst hkj; exact Or.inl ⟨s, rfl⟩
        · exact Or.inr (mem_biUnion (show k ∈ ({j}ᶜ : Set ι) from hkj) ⟨s, rfl⟩)
    have hdisj : Disjoint Uj Vj := by
      rw [Set.disjoint_left]
      rintro _ ⟨r₁, rfl⟩ hv
      obtain ⟨k, hkj, r₂, hEq⟩ := mem_iUnion₂.mp hv
      exact hkj (pt.inj hEq.symm).1
    have hmeetU : (h '' S ∩ Uj).Nonempty :=
      ⟨h (tip i), ⟨tip i, ⟨⟨1, zero_lt_one, le_rfl⟩, tip_eq i⟩, rfl⟩, ⟨r₀, htip⟩⟩
    have hsubU : h '' S ⊆ Uj := by
      by_contra hnot
      obtain ⟨y, hyS, hyU⟩ := Set.not_subset.mp hnot
      have hyV : y ∈ Vj := (hcov hyS).resolve_left hyU
      obtain ⟨z, _, hzU, hzV⟩ := himg.isPreconnected Uj Vj hUjo hVjo hcov hmeetU ⟨y, hyS, hyV⟩
      exact Set.disjoint_left.mp hdisj hzU hzV
    have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
    have hmemS : spoke i t ∈ S := ⟨⟨t.val, htpos, t.property.2⟩, spoke_of_pos i htpos⟩
    obtain ⟨r, hr⟩ := hsubU ⟨spoke i t, hmemS, rfl⟩
    exact ⟨⟨r.val, r.property.1.le, r.property.2⟩, (spoke_of_pos j r.property.1).trans hr.symm⟩

/-- Every autohomeomorphism of `CWStar ι` (`Infinite ι`) maps each spoke `i` bijectively onto a
unique spoke `j`. -/
private lemma homeo_maps_spoke [Infinite ι] (h : CWStar ι ≃ₜ CWStar ι) (i : ι) :
    ∃ j : ι, h '' range (spoke i) = range (spoke j) := by
  have htip_ne : h (tip i) ≠ center := fun hc ↦ by
    have := h.injective (hc.trans (homeo_fixes_center h).symm)
    rw [tip_eq] at this; cases this
  cases htip_eq : h (tip i) with
  | center => exact (htip_ne htip_eq).elim
  | pt j r₀ =>
    refine ⟨j, subset_antisymm (homeo_image_spoke_subset h htip_eq) ?_⟩
    have htipj_ne : h.symm (tip j) ≠ center := fun hc ↦ by
      have := h.symm.injective (hc.trans (homeo_fixes_center h.symm).symm)
      rw [tip_eq] at this; cases this
    cases hsym_eq : h.symm (tip j) with
    | center => exact (htipj_ne hsym_eq).elim
    | pt k s₀ =>
      have hsub_back : h.symm '' range (spoke j) ⊆ range (spoke k) :=
        homeo_image_spoke_subset h.symm hsym_eq
      have hki : k = i := by
        have hmem : tip i ∈ range (spoke k) := by
          have : h.symm (pt j r₀) ∈ h.symm '' range (spoke j) :=
            ⟨pt j r₀, ⟨⟨r₀.val, r₀.property.1.le, r₀.property.2⟩,
              spoke_of_pos j r₀.property.1⟩, rfl⟩
          rw [← htip_eq, h.symm_apply_apply] at this
          exact hsub_back this
        obtain ⟨t, ht⟩ := hmem
        have ht0 : t.val ≠ 0 := fun h0 ↦ by
          rw [spoke, dite_eq_left h0, tip_eq] at ht; cases ht
        have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        rw [spoke_of_pos k htpos, tip_eq] at ht
        exact (pt.inj ht).1
      subst hki
      intro y hy
      exact ⟨h.symm y, hsub_back ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩

/-- Helper for `compactOpenHomeoGroup`: locking a finite set of spokes `F` in an open neighbourhood
of `h₀` in `Homeo(CWStar ι)`. -/
private lemma exists_spoke_lock_nhd [Infinite ι] (F : Finset ι) (h₀ : CWStar ι ≃ₜ CWStar ι) :
    let : TopologicalSpace (CWStar ι ≃ₜ CWStar ι) := compactOpenHomeoTopology (CWStar ι)
    ∃ N : Set (CWStar ι ≃ₜ CWStar ι), IsOpen N ∧ h₀ ∈ N ∧
      ∀ h ∈ N, ∀ i ∈ F, h '' range (spoke i) = h₀ '' range (spoke i) := by
  classical
  let : TopologicalSpace (CWStar ι ≃ₜ CWStar ι) := compactOpenHomeoTopology (CWStar ι)
  choose perm hperm using fun i ↦ homeo_maps_spoke h₀ i
  let N : Set (CWStar ι ≃ₜ CWStar ι) :=
    ⋂ i ∈ F, Homeomorph.toContinuousMap ⁻¹'
      {f : C(CWStar ι, CWStar ι) | MapsTo f {tip i} {x | ∃ r, x = pt (perm i) r}}
  refine ⟨N, isOpen_biInter_finset fun i _ ↦
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton (isOpen_openSpoke (perm i))).preimage
      continuous_induced_dom, ?_, ?_⟩
  · refine mem_biInter fun i _ ↦ ?_
    change MapsTo h₀ {tip i} {x | ∃ r, x = pt (perm i) r}
    rintro _ rfl
    have hmem : h₀ (tip i) ∈ range (spoke (perm i)) := hperm i ▸ ⟨tip i, ⟨1, rfl⟩, rfl⟩
    obtain ⟨t, ht⟩ := hmem
    have hne : h₀ (tip i) ≠ center := fun hc ↦ by
      have := h₀.injective (hc.trans (homeo_fixes_center h₀).symm)
      rw [tip_eq] at this; cases this
    have ht0 : t.val ≠ 0 := fun h0 ↦ hne (ht.symm.trans (by simp [spoke, h0]))
    have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
    exact ⟨⟨t.val, htpos, t.property.2⟩, ht.symm.trans (spoke_of_pos (perm i) htpos)⟩
  · intro h hhN i hiF
    obtain ⟨j, hj⟩ := homeo_maps_spoke h i
    have htip_in : h (tip i) ∈ {x | ∃ r, x = pt (perm i) r} :=
      (Set.mem_iInter₂.mp hhN i hiF) (mem_singleton (tip i))
    have htip_j : h (tip i) ∈ range (spoke j) := hj ▸ ⟨tip i, ⟨1, rfl⟩, rfl⟩
    obtain ⟨r, hr⟩ := htip_in
    obtain ⟨t, ht⟩ := htip_j
    have ht0 : t.val ≠ 0 := fun h0 ↦ by
      have := ht.trans hr; simp [spoke, h0] at this
    have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
    rw [spoke_of_pos j htpos] at ht
    have hjperm : j = perm i := (pt.inj (ht.trans hr)).1
    rw [hj, hjperm, ← hperm i]

/-- For any infinite `ι`, `Homeo(CWStar ι)` with the compact-open topology is a topological
group. -/
theorem compactOpenHomeoGroup [Infinite ι] : CompactOpenHomeoGroup (CWStar ι) := by
  classical
  let : TopologicalSpace (CWStar ι ≃ₜ CWStar ι) := compactOpenHomeoTopology (CWStar ι)
  constructor
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    rintro ⟨f₀, g₀⟩ hfg₀
    let F : Finset ι := (isCompact_finite_spokes hK).toFinset
    let SF : Set (CWStar ι) := {center} ∪ ⋃ i ∈ F, range (spoke i)
    have hKsub : K ⊆ SF := fun x hx ↦ by
      cases x with
      | center => exact Or.inl rfl
      | pt i r =>
        right
        refine mem_biUnion ((Finite.mem_toFinset _).mpr ⟨r, hx⟩) ?_
        exact ⟨⟨r.val, r.property.1.le, r.property.2⟩, spoke_of_pos i r.property.1⟩
    have hSF_cmp : IsCompact SF :=
      isCompact_singleton.union (F.finite_toSet.isCompact_biUnion fun i _ ↦
        isCompact_range (continuous_spoke i))
    obtain ⟨Nf, hNfo, hf₀Nf, hfLock⟩ := exists_spoke_lock_nhd F f₀
    let L : Set (CWStar ι) := f₀ '' SF
    have hLcmp : IsCompact L := hSF_cmp.image f₀.continuous
    have hK1 : IsCompact (f₀ '' K) := hK.image f₀.continuous
    have hK1_sub : f₀ '' K ⊆ g₀ ⁻¹' U := by rintro _ ⟨x, hx, rfl⟩; exact hfg₀ hx
    have hK2 : IsCompact (L \ g₀ ⁻¹' U) := hLcmp.diff (hU.preimage g₀.continuous)
    have hdisj : Disjoint (f₀ '' K) (L \ g₀ ⁻¹' U) :=
      Set.disjoint_left.mpr fun _ hy1 hy2 ↦ hy2.2 (hK1_sub hy1)
    obtain ⟨V, W, hVo, hWo, hf₀KV, hsubW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact hK1 hK2 hdisj
    let K₂ : Set (CWStar ι) := L \ W
    have hK₂cmp : IsCompact K₂ := hLcmp.diff hWo
    have hVLK₂ : V ∩ L ⊆ K₂ := fun _ ⟨hyV, hyL⟩ ↦
      ⟨hyL, fun hyW ↦ Set.disjoint_left.mp hVW hyV hyW⟩
    have hg₀K₂U : MapsTo g₀ K₂ U := fun y ⟨hyL, hyW⟩ ↦ by
      by_contra hnotU; exact hyW (hsubW ⟨hyL, hnotU⟩)
    let Af : Set (CWStar ι ≃ₜ CWStar ι) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(CWStar ι, CWStar ι) | MapsTo f K V})
    let Bg : Set (CWStar ι ≃ₜ CWStar ι) :=
      Homeomorph.toContinuousMap ⁻¹' {g : C(CWStar ι, CWStar ι) | MapsTo g K₂ U}
    have hAfo : IsOpen Af := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK hVo).preimage continuous_induced_dom)
    have hBgo : IsOpen Bg :=
      (ContinuousMap.isOpen_setOfPred_mapsTo hK₂cmp hU).preimage continuous_induced_dom
    refine Filter.mem_of_superset
      (prod_mem_nhds (hAfo.mem_nhds ⟨hf₀Nf, fun x hx ↦ hf₀KV ⟨x, hx, rfl⟩⟩)
        (hBgo.mem_nhds hg₀K₂U)) ?_
    rintro ⟨f, g⟩ ⟨⟨hfNf, hfKV⟩, hgK₂U⟩ x hxK
    have hfxL : f x ∈ L := by
      rcases hKsub hxK with rfl | hmem
      · rw [homeo_fixes_center f]; exact ⟨center, Or.inl rfl, homeo_fixes_center f₀⟩
      · obtain ⟨i, hiF, hxi⟩ := mem_iUnion₂.mp hmem
        have hmem_img : f x ∈ f₀ '' range (spoke i) := by
          rw [← hfLock f hfNf i hiF]; exact ⟨x, hxi, rfl⟩
        obtain ⟨y, hy, hyf⟩ := hmem_img
        exact ⟨y, Or.inr (mem_biUnion hiF hy), hyf⟩
    exact hgK₂U (hVLK₂ ⟨hfKV hxK, hfxL⟩)
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro f₀ hf₀KU
    have hK'cmp : IsCompact (f₀.symm '' K) := hK.image f₀.symm.continuous
    let F : Finset ι := (isCompact_finite_spokes hK'cmp).toFinset
    let SF : Set (CWStar ι) := {center} ∪ ⋃ i ∈ F, range (spoke i)
    have hSF_cmp : IsCompact SF :=
      isCompact_singleton.union (F.finite_toSet.isCompact_biUnion fun i _ ↦
        isCompact_range (continuous_spoke i))
    have hK'sub : f₀.symm '' K ⊆ SF := fun y hy ↦ by
      cases y with
      | center => exact Or.inl rfl
      | pt i r =>
        right
        refine mem_biUnion ((Finite.mem_toFinset _).mpr ⟨r, hy⟩) ?_
        exact ⟨⟨r.val, r.property.1.le, r.property.2⟩, spoke_of_pos i r.property.1⟩
    obtain ⟨Nf, hNfo, hf₀Nf, hfLock⟩ := exists_spoke_lock_nhd F f₀
    let Kbad : Set (CWStar ι) := SF \ U
    have hKbad_cmp : IsCompact Kbad := hSF_cmp.diff hU
    have hf₀_bad : MapsTo f₀ Kbad Kᶜ := fun y ⟨_, hyU⟩ hfyK ↦ by
      have : f₀.symm (f₀ y) ∈ U := hf₀KU hfyK
      rw [f₀.symm_apply_apply] at this
      exact hyU this
    let A : Set (CWStar ι ≃ₜ CWStar ι) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(CWStar ι, CWStar ι) | MapsTo f Kbad Kᶜ})
    have hAo : IsOpen A := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo hKbad_cmp hK.isClosed.isOpen_compl).preimage
        continuous_induced_dom)
    refine Filter.mem_of_superset (hAo.mem_nhds ⟨hf₀Nf, hf₀_bad⟩) ?_
    rintro f ⟨hfNf, hfbad⟩ x hxK
    have hx_img : x ∈ f '' SF := by
      have hx0 : x ∈ f₀ '' SF := ⟨f₀.symm x, hK'sub ⟨x, hxK, rfl⟩, f₀.apply_symm_apply x⟩
      obtain ⟨y, hySF, rfl⟩ := hx0
      rcases hySF with rfl | hmem
      · rw [homeo_fixes_center f₀]; exact ⟨center, Or.inl rfl, homeo_fixes_center f⟩
      · obtain ⟨i, hiF, hyi⟩ := mem_iUnion₂.mp hmem
        have : f₀ y ∈ f '' range (spoke i) := by
          rw [hfLock f hfNf i hiF]; exact ⟨y, hyi, rfl⟩
        obtain ⟨z, hzi, hfz⟩ := this
        exact ⟨z, Or.inr (mem_biUnion hiF hzi), hfz⟩
    obtain ⟨y, hySF, hfy⟩ := hx_img
    have hsym : f.symm x = y := by rw [← hfy, f.symm_apply_apply]
    change f.symm x ∈ U
    rw [hsym]
    by_contra hyU
    exact hfbad ⟨hySF, hyU⟩ (hfy ▸ hxK)

/-! ### Separability of `CountableStar` and non-separability of `UncountableStar` -/

/-- `CountableStar` is separable (rational points along each of the countably many spokes). -/
theorem separableSpace_countableStar : SeparableSpace CountableStar := by
  let f : ℕ × {q : ℚ // (0 : ℝ) ≤ (q : ℝ) ∧ (q : ℝ) ≤ 1} → CountableStar :=
    fun p ↦ spoke p.1 ⟨(p.2.val : ℝ), p.2.property.1, p.2.property.2⟩
  refine ⟨range f, countable_range f, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hx⟩
  cases x with
  | center =>
    refine ⟨f (0, ⟨0, by norm_num, by norm_num⟩), ?_, ⟨_, rfl⟩⟩
    simpa [f, spoke_zero] using hx
  | pt n r =>
    have hopen : IsOpen (spoke n ⁻¹' U) := (isOpen_iff U).mp hUo n
    let rI : I := ⟨r.val, r.property.1.le, r.property.2⟩
    have hmem : rI ∈ spoke n ⁻¹' U := by
      change spoke n rI ∈ U
      rw [spoke_of_pos n r.property.1]; exact hx
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hopen rI hmem
    have hlo : max (0 : ℝ) (r.val - ε / 2) < r.val := max_lt r.property.1 (by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlo
    have hq0 : (0 : ℝ) ≤ (q : ℝ) := le_trans (le_max_left _ _) hq1.le
    have hq_le1 : (q : ℝ) ≤ 1 := hq2.le.trans r.property.2
    refine ⟨f (n, ⟨q, hq0, hq_le1⟩), hball ?_, ⟨_, rfl⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    have h1 : r.val - ε / 2 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq1
    exact abs_lt.mpr ⟨by linarith, by linarith⟩

/-- `UncountableStar` is not separable: it has `ω₁` pairwise disjoint nonempty open spokes. -/
theorem not_separableSpace_uncountableStar : ¬SeparableSpace UncountableStar := by
  intro hsep
  obtain ⟨D, hDcnt, hDdense⟩ := hsep
  have hpick : ∀ α : OmegaOne, ∃ x ∈ D, ∃ r : Ioc (0 : ℝ) 1, x = pt α r := fun α ↦ by
    have hne : ({x : UncountableStar | ∃ r, x = pt α r}).Nonempty :=
      ⟨tip α, ⟨⟨1, zero_lt_one, le_rfl⟩, tip_eq α⟩⟩
    obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty _ (isOpen_openSpoke α) hne
    exact ⟨x, hxD, hxU⟩
  choose g hgD hgU using hpick
  have hinj : Injective g := fun α β h ↦ by
    obtain ⟨r₁, hr₁⟩ := hgU α
    obtain ⟨r₂, hr₂⟩ := hgU β
    exact (pt.inj (hr₁.symm.trans (h.trans hr₂))).1
  have hcnt : Countable OmegaOne := by
    have : Countable D := hDcnt.to_subtype
    exact Function.Injective.countable (f := fun α ↦ (⟨g α, hgD α⟩ : D))
      fun α β h ↦ hinj (congrArg Subtype.val h)
  exact (not_countable_iff.mpr (inferInstance : Uncountable OmegaOne)) hcnt

end CWStar

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWThetaProductsPointed
section _Consolidated_002

/-!
# H-spaces and retractions with path-connected fibers

The homotopy extension property allows a section to be deformed to pass through the unit.
This yields a pointed homotopy retraction, enough to transport the H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pointed homotopy domination transports H-space structures. -/
theorem hSpace_of_pointed_domination (m : HSpace Y) (r : C(Y, X)) (j : C(X, Y)) (e : X)
    (hr : r m.e = e) (hj : j e = m.e)
    (L : (ContinuousMap.id X).HomotopyRel (r.comp j) {e}) : AdmitsHSpaceStructure X := by
  let transport {f : C(Y, Y)} (K : f.HomotopyRel (ContinuousMap.id Y) {m.e}) :
      ((r.comp f).comp j).HomotopyRel (ContinuousMap.id X) {e} :=
    ContinuousMap.HomotopyRel.trans (f₀ := (r.comp f).comp j) (f₁ := r.comp j)
      { toFun := fun q ↦ r (K (q.1, j q.2))
        continuous_toFun := by fun_prop
        map_zero_left := fun x ↦ congrArg r (K.map_zero_left (j x))
        map_one_left := fun x ↦ congrArg r (K.map_one_left (j x))
        prop' := fun t x hx ↦ congrArg r (K.prop' t (j x) (by rw [show x = e from hx, hj]; rfl)) }
      L.symm
  exact ⟨⟨{
    hmul := ⟨fun q ↦ r (m.hmul (j q.1, j q.2)), by fun_prop⟩
    e := e
    hmul_e_e := by
      change r (m.hmul (j e, j e)) = e
      rw [hj, m.hmul_e_e, hr]
    eHmul := (transport m.eHmul).cast (ContinuousMap.ext fun x ↦ by
      change r (m.hmul (m.e, j x)) = r (m.hmul (j e, j x))
      rw [hj]) rfl
    hmulE := (transport m.hmulE).cast (ContinuousMap.ext fun x ↦ by
      change r (m.hmul (j x, m.e)) = r (m.hmul (j x, j e))
      rw [hj]) rfl }⟩⟩

variable [hX : CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]

/-- An H-space retract with a path to the section in each fiber inherits multiplication
when the retract is a compact homogeneous CW-complex. -/
theorem hSpace_of_fiber_paths (r₀ : C(Y, X)) (i : C(X, Y)) (hi : ∀ x, r₀ (i x) = x)
    (hpaths : ∀ y, ∃ γ : C(I, Y), γ 0 = i (r₀ y) ∧ γ 1 = y ∧ ∀ t, r₀ (γ t) = r₀ y)
    (h : AdmitsHSpaceStructure Y) : AdmitsHSpaceStructure X := by
  classical
  obtain ⟨m⟩ := h.out
  have : Nonempty X := ⟨r₀ m.e⟩
  have : T2Space X := hX.t2
  obtain ⟨e, R, himg, hzero, he⟩ := cw_compact_zeroCell_hepRetraction (X := X)
  obtain ⟨φ, hφ⟩ := HomogeneousSpace.out e (r₀ m.e)
  obtain ⟨γ, hγ₀, hγ₁, hγr⟩ := hpaths m.e
  let r : C(Y, X) := ⟨fun y ↦ φ.symm (r₀ y), by fun_prop⟩
  have hr : r m.e = e := φ.symm_apply_eq.mpr hφ.symm
  let p : C(X, X) := ⟨fun x ↦ (R (x, 1)).1, by fun_prop⟩
  let s : C(X, I) := ⟨fun x ↦ (R (x, 1)).2, by fun_prop⟩
  have hs : s e = 1 := by simp [s, he]
  have hps (x : X) : s x = 0 ∨ p x = e := himg (x, 1)
  let j : C(X, Y) := ⟨fun x ↦ if s x = 0 then i (φ (p x)) else γ (s x), by
    have hcover : {x | s x = 0} ∪ {x | p x = e} = univ := eq_univ_of_forall hps
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq s.continuous continuous_const)
      (isClosed_eq p.continuous continuous_const)
    · exact (i.continuous.comp (φ.continuous.comp p.continuous)).continuousOn.congr
        fun _ hx ↦ ite_eq_left hx
    · refine (γ.continuous.comp s.continuous).continuousOn.congr ?_
      intro x hx
      change p x = e at hx
      change (if s x = 0 then i (φ (p x)) else γ (s x)) = γ (s x)
      split_ifs with h
      · rw [hx, hφ, h, hγ₀]
      · rfl⟩
  have hj : j e = m.e := by simp [j, hs, hγ₁]
  have hrj : r.comp j = p := by
    ext x
    change φ.symm (r₀ (if s x = 0 then i (φ (p x)) else γ (s x))) = p x
    split_ifs with k
    · rw [hi, φ.symm_apply_apply]
    · rw [hγr, (hps x).resolve_left k]
      exact hr
  refine hSpace_of_pointed_domination m r j e hr hj ?_
  rw [hrj]
  exact
    { toFun := fun z ↦ (R (z.2, z.1)).1
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by simp [hzero]
      map_one_left := fun _ ↦ rfl
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        simp [he] }

/-- A stick attachment to a compact homogeneous CW-complex reflects being an H-space. -/
theorem cwStick_hSpace_imp {x₀ : X} (h : AdmitsHSpaceStructure (CWStick X x₀)) :
    AdmitsHSpaceStructure X := by
  have : T2Space X := hX.t2
  refine hSpace_of_fiber_paths ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩
    ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ WedgeAt.retractLeft_inl ?_ h
  intro y
  let H := cwStickRetractHomotopy (X := X) (x₀ := x₀)
  refine ⟨⟨fun t ↦ H (t, y), by fun_prop⟩, H.map_zero_left y, H.map_one_left y, ?_⟩
  intro t
  change WedgeAt.retractLeft (WedgeAt.paste WedgeAt.inl (fun s : I ↦ WedgeAt.inr (t * s)) y) =
    WedgeAt.retractLeft y
  cases y <;> simp [WedgeAt.paste] <;> rfl

end TopologyByExample.CWComplexes

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWWildCylinder
section _Consolidated_003

/-!
# A mapping cylinder over the interval

A concrete model using the height and the product of the height with the
parameter on the mapping interval. Away from height zero one recovers
the parameter by division. Vertical contraction retracts onto the base,
including over any open subset of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

/-- The mapping cylinder in a cube. -/
def cylinder (f : C(I, I)) : Set (I × I × I) :=
  range (fun x : I ↦ (x, 0, 0)) ∪ range (fun p : I × I ↦ (f p.1, p.2, p.2 * p.1))

/-- The mapping cylinder of a continuous self-map of the interval. -/
abbrev Cylinder (f : C(I, I)) := ↥(cylinder f)

variable {f : C(I, I)}

instance (f : C(I, I)) : CompactSpace (Cylinder f) := by
  apply isCompact_iff_compactSpace.mp
  exact (isCompact_range (by fun_prop)).union (isCompact_range (by fun_prop))

/-- Projection to the base. -/
def proj (p : Cylinder f) : I := p.val.1

/-- Height above the base. -/
def ht (p : Cylinder f) : I := p.val.2.1

/-- The scaled parameter. -/
def coord (p : Cylinder f) : I := p.val.2.2

/-- The copy of the target interval in the cylinder. -/
def base (f : C(I, I)) (x : I) : Cylinder f := ⟨(x, 0, 0), Or.inl ⟨x, rfl⟩⟩

/-- The image of a point of the square. -/
def sheet (f : C(I, I)) (t h : I) : Cylinder f :=
  ⟨(f t, h, h * t), Or.inr ⟨(t, h), rfl⟩⟩

@[fun_prop]
theorem continuous_proj : Continuous (proj (f := f)) := continuous_subtypeVal.fst

@[fun_prop]
theorem continuous_ht : Continuous (ht (f := f)) := continuous_subtypeVal.snd.fst

@[fun_prop]
theorem continuous_coord : Continuous (coord (f := f)) := continuous_subtypeVal.snd.snd

@[fun_prop]
theorem continuous_base : Continuous (base f) := by unfold base; fun_prop

@[fun_prop]
theorem continuous_sheet : Continuous (fun p : I × I ↦ sheet f p.1 p.2) := by
  unfold sheet
  fun_prop

@[simp]
theorem sheet_zero (t : I) : sheet f t 0 = base f (f t) := by
  apply Subtype.ext
  simp [sheet, base]

/-- Points above height zero have a unique sheet coordinate. -/
theorem sheet_rep {p : Cylinder f} (hp : ht p ≠ 0) :
    ∃ t, p = sheet f t (ht p) := by
  obtain ⟨p, (⟨x, rfl⟩ | ⟨⟨x, y⟩, rfl⟩)⟩ := p
  · exact (hp rfl).elim
  · exact ⟨x, rfl⟩

/-- Points at height zero lie on the base. -/
theorem eq_base {p : Cylinder f} (hp : ht p = 0) : p = base f (proj p) := by
  obtain ⟨p, (⟨x, rfl⟩ | ⟨⟨x, y⟩, rfl⟩)⟩ := p
  · rfl
  · change y = 0 at hp
    subst y
    exact sheet_zero x

/-- Recover the parameter as a real number, with arbitrary value zero on the base. -/
def ratio (p : Cylinder f) : ℝ := (coord p).val / (ht p).val

theorem ratio_sheet {h : I} (hh : h ≠ 0) (t : I) :
    ratio (sheet f t h) = t.val := by
  change h.val * t.val / h.val = t.val
  exact mul_div_cancel_left₀ _ (fun k ↦ hh (Subtype.ext k))

theorem continuousOn_ratio : ContinuousOn (ratio (f := f)) {p | ht p ≠ 0} :=
  (continuous_subtypeVal.comp continuous_coord).continuousOn.div
    (continuous_subtypeVal.comp continuous_ht).continuousOn
    (fun _ hp h ↦ hp (Subtype.ext h))

/-- Scaling down the cylinder. -/
def scale (s : I) (p : Cylinder f) : Cylinder f :=
  ⟨(proj p, s * ht p, s * coord p), by
    by_cases hp : ht p = 0
    · rw [eq_base hp]
      exact Or.inl ⟨proj p, by simp [proj, ht, coord, base]⟩
    obtain ⟨t, ht'⟩ := sheet_rep hp
    rw [ht']
    exact Or.inr ⟨(t, s * ht p), by simp [sheet, proj, ht, coord, mul_assoc]⟩⟩

@[fun_prop]
theorem continuous_scale : Continuous (fun q : I × Cylinder f ↦ scale q.1 q.2) := by
  unfold scale
  fun_prop

@[simp]
theorem scale_zero (p : Cylinder f) : scale 0 p = base f (proj p) := by
  apply Subtype.ext
  simp [base, scale]

@[simp]
theorem scale_one (p : Cylinder f) : scale 1 p = p := by
  apply Subtype.ext
  simp [scale, proj, ht, coord]

/-- Contract the mapping cylinder down onto the base. -/
def equivBase (f : C(I, I)) : ContinuousMap.HomotopyEquiv (Cylinder f) I where
  toFun := ⟨proj, continuous_proj⟩
  invFun := ⟨base f, continuous_base⟩
  left_inv := ⟨{
    toFun := fun p ↦ scale p.1 p.2
    continuous_toFun := continuous_scale
    map_zero_left := fun p ↦ scale_zero p
    map_one_left := fun p ↦ scale_one p }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

/-- Every such cylinder is contractible. -/
theorem contractible (f : C(I, I)) : ContractibleSpace (Cylinder f) :=
  (equivBase f).contractibleSpace_iff.mpr PolishSpaces.unitInterval_contractible

end TopologyByExample.Wild

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CWWildBetti
section _Consolidated_004

/-!
# Mayer–Vietoris estimates for punctured cylinders

First compute the zeroth Betti number of an interval with finitely many punctures.
Then use a cover with vanishing first homology on each side to bound the first
Betti number of its union from below.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function Module
open scoped unitInterval

namespace TopologyByExample.Wild

/-- The rational Betti number, with the usual convention for infinite rank. -/
abbrev betti (X : Type) [TopologicalSpace X] (n : ℕ) := finrank ℚ (SingularHomology ℚ X n)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem betti_eq (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) : betti X n = betti Y n :=
  (homotopyEquivSingularHomologyEquiv ℚ e n).finrank_eq

theorem betti_zero [PathConnectedSpace X] : betti X 0 = 1 :=
  (pathConnectedSingularHomologyZeroEquiv ℚ).finrank_eq.trans (finrank_self ℚ)

private theorem inj_of_exact {A B C : Type} [AddCommGroup A] [Module ℚ A]
    [AddCommGroup B] [Module ℚ B] [AddCommGroup C] [Module ℚ C]
    {a : A →ₗ[ℚ] B} {b : B →ₗ[ℚ] C} [Subsingleton A] (h : Exact a b) : Injective b := by
  intro x y hxy
  obtain ⟨z, hz⟩ := (h (x-y)).mp (by rw [map_sub, hxy, sub_self])
  rw [Subsingleton.elim z 0, map_zero] at hz
  exact sub_eq_zero.mp hz.symm

theorem betti_cover_lower {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (h : U ∪ V = univ) [Subsingleton (SingularHomology ℚ U 1)]
    [Subsingleton (SingularHomology ℚ V 1)] [Module.Finite ℚ (SingularHomology ℚ U 0)]
    [Module.Finite ℚ (SingularHomology ℚ V 0)] [Module.Finite ℚ (SingularHomology ℚ ↥(U ∩ V) 0)] :
    betti ↥(U ∩ V) 0 ≤ betti U 0 + betti V 0 + betti X 1 := by
  have hinj := inj_of_exact (mayerVietoris_exact_right ℚ hU hV h 0)
  have he := (mayerVietoris_exact_left ℚ hU hV h 0).linearMap_ker_eq
  have hw := (mayerVietorisIn ℚ U V 0).finrank_range_add_finrank_ker
  rw [he, LinearMap.finrank_range_of_inj hinj] at hw
  exact hw.ge.trans (Nat.add_le_add_right
    ((Submodule.finrank_le _).trans_eq (finrank_prod ..)) _)

private theorem singleton_cover {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (h : U ∪ V = univ) [IsEmpty ↥(U ∩ V)] [ContractibleSpace U] [ContractibleSpace V] :
    betti X 0 = 2 ∧ Subsingleton (SingularHomology ℚ X 1) := by
  have : Subsingleton (SingularHomology ℚ ↥(U ∩ V) 0) :=
    isEmpty_singularHomology_subsingleton ℚ 0
  have : Subsingleton (SingularHomology ℚ U 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  have : Subsingleton (SingularHomology ℚ V 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  constructor
  · have e := LinearEquiv.ofBijective (mayerVietorisOut ℚ U V 0)
      ⟨inj_of_exact (mayerVietoris_exact_mid ℚ hU hV h 0),
        mayerVietoris_surjective_zero ℚ hU hV h⟩
    have : Module.Finite ℚ (SingularHomology ℚ U 0) := Module.finite_of_finrank_pos (by
      change 0 < betti U 0; rw [betti_zero]; decide)
    have : Module.Finite ℚ (SingularHomology ℚ V 0) := Module.finite_of_finrank_pos (by
      change 0 < betti V 0; rw [betti_zero]; decide)
    rw [betti, ← e.finrank_eq, finrank_prod]
    exact congrArg₂ (· + ·) (betti_zero (X := U)) (betti_zero (X := V))
  · exact (inj_of_exact (mayerVietoris_exact_right ℚ hU hV h 0)).subsingleton

private theorem interval_contract {X : Type} [TopologicalSpace X] {g : X → ℝ}
    (hg : IsEmbedding g) (s : Set ℝ) (hs : Convex ℝ s) (hn : s.Nonempty)
    (he : range g = s) : ContractibleSpace X := by
  apply hg.toHomeomorph.toHomotopyEquiv.contractibleSpace_iff.mpr
  rw [he]
  exact hs.contractibleSpace hn

/-- A single interior puncture leaves two contractible components. -/
theorem singleton_betti (x : I) (h₀ : 0 < x) (h₁ : x < 1) :
    betti ↥({x}ᶜ : Set I) 0 = 2 ∧ Subsingleton (SingularHomology ℚ ↥({x}ᶜ : Set I) 1) := by
  let P := ({x}ᶜ : Set I)
  let U := {p : P | p.val < x}
  let V := {p : P | x < p.val}
  have hu : IsOpen U := isOpen_lt continuous_subtypeVal continuous_const
  have hv : IsOpen V := isOpen_lt continuous_const continuous_subtypeVal
  have hcov : U ∪ V = univ :=
    eq_univ_of_forall fun p ↦ lt_or_gt_of_ne (show p.val ≠ x from p.property)
  have : IsEmpty ↥(U ∩ V) :=
    ⟨fun z ↦ (lt_asymm (show z.val.val < x from z.property.1) z.property.2).elim⟩
  have : ContractibleSpace U := by
    apply interval_contract (g := fun z : U ↦ z.val.val.val)
      (IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
      (Ico 0 x.val) (convex_Ico _ _) ⟨0, le_rfl, h₀⟩
    ext t
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨z.val.val.property.1, z.property⟩
    · rintro ⟨ht, ht'⟩
      let y : I := ⟨t, ht, ht'.le.trans x.property.2⟩
      have hy : y < x := ht'
      exact ⟨⟨⟨y, hy.ne⟩, hy⟩, rfl⟩
  have : ContractibleSpace V := by
    apply interval_contract (g := fun z : V ↦ z.val.val.val)
      (IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
      (Ioc x.val 1) (convex_Ioc _ _) ⟨1, h₁, le_rfl⟩
    ext t
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨z.property, z.val.val.property.2⟩
    · rintro ⟨ht, ht'⟩
      let y : I := ⟨t, x.property.1.trans ht.le, ht'⟩
      have hy : x < y := ht
      exact ⟨⟨⟨y, hy.ne'⟩, hy⟩, rfl⟩
  exact singleton_cover hu hv hcov

/-- Removing finitely many interior points from an interval. -/
theorem interval_betti (s : Finset I) (hs : ∀ x ∈ s, 0 < x ∧ x < 1) :
    betti ↥((s : Set I)ᶜ) 0 = s.card + 1 := by
  classical
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  have : Subsingleton (SingularHomology ℚ I 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.coe_empty, compl_empty, Finset.card_empty, zero_add]
    exact (betti_eq (Homeomorph.Set.univ I).toHomotopyEquiv 0).trans betti_zero
  | @insert x s hx ih =>
    let U := ({x}ᶜ : Set I)
    let V := (s : Set I)ᶜ
    have hU : IsOpen U := isClosed_singleton.isOpen_compl
    have hV : IsOpen V := s.finite_toSet.isClosed.isOpen_compl
    have h : U ∪ V = univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = x
      · subst y; exact Or.inr hx
      · exact Or.inl hy
    obtain ⟨h₀, h₁⟩ := hs x (Finset.mem_insert_self ..)
    have hu : betti U 0 = 2 := (singleton_betti x h₀ h₁).1
    have hv : betti V 0 = s.card + 1 := ih (fun y hy ↦ hs y (Finset.mem_insert_of_mem hy))
    have : Module.Finite ℚ (SingularHomology ℚ U 0) := Module.finite_of_finrank_pos (by
      change 0 < betti U 0; omega)
    have : Module.Finite ℚ (SingularHomology ℚ V 0) := Module.finite_of_finrank_pos (by
      change 0 < betti V 0; omega)
    have hi := inj_of_exact (mayerVietoris_exact_left ℚ hU hV h 0)
    have he := (mayerVietoris_exact_mid ℚ hU hV h 0).linearMap_ker_eq
    have hw := (mayerVietorisOut ℚ U V 0).finrank_range_add_finrank_ker
    rw [he, LinearMap.finrank_range_of_inj hi,
      LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero ℚ hU hV h),
      finrank_top, finrank_prod] at hw
    change betti I 0 + betti ↥(U ∩ V) 0 = betti U 0 + betti V 0 at hw
    rw [betti_zero, hu, hv] at hw
    rw [Finset.card_insert_of_notMem hx, Finset.coe_insert, ← singleton_union, compl_union]
    change betti ↥(U ∩ V) 0 = _
    omega

end TopologyByExample.Wild

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CWWildCells
section _Consolidated_005

/-!
# A finite cell structure on a mapping cylinder

For an interval self-map fixing the endpoints, take four corners, four
boundary edges and one open square. The bottom edge of the characteristic
square is mapped to the base through the prescribed self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter
open scoped unitInterval

namespace TopologyByExample.Wild

private def bit (b : Bool) : I := if b then 1 else 0

private def param (x : ℝ) : I := projIcc 0 1 zero_le_one ((x+1)/2)

private lemma param_val (x : I) : param (2 * x.val - 1) = x := by
  rw [param, show (2 * x.val - 1 + 1)/2 = x.val by ring,
    projIcc_of_mem zero_le_one x.property]

private lemma interior_param {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ ball 0 1) (i : Fin n) :
    0 < (param (v i)).val ∧ (param (v i)).val < 1 ∧ 2 * (param (v i)).val - 1 = v i := by
  rw [mem_ball, dist_zero_right] at hv
  obtain ⟨hl, hr⟩ := abs_lt.mp (show |v i| < 1 from (norm_le_pi_norm v i).trans_lt hv)
  have hm : (v i + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [param, projIcc_of_mem zero_le_one hm]
  dsimp
  exact ⟨by linarith, by linarith, by ring⟩

private theorem boundary_param {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ i, param (v i) = 0 ∨ param (v i) = 1 := by
  rw [mem_sphere_zero_iff_norm] at hv
  by_contra! h
  have hw : ‖v‖ < 1 := by
    rw [pi_norm_lt_iff zero_lt_one]
    intro i
    have hi : |v i| ≤ 1 := (norm_le_pi_norm v i).trans hv.le
    rw [Real.norm_eq_abs, lt_iff_le_and_ne]
    refine ⟨hi, fun he ↦ ?_⟩
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp he with he | he
    · exact (h i).2 (by rw [he]; norm_num [param, projIcc, Subtype.ext_iff])
    · exact (h i).1 (by rw [he]; norm_num [param, projIcc, Subtype.ext_iff])
  exact hv.not_lt hw

variable {f : C(I, I)}

private def vertex (f : C(I, I)) (p : Bool × Bool) : Cylinder f :=
  if p.2 then sheet f (bit p.1) 1 else base f (bit p.1)

private def edge (f : C(I, I)) (e : Bool × Bool) (t : I) : Cylinder f :=
  if e.1 then (if e.2 then sheet f t 1 else base f t) else sheet f (bit e.2) t

private def label (p : Cylinder f) : ℝ :=
  if ht p = 0 then (proj p).val else ratio p

private lemma label_sheet (t h : I) (hh : h ≠ 0) : label (sheet f t h) = t.val := by
  rw [label, ite_eq_right (show ht (sheet f t h) ≠ 0 from hh), ratio_sheet hh]

private def back (e : Bool × Bool) (p : Cylinder f) : ℝ :=
  if e.1 then (if e.2 then ratio p else (proj p).val) else (ht p).val

private lemma back_edge (e : Bool × Bool) (t : I) : back e (edge f e t) = t.val := by
  rcases e with ⟨b, c⟩
  cases b
  · rfl
  cases c
  · rfl
  exact ratio_sheet one_ne_zero t

private def chart (n : ℕ) (F : (Fin n → ℝ) → Cylinder f) (G : Cylinder f → Fin n → ℝ)
    (h : ∀ v ∈ ball 0 1, G (F v) = v) : PartialEquiv (Fin n → ℝ) (Cylinder f) where
  toFun := F
  invFun := G
  source := ball 0 1
  target := F '' ball 0 1
  map_source' _ hv := mem_image_of_mem F hv
  map_target' := by rintro _ ⟨v, hv, rfl⟩; rwa [h v hv]
  left_inv' := h
  right_inv' := by rintro _ ⟨v, hv, rfl⟩; rw [h v hv]

private abbrev cells : ℕ → Type
  | 0 => Bool × Bool
  | 1 => Bool × Bool
  | 2 => Unit
  | _ + 3 => Empty

private def cell (f : C(I, I)) :
    (n : ℕ) → cells n → PartialEquiv (Fin n → ℝ) (Cylinder f)
  | 0, i => chart 0 (fun _ ↦ vertex f i) (fun _ ↦ 0) (fun _ _ ↦ Subsingleton.elim _ _)
  | 1, e => chart 1 (fun v ↦ edge f e (param (v 0))) (fun p _ ↦ 2 * back e p - 1) (by
      intro v hv
      ext i
      rw [Fin.eq_zero i, back_edge]
      exact (interior_param hv 0).2.2)
  | 2, _ => chart 2 (fun v ↦ sheet f (param (v 0)) (param (v 1)))
      (fun p ↦ ![2 * ratio p - 1, 2 * (ht p).val - 1]) (by
        intro v hv
        ext i
        have h : param (v 1) ≠ 0 :=
          (show (0 : I) < param (v 1) from (interior_param hv 1).1).ne'
        fin_cases i
        · change 2 * ratio (sheet f _ _) - 1 = v 0
          rw [ratio_sheet h]
          exact (interior_param hv 0).2.2
        · exact (interior_param hv 1).2.2)
  | _ + 3, e => nomatch e

private lemma cont (n : ℕ) (i : cells n) :
    Continuous (cell f n i) := by
  match n, i with
  | 0, _ => exact continuous_const
  | 1, (b, c) =>
    have hp : Continuous (fun v : Fin 1 → ℝ ↦ param (v 0)) := by unfold param; fun_prop
    cases b
    · exact continuous_sheet.comp (continuous_const.prodMk hp)
    cases c
    · exact continuous_base.comp hp
    exact continuous_sheet.comp (hp.prodMk continuous_const)
  | 2, _ =>
    apply continuous_sheet.comp (f := fun v : Fin 2 → ℝ ↦ (param (v 0), param (v 1)))
    unfold param; fun_prop
  | _ + 3, e => nomatch e

private lemma cont_symm (n : ℕ) (i : cells n) :
    ContinuousOn (cell f n i).symm (cell f n i).target := by
  match n, i with
  | 0, _ => exact continuousOn_const
  | 1, (b, c) =>
    refine continuousOn_pi.mpr fun _ ↦ ?_
    cases b
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_ht)).sub
        continuous_const |>.continuousOn
    cases c
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_proj)).sub
        continuous_const |>.continuousOn
    refine (continuousOn_const.mul (continuousOn_ratio.mono ?_)).sub continuousOn_const
    rintro _ ⟨_, _, rfl⟩
    exact one_ne_zero
  | 2, _ =>
    refine continuousOn_pi.mpr fun j ↦ ?_
    fin_cases j
    · refine (continuousOn_const.mul (continuousOn_ratio.mono ?_)).sub continuousOn_const
      rintro _ ⟨v, hv, rfl⟩
      exact (show (0 : I) < param (v 1) from (interior_param hv 1).1).ne'
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_ht)).sub
        continuous_const |>.continuousOn
  | _ + 3, e => nomatch e

private def owner (x h : ℝ) : Σ n, cells n :=
  if h = 0 then
    if x = 0 then ⟨0, (false, false)⟩ else if x = 1 then ⟨0, (true, false)⟩
    else ⟨1, (true, false)⟩
  else if h = 1 then
    if x = 0 then ⟨0, (false, true)⟩ else if x = 1 then ⟨0, (true, true)⟩
    else ⟨1, (true, true)⟩
  else if x = 0 then ⟨1, (false, false)⟩ else if x = 1 then ⟨1, (false, true)⟩
  else ⟨2, ()⟩

private lemma label_base (t : I) : label (base f t) = t.val := by
  simp [label, ht, proj, base]

private def code (p : Cylinder f) := owner (label p) (ht p).val

private lemma code_base (t : I) : code (base f t) = owner t.val 0 := by
  rw [code, label_base]; rfl

private lemma code_sheet (t h : I) (hh : h ≠ 0) : code (sheet f t h) = owner t.val h.val := by
  rw [code, label_sheet t h hh]; rfl

private lemma code_cell (n : ℕ) (i : cells n) {v : Fin n → ℝ} (hv : v ∈ ball 0 1) :
    code (cell f n i v) = ⟨n, i⟩ := by
  match n, i with
  | 0, (b, c) =>
    change code (vertex f (b,c)) = _
    cases b <;> cases c <;> simp [vertex, bit, code_base, code_sheet _ _ one_ne_zero, owner]
  | 1, (b, c) =>
    change code (edge f (b,c) (param (v 0))) = _
    obtain ⟨h, k, _⟩ := interior_param hv 0
    have h' : param (v 0) ≠ 0 := (show (0 : I) < param (v 0) from h).ne'
    cases b <;> cases c <;>
      simp [edge, bit, code_base, code_sheet _ _ one_ne_zero, code_sheet _ _ h', owner, h.ne', k.ne]
  | 2, () =>
    change code (sheet f (param (v 0)) (param (v 1))) = _
    obtain ⟨h, k, _⟩ := interior_param hv 0
    obtain ⟨a, b, _⟩ := interior_param hv 1
    rw [code_sheet _ _ (show (0 : I) < param (v 1) from a).ne']
    simp [owner, h.ne', k.ne, a.ne', b.ne]
  | _ + 3, i => nomatch i

private lemma in_edge (e : Bool × Bool) (t : I) :
    edge f e t ∈ cell f 1 e '' closedBall 0 1 := by
  refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
  · rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro _
    exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
  · change edge f e (param (2 * t.val - 1)) = _
    rw [param_val]

private lemma in_square (t h : I) :
    sheet f t h ∈ cell f 2 () '' closedBall 0 1 := by
  refine ⟨![2 * t.val - 1, 2 * h.val - 1], ?_, ?_⟩
  · rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    fin_cases i
    · exact abs_le.mpr ⟨by change -1 ≤ 2 * t.val - 1; linarith [t.property.1],
        by change 2 * t.val - 1 ≤ 1; linarith [t.property.2]⟩
    · exact abs_le.mpr ⟨by change -1 ≤ 2 * h.val - 1; linarith [h.property.1],
        by change 2 * h.val - 1 ≤ 1; linarith [h.property.2]⟩
  · change sheet f (param (2 * t.val - 1)) (param (2 * h.val - 1)) = _
    rw [param_val, param_val]

private lemma edge_end (h₀ : f 0 = 0) (h₁ : f 1 = 1) (e : Bool × Bool) (b : Bool) :
    ∃ i, edge f e (bit b) = vertex f i := by
  rcases e with ⟨x, y⟩
  cases x
  · refine ⟨(y, b), ?_⟩
    cases b <;> cases y <;> simp [edge, vertex, bit, h₀, h₁]
  exact ⟨(b, y), rfl⟩

private lemma frontier (h₀ : f 0 = 0) (h₁ : f 1 = 1) (n : ℕ) (i : cells n) :
    MapsTo (cell f n i) (sphere 0 1)
      (⋃ (m < n) (j : cells m), cell f m j '' closedBall 0 1) := by
  intro v hv
  obtain ⟨j, hj⟩ := boundary_param hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | 0, _ => exact Fin.elim0 j
  | 1, e =>
    rw [Fin.eq_zero j] at hj
    obtain ⟨b, hb⟩ : ∃ b, param (v 0) = bit b := hj.elim
      (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
    obtain ⟨k, hk⟩ := edge_end h₀ h₁ e b
    refine ⟨0, by decide, k, 0, by simp, ?_⟩
    change vertex f k = edge f e (param (v 0))
    rw [hb, hk]
  | 2, () =>
    refine ⟨1, by decide, ?_⟩
    change ∃ e, sheet f (param (v 0)) (param (v 1)) ∈ cell f 1 e '' closedBall 0 1
    fin_cases j
    · change param (v 0) = 0 ∨ param (v 0) = 1 at hj
      rcases hj with h | h <;> rw [h]
      · exact ⟨(false, false), in_edge _ _⟩
      · exact ⟨(false, true), in_edge _ _⟩
    · change param (v 1) = 0 ∨ param (v 1) = 1 at hj
      rcases hj with h | h <;> rw [h]
      · rw [sheet_zero]
        exact ⟨(true, false), in_edge _ _⟩
      · exact ⟨(true, true), in_edge _ _⟩
  | _ + 3, i => nomatch i

/-- The left endpoint of the base can be taken as a vertex. -/
theorem cwVertex (h₀ : f 0 = 0) (h₁ : f 1 = 1) :
    ∃ c : CWComplex (univ : Set (Cylinder f)), ∃ i, c.map 0 i 0 = base f 0 := by
  refine ⟨CWComplex.mkFinite univ cells (cell f) ?_ ?_ ?_
    (fun n i ↦ (cont n i).continuousOn) cont_symm ?_ (frontier h₀ h₁) ?_, (false, false), rfl⟩
  · filter_upwards [eventually_ge_atTop 3] with n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n-3, by omega⟩
    exact inferInstanceAs (IsEmpty Empty)
  · intro n
    match n with
    | 0 | 1 => exact inferInstanceAs (_root_.Finite (Bool × Bool))
    | 2 => exact inferInstanceAs (_root_.Finite Unit)
    | _ + 3 => exact inferInstanceAs (_root_.Finite Empty)
  · intro n i
    match n, i with
    | 0, _ | 1, _ | 2, _ => rfl
    | _ + 3, e => nomatch e
  · rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, hwv⟩
    exact hne ((code_cell (f := f) n i hv).symm.trans
      ((congrArg code hwv.symm).trans (code_cell m j hw)))
  · refine eq_univ_of_forall fun p ↦ ?_
    simp only [mem_iUnion]
    by_cases h : ht p = 0
    · rw [eq_base h]
      exact ⟨1, (true, false), in_edge _ _⟩
    obtain ⟨t, hp⟩ := sheet_rep h
    rw [hp]
    exact ⟨2, (), in_square _ _⟩

/-- The mapping cylinder of an endpoint-preserving interval map is a finite CW-complex. -/
theorem cw (h₀ : f 0 = 0) (h₁ : f 1 = 1) : CWComplexSpace (Cylinder f) :=
  ⟨inferInstance, ⟨(cwVertex h₀ h₁).choose⟩⟩

end TopologyByExample.Wild

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CWWildDistance
section _Consolidated_006

/-!
# An interval map with unbounded finite fibres

Twice the distance to the closed sequence of dyadic powers gives a self-map
of the unit interval fixing both endpoints. Each positive level meets only
finitely many teeth, but sufficiently low levels meet arbitrarily many.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Metric Topology
open scoped unitInterval

namespace TopologyByExample.Wild

private def a (n : ℕ) : ℝ := (1/2 : ℝ) ^ (n + 1)

private theorem pos (n : ℕ) : 0 < a n := by unfold a; positivity

private theorem half (n : ℕ) : a n = 2 * a (n + 1) := by
  unfold a
  rw [pow_succ _ (n + 1)]
  ring

private theorem anti : StrictAnti a :=
  strictAnti_nat_of_succ_lt fun n ↦ by linarith [half n, pos (n + 1)]

private theorem small (n : ℕ) : a n ≤ 1/2 := by
  simpa [a] using anti.antitone (Nat.zero_le n)

private theorem tends : Tendsto a atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/2)
    (by norm_num)).comp (tendsto_add_atTop_nat 1)

private def K := insert (0 : ℝ) (range a)

private theorem zero_mem : (0 : ℝ) ∈ K := Or.inl rfl

private theorem a_mem (n : ℕ) : a n ∈ K := Or.inr ⟨n, rfl⟩

private theorem bound (t : I) : infDist t.val K ≤ 1/2 := by
  apply (infDist_le_dist_of_mem (a_mem 0)).trans
  rw [Real.dist_eq, abs_le]
  have ha : a 0 = 1/2 := by norm_num [a]
  constructor <;> linarith [t.property.1, t.property.2]

/-- Twice the distance to the closed sequence of dyadic powers. -/
def teeth : C(I, I) :=
  ⟨fun t ↦ ⟨2 * infDist t.val K, by
    constructor
    · exact mul_nonneg (by norm_num) infDist_nonneg
    · linarith [bound t]⟩,
    by
      apply Continuous.subtype_mk
      exact continuous_const.mul ((continuous_infDist_pt (s := K)).comp continuous_subtypeVal)⟩

@[simp]
theorem teeth_zero : teeth 0 = 0 := by
  apply Subtype.ext
  change 2 * infDist 0 K = 0
  rw [infDist_zero_of_mem zero_mem, mul_zero]

@[simp]
theorem teeth_one : teeth 1 = 1 := by
  apply Subtype.ext
  apply le_antisymm (teeth 1).property.2
  have hl : 1/2 ≤ infDist (1 : ℝ) K := by
    apply (le_infDist ⟨0, zero_mem⟩).mpr
    rintro _ (rfl | ⟨n, rfl⟩)
    · norm_num
    rw [Real.dist_eq]
    exact le_trans (by linarith [small n] : 1/2 ≤ 1 - a n) (le_abs_self _)
  change (1 : ℝ) ≤ 2 * infDist 1 K
  linarith

private theorem finite_level {ε : ℝ} (hε : 0 < ε) :
    {t : I | infDist t.val K = ε}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (tends.eventually (gt_mem_nhds
    (by linarith : (0 : ℝ) < ε/2)))
  let S := insert (0 : ℝ) (a '' Iio N)
  have hs : S.Finite := ((finite_Iio N).image a).insert 0
  have hf := ((hs.image (· + ε)).union (hs.image (· - ε))).preimage
    (Subtype.val_injective (p := (· ∈ I))).injOn
  refine hf.subset ?_
  intro t ht
  change infDist t.val K = ε at ht
  obtain ⟨y, hy, he⟩ := tends.isCompact_insert_range.exists_infDist_eq_dist ⟨0, zero_mem⟩ t.val
  change infDist t.val K = dist t.val y at he
  rw [ht, Real.dist_eq] at he
  have hym : y ∈ S := by
    rcases hy with rfl | ⟨n, rfl⟩
    · exact Or.inl rfl
    refine Or.inr ⟨n, ?_, rfl⟩
    by_contra hn
    have hn' : a n < ε/2 := hN n (not_lt.mp hn)
    have h₀ := infDist_le_dist_of_mem (x := t.val) zero_mem
    rw [ht, Real.dist_eq, sub_zero, abs_of_nonneg t.property.1] at h₀
    cases n with
    | zero =>
      have hhalf : a 0 = 1/2 := by norm_num [a]
      linarith [t.property.2]
    | succ n =>
      have h₁ := infDist_le_dist_of_mem (x := t.val) (a_mem n)
      rw [ht, Real.dist_eq, abs_of_nonneg (by linarith [half n])] at h₁
      linarith [pos (n + 1), half n, le_abs_self (t.val - a (n + 1))]
  rcases le_total 0 (t.val - y) with h | h
  · rw [abs_of_nonneg h] at he
    exact Or.inl ⟨y, hym, by linarith⟩
  · rw [abs_of_nonpos h] at he
    exact Or.inr ⟨y, hym, by linarith⟩

private theorem level (n : ℕ) {ε : ℝ} (hε : 0 < ε) (h : 2 * ε ≤ a (n + 1)) :
    infDist (a (n + 1) + ε) K = ε := by
  apply le_antisymm
  · apply (infDist_le_dist_of_mem (a_mem (n + 1))).trans
    rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos hε]
  apply (le_infDist ⟨0, zero_mem⟩).mpr
  rintro y hy
  rw [Real.dist_eq]
  rcases hy with rfl | ⟨m, rfl⟩
  · exact le_trans (by linarith) (le_abs_self _)
  rcases le_or_gt m n with hm | hm
  · exact le_trans (by linarith [half n, anti.antitone hm]) (neg_le_abs _)
  · exact le_trans (by linarith [anti.antitone (show n + 1 ≤ m from hm)]) (le_abs_self _)

/-- Arbitrarily large finite fibres occur at positive levels. -/
theorem large_fibres (k : ℕ) : ∃ (x : I) (s : Finset I),
    0 < x ∧ x < 1 ∧ (∀ t, t ∈ s ↔ teeth t = x) ∧ (∀ t ∈ s, 0 < t ∧ t < 1) ∧ k ≤ s.card := by
  classical
  let ε := a k / 3
  have he : 0 < ε := by unfold ε; exact div_pos (pos k) (by norm_num)
  have hs : 2 * ε < 1 := by unfold ε; linarith [small k]
  let x : I := ⟨2 * ε, by constructor <;> linarith⟩
  have h₀ : 0 < x := show (0 : ℝ) < 2 * ε by linarith
  have h₁ : x < 1 := hs
  let s := (finite_level he).toFinset
  have hm (t : I) : t ∈ s ↔ teeth t = x := by
    rw [Set.Finite.mem_toFinset, Subtype.ext_iff]
    change infDist t.val K = ε ↔ 2 * infDist t.val K = 2 * ε
    exact (mul_right_inj' (by norm_num : (2 : ℝ) ≠ 0)).symm
  refine ⟨x, s, h₀, h₁, hm, ?_, ?_⟩
  · intro t ht
    have eq := (hm t).mp ht
    constructor
    · exact lt_of_le_of_ne unitInterval.nonneg' fun e ↦ h₀.ne
        (teeth_zero.symm.trans ((congrArg teeth e).trans eq))
    · exact lt_of_le_of_ne unitInterval.le_one' fun e ↦ h₁.ne
        (eq.symm.trans ((congrArg teeth e).trans teeth_one))
  let t : Fin k → I := fun i ↦ ⟨a (i.val+1) + ε, by
    constructor <;> linarith [small (i.val+1), pos (i.val+1)]⟩
  have hmem (i : Fin k) : t i ∈ s := by
    rw [Set.Finite.mem_toFinset]
    apply level i.val he
    unfold ε
    linarith [anti.antitone (show i.val + 1 ≤ k from i.isLt), pos k]
  have hinj : Function.Injective t := by
    intro i j hij
    have heq : a (i.val+1) + ε = a (j.val+1) + ε := congrArg Subtype.val hij
    exact Fin.ext (Nat.succ.inj (anti.injective (add_right_cancel heq)))
  simpa using Fintype.card_le_of_injective (fun i ↦ (⟨t i, hmem i⟩ : ↥s))
    (fun _ _ h ↦ hinj (congrArg Subtype.val h))

end TopologyByExample.Wild

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CWWildPuncture
section _Consolidated_007

/-!
# Puncturing a mapping cylinder

Remove a base point. The region above height zero retracts to the top edge,
and the region projecting away from the deleted point retracts to the remaining
base. Their intersection retracts to an interval with one puncture per preimage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

variable {f : C(I, I)} {x : I}

private abbrev P (f : C(I, I)) (x : I) := ↥({base f x}ᶜ : Set (Cylinder f))

private def U (f : C(I, I)) (x : I) : Set (P f x) := {p | proj p.val ≠ x}

private def V (f : C(I, I)) (x : I) : Set (P f x) := {p | ht p.val ≠ 0}

private theorem memP {p : Cylinder f} (h : ht p ≠ 0) : p ∈ ({base f x}ᶜ : Set (Cylinder f)) :=
  fun he ↦ h (congrArg ht (show p = base f x from he))

private theorem memP' {p : Cylinder f} (h : proj p ≠ x) : p ∈ ({base f x}ᶜ : Set (Cylinder f)) :=
  fun he ↦ h (congrArg proj (show p = base f x from he))

private def puncturedBase (f : C(I, I)) (x : I) :
    ContinuousMap.HomotopyEquiv ↥(U f x) ↥({x}ᶜ : Set I) where
  toFun := ⟨fun p ↦ ⟨proj p.val.val, p.property⟩, by fun_prop⟩
  invFun := ⟨fun y ↦ ⟨⟨base f y.val, memP' y.property⟩, y.property⟩, by fun_prop⟩
  left_inv := ⟨{
    toFun := fun z ↦ ⟨⟨scale z.1 z.2.val.val, memP' z.2.property⟩, z.2.property⟩
    continuous_toFun := by
      refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact continuous_scale.comp (continuous_fst.prodMk
        (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))
    map_zero_left := fun p ↦ Subtype.ext (Subtype.ext (scale_zero p.val.val))
    map_one_left := fun p ↦ Subtype.ext (Subtype.ext (scale_one p.val.val)) }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

private theorem desc {A : Set (P f x)} {B : Set I}
    (hA : ∀ p ∈ A, ht p.val ≠ 0)
    (hB : ∀ (t h : I) (hh : h ≠ 0), (⟨sheet f t h, memP hh⟩ : P f x) ∈ A ↔ t ∈ B)
    (p : A) : ∃ t : B, p.val.val = sheet f t.val (ht p.val.val) := by
  have hp := hA p p.property
  obtain ⟨t, h⟩ := sheet_rep hp
  refine ⟨⟨t, (hB t _ hp).mp ?_⟩, h⟩
  exact (show (⟨sheet f t _, memP hp⟩ : P f x) = p.val from Subtype.ext h.symm).symm ▸ p.property

private def puncturedTop {A : Set (P f x)} {B : Set I}
    (hA : ∀ p ∈ A, ht p.val ≠ 0)
    (hB : ∀ (t h : I) (hh : h ≠ 0), (⟨sheet f t h, memP hh⟩ : P f x) ∈ A ↔ t ∈ B) :
    ContinuousMap.HomotopyEquiv ↥A ↥B := by
  choose t ht' using desc hA hB
  have ht₀ (p : A) := hA p.val p.property
  have he (p : A) : (t p).val.val = ratio p.val.val := by
    exact (ratio_sheet (ht₀ p) (t p).val).symm.trans (congrArg ratio (ht' p).symm)
  have ct : Continuous t := by
    apply continuous_induced_rng.mpr
    apply continuous_induced_rng.mpr
    exact (continuousOn_ratio.comp_continuous
      (continuous_subtypeVal.comp continuous_subtypeVal) ht₀).congr (fun p ↦ (he p).symm)
  let j : B → A := fun y ↦
    ⟨⟨sheet f y.val 1, memP one_ne_zero⟩, (hB _ 1 one_ne_zero).mpr y.property⟩
  have cj : Continuous j := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_sheet.comp (continuous_subtypeVal.prodMk continuous_const)
  have hj (y : B) : t (j y) = y := by
    exact Subtype.ext (Subtype.ext ((he (j y)).trans (ratio_sheet one_ne_zero y.val)))
  refine
    { toFun := ⟨t, ct⟩
      invFun := ⟨j, cj⟩
      left_inv := ?_
      right_inv := ?_ }
  · have hh (z : I × A) : max z.1 (ht z.2.val.val) ≠ 0 :=
      (lt_of_lt_of_le (lt_of_le_of_ne unitInterval.nonneg' (ht₀ z.2).symm) (le_max_right ..)).ne'
    refine ⟨ContinuousMap.Homotopy.symm
      { toFun := fun z ↦ ⟨⟨sheet f (t z.2).val _, memP (hh z)⟩,
          (hB _ _ (hh z)).mpr (t z.2).property⟩
        continuous_toFun := ?_
        map_zero_left := ?_
        map_one_left := ?_ }⟩
    · refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact continuous_sheet.comp ((continuous_subtypeVal.comp (ct.comp continuous_snd)).prodMk
        (continuous_fst.max (continuous_ht.comp
          (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))))
    · intro p
      apply Subtype.ext
      apply Subtype.ext
      change sheet f (t p).val (max 0 (ht p.val.val)) = p.val.val
      rw [max_eq_right unitInterval.nonneg']
      exact (ht' p).symm
    · intro p
      apply Subtype.ext
      apply Subtype.ext
      change sheet f (t p).val (max 1 (ht p.val.val)) = sheet f (t p).val 1
      rw [max_eq_left unitInterval.le_one']
  · have h : (⟨t, ct⟩ : C(A, B)).comp ⟨j, cj⟩ = ContinuousMap.id B :=
      ContinuousMap.ext hj
    change ContinuousMap.Homotopic ((⟨t, ct⟩ : C(A, B)).comp ⟨j, cj⟩) _
    rw [h]

/-- Each additional preimage contributes to the first Betti number of the complement. -/
theorem puncture_lower (h₀ : 0 < x) (h₁ : x < 1) (s : Finset I)
    (hs : ∀ t, t ∈ s ↔ f t = x) (hi : ∀ t ∈ s, 0 < t ∧ t < 1) :
    s.card ≤ betti ↥({base f x}ᶜ : Set (Cylinder f)) 1 + 2 := by
  have hu : IsOpen (U f x) :=
    isOpen_ne_fun (continuous_proj.comp continuous_subtypeVal) continuous_const
  have hv : IsOpen (V f x) :=
    isOpen_ne_fun (continuous_ht.comp continuous_subtypeVal) continuous_const
  have hc : U f x ∪ V f x = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases h : ht p.val = 0
    · exact Or.inl (fun he ↦ p.property ((eq_base h).trans (congrArg (base f) he)))
    · exact Or.inr h
  let eu := puncturedBase f x
  let ev := (puncturedTop (A := V f x) (B := univ) (fun _ h ↦ h)
    (fun _ _ h ↦ iff_of_true h trivial)).trans (Homeomorph.Set.univ I).toHomotopyEquiv
  let ew := puncturedTop (A := U f x ∩ V f x) (B := (s : Set I)ᶜ) (fun _ h ↦ h.2)
    (fun t h hh ↦ by
      change (f t ≠ x ∧ h ≠ 0) ↔ t ∉ s
      rw [hs, and_iff_left hh])
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  obtain ⟨h₂, h₃⟩ := singleton_betti x h₀ h₁
  have : Subsingleton (SingularHomology ℚ I 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  have : Subsingleton (SingularHomology ℚ ↥(U f x) 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ eu 1).toEquiv.subsingleton
  have : Subsingleton (SingularHomology ℚ ↥(V f x) 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ ev 1).toEquiv.subsingleton
  have bu := (betti_eq eu 0).trans h₂
  have bv := (betti_eq ev 0).trans betti_zero
  have bw := (betti_eq ew 0).trans (interval_betti s hi)
  have : Module.Finite ℚ (SingularHomology ℚ ↥(U f x) 0) :=
    Module.finite_of_finrank_pos (by change 0 < betti ↥(U f x) 0; omega)
  have : Module.Finite ℚ (SingularHomology ℚ ↥(V f x) 0) :=
    Module.finite_of_finrank_pos (by change 0 < betti ↥(V f x) 0; omega)
  have : Module.Finite ℚ (SingularHomology ℚ ↥(U f x ∩ V f x) 0) :=
    Module.finite_of_finrank_pos (by change 0 < betti ↥(U f x ∩ V f x) 0; omega)
  have h := betti_cover_lower hu hv hc
  rw [bu, bv, bw] at h
  change s.card ≤ betti (P f x) 1 + 2
  omega

/-- Unbounded Betti numbers of punctured complements force infinitely many orbits. -/
theorem infinite_orbits_of_betti {X : Type} [TopologicalSpace X] (n : ℕ)
    (h : ∀ k : ℕ, ∃ p : X, k < betti ↥({p}ᶜ : Set X) n) :
    ¬FinitelyManyOrbitsSpace X := by
  intro ho
  obtain ⟨S, hS, hs⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
  let b : X → ℕ := fun p ↦ betti ↥({p}ᶜ : Set X) n
  obtain ⟨k, hk⟩ := (hS.image b).bddAbove
  obtain ⟨p, hp⟩ := h k
  obtain ⟨q, hq, e, he⟩ := hs p
  let g : ↥({q}ᶜ : Set X) ≃ₜ ↥({p}ᶜ : Set X) :=
    e.subtype (fun y ↦ by simp [← he, e.injective.eq_iff])
  exact hp.not_ge ((betti_eq g.toHomotopyEquiv n).symm.le.trans
    (hk (mem_image_of_mem b hq)))

/-- A map with arbitrarily large finite interior fibres has a cylinder
with infinitely many homeomorphism orbits. -/
theorem infinite_orbits (hf : ∀ k : ℕ, ∃ (x : I) (s : Finset I),
    0 < x ∧ x < 1 ∧ (∀ t, t ∈ s ↔ f t = x) ∧ (∀ t ∈ s, 0 < t ∧ t < 1) ∧ k ≤ s.card) :
    ¬FinitelyManyOrbitsSpace (Cylinder f) := by
  refine infinite_orbits_of_betti 1 fun k ↦ ?_
  obtain ⟨y, s, h₀, h₁, hs, hi, hk⟩ := hf (k + 3)
  have := puncture_lower h₀ h₁ s hs hi
  exact ⟨base f y, by omega⟩

end TopologyByExample.Wild

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CWWild
section _Consolidated_008

/-!
# A contractible finite CW-complex with infinitely many homeomorphism orbits

Take the mapping cylinder of twice the distance to a closed dyadic sequence.
The first Betti numbers of punctured complements are unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample

/-- The mapping cylinder of a self-map with arbitrarily large finite fibres. -/
abbrev OscillatingCylinder := Wild.Cylinder Wild.teeth

namespace OscillatingCylinder

instance : Nonempty OscillatingCylinder := ⟨Wild.base Wild.teeth 0⟩

/-- The base and square are compact. -/
theorem compact : CompactSpace OscillatingCylinder := inferInstance

/-- Shrinking vertically retracts the cylinder to its base interval. -/
theorem contractible : ContractibleSpace OscillatingCylinder := Wild.contractible _

/-- The attaching map fixes both endpoints. -/
theorem cw : CWComplexSpace OscillatingCylinder := Wild.cw Wild.teeth_zero Wild.teeth_one

/-- Punctures along the base exhibit unbounded first Betti numbers. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace OscillatingCylinder :=
  Wild.infinite_orbits Wild.large_fibres

end OscillatingCylinder

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CWWildWedge
section _Consolidated_009

/-!
# Wedges of compact CW-complexes

In the wedge at two vertices, keep all cells except the second copy of the
shared vertex. A cell on the second side whose boundary contains that vertex
can use its representative on the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter

namespace TopologyByExample.Wild

open WedgeAt CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]


private def liftChart {A B : Type} {n : ℕ} (i : A → B) (r : B → A) (h : LeftInverse r i)
    (e : PartialEquiv (Fin n → ℝ) A) : PartialEquiv (Fin n → ℝ) B where
  toFun v := i (e v)
  invFun z := e.symm (r z)
  source := e.source
  target := i '' e.target
  map_source' _ hv := ⟨_, e.map_source hv, rfl⟩
  map_target' := by
    rintro _ ⟨x, hx, rfl⟩
    rw [h x]
    exact e.map_target hx
  left_inv' := by intro v hv; rw [h]; exact e.left_inv hv
  right_inv' := by
    rintro _ ⟨x, hx, rfl⟩
    rw [h x, e.right_inv hx]

variable (a : CWComplex (univ : Set X)) (b : CWComplex (univ : Set Y))
  (u : a.cell 0) (v : b.cell 0)

private abbrev cellsW (n : ℕ) :=
  a.cell n ⊕ {i : b.cell n // (⟨n, i⟩ : Σ k, b.cell k) ≠ ⟨0, v⟩}

private abbrev W := WedgeAt X Y (a.map 0 u 0) (b.map 0 v 0)

private def chartW (n : ℕ) : cellsW a b v n → PartialEquiv (Fin n → ℝ) (W a b u v)
  | .inl i => liftChart inl retractLeft retractLeft_inl (a.map n i)
  | .inr i => liftChart inr retractRight retractRight_inr (b.map n i.val)

private lemma lift_right (n : ℕ) (j : b.cell n) (w : Fin n → ℝ)
    (hw : w ∈ closedBall 0 1) :
    ∃ k, (inr (b.map n j w) : W a b u v) ∈ chartW a b u v n k '' closedBall 0 1 := by
  by_cases h : (⟨n, j⟩ : Σ k, b.cell k) = ⟨0, v⟩
  · cases h
    refine ⟨.inl u, 0, by simp, ?_⟩
    change (inl (a.map 0 u 0) : W a b u v) = inr (b.map 0 _ w)
    rw [Subsingleton.elim w 0]
    exact inl_eq_inr_iff.mpr ⟨rfl, rfl⟩
  exact ⟨.inr ⟨j, h⟩, w, hw, rfl⟩

private lemma chartW_disjoint (n : ℕ) (i : a.cell n) (m : ℕ)
    (j : {i : b.cell m // (⟨m, i⟩ : Σ k, b.cell k) ≠ ⟨0, v⟩}) :
    Disjoint (chartW a b u v n (.inl i) '' ball 0 1)
      (chartW a b u v m (.inr j) '' ball 0 1) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨_, _, rfl⟩ ⟨w, hw, he⟩
  have h : b.map m j.val w = b.map 0 v 0 := (inl_eq_inr_iff.mp he.symm).2
  have hd := b.pairwiseDisjoint' (mem_univ _) (mem_univ _) j.property
  exact Set.disjoint_left.mp hd ⟨w, hw, h⟩ ⟨0, by simp, rfl⟩

/-- The wedge construction retains every vertex on the left. -/
theorem wedge_marked [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] :
    ∃ c : CWComplex (univ : Set (WedgeAt X Y (a.map 0 u 0) (b.map 0 v 0))),
      ∀ i, ∃ j, c.map 0 j 0 = inl (a.map 0 i 0) := by
  let := a
  let := b
  have fa : CWComplex.Finite (univ : Set X) := cw_compact_finiteCells
  have fb : CWComplex.Finite (univ : Set Y) := cw_compact_finiteCells
  refine ⟨CWComplex.mkFinite univ (cellsW a b v) (chartW a b u v) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_,
    fun i ↦ ⟨.inl i, rfl⟩⟩
  · filter_upwards [fa.eventually_isEmpty_cell, fb.eventually_isEmpty_cell] with n h k
    exact ⟨fun z ↦ z.elim (fun i ↦ h.false i) (fun i ↦ k.false i.val)⟩
  · intro n
    have : _root_.Finite (a.cell n) := fa.finite_cell n
    have : _root_.Finite (b.cell n) := fb.finite_cell n
    infer_instance
  · rintro n (i | i)
    · exact a.source_eq n i
    · exact b.source_eq n i.val
  · rintro n (i | i)
    · exact continuous_inl.comp_continuousOn (a.continuousOn n i)
    · exact continuous_inr.comp_continuousOn (b.continuousOn n i.val)
  · rintro n (i | i)
    · refine (a.continuousOn_symm n i).comp continuous_retractLeft.continuousOn ?_
      rintro _ ⟨x, hx, rfl⟩
      rwa [retractLeft_inl]
    · refine (b.continuousOn_symm n i.val).comp continuous_retractRight.continuousOn ?_
      rintro _ ⟨y, hy, rfl⟩
      rwa [retractRight_inr]
  · rintro ⟨n, i | i⟩ _ ⟨m, j | j⟩ _ hne
    · have h : (⟨n, i⟩ : Σ k, a.cell k) ≠ ⟨m, j⟩ := by
        intro h
        cases h
        exact hne rfl
      have hd := a.pairwiseDisjoint' (mem_univ _) (mem_univ _) h
      apply Set.disjoint_left.mpr
      rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, he⟩
      exact Set.disjoint_left.mp hd ⟨z, hz, rfl⟩ ⟨w, hw, inl_injective he⟩
    · exact chartW_disjoint a b u v n i m j
    · exact (chartW_disjoint a b u v m j n i).symm
    · have h : (⟨n, i.val⟩ : Σ k, b.cell k) ≠ ⟨m, j.val⟩ := by
        intro h
        rcases i with ⟨i, hi⟩
        rcases j with ⟨j, hj⟩
        cases h
        exact hne rfl
      have hd := b.pairwiseDisjoint' (mem_univ _) (mem_univ _) h
      apply Set.disjoint_left.mpr
      rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, he⟩
      exact Set.disjoint_left.mp hd ⟨z, hz, rfl⟩ ⟨w, hw, inr_injective he⟩
  · rintro n (i | i) w hw
    · obtain ⟨K, hk⟩ := a.mapsTo' n i
      have hm := hk hw
      simp only [mem_iUnion, exists_prop] at hm ⊢
      obtain ⟨m, hm, j, _, z, hz, he⟩ := hm
      exact ⟨m, hm, .inl j, z, hz, congrArg inl he⟩
    · obtain ⟨K, hk⟩ := b.mapsTo' n i.val
      have hm := hk hw
      simp only [mem_iUnion, exists_prop] at hm ⊢
      obtain ⟨m, hm, j, _, z, hz, he⟩ := hm
      obtain ⟨k, hk⟩ := lift_right a b u v m j z hz
      rw [he] at hk
      exact ⟨m, hm, k, hk⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    have hz : z ∈ range inl ∪ range inr := by
      rw [WedgeAt.range_inl_union_range_inr]; trivial
    simp only [mem_iUnion]
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · have hx := mem_univ x
      rw [← a.union'] at hx
      simp only [mem_iUnion] at hx
      obtain ⟨n, i, w, hw, he⟩ := hx
      exact ⟨n, .inl i, w, hw, congrArg inl he⟩
    · have hy := mem_univ y
      rw [← b.union'] at hy
      simp only [mem_iUnion] at hy
      obtain ⟨n, i, w, hw, rfl⟩ := hy
      exact ⟨n, lift_right a b u v n i w hw⟩

/-- The wedge of two compact CW-complexes at vertices is a CW-complex. -/
theorem wedge_cw [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] :
    CWComplexSpace (WedgeAt X Y (a.map 0 u 0) (b.map 0 v 0)) :=
  ⟨(t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩,
    ⟨(wedge_marked a b u v).choose⟩⟩

end TopologyByExample.Wild

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.CWWildOrbits
section _Consolidated_010

/-!
# Orbits in a wedge at a unique cut point

If two connected summands have no cut points, every homeomorphism of the wedge
fixes the gluing point. A homeomorphism taking one point of the punctured
second summand to another preserves that summand. Thus infinitely many orbits
of the summand remain distinct in the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open WedgeAt

instance nontrivial (f : C(I, I)) : Nontrivial (Cylinder f) :=
  ⟨base f 0, base f 1, fun h ↦ zero_ne_one (congrArg proj h)⟩

/-- A surjective attaching map ensures that the cylinder has no cut points. -/
theorem no_cut {f : C(I, I)} (hf : Surjective f) (p : Cylinder f) :
    IsPreconnected ({p}ᶜ : Set (Cylinder f)) := by
  let q : I × I → Cylinder f := fun z ↦ sheet f z.1 z.2
  have hq : Surjective q := by
    rintro ⟨_, (⟨x, rfl⟩ | ⟨z, rfl⟩)⟩
    · obtain ⟨t, rfl⟩ := hf x
      exact ⟨(t, 0), sheet_zero _⟩
    · exact ⟨z, rfl⟩
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  rw [← image_preimage_eq ({p}ᶜ : Set (Cylinder f)) hq]
  refine IsPreconnected.image ?_ q continuous_sheet.continuousOn
  by_cases hp : ht p = 0
  · have h := isPreconnected_univ (α := I) |>.prod (isPreconnected_Ioi (a := (0 : I)))
    apply h.subset_closure
    · intro z hz he
      have h0 : z.2 = 0 := (congrArg ht (show q z = p from he)).trans hp
      exact (show 0 < z.2 from hz.2).ne' h0
    rw [closure_prod_eq, closure_univ, closure_Ioi' (show (Ioi (0 : I)).Nonempty from
      ⟨1, zero_lt_one⟩)]
    exact fun _ _ ↦ ⟨trivial, unitInterval.nonneg'⟩
  obtain ⟨⟨t, h⟩, rfl⟩ := hq p
  have he : q ⁻¹' ({q (t,h)}ᶜ : Set (Cylinder f)) = {(t,h)}ᶜ := by
    ext ⟨s, k⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    apply not_congr
    refine ⟨fun e ↦ ?_, congrArg q⟩
    have e' : k = h := congrArg ht e
    subst k
    have heq := congrArg ratio e
    change ratio (sheet f s h) = ratio (sheet f t h) at heq
    rw [ratio_sheet (show h ≠ 0 from hp), ratio_sheet (show h ≠ 0 from hp)] at heq
    exact Prod.ext (Subtype.ext heq) rfl
  rw [he]
  exact prod_compl_singleton_isPreconnected _ _

/-- The oscillating cylinder has no cut points. -/
theorem oscillating_no_cut (p : OscillatingCylinder) :
    IsPreconnected ({p}ᶜ : Set OscillatingCylinder) := by
  refine no_cut (fun y ↦ intermediate_value_univ 0 1 teeth.continuous ?_) p
  rw [teeth_zero, teeth_one]
  exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩

variable {X Y : Type} {x : X} {y : Y}

private abbrev L (x : X) (y : Y) : Set (WedgeAt X Y x y) := inl '' {x}ᶜ
private abbrev R (x : X) (y : Y) : Set (WedgeAt X Y x y) := inr '' {y}ᶜ

private theorem sides : L x y ∪ R x y = ({glue}ᶜ : Set (WedgeAt X Y x y)) := by
  ext z
  constructor
  · rintro (⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩) he
    · exact hu (inl_injective (he.trans inl_base.symm))
    · exact hv (inr_injective (he.trans inr_base.symm))
  · intro h
    cases z with
    | glue => exact (h rfl).elim
    | left u => exact Or.inl ⟨_, u.property, inl_of_ne u.property⟩
    | right v => exact Or.inr ⟨_, v.property, inr_of_ne v.property⟩

private theorem disjoint : Disjoint (L x y) (R x y) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨_, hu, rfl⟩ ⟨_, _, he⟩
  exact hu (inl_eq_inr_iff.mp he.symm).1

variable [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y]

omit [T1Space Y] in
private theorem openL : IsOpen (L x y) :=
  isOpen_image_inl_of_notMem isClosed_singleton.isOpen_compl (by simp)

omit [T1Space X] in
private theorem openR : IsOpen (R x y) :=
  isOpen_image_inr_of_notMem isClosed_singleton.isOpen_compl (by simp)

variable [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y]
  (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X))
  (hy : ∀ z : Y, IsPreconnected ({z}ᶜ : Set Y))


omit [Nontrivial X] [Nontrivial Y] [T1Space X] [T1Space Y] in
/-- A cut point of a wedge is either the gluing point or a cut point on one side. -/
theorem cut_cases (z₀ : WedgeAt X Y x y)
    (hc : ¬IsPreconnected ({z₀}ᶜ : Set (WedgeAt X Y x y))) :
    z₀ = glue ∨ (∃ a : X, z₀ = inl a ∧ ¬IsPreconnected ({a}ᶜ : Set X)) ∨
      (∃ b : Y, z₀ = inr b ∧ ¬IsPreconnected ({b}ᶜ : Set Y)) := by
  by_cases he : z₀ = glue
  · exact Or.inl he
  have hm : z₀ ∈ L x y ∪ R x y := by rw [sides]; exact he
  rcases hm with ⟨a, ha, heq⟩ | ⟨b, hb, heq⟩
  · refine Or.inr (Or.inl ⟨a, heq.symm, fun ha' ↦ hc ?_⟩)
    rw [← heq]
    have he' : ({inl a}ᶜ : Set (WedgeAt X Y x y)) = inl '' {a}ᶜ ∪ inr '' univ := by
      ext z
      constructor
      · intro hz
        have hz' : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
        rcases hz' with ⟨u, rfl⟩ | ⟨v, rfl⟩
        · exact Or.inl ⟨u, fun h ↦ hz (congrArg inl h), rfl⟩
        · exact Or.inr ⟨v, trivial, rfl⟩
      rintro (⟨_, hu, rfl⟩ | ⟨_, _, rfl⟩) hz
      · exact hu (inl_injective hz)
      · exact ha (inl_eq_inr_iff.mp hz.symm).1
    rw [he']
    exact (ha'.image _ WedgeAt.continuous_inl.continuousOn).union'
      ⟨glue, ⟨x, Ne.symm ha, inl_base⟩, ⟨y, trivial, inr_base⟩⟩
      (isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn)
  · refine Or.inr (Or.inr ⟨b, heq.symm, fun hb' ↦ hc ?_⟩)
    rw [← heq]
    have he' : ({inr b}ᶜ : Set (WedgeAt X Y x y)) = inl '' univ ∪ inr '' {b}ᶜ := by
      ext z
      constructor
      · intro hz
        have hz' : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
        rcases hz' with ⟨u, rfl⟩ | ⟨v, rfl⟩
        · exact Or.inl ⟨u, trivial, rfl⟩
        · exact Or.inr ⟨v, fun h ↦ hz (congrArg inr h), rfl⟩
      rintro (⟨_, _, rfl⟩ | ⟨_, hv, rfl⟩) hz
      · exact hb (inl_eq_inr_iff.mp hz).2
      · exact hv (inr_injective hz)
    rw [he']
    exact (isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn).union'
      ⟨glue, ⟨x, trivial, inl_base⟩, ⟨y, Ne.symm hb, inr_base⟩⟩
      (hb'.image _ WedgeAt.continuous_inr.continuousOn)

/-- A displaced gluing point must map to a cut point of one of the summands. -/
theorem glue_cut (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) :
    e glue = glue ∨ (∃ a : X, e glue = inl a ∧ ¬IsPreconnected ({a}ᶜ : Set X)) ∨
      (∃ b : Y, e glue = inr b ∧ ¬IsPreconnected ({b}ᶜ : Set Y)) := by
  have hg : ¬IsPreconnected ({glue}ᶜ : Set (WedgeAt X Y x y)) := by
    intro h
    rw [← sides] at h
    obtain ⟨u, hu⟩ := exists_ne x
    obtain ⟨v, hv⟩ := exists_ne y
    have ul : inl u ∈ L x y := ⟨u, hu, rfl⟩
    have vr : inr v ∈ R x y := ⟨v, hv, rfl⟩
    exact Set.disjoint_left.mp disjoint ul
      (h.subset_right_of_subset_union openL openR disjoint Subset.rfl
        ⟨_, Or.inr vr, vr⟩ (Or.inl ul))
  have hc : ¬IsPreconnected ({e glue}ᶜ : Set (WedgeAt X Y x y)) := by
    intro h
    apply hg
    have hi := h.image e.symm e.symm.continuous.continuousOn
    change IsPreconnected (e.symm.toEquiv '' _ ) at hi
    rw [Equiv.image_compl, image_singleton] at hi
    simpa using hi
  exact cut_cases _ hc

include hx hy in
/-- In a wedge of connected nontrivial spaces without cut points, the gluing point
is fixed by every homeomorphism. -/
theorem fixes (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) : e glue = glue := by
  rcases glue_cut e with he | ⟨z, _, h⟩ | ⟨z, _, h⟩
  · exact he
  · exact (h (hx z)).elim
  · exact (h (hy z)).elim

omit [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y] in
include hy in
private theorem preserves_side (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y)
    (hg : e glue = glue) {u v : Y} (he : e (inr u) = inr v) (hv : v ≠ y) (z : Y) :
    inr (retractRight (e (inr z))) = e (inr z) := by
  have hu : u ≠ y := by
    rintro rfl
    rw [inr_base, hg] at he
    exact hv (inr_injective (he.symm.trans inr_base.symm))
  by_cases h : z = y
  · rw [h, inr_base, hg]; exact inr_base
  have hp : IsPreconnected (e '' R x y) :=
    ((hy y).image _ WedgeAt.continuous_inr.continuousOn).image _ e.continuous.continuousOn
  have hsub : e '' R x y ⊆ L x y ∪ R x y := by
    rw [sides]
    rintro _ ⟨w, hw, rfl⟩ heq
    have hw' : w ∈ L x y ∪ R x y := Or.inr hw
    rw [sides] at hw'
    exact hw' (e.injective (heq.trans hg.symm))
  have hr := hp.subset_right_of_subset_union openL openR disjoint hsub
    ⟨inr v, ⟨inr u, ⟨u, hu, rfl⟩, he⟩, v, hv, rfl⟩
  obtain ⟨t, _, ht⟩ := hr (mem_image_of_mem e (show inr z ∈ R x y from ⟨z, h, rfl⟩))
  rw [← ht, retractRight_inr]

omit [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y] in
include hy in
/-- A homeomorphism fixing the gluing point cannot merge distinct orbits on the right. -/
theorem restrict_orbit (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y)
    (hg : e glue = glue) {u v : Y} (he : e (inr u) = inr v) : ∃ h : Y ≃ₜ Y, h u = v := by
  by_cases hu : u = y
  · rw [hu, inr_base, hg] at he
    exact ⟨Homeomorph.refl _, hu.trans (inr_injective (inr_base.trans he))⟩
  have hv : v ≠ y := by
    rintro rfl
    rw [inr_base] at he
    exact hu (inr_injective ((e.injective (he.trans hg.symm)).trans inr_base.symm))
  refine ⟨{
    toFun := fun z ↦ retractRight (e (inr z))
    invFun := fun z ↦ retractRight (e.symm (inr z))
    left_inv := fun z ↦ by
      dsimp only
      rw [preserves_side hy e hg he hv, e.symm_apply_apply, retractRight_inr]
    right_inv := fun z ↦ by
      dsimp only
      rw [preserves_side hy e.symm (e.symm_apply_eq.mpr hg.symm)
        (e.symm_apply_eq.mpr he.symm) hu,
        e.apply_symm_apply, retractRight_inr]
    continuous_toFun := continuous_retractRight.comp (e.continuous.comp WedgeAt.continuous_inr)
    continuous_invFun := continuous_retractRight.comp
      (e.symm.continuous.comp WedgeAt.continuous_inr) }, ?_⟩
  change retractRight (e (inr u)) = v
  rw [he, retractRight_inr]

include hx hy in
/-- Distinct orbits in the second summand remain distinct in the wedge. -/
theorem wedge_infinite_orbits (hinf : ¬FinitelyManyOrbitsSpace Y) :
    ¬FinitelyManyOrbitsSpace (WedgeAt X Y x y) := by
  intro h
  have := h.out
  let F : Quotient (homeoOrbitSetoid Y) → Quotient (homeoOrbitSetoid (WedgeAt X Y x y)) :=
    fun q ↦ Quotient.mk _ (inr q.out)
  apply hinf
  refine ⟨Finite.of_injective F ?_⟩
  intro p q he
  obtain ⟨e, he⟩ := Quotient.exact he
  have h' : Quotient.mk (homeoOrbitSetoid Y) p.out = Quotient.mk _ q.out :=
    Quotient.sound (restrict_orbit hy e (fixes hx hy e) he)
  simpa using h'

include hy in
/-- If the left summand has only finitely many cut points, infinitely many orbits on
the right still force infinitely many orbits on the wedge. -/
theorem infinite_of_finite_cuts (hX : {a : X | ¬IsPreconnected ({a}ᶜ : Set X)}.Finite)
    (hinf : ¬FinitelyManyOrbitsSpace Y) : ¬FinitelyManyOrbitsSpace (WedgeAt X Y x y) := by
  intro h
  obtain ⟨S, hS, hrep⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  let T : Set (WedgeAt X Y x y) := insert glue (inl '' {a : X | ¬IsPreconnected ({a}ᶜ : Set X)})
  have ht : T.Finite := (hX.image inl).insert _
  have hm (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y) : e glue ∈ T := by
    rcases glue_cut e with he | ⟨a, he, ha⟩ | ⟨b, he, hb⟩
    · exact Or.inl he
    · exact Or.inr ⟨a, ha, he.symm⟩
    · exact (hb (hy b)).elim
  have hs (q : Quotient (homeoOrbitSetoid Y)) :
      ∃ p : S, ∃ e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y, e p.val = inr q.out := by
    obtain ⟨p, hp, e, he⟩ := hrep (inr q.out)
    exact ⟨⟨p, hp⟩, e, he⟩
  choose p e he using hs
  let F : Quotient (homeoOrbitSetoid Y) → S × T :=
    fun q ↦ (p q, ⟨(e q).symm glue, hm (e q).symm⟩)
  have := hS.to_subtype
  have := ht.to_subtype
  apply hinf
  refine ⟨Finite.of_injective F ?_⟩
  intro u v huv
  have hp : p u = p v := congrArg Prod.fst huv
  have hg : (e u).symm glue = (e v).symm glue := congrArg (fun z ↦ z.2.val) huv
  let g := (e u).symm.trans (e v)
  have hfix : g glue = glue := by simp [g, hg]
  have hmap : g (inr u.out) = inr v.out := by
    rw [← he u]
    simp [g, hp, he]
  have h' : Quotient.mk (homeoOrbitSetoid Y) u.out = Quotient.mk _ v.out :=
    Quotient.sound (restrict_orbit hy g hfix hmap)
  simpa using h'

end TopologyByExample.Wild

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.CWWildPrism
section _Consolidated_011

/-!
# Marked vertices on the ends of a cylinder

Prisms over the cells of a finite CW-complex, together with copies of the cells
at both ends, give a cell structure containing the two copies of each vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter
open scoped unitInterval

namespace TopologyByExample.Wild.Prism

variable {X : Type} [TopologicalSpace X] (a : CWComplex (univ : Set X))

private def endPt (b : Bool) : I := if b then 1 else 0

private def param (x : ℝ) : I := projIcc 0 1 zero_le_one ((x + 1) / 2)

private lemma param_val (x : I) : param (2 * x.val - 1) = x := by
  rw [param, show (2 * x.val - 1 + 1) / 2 = x.val by ring,
    projIcc_of_mem zero_le_one x.property]

private def tail {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin n) := v i.succ

private lemma split_lt {n : ℕ} (v : Fin (n + 1) → ℝ) :
    v ∈ ball 0 1 ↔ |v 0| < 1 ∧ tail v ∈ ball 0 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs, tail]
  exact Fin.forall_fin_succ

private lemma split_le {n : ℕ} (v : Fin (n + 1) → ℝ) :
    v ∈ closedBall 0 1 ↔ |v 0| ≤ 1 ∧ tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Real.norm_eq_abs, tail]
  exact Fin.forall_fin_succ

private lemma interior {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ ball 0 1) :
    0 < param (v 0) ∧ param (v 0) < 1 ∧ 2 * (param (v 0)).val - 1 = v 0 := by
  obtain ⟨hl, hr⟩ := abs_lt.mp ((split_lt v).mp hv).1
  have hm : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [param, projIcc_of_mem zero_le_one hm]
  exact ⟨show 0 < (v 0 + 1) / 2 by linarith, show (v 0 + 1) / 2 < 1 by linarith,
    by dsimp; ring⟩

private def ends (n : ℕ) (b : Bool) (i : a.cell n) :
    PartialEquiv (Fin n → ℝ) (X × I) where
  toFun v := (a.map n i v, endPt b)
  invFun z := (a.map n i).symm z.1
  source := ball 0 1
  target := (a.map n i).target ×ˢ {endPt b}
  map_source' _ hv := ⟨(a.map n i).map_source (by rwa [a.source_eq]), rfl⟩
  map_target' _ hz := by rw [← a.source_eq n i]; exact (a.map n i).map_target hz.1
  left_inv' _ hv := (a.map n i).left_inv (by rwa [a.source_eq])
  right_inv' z hz := Prod.ext ((a.map n i).right_inv hz.1) (Eq.symm hz.2)

private def slab (n : ℕ) (i : a.cell n) : PartialEquiv (Fin (n + 1) → ℝ) (X × I) where
  toFun v := (a.map n i (tail v), param (v 0))
  invFun z := Fin.cons (2 * z.2.val - 1) ((a.map n i).symm z.1)
  source := ball 0 1
  target := (a.map n i).target ×ˢ Ioo 0 1
  map_source' v hv := by
    obtain ⟨hl, hr, _⟩ := interior hv
    refine ⟨(a.map n i).map_source ?_, hl, hr⟩
    rw [a.source_eq]
    exact ((split_lt v).mp hv).2
  map_target' z hz := by
    rw [split_lt]
    constructor
    · have h₀ : 0 < z.2.val := hz.2.1
      have h₁ : z.2.val < 1 := hz.2.2
      rw [Fin.cons_zero]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    · have h := (a.map n i).map_target hz.1
      rw [a.source_eq] at h
      exact h
  left_inv' v hv := by
    have h : tail v ∈ (a.map n i).source := by rw [a.source_eq]; exact ((split_lt v).mp hv).2
    rw [(a.map n i).left_inv h, (interior hv).2.2]
    ext j
    cases j using Fin.cases with
    | zero => simp
    | succ j => simp [tail]
  right_inv' z hz := by
    simp only [Fin.cons_zero, param_val]
    exact Prod.ext ((a.map n i).right_inv hz.1) rfl

private abbrev cells (n : ℕ) := (Bool × a.cell n) ⊕ (match n with
  | 0 => Empty
  | m + 1 => a.cell m)

private def cell : (n : ℕ) → cells a n → PartialEquiv (Fin n → ℝ) (X × I)
  | n, .inl (b, i) => ends a n b i
  | 0, .inr e => nomatch e
  | n + 1, .inr i => slab a n i

private theorem cont (n : ℕ) (i : cells a n) :
    ContinuousOn (cell a n i) (closedBall 0 1) := by
  match n, i with
  | n, .inl (b, j) => exact (a.continuousOn n j).prodMk continuousOn_const
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    have ht : Continuous (tail (n := n)) := continuous_pi fun k ↦ continuous_apply _
    have hp : Continuous (fun v : Fin (n + 1) → ℝ ↦ param (v 0)) := by unfold param; fun_prop
    exact ((a.continuousOn n j).comp ht.continuousOn
      fun v hv ↦ ((split_le v).mp hv).2).prodMk hp.continuousOn

private theorem cont_inv (n : ℕ) (i : cells a n) :
    ContinuousOn (cell a n i).symm (cell a n i).target := by
  match n, i with
  | n, .inl (b, j) =>
    exact (a.continuousOn_symm n j).comp continuous_fst.continuousOn fun _ hz ↦ hz.1
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    refine continuousOn_pi.mpr fun k ↦ ?_
    cases k using Fin.cases with
    | zero =>
      change ContinuousOn (fun z : X × I ↦ 2 * z.2.val - 1) _
      fun_prop
    | succ k =>
      change ContinuousOn (fun z : X × I ↦ (a.map n j).symm z.1 k) _
      exact (continuous_apply k).comp_continuousOn
        ((a.continuousOn_symm n j).comp continuous_fst.continuousOn fun _ hz ↦ hz.1)

private theorem mixed (n m : ℕ) (b : Bool) (i : a.cell n) (j : a.cell m) :
    Disjoint (ends a n b i '' ball 0 1) (slab a m j '' ball 0 1) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, _, rfl⟩ ⟨w, hw, he⟩
  have h : param (w 0) = endPt b := congrArg Prod.snd he
  cases b
  · exact (interior hw).1.ne' h
  · exact (interior hw).2.1.ne h

private theorem unique_cell {n m : ℕ} {i : a.cell n} {j : a.cell m}
    {v : Fin n → ℝ} {w : Fin m → ℝ} (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1)
    (he : a.map n i v = a.map m j w) : (⟨n, i⟩ : Σ k, a.cell k) = ⟨m, j⟩ := by
  by_contra h
  exact Set.disjoint_left.mp (a.pairwiseDisjoint' (mem_univ _) (mem_univ _) h)
    ⟨v, hv, he⟩ ⟨w, hw, rfl⟩

private theorem disj :
    (univ : Set (Σ n, cells a n)).PairwiseDisjoint
      (fun c ↦ cell a c.1 c.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  match n, i, m, j with
  | n, .inl (b, i), m, .inl (c, j) =>
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have h : endPt c = endPt b := congrArg Prod.snd he
    have heq : c = b := by cases b <;> cases c <;> simp_all [endPt]
    subst c
    have hc := unique_cell a (i := j) (j := i) hw hv (congrArg Prod.fst he)
    cases hc
    exact hne rfl
  | n, .inl (b, i), m + 1, .inr j => exact mixed a n m b i j
  | n + 1, .inr i, m, .inl (b, j) => exact (mixed a m n b j i).symm
  | n + 1, .inr i, m + 1, .inr j =>
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have hc := unique_cell a (i := j) (j := i) ((split_lt w).mp hw).2
      ((split_lt v).mp hv).2 (congrArg Prod.fst he)
    cases hc
    exact hne rfl
  | 0, .inr e, _, _ => nomatch e
  | _, _, 0, .inr e => nomatch e

private lemma closed_slab (n : ℕ) (i : a.cell n) {v : Fin n → ℝ}
    (hv : v ∈ closedBall 0 1) (t : I) :
    (a.map n i v, t) ∈ slab a n i '' closedBall 0 1 := by
  refine ⟨Fin.cons (2 * t.val - 1) v, ?_, ?_⟩
  · rw [split_le, Fin.cons_zero]
    exact ⟨abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩, hv⟩
  · change (_, param _) = _
    rw [Fin.cons_zero, param_val]
    rfl

private lemma front (n : ℕ) (i : cells a n) :
    MapsTo (cell a n i) (sphere 0 1)
      (⋃ (m < n) (j : cells a m), cell a m j '' closedBall 0 1) := by
  intro v hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | n, .inl (b, j) =>
    obtain ⟨_, hk⟩ := a.mapsTo' n j
    have h := hk hv
    simp only [mem_iUnion, exists_prop] at h
    obtain ⟨m, hm, k, _, w, hw, he⟩ := h
    exact ⟨m, hm, .inl (b, k), w, hw, Prod.ext he rfl⟩
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    obtain ⟨h₀, ht⟩ := (split_le v).mp (sphere_subset_closedBall hv)
    rcases h₀.eq_or_lt with h | h
    · obtain ⟨b, hb⟩ : ∃ b, param (v 0) = endPt b := by
        rcases (abs_eq zero_le_one).mp h with h | h
        · exact ⟨true, by rw [h]; norm_num [endPt, param, projIcc, Subtype.ext_iff]⟩
        · exact ⟨false, by rw [h]; norm_num [endPt, param, projIcc, Subtype.ext_iff]⟩
      exact ⟨n, by omega, .inl (b, j), tail v, ht, Prod.ext rfl hb.symm⟩
    · have hs : tail v ∈ sphere 0 1 := by
        rw [mem_sphere]
        refine le_antisymm ht (le_of_not_gt fun hlt ↦ ?_)
        exact (mem_sphere.mp hv).not_lt (mem_ball.mp ((split_lt v).mpr ⟨h, hlt⟩))
      obtain ⟨_, hk⟩ := a.mapsTo' n j
      have hk' := hk hs
      simp only [mem_iUnion, exists_prop] at hk'
      obtain ⟨m, hm, k, _, w, hw, he⟩ := hk'
      refine ⟨m + 1, by omega, .inr k, ?_⟩
      change (a.map n j (tail v), param (v 0)) ∈ slab a m k '' closedBall 0 1
      rw [← he]
      exact closed_slab a m k hw _

/-- One can mark any given vertices on the two ends of a prism. -/
theorem markedPair [T2Space X] [CompactSpace X] (u v : a.cell 0) :
    ∃ b : CWComplex (univ : Set (X × I)), ∃ i j, b.map 0 i 0 = (a.map 0 u 0, 0) ∧
      b.map 0 j 0 = (a.map 0 v 0, 1) := by
  let := a
  have fa : CWComplex.Finite (univ : Set X) := CWComplexes.cw_compact_finiteCells
  refine ⟨CWComplex.mkFinite univ (cells a) (cell a) ?_ ?_ ?_ (cont a) (cont_inv a)
    (disj a) (front a) ?_, .inl (false, u), .inl (true, v), rfl, rfl⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.1 fa.eventually_isEmpty_cell
    filter_upwards [eventually_ge_atTop (N + 1)] with n hn
    cases n with
    | zero => omega
    | succ n =>
      exact ⟨fun z ↦ z.elim (fun j ↦ (hN _ (by omega)).false j.2)
        (fun j ↦ (hN _ (by omega)).false j)⟩
  · intro n
    have : _root_.Finite (a.cell n) := fa.finite_cell n
    cases n with
    | zero => infer_instance
    | succ n =>
      have : _root_.Finite (a.cell n) := fa.finite_cell n
      infer_instance
  · intro n i
    match n, i with
    | n, .inl (_, _) => rfl
    | 0, .inr e => nomatch e
    | _ + 1, .inr _ => rfl
  · refine eq_univ_of_forall fun ⟨x, t⟩ ↦ ?_
    have h := mem_univ x
    rw [← a.union'] at h
    simp only [mem_iUnion] at h ⊢
    obtain ⟨n, i, v, hv, rfl⟩ := h
    exact ⟨n + 1, .inr i, closed_slab a n i hv t⟩

/-- The two ends of the prism contain copies of every vertex. -/
theorem marked [T2Space X] [CompactSpace X] (u : a.cell 0) :
    ∃ b : CWComplex (univ : Set (X × I)), ∃ i j, b.map 0 i 0 = (a.map 0 u 0, 0) ∧
      b.map 0 j 0 = (a.map 0 u 0, 1) :=
  markedPair a u u

end TopologyByExample.Wild.Prism

end

end _Consolidated_011
