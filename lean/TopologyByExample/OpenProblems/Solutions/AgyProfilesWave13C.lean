/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Locally path-connected and simply connected non-Hausdorff US spaces (`TBE-OP-7686`, `TBE-OP-9092`)

This module resolves two `Curated100` frontier problems on spaces with unique sequential limits
(`UniqueSequentialLimitsSpace`, US) in ZFC:

1. **`TBE-OP-7686` (`TwoApexStar`)**: a locally path-connected, non-Hausdorff US space.
   Take two apices `apex false`, `apex true`, a middle layer `mid r` (`r : ℝ`), and open unit
   intervals `arm b r t` (`t ∈ (0, 1)`) joining `apex b` to `mid r`. Open neighbourhoods of
   `apex b` omit at most countably many `mid r` and full `b`-arms, while meeting every `b`-arm in
   some initial segment `(0, δ)`. Any two neighbourhoods of `apex false` and `apex true` intersect
   at some `mid r` (so `¬T2Space`), yet any sequence touches only countably many `r : ℝ`, allowing
   open neighbourhoods of `apex false` and `apex true` that are disjoint on the sequence's range
   (giving `UniqueSequentialLimitsSpace`). Local path-connectedness holds via explicit star-shaped
   path-connected open neighbourhoods around every point.

2. **`TBE-OP-9092` (`DoubledOmegaOneCone`)**: a simply connected, non-KC US space.
   Double the top point of `ω₁ + 1` to obtain `DoubledOmegaOne := Iio ω₁ ⊕ Bool` with the standard
   order topology on `Iio ω₁` and co-bounded tail neighbourhoods at both top points `inr false`,
   `inr true`. Since `ω₁` has uncountable cofinality, no sequence in `Iio ω₁` converges to either
   top point, giving `UniqueSequentialLimitsSpace`. Taking the topological cone
   `Cone DoubledOmegaOne = (DoubledOmegaOne × I) / (DoubledOmegaOne × {0})` yields a contractible
   (hence `SimplyConnectedSpace`) space that preserves `UniqueSequentialLimitsSpace` via its
   continuous height map to `I` and horizontal projection away from the apex, while the top slice
   of `Iio ω₁ ∪ {inr false}` is compact (continuous image of `Iic ω₁`) yet not closed (having
   `(inr true, 1)` in its closure), giving `¬KCSpace`.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesWave13C

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ## Part 1: `TwoApexStar` (`TBE-OP-7686`) -/

section TwoApexStar

/-- Points of `TwoApexStar`: two apices `apex b`, middle points `mid r`, and open-interval arms
`arm b r t` (`t ∈ (0, 1)`) joining `apex b` at `0` to `mid r` at `1`. -/
inductive TwoApexStar : Type
  | apex (b : Bool)
  | mid (r : ℝ)
  | arm (b : Bool) (r : ℝ) (t : Ioo (0 : ℝ) 1)

namespace TwoApexStar

/-- Topology on `TwoApexStar`: open on each arm, star-neighbourhoods at `mid r`, and cocountable
full-arm + initial-segment neighbourhoods at `apex b`. -/
@[instance_reducible]
def instTop : TopologicalSpace TwoApexStar where
  IsOpen U :=
    (∀ b r, IsOpen {t : Ioo (0 : ℝ) 1 | arm b r t ∈ U}) ∧
    (∀ r, mid r ∈ U → ∃ δ : ℝ, 0 < δ ∧
      ∀ b (t : Ioo (0 : ℝ) 1), 1 - δ < (t : ℝ) → arm b r t ∈ U) ∧
    (∀ b, apex b ∈ U →
      {r : ℝ | mid r ∉ U}.Countable ∧
      {r : ℝ | ∃ t : Ioo (0 : ℝ) 1, arm b r t ∉ U}.Countable ∧
      ∀ r, ∃ δ : ℝ, 0 < δ ∧ ∀ t : Ioo (0 : ℝ) 1, (t : ℝ) < δ → arm b r t ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ _ ↦ ⟨1 / 2, by norm_num, fun _ _ _ ↦ trivial⟩,
    fun _ _ ↦ ⟨by simp, by simp, fun _ ↦ ⟨1 / 2, by norm_num, fun _ _ ↦ trivial⟩⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun b r ↦ (hU.1 b r).inter (hV.1 b r), fun r hr ↦ ?_, fun b hb ↦ ?_⟩
    · obtain ⟨δ₁, hδ₁, h1⟩ := hU.2.1 r hr.1
      obtain ⟨δ₂, hδ₂, h2⟩ := hV.2.1 r hr.2
      exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun b t ht ↦
        ⟨h1 b t (by linarith [min_le_left δ₁ δ₂]), h2 b t (by linarith [min_le_right δ₁ δ₂])⟩⟩
    · obtain ⟨hUm, hUa, hUδ⟩ := hU.2.2 b hb.1
      obtain ⟨hVm, hVa, hVδ⟩ := hV.2.2 b hb.2
      refine ⟨(hUm.union hVm).mono (fun r hr ↦ by
        change mid r ∈ U ∧ mid r ∈ V → False at hr
        by_contra h
        rw [mem_union, not_or] at h
        exact hr ⟨by tauto, by tauto⟩),
        (hUa.union hVa).mono (fun r ⟨t, ht⟩ ↦ by
          by_contra h
          rw [mem_union, not_or] at h
          exact ht ⟨by by_contra hn; exact h.1 ⟨t, hn⟩, by by_contra hn; exact h.2 ⟨t, hn⟩⟩),
        fun r ↦ ?_⟩
      obtain ⟨δ₁, hδ₁, h1⟩ := hUδ r
      obtain ⟨δ₂, hδ₂, h2⟩ := hVδ r
      exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun t ht ↦
        ⟨h1 t (lt_of_lt_of_le ht (min_le_left _ _)),
         h2 t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun b r ↦ ?_, fun r hr ↦ ?_, fun b hb ↦ ?_⟩
    · have heq : {t : Ioo (0 : ℝ) 1 | arm b r t ∈ ⋃₀ S} =
          ⋃ U ∈ S, {t : Ioo (0 : ℝ) 1 | arm b r t ∈ U} := by
        ext t; simp
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1 b r
    · rcases mem_sUnion.mp hr with ⟨U, hUS, hrU⟩
      obtain ⟨δ, hδ, h1⟩ := (hS U hUS).2.1 r hrU
      exact ⟨δ, hδ, fun b t ht ↦ mem_sUnion.mpr ⟨U, hUS, h1 b t ht⟩⟩
    · rcases mem_sUnion.mp hb with ⟨U, hUS, hbU⟩
      obtain ⟨hUm, hUa, hUδ⟩ := (hS U hUS).2.2 b hbU
      refine ⟨hUm.mono (fun r hr ↦ by
          change mid r ∉ ⋃₀ S at hr
          exact fun hmem ↦ hr (mem_sUnion.mpr ⟨U, hUS, hmem⟩)),
        hUa.mono (fun r hr ↦ by
          rcases hr with ⟨t, ht⟩
          exact ⟨t, fun hmem ↦ ht (mem_sUnion.mpr ⟨U, hUS, hmem⟩)⟩),
        fun r ↦ ?_⟩
      obtain ⟨δ, hδ, h1⟩ := hUδ r
      exact ⟨δ, hδ, fun t ht ↦ mem_sUnion.mpr ⟨U, hUS, h1 t ht⟩⟩

attribute [local instance] instTop

/-- The radial ray `I → TwoApexStar` from `apex b` (at `0`) to `mid r` (at `1`) along `arm b r`. -/
noncomputable def ray (b : Bool) (r : ℝ) (s : I) : TwoApexStar :=
  if h0 : (s : ℝ) = 0 then apex b
  else if h1 : (s : ℝ) = 1 then mid r
  else arm b r ⟨s, lt_of_le_of_ne s.prop.1 (Ne.symm h0), lt_of_le_of_ne s.prop.2 h1⟩

lemma ray_zero (b : Bool) (r : ℝ) : ray b r 0 = apex b := by
  simp [ray]

lemma ray_one (b : Bool) (r : ℝ) : ray b r 1 = mid r := by
  simp [ray]

lemma ray_of_mem_Ioo (b : Bool) (r : ℝ) (t : Ioo (0 : ℝ) 1) :
    ray b r ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩ = arm b r t := by
  have h0 : t.val ≠ 0 := ne_of_gt t.prop.1
  have h1 : t.val ≠ 1 := ne_of_lt t.prop.2
  simp [ray, h0, h1]

lemma continuous_ray (b : Bool) (r : ℝ) : Continuous (ray b r) := by
  rw [continuous_iff_continuousAt]
  intro s
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hsU
  by_cases h0 : (s : ℝ) = 0
  · have hEq : ray b r s = apex b := by simp [ray, h0]
    rw [hEq] at hsU
    obtain ⟨_, _, hδall⟩ := hUo.2.2 b hsU
    obtain ⟨δ, hδ, hδU⟩ := hδall r
    refine Filter.mem_of_superset
      (((isOpen_Iio (a := min δ 1)).preimage continuous_subtypeVal).mem_nhds
        (show (s : ℝ) < min δ 1 by rw [h0]; exact lt_min hδ zero_lt_one)) ?_
    intro t ht
    have htlt : (t : ℝ) < min δ 1 := ht
    by_cases ht0 : (t : ℝ) = 0
    · simp only [mem_preimage, ray, ht0, ↓reduceDIte]
      exact hsU
    · have ht1 : (t : ℝ) ≠ 1 := ne_of_lt (lt_of_lt_of_le htlt (min_le_right _ _))
      simp only [mem_preimage, ray, ht0, ht1, ↓reduceDIte]
      exact hδU _ (lt_of_lt_of_le htlt (min_le_left _ _))
  · by_cases h1 : (s : ℝ) = 1
    · have hEq : ray b r s = mid r := by simp [ray, h1]
      rw [hEq] at hsU
      obtain ⟨δ, hδ, hδU⟩ := hUo.2.1 r hsU
      refine Filter.mem_of_superset
        (((isOpen_Ioi (a := max (1 - δ) 0)).preimage continuous_subtypeVal).mem_nhds
          (show max (1 - δ) 0 < (s : ℝ) by rw [h1]; exact max_lt (by linarith) zero_lt_one)) ?_
      intro t ht
      have htgt : max (1 - δ) 0 < (t : ℝ) := ht
      have ht0 : (t : ℝ) ≠ 0 := ne_of_gt (lt_of_le_of_lt (le_max_right _ _) htgt)
      by_cases ht1 : (t : ℝ) = 1
      · have hEq' : ray b r t = mid r := by simp [ray, ht1]
        change ray b r t ∈ U
        rw [hEq']
        exact hsU
      · have htIoo : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
          ⟨lt_of_le_of_ne t.prop.1 (Ne.symm ht0), lt_of_le_of_ne t.prop.2 ht1⟩
        have hEq' : ray b r t = arm b r ⟨t, htIoo⟩ := by simp [ray, ht0, ht1]
        change ray b r t ∈ U
        rw [hEq']
        exact hδU b _ (lt_of_le_of_lt (le_max_left _ _) htgt)
    · have hsIoo : (s : ℝ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨lt_of_le_of_ne s.prop.1 (Ne.symm h0), lt_of_le_of_ne s.prop.2 h1⟩
      have hEq : ray b r s = arm b r ⟨s, hsIoo⟩ := by simp [ray, h0, h1]
      rw [hEq] at hsU
      have hopen : IsOpen {t : Ioo (0 : ℝ) 1 | arm b r t ∈ U} := hUo.1 b r
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hopen
      have hsW : (s : ℝ) ∈ W := by
        have : (⟨s, hsIoo⟩ : Ioo (0 : ℝ) 1) ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := by
          rw [hWeq]; exact hsU
        exact this
      let V : Set I := (Subtype.val : I → ℝ) ⁻¹' (W ∩ Ioo (0 : ℝ) 1)
      have hVo : IsOpen V := (hWo.inter isOpen_Ioo).preimage continuous_subtypeVal
      refine Filter.mem_of_superset (hVo.mem_nhds ⟨hsW, hsIoo⟩) ?_
      intro t ⟨htW, ht0, ht1⟩
      have ht0' : (t : ℝ) ≠ 0 := ne_of_gt ht0
      have ht1' : (t : ℝ) ≠ 1 := ne_of_lt ht1
      simp only [mem_preimage, ray, ht0', ht1', ↓reduceDIte]
      have : (⟨t, ht0, ht1⟩ : Ioo (0 : ℝ) 1) ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := htW
      rwa [hWeq] at this

/-- Restricting a continuous path `γ : Path x y` to stay inside an open set `V` gives `JoinedIn`. -/
private lemma joinedIn_of_ray_segment (b : Bool) (r : ℝ) {V : Set TwoApexStar}
    {s₁ s₂ : I} (hseg : ∀ s : I, s ∈ uIcc s₁ s₂ → ray b r s ∈ V) :
    JoinedIn V (ray b r s₁) (ray b r s₂) := by
  let f : I → I := fun u ↦
    ⟨(1 - (u : ℝ)) * (s₁ : ℝ) + (u : ℝ) * (s₂ : ℝ),
      ⟨by nlinarith [u.prop.1, u.prop.2, s₁.prop.1, s₂.prop.1],
       by nlinarith [u.prop.1, u.prop.2, s₁.prop.2, s₂.prop.2]⟩⟩
  have hf_cont : Continuous f :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  have hf_mem : ∀ u : I, f u ∈ uIcc s₁ s₂ := fun u ↦ by
    change min s₁ s₂ ≤ f u ∧ f u ≤ max s₁ s₂
    constructor
    · change (min s₁ s₂ : ℝ) ≤ (1 - (u : ℝ)) * (s₁ : ℝ) + (u : ℝ) * (s₂ : ℝ)
      have hmin1 : (min s₁ s₂ : ℝ) ≤ (s₁ : ℝ) := min_le_left s₁ s₂
      have hmin2 : (min s₁ s₂ : ℝ) ≤ (s₂ : ℝ) := min_le_right s₁ s₂
      nlinarith [u.prop.1, u.prop.2]
    · change (1 - (u : ℝ)) * (s₁ : ℝ) + (u : ℝ) * (s₂ : ℝ) ≤ (max s₁ s₂ : ℝ)
      have hmax1 : (s₁ : ℝ) ≤ (max s₁ s₂ : ℝ) := le_max_left s₁ s₂
      have hmax2 : (s₂ : ℝ) ≤ (max s₁ s₂ : ℝ) := le_max_right s₁ s₂
      nlinarith [u.prop.1, u.prop.2]
  refine ⟨{
    toFun := fun u ↦ ray b r (f u)
    continuous_toFun := (continuous_ray b r).comp hf_cont
    source' := by
      have : f 0 = s₁ := Subtype.ext (by simp [f])
      rw [this]
    target' := by
      have : f 1 = s₂ := Subtype.ext (by simp [f])
      rw [this] }, fun u ↦ hseg (f u) (hf_mem u)⟩

/-- `TwoApexStar` is not Hausdorff: every pair of open neighbourhoods of `apex false` and
`apex true` meets at some `mid r`. -/
lemma not_t2Space : ¬T2Space TwoApexStar := by
  intro hT2
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ := t2_separation (show apex false ≠ apex true by simp)
  have hUm : {r : ℝ | mid r ∉ U}.Countable := (hUo.2.2 false h0U).1
  have hVm : {r : ℝ | mid r ∉ V}.Countable := (hVo.2.2 true h1V).1
  have hcnt : ({r : ℝ | mid r ∉ U} ∪ {r : ℝ | mid r ∉ V}).Countable := hUm.union hVm
  have hne : ({r : ℝ | mid r ∉ U} ∪ {r : ℝ | mid r ∉ V}) ≠ univ := fun h ↦
    Cardinal.not_countable_real (h ▸ hcnt)
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ {r : ℝ | mid r ∉ U} ∪ {r : ℝ | mid r ∉ V} := by
    by_contra hall
    push Not at hall
    exact hne (eq_univ_iff_forall.mpr hall)
  rw [mem_union, not_or] at hr
  exact Set.disjoint_left.mp hdisj (not_not.mp hr.1) (not_not.mp hr.2)

/-- Open neighbourhood of `apex b` excluding all `mid r` and full arms for `r ∈ C`, with collar
width `δ` on the remaining arms. -/
def apexNbhd (b : Bool) (C : Set ℝ) (δ : ℝ) : Set TwoApexStar :=
  {x | match x with
    | apex b' => b' = b
    | mid r => r ∉ C
    | arm b' r t => (b' = b ∧ (r ∉ C ∨ (t : ℝ) < δ)) ∨ (b' = !b ∧ r ∉ C ∧ 1 - δ < (t : ℝ))}

lemma isOpen_apexNbhd (b : Bool) {C : Set ℝ} (hC : C.Countable) {δ : ℝ} (hδ : 0 < δ) :
    IsOpen (apexNbhd b C δ) := by
  refine ⟨fun b' r ↦ ?_, fun r hr ↦ ?_, fun b' hb' ↦ ?_⟩
  · by_cases hbb : b' = b
    · subst hbb
      by_cases hrC : r ∈ C
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b' C δ} =
            (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Iio δ := by
          ext t; simp [apexNbhd, hrC]
        rw [heq]
        exact isOpen_Iio.preimage continuous_subtypeVal
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b' C δ} = univ := by
          ext t; simp [apexNbhd, hrC]
        rw [heq]
        exact isOpen_univ
    · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
      by_cases hrC : r ∈ C
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b C δ} = ∅ := by
          ext t; simp [apexNbhd, hbb, hrC]
        rw [heq]
        exact isOpen_empty
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b C δ} =
            (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioi (1 - δ) := by
          ext t; simp [apexNbhd, hbn, hrC]
        rw [heq]
        exact isOpen_Ioi.preimage continuous_subtypeVal
  · change r ∉ C at hr
    refine ⟨δ, hδ, fun b' t ht ↦ ?_⟩
    by_cases hbb : b' = b
    · exact Or.inl ⟨hbb, Or.inl hr⟩
    · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
      exact Or.inr ⟨hbn, hr, ht⟩
  · change b' = b at hb'
    subst hb'
    refine ⟨hC.mono (fun r hr ↦ not_not.mp hr),
      hC.mono (fun r ⟨t, ht⟩ ↦ by
        by_contra hrC
        exact ht (Or.inl ⟨rfl, Or.inl hrC⟩)),
      fun r ↦ ⟨δ, hδ, fun t ht ↦ Or.inl ⟨rfl, Or.inr ht⟩⟩⟩

/-- Open neighbourhood of `mid r` of radius `δ`. -/
def midNbhd (r : ℝ) (δ : ℝ) : Set TwoApexStar :=
  {x | match x with
    | apex _ => False
    | mid r' => r' = r
    | arm _ r' t => r' = r ∧ 1 - δ < (t : ℝ)}

lemma isOpen_midNbhd (r : ℝ) {δ : ℝ} (hδ : 0 < δ) : IsOpen (midNbhd r δ) := by
  refine ⟨fun b r' ↦ ?_, fun r' hr' ↦ ?_, fun _ hb ↦ hb.elim⟩
  · by_cases hrr : r' = r
    · subst hrr
      have heq : {t : Ioo (0 : ℝ) 1 | arm b r' t ∈ midNbhd r' δ} =
          (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioi (1 - δ) := by
        ext t; simp [midNbhd]
      rw [heq]
      exact isOpen_Ioi.preimage continuous_subtypeVal
    · have heq : {t : Ioo (0 : ℝ) 1 | arm b r' t ∈ midNbhd r δ} = ∅ := by
        ext t; simp [midNbhd, hrr]
      rw [heq]
      exact isOpen_empty
  · change r' = r at hr'
    subst hr'
    exact ⟨δ, hδ, fun _ _ ht ↦ ⟨rfl, ht⟩⟩

/-- Open interval neighbourhood of `arm b r t` inside `arm b r`. -/
def armNbhd (b : Bool) (r : ℝ) (a c : ℝ) : Set TwoApexStar :=
  {x | match x with
    | arm b' r' t => b' = b ∧ r' = r ∧ a < (t : ℝ) ∧ (t : ℝ) < c
    | _ => False}

lemma isOpen_armNbhd (b : Bool) (r a c : ℝ) : IsOpen (armNbhd b r a c) := by
  refine ⟨fun b' r' ↦ ?_, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩
  by_cases h : b' = b ∧ r' = r
  · rcases h with ⟨rfl, rfl⟩
    have heq : {t : Ioo (0 : ℝ) 1 | arm b' r' t ∈ armNbhd b' r' a c} =
        (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioo a c := by
      ext t; simp [armNbhd]
    rw [heq]
    exact isOpen_Ioo.preimage continuous_subtypeVal
  · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r' t ∈ armNbhd b r a c} = ∅ := by
      ext t
      simp only [mem_ofPred_eq, armNbhd, mem_empty_iff_false, iff_false]
      rintro ⟨hb, hr, -⟩
      exact h ⟨hb, hr⟩
    rw [heq]
    exact isOpen_empty

/-- `TwoApexStar` has unique sequential limits (`US`). -/
lemma uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace TwoApexStar := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hne
  -- Helper: if `a` and `b` have disjoint open neighbourhoods, we get an immediate contradiction.
  have hsep : ∀ U V : Set TwoApexStar, IsOpen U → IsOpen V → a ∈ U → b ∈ V →
      Disjoint U V → False := fun U V hUo hVo haU hbV hdisj ↦ by
    have h1 : ∀ᶠ n in atTop, u n ∈ U := ha (hUo.mem_nhds haU)
    have h2 : ∀ᶠ n in atTop, u n ∈ V := hb (hVo.mem_nhds hbV)
    obtain ⟨n, hnU, hnV⟩ := (h1.and h2).exists
    exact Set.disjoint_left.mp hdisj hnU hnV
  cases a with
  | apex b₁ =>
    cases b with
    | apex b₂ =>
      have hbb : b₁ ≠ b₂ := fun h ↦ hne (congrArg apex h)
      have hb₂ : b₂ = !b₁ := by cases b₁ <;> cases b₂ <;> simp_all
      subst hb₂
      let coord : TwoApexStar → ℝ
        | apex _ => 0
        | mid r => r
        | arm _ r _ => r
      let C : Set ℝ := range (coord ∘ u)
      have hC : C.Countable := countable_range _
      have hev1 : ∀ᶠ n in atTop, u n ∈ apexNbhd b₁ C (1 / 2) :=
        ha ((isOpen_apexNbhd b₁ hC (by norm_num)).mem_nhds rfl)
      have hev2 : ∀ᶠ n in atTop, u n ∈ apexNbhd (!b₁) C (1 / 2) :=
        hb ((isOpen_apexNbhd (!b₁) hC (by norm_num)).mem_nhds rfl)
      obtain ⟨n, h1, h2⟩ := (hev1.and hev2).exists
      cases hu : u n with
      | apex b' =>
        rw [hu] at h1 h2
        change b' = b₁ at h1
        change b' = !b₁ at h2
        exact hbb (h1.symm.trans h2)
      | mid r =>
        rw [hu] at h1
        exact h1 ⟨n, by simp [coord, hu]⟩
      | arm b' r t =>
        have hrC : r ∈ C := ⟨n, by simp [coord, hu]⟩
        rw [hu] at h1 h2
        rcases h1 with ⟨hb'1, hrn | _⟩ | ⟨_, hrn, _⟩
        · exact hrn hrC
        · rcases h2 with ⟨hb'2, hrn | _⟩ | ⟨_, hrn, _⟩
          · exact hrn hrC
          · exact hbb (hb'1.symm.trans hb'2)
          · exact hrn hrC
        · exact hrn hrC
    | mid r =>
      refine hsep (apexNbhd b₁ {r} (1 / 4)) (midNbhd r (1 / 4))
        (isOpen_apexNbhd b₁ (countable_singleton r) (by norm_num))
        (isOpen_midNbhd r (by norm_num)) rfl rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx2
      | mid r' => exact hx1 hx2
      | arm b' r' t =>
        rcases hx2 with ⟨rfl, ht⟩
        rcases hx1 with ⟨_, hrn | ht'⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · linarith
        · exact hrn rfl
    | arm b₂ r t =>
      let δ : ℝ := min ((t : ℝ) / 2) ((1 - (t : ℝ)) / 2)
      have hδ : 0 < δ := lt_min (half_pos t.prop.1) (half_pos (by linarith [t.prop.2]))
      refine hsep (apexNbhd b₁ {r} δ) (armNbhd b₂ r ((t : ℝ) - δ) ((t : ℝ) + δ))
        (isOpen_apexNbhd b₁ (countable_singleton r) hδ) (isOpen_armNbhd b₂ r _ _) rfl
        ⟨rfl, rfl, by linarith, by linarith⟩ ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx2
      | mid _ => exact hx2
      | arm b' r' s =>
        rcases hx2 with ⟨rfl, rfl, hs1, _⟩
        rcases hx1 with ⟨_, hrn | hs2⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · have hle : δ ≤ (t : ℝ) / 2 := min_le_left _ _
          linarith
        · exact hrn rfl
  | mid r₁ =>
    cases b with
    | apex b₂ =>
      refine hsep (midNbhd r₁ (1 / 4)) (apexNbhd b₂ {r₁} (1 / 4))
        (isOpen_midNbhd r₁ (by norm_num))
        (isOpen_apexNbhd b₂ (countable_singleton r₁) (by norm_num)) rfl rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid r' => exact hx2 hx1
      | arm b' r' t =>
        rcases hx1 with ⟨rfl, ht⟩
        rcases hx2 with ⟨_, hrn | ht'⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · linarith
        · exact hrn rfl
    | mid r₂ =>
      have hrr : r₁ ≠ r₂ := fun h ↦ hne (congrArg mid h)
      refine hsep (midNbhd r₁ (1 / 4)) (midNbhd r₂ (1 / 4))
        (isOpen_midNbhd r₁ (by norm_num)) (isOpen_midNbhd r₂ (by norm_num)) rfl rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid r' => exact hrr (hx1.symm.trans hx2)
      | arm _ r' _ => exact hrr (hx1.1.symm.trans hx2.1)
    | arm b₂ r₂ t =>
      let δ : ℝ := (1 - (t : ℝ)) / 2
      have hδ : 0 < δ := half_pos (by linarith [t.prop.2])
      refine hsep (midNbhd r₁ δ) (armNbhd b₂ r₂ 0 ((t : ℝ) + δ))
        (isOpen_midNbhd r₁ hδ) (isOpen_armNbhd b₂ r₂ _ _) rfl
        ⟨rfl, rfl, t.prop.1, by linarith⟩ ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid _ => exact hx2
      | arm _ _ s =>
        have h1 : 1 - δ < (s : ℝ) := hx1.2
        have h2 : (s : ℝ) < (t : ℝ) + δ := hx2.2.2.2
        dsimp [δ] at h1 h2
        linarith
  | arm b₁ r₁ t₁ =>
    cases b with
    | apex b₂ =>
      let δ : ℝ := min ((t₁ : ℝ) / 2) ((1 - (t₁ : ℝ)) / 2)
      have hδ : 0 < δ := lt_min (half_pos t₁.prop.1) (half_pos (by linarith [t₁.prop.2]))
      refine hsep (armNbhd b₁ r₁ ((t₁ : ℝ) - δ) ((t₁ : ℝ) + δ)) (apexNbhd b₂ {r₁} δ)
        (isOpen_armNbhd b₁ r₁ _ _) (isOpen_apexNbhd b₂ (countable_singleton r₁) hδ)
        ⟨rfl, rfl, by linarith, by linarith⟩ rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid _ => exact hx1
      | arm b' r' s =>
        rcases hx1 with ⟨rfl, rfl, hs1, _⟩
        rcases hx2 with ⟨_, hrn | hs2⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · have hle : δ ≤ (t₁ : ℝ) / 2 := min_le_left _ _
          linarith
        · exact hrn rfl
    | mid r₂ =>
      let δ : ℝ := (1 - (t₁ : ℝ)) / 2
      have hδ : 0 < δ := half_pos (by linarith [t₁.prop.2])
      refine hsep (armNbhd b₁ r₁ 0 ((t₁ : ℝ) + δ)) (midNbhd r₂ δ)
        (isOpen_armNbhd b₁ r₁ _ _) (isOpen_midNbhd r₂ hδ)
        ⟨rfl, rfl, t₁.prop.1, by linarith⟩ rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx2
      | mid _ => exact hx1
      | arm _ _ s =>
        have h1 : (s : ℝ) < (t₁ : ℝ) + δ := hx1.2.2.2
        have h2 : 1 - δ < (s : ℝ) := hx2.2
        dsimp [δ] at h1 h2
        linarith
    | arm b₂ r₂ t₂ =>
      by_cases hbr : b₁ = b₂ ∧ r₁ = r₂
      · rcases hbr with ⟨rfl, rfl⟩
        have htt : (t₁ : ℝ) ≠ (t₂ : ℝ) := fun h ↦ hne (congrArg (arm b₁ r₁) (Subtype.ext h))
        let δ : ℝ := |(t₁ : ℝ) - (t₂ : ℝ)| / 2
        have hδ : 0 < δ := half_pos (abs_pos.mpr (sub_ne_zero.mpr htt))
        refine hsep (armNbhd b₁ r₁ ((t₁ : ℝ) - δ) ((t₁ : ℝ) + δ))
          (armNbhd b₁ r₁ ((t₂ : ℝ) - δ) ((t₂ : ℝ) + δ))
          (isOpen_armNbhd b₁ r₁ _ _) (isOpen_armNbhd b₁ r₁ _ _)
          ⟨rfl, rfl, by linarith, by linarith⟩ ⟨rfl, rfl, by linarith, by linarith⟩ ?_
        rw [Set.disjoint_left]
        rintro x hx1 hx2
        cases x with
        | apex _ => exact hx1
        | mid _ => exact hx1
        | arm _ _ s =>
          have hlt : |(t₁ : ℝ) - (t₂ : ℝ)| < 2 * δ := by
            rw [abs_lt]
            constructor <;> linarith [hx1.2.2.1, hx1.2.2.2, hx2.2.2.1, hx2.2.2.2]
          dsimp [δ] at hlt
          linarith
      · refine hsep (armNbhd b₁ r₁ 0 1) (armNbhd b₂ r₂ 0 1)
          (isOpen_armNbhd b₁ r₁ 0 1) (isOpen_armNbhd b₂ r₂ 0 1)
          ⟨rfl, rfl, t₁.prop.1, t₁.prop.2⟩ ⟨rfl, rfl, t₂.prop.1, t₂.prop.2⟩ ?_
        rw [Set.disjoint_left]
        rintro x hx1 hx2
        cases x with
        | apex _ => exact hx1
        | mid _ => exact hx1
        | arm _ _ _ => exact hbr ⟨hx1.1.symm.trans hx2.1, hx1.2.1.symm.trans hx2.2.1⟩

/-- Open path-connected neighbourhood inside `U` around `arm b r t` or `mid r`. -/
private lemma exists_open_pathConnected_nhds_nonApex (x : TwoApexStar) {U : Set TwoApexStar}
    (hUo : IsOpen U) (hxU : x ∈ U) (hn : ∀ b, x ≠ apex b) :
    ∃ V : Set TwoApexStar, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsPathConnected V := by
  cases x with
  | arm b r t =>
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp (hUo.1 b r)
    have htW : (t : ℝ) ∈ W := by
      have : t ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := by rw [hWeq]; exact hxU
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hWo.inter isOpen_Ioo) (t : ℝ) ⟨htW, t.prop⟩
    let V : Set TwoApexStar := armNbhd b r ((t : ℝ) - ε) ((t : ℝ) + ε)
    refine ⟨V, isOpen_armNbhd b r _ _, ⟨rfl, rfl, by linarith, by linarith⟩, ?_, ?_⟩
    · rintro y hy
      cases y with
      | apex _ => exact hy.elim
      | mid _ => exact hy.elim
      | arm b' r' s =>
        rcases hy with ⟨rfl, rfl, hs1, hs2⟩
        have hsW : (s : ℝ) ∈ W := (hball (by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          constructor <;> linarith)).1
        have : s ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := hsW
        rwa [hWeq] at this
    · refine ⟨arm b r t, ⟨rfl, rfl, by linarith, by linarith⟩, fun y hy ↦ ?_⟩
      cases y with
      | apex _ => exact hy.elim
      | mid _ => exact hy.elim
      | arm b' r' s =>
        rcases hy with ⟨rfl, rfl, hs1, hs2⟩
        have hjoin := joinedIn_of_ray_segment b' r' (V := V)
          (s₁ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩)
          (s₂ := ⟨s.val, le_of_lt s.prop.1, le_of_lt s.prop.2⟩) ?_
        · rwa [ray_of_mem_Ioo, ray_of_mem_Ioo] at hjoin
        · intro u ⟨hu1, hu2⟩
          have hu_lo : min (t : ℝ) (s : ℝ) ≤ (u : ℝ) := hu1
          have hu_hi : (u : ℝ) ≤ max (t : ℝ) (s : ℝ) := hu2
          have hu_pos : 0 < (u : ℝ) := lt_of_lt_of_le (lt_min t.prop.1 s.prop.1) hu_lo
          have hu_lt1 : (u : ℝ) < 1 := lt_of_le_of_lt hu_hi (max_lt t.prop.2 s.prop.2)
          have hray := ray_of_mem_Ioo b' r' ⟨u.val, hu_pos, hu_lt1⟩
          change ray b' r' u ∈ V
          have : (⟨(⟨u.val, hu_pos, hu_lt1⟩ : Ioo (0 : ℝ) 1).val,
              le_of_lt hu_pos, le_of_lt hu_lt1⟩ : I) = u := Subtype.ext rfl
          rw [← this, hray]
          exact ⟨rfl, rfl, lt_of_lt_of_le (lt_min (by linarith) hs1) hu_lo,
            lt_of_le_of_lt hu_hi (max_lt (by linarith) hs2)⟩
  | mid r =>
    obtain ⟨δ, hδ, hδU⟩ := hUo.2.1 r hxU
    let δ' : ℝ := min δ (1 / 2)
    have hδ' : 0 < δ' := lt_min hδ (by norm_num)
    let V : Set TwoApexStar := midNbhd r δ'
    refine ⟨V, isOpen_midNbhd r hδ', rfl, ?_, ?_⟩
    · rintro y hy
      cases y with
      | apex _ => exact hy.elim
      | mid r' =>
        change r' = r at hy
        exact hy ▸ hxU
      | arm b r' t =>
        rcases hy with ⟨rfl, ht⟩
        exact hδU b t (by linarith [min_le_left δ (1 / 2)])
    · refine ⟨mid r, rfl, fun y hy ↦ ?_⟩
      cases y with
      | apex _ => exact hy.elim
      | mid r' =>
        change r' = r at hy
        rw [hy]
        exact JoinedIn.refl rfl
      | arm b r' t =>
        rcases hy with ⟨rfl, ht⟩
        have hjoin := joinedIn_of_ray_segment b r' (V := V) (s₁ := 1)
          (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) ?_
        · rwa [ray_one, ray_of_mem_Ioo] at hjoin
        · intro u ⟨hu1, hu2⟩
          have hu_lo : (t : ℝ) ≤ (u : ℝ) := by
            have : min (1 : ℝ) (t : ℝ) ≤ (u : ℝ) := hu1
            rwa [min_eq_right (le_of_lt t.prop.2)] at this
          by_cases hu1eq : (u : ℝ) = 1
          · have : u = 1 := Subtype.ext hu1eq
            rw [this, ray_one]; rfl
          · have hu_pos : 0 < (u : ℝ) := lt_of_lt_of_le t.prop.1 hu_lo
            have hu_lt1 : (u : ℝ) < 1 := lt_of_le_of_ne u.prop.2 hu1eq
            have hray := ray_of_mem_Ioo b r' ⟨u.val, hu_pos, hu_lt1⟩
            have : (⟨(⟨u.val, hu_pos, hu_lt1⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt hu_pos, le_of_lt hu_lt1⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact ⟨rfl, lt_of_lt_of_le ht hu_lo⟩
  | apex b => exact absurd rfl (hn b)

/-- Open path-connected neighbourhood inside `U` around `apex b`. -/
private lemma exists_open_pathConnected_nhds_apex (b : Bool) {U : Set TwoApexStar}
    (hUo : IsOpen U) (hxU : apex b ∈ U) :
    ∃ V : Set TwoApexStar, IsOpen V ∧ apex b ∈ V ∧ V ⊆ U ∧ IsPathConnected V := by
    obtain ⟨hUm, hUa, hUδ⟩ := hUo.2.2 b hxU
    let C : Set ℝ := {r : ℝ | mid r ∉ U} ∪ {r : ℝ | ∃ t : Ioo (0 : ℝ) 1, arm b r t ∉ U}
    have hC : C.Countable := hUm.union hUa
    choose δ hδpos hδU using hUδ
    have hη_ex : ∀ r : ℝ, ∃ η : ℝ, 0 < η ∧
        (r ∉ C → ∀ t : Ioo (0 : ℝ) 1, 1 - η < (t : ℝ) → arm (!b) r t ∈ U) := fun r ↦ by
      by_cases hrC : r ∈ C
      · exact ⟨1 / 2, by norm_num, fun h ↦ (h hrC).elim⟩
      · have hmidU : mid r ∈ U := by
          by_contra hm; exact hrC (Or.inl hm)
        obtain ⟨η, hη, hηU⟩ := hUo.2.1 r hmidU
        exact ⟨η, hη, fun _ t ht ↦ hηU (!b) t ht⟩
    choose η hηpos hηU using hη_ex
    let V : Set TwoApexStar :=
      {y | match y with
        | apex b' => b' = b
        | mid r => r ∉ C
        | arm b' r t =>
          (b' = b ∧ (r ∉ C ∨ (t : ℝ) < δ r)) ∨ (b' = !b ∧ r ∉ C ∧ 1 - η r < (t : ℝ))}
    have hVo : IsOpen V := by
      refine ⟨fun b' r ↦ ?_, fun r hr ↦ ?_, fun b' hb' ↦ ?_⟩
      · by_cases hbb : b' = b
        · subst hbb
          by_cases hrC : r ∈ C
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} =
                (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Iio (δ r) := by
              ext t; simp [V, hrC]
            rw [heq]; exact isOpen_Iio.preimage continuous_subtypeVal
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} = univ := by
              ext t; simp [V, hrC]
            rw [heq]; exact isOpen_univ
        · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
          by_cases hrC : r ∈ C
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} = ∅ := by
              ext t; simp [V, hbb, hrC]
            rw [heq]; exact isOpen_empty
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} =
                (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioi (1 - η r) := by
              ext t; simp [V, hbn, hrC]
            rw [heq]; exact isOpen_Ioi.preimage continuous_subtypeVal
      · change r ∉ C at hr
        refine ⟨η r, hηpos r, fun b' t ht ↦ ?_⟩
        by_cases hbb : b' = b
        · exact Or.inl ⟨hbb, Or.inl hr⟩
        · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
          exact Or.inr ⟨hbn, hr, ht⟩
      · change b' = b at hb'
        subst hb'
        refine ⟨hC.mono (fun r hr ↦ not_not.mp hr),
          hC.mono (fun r ⟨t, ht⟩ ↦ by
            by_contra hrC
            exact ht (Or.inl ⟨rfl, Or.inl hrC⟩)),
          fun r ↦ ⟨δ r, hδpos r, fun t ht ↦ Or.inl ⟨rfl, Or.inr ht⟩⟩⟩
    have hVU : V ⊆ U := by
      rintro y hy
      cases y with
      | apex b' =>
        change b' = b at hy
        exact hy ▸ hxU
      | mid r =>
        change r ∉ C at hy
        by_contra hm; exact hy (Or.inl hm)
      | arm b' r t =>
        rcases hy with ⟨rfl, hrn | ht⟩ | ⟨rfl, hrn, ht⟩
        · by_contra ha; exact hrn (Or.inr ⟨t, ha⟩)
        · exact hδU r t ht
        · exact hηU r hrn t ht
    refine ⟨V, hVo, rfl, hVU, apex b, rfl, fun y hy ↦ ?_⟩
    cases y with
    | apex b' =>
      change b' = b at hy
      rw [hy]
      exact JoinedIn.refl rfl
    | mid r =>
      change r ∉ C at hy
      have hjoin := joinedIn_of_ray_segment b r (V := V) (s₁ := 0) (s₂ := 1) fun u _ ↦ by
        by_cases hu0 : (u : ℝ) = 0
        · have : u = 0 := Subtype.ext hu0
          rw [this, ray_zero]; rfl
        · by_cases hu1 : (u : ℝ) = 1
          · have : u = 1 := Subtype.ext hu1
            rw [this, ray_one]; exact hy
          · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
              ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), lt_of_le_of_ne u.prop.2 hu1⟩
            have hray := ray_of_mem_Ioo b r ⟨u.val, huI⟩
            have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact Or.inl ⟨rfl, Or.inl hy⟩
      rwa [ray_zero, ray_one] at hjoin
    | arm b' r t =>
      rcases hy with ⟨rfl, hrn | ht⟩ | ⟨rfl, hrn, ht⟩
      · have hjoin := joinedIn_of_ray_segment b' r (V := V) (s₁ := 0)
          (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) fun u ⟨_, hu2⟩ ↦ by
          by_cases hu0 : (u : ℝ) = 0
          · have : u = 0 := Subtype.ext hu0
            rw [this, ray_zero]; rfl
          · have hu_lt1 : (u : ℝ) < 1 := by
              have : (u : ℝ) ≤ max (0 : ℝ) (t : ℝ) := hu2
              rw [max_eq_right (le_of_lt t.prop.1)] at this
              exact lt_of_le_of_lt this t.prop.2
            have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), hu_lt1⟩
            have hray := ray_of_mem_Ioo b' r ⟨u.val, huI⟩
            have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact Or.inl ⟨rfl, Or.inl hrn⟩
        rwa [ray_zero, ray_of_mem_Ioo] at hjoin
      · have hjoin := joinedIn_of_ray_segment b' r (V := V) (s₁ := 0)
          (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) fun u ⟨_, hu2⟩ ↦ by
          have hu_le : (u : ℝ) ≤ (t : ℝ) := by
            have : (u : ℝ) ≤ max (0 : ℝ) (t : ℝ) := hu2
            rwa [max_eq_right (le_of_lt t.prop.1)] at this
          by_cases hu0 : (u : ℝ) = 0
          · have : u = 0 := Subtype.ext hu0
            rw [this, ray_zero]; rfl
          · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
              ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), lt_of_le_of_lt hu_le t.prop.2⟩
            have hray := ray_of_mem_Ioo b' r ⟨u.val, huI⟩
            have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact Or.inl ⟨rfl, Or.inr (lt_of_le_of_lt hu_le ht)⟩
        rwa [ray_zero, ray_of_mem_Ioo] at hjoin
      · -- Two-piece path: `apex b → mid r` along `arm b r`, then `mid r → arm (!b) r t`.
        have hjoin1 : JoinedIn V (apex b) (mid r) := by
          have hj := joinedIn_of_ray_segment b r (V := V) (s₁ := 0) (s₂ := 1) fun u _ ↦ by
            by_cases hu0 : (u : ℝ) = 0
            · have : u = 0 := Subtype.ext hu0
              rw [this, ray_zero]; rfl
            · by_cases hu1 : (u : ℝ) = 1
              · have : u = 1 := Subtype.ext hu1
                rw [this, ray_one]; exact hrn
              · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
                  ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), lt_of_le_of_ne u.prop.2 hu1⟩
                have hray := ray_of_mem_Ioo b r ⟨u.val, huI⟩
                have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                    le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
                rw [← this, hray]
                exact Or.inl ⟨rfl, Or.inl hrn⟩
          rwa [ray_zero, ray_one] at hj
        have hjoin2 : JoinedIn V (mid r) (arm (!b) r t) := by
          have hj := joinedIn_of_ray_segment (!b) r (V := V) (s₁ := 1)
            (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) fun u ⟨hu1, _⟩ ↦ by
            have hu_lo : (t : ℝ) ≤ (u : ℝ) := by
              have : min (1 : ℝ) (t : ℝ) ≤ (u : ℝ) := hu1
              rwa [min_eq_right (le_of_lt t.prop.2)] at this
            by_cases hu1eq : (u : ℝ) = 1
            · have : u = 1 := Subtype.ext hu1eq
              rw [this, ray_one]; exact hrn
            · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
                ⟨lt_of_lt_of_le t.prop.1 hu_lo, lt_of_le_of_ne u.prop.2 hu1eq⟩
              have hray := ray_of_mem_Ioo (!b) r ⟨u.val, huI⟩
              have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                  le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
              rw [← this, hray]
              exact Or.inr ⟨rfl, hrn, lt_of_lt_of_le ht hu_lo⟩
          rwa [ray_one, ray_of_mem_Ioo] at hj
        exact hjoin1.trans hjoin2

/-- `TwoApexStar` is locally path-connected. -/
lemma locallyPathConnectedSpace : LocallyPathConnectedSpace TwoApexStar := by
  refine ⟨fun x ↦ ?_⟩
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
    have hVex : ∃ V : Set TwoApexStar, IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ IsPathConnected V := by
      cases x with
      | apex b => exact exists_open_pathConnected_nhds_apex b hWo hxW
      | mid r => exact exists_open_pathConnected_nhds_nonApex (mid r) hWo hxW (fun _ h ↦ by cases h)
      | arm b r t =>
        exact exists_open_pathConnected_nhds_nonApex (arm b r t) hWo hxW (fun _ h ↦ by cases h)
    obtain ⟨V, hVo, hxV, hVW, hVpc⟩ := hVex
    exact ⟨V, ⟨hVo.mem_nhds hxV, hVpc⟩, hVW.trans hWU⟩
  · rintro ⟨V, ⟨hV, _⟩, hVU⟩
    exact Filter.mem_of_superset hV hVU

end TwoApexStar

/-- Proof of `TBE-OP-7686`: there exists a locally path-connected non-Hausdorff US space. -/
theorem op7686 : Curated100Frontier7686 :=
  ⟨TwoApexStar, TwoApexStar.instTop, TwoApexStar.locallyPathConnectedSpace,
    TwoApexStar.uniqueSequentialLimitsSpace, TwoApexStar.not_t2Space⟩

end TwoApexStar

/-! ## Part 2: `Cone DoubledOmegaOne` (`TBE-OP-9092`) -/

section DoubledOmegaOneCone

/-- `DoubledOmegaOne` is `OmegaOne ⊕ Bool`: the countable ordinals with two co-bounded top
points. -/
abbrev DoubledOmegaOne : Type := OmegaOne ⊕ Bool

/-- Topology on `DoubledOmegaOne`: standard order topology on `OmegaOne`, and co-bounded tail
neighbourhoods at both top points `Sum.inr false` and `Sum.inr true`. -/
@[instance_reducible]
def instTopDoubledOmegaOne : TopologicalSpace DoubledOmegaOne where
  IsOpen U :=
    IsOpen (Sum.inl ⁻¹' U) ∧
    ∀ b : Bool, Sum.inr b ∈ U → ∃ β : OmegaOne, ∀ α : OmegaOne, β < α → Sum.inl α ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨⊥, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun b hb ↦ ?_⟩
    obtain ⟨β₁, h1⟩ := hU.2 b hb.1
    obtain ⟨β₂, h2⟩ := hV.2 b hb.2
    exact ⟨max β₁ β₂, fun α hα ↦
      ⟨h1 α (lt_of_le_of_lt (le_max_left _ _) hα), h2 α (lt_of_le_of_lt (le_max_right _ _) hα)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun b hb ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rcases mem_sUnion.mp hb with ⟨U, hUS, hbU⟩
      obtain ⟨β, hβ⟩ := (hS U hUS).2 b hbU
      exact ⟨β, fun α hα ↦ mem_sUnion.mpr ⟨U, hUS, hβ α hα⟩⟩

attribute [local instance] instTopDoubledOmegaOne

/-- Every countable family in `OmegaOne` is strictly bounded above. -/
private lemma exists_gt_omegaOne (f : ℕ → OmegaOne) : ∃ β : OmegaOne, ∀ n : ℕ, f n < β := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨β, hβ⟩ := exists_gt γ
  exact ⟨β, fun n ↦ lt_of_le_of_lt (hγ ⟨n, rfl⟩) hβ⟩

/-- `DoubledOmegaOne` has unique sequential limits (`US`). -/
lemma uniqueSequentialLimits_doubledOmegaOne : UniqueSequentialLimitsSpace DoubledOmegaOne := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hne
  have hsep : ∀ U V : Set DoubledOmegaOne, IsOpen U → IsOpen V → a ∈ U → b ∈ V →
      Disjoint U V → False := fun U V hUo hVo haU hbV hdisj ↦ by
    have h1 : ∀ᶠ n in atTop, u n ∈ U := ha (hUo.mem_nhds haU)
    have h2 : ∀ᶠ n in atTop, u n ∈ V := hb (hVo.mem_nhds hbV)
    obtain ⟨n, hnU, hnV⟩ := (h1.and h2).exists
    exact Set.disjoint_left.mp hdisj hnU hnV
  have htail_open : ∀ (c : Bool) (β : OmegaOne),
      IsOpen ({Sum.inr c} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) := fun c β ↦ by
    refine ⟨?_, fun c' hc' ↦ ?_⟩
    · have heq : Sum.inl ⁻¹' ({Sum.inr c} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) = Ioi β := by
        ext α; simp
      rw [heq]; exact isOpen_Ioi
    · exact ⟨β, fun α hα ↦ Or.inr ⟨α, hα, rfl⟩⟩
  have hinit_open : ∀ β : OmegaOne, IsOpen (Sum.inl '' Iio β : Set DoubledOmegaOne) := fun β ↦
    ⟨by
      have heq : Sum.inl ⁻¹' (Sum.inl '' Iio β : Set DoubledOmegaOne) = Iio β := by
        ext α; simp
      rw [heq]; exact isOpen_Iio,
     fun _ h ↦ by rcases h with ⟨_, _, h⟩; exact absurd h (by simp)⟩
  cases a with
  | inr c₁ =>
    cases b with
    | inr c₂ =>
      have hcc : c₁ ≠ c₂ := fun h ↦ hne (congrArg Sum.inr h)
      let pick : ℕ → OmegaOne := fun n ↦ match u n with | Sum.inl α => α | Sum.inr _ => ⊥
      obtain ⟨β, hβ⟩ := exists_gt_omegaOne pick
      have hev1 : ∀ᶠ n in atTop, u n ∈ ({Sum.inr c₁} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) :=
        ha ((htail_open c₁ β).mem_nhds (Or.inl rfl))
      have hev2 : ∀ᶠ n in atTop, u n ∈ ({Sum.inr c₂} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) :=
        hb ((htail_open c₂ β).mem_nhds (Or.inl rfl))
      obtain ⟨n, h1, h2⟩ := (hev1.and hev2).exists
      cases hu : u n with
      | inr c' =>
        rw [hu] at h1 h2
        have h1' : c' = c₁ := by
          rcases h1 with h | ⟨_, _, h⟩
          · exact Sum.inr_injective h
          · exact absurd h (by simp)
        have h2' : c' = c₂ := by
          rcases h2 with h | ⟨_, _, h⟩
          · exact Sum.inr_injective h
          · exact absurd h (by simp)
        exact hcc (h1'.symm.trans h2')
      | inl α =>
        rw [hu] at h1
        rcases h1 with h | ⟨α', hα', hEq⟩
        · exact absurd h (by simp)
        · have hαeq : α' = α := Sum.inl_injective hEq
          have hlt : α < β := by simpa [pick, hu] using hβ n
          exact lt_asymm (hαeq ▸ hα') hlt
    | inl α =>
      obtain ⟨β, hαβ⟩ := exists_gt α
      refine hsep ({Sum.inr c₁} ∪ Sum.inl '' Ioi β) (Sum.inl '' Iio β)
        (htail_open c₁ β) (hinit_open β) (Or.inl rfl) ⟨α, hαβ, rfl⟩ ?_
      rw [Set.disjoint_left]
      rintro x hx1 ⟨γ, hγ, rfl⟩
      rcases hx1 with h | ⟨γ', hγ', hEq⟩
      · exact absurd h (by simp)
      · have hγeq : γ' = γ := Sum.inl_injective hEq
        have hlt : β < γ := hγeq ▸ hγ'
        exact lt_asymm hlt hγ
  | inl α =>
    cases b with
    | inr c₂ =>
      obtain ⟨β, hαβ⟩ := exists_gt α
      refine hsep (Sum.inl '' Iio β) ({Sum.inr c₂} ∪ Sum.inl '' Ioi β)
        (hinit_open β) (htail_open c₂ β) ⟨α, hαβ, rfl⟩ (Or.inl rfl) ?_
      rw [Set.disjoint_left]
      rintro x ⟨γ, hγ, rfl⟩ hx2
      rcases hx2 with h | ⟨γ', hγ', hEq⟩
      · exact absurd h (by simp)
      · have hγeq : γ' = γ := Sum.inl_injective hEq
        have hlt : β < γ := hγeq ▸ hγ'
        exact lt_asymm hlt hγ
    | inl γ =>
      have hαγ : α ≠ γ := fun h ↦ hne (congrArg Sum.inl h)
      obtain ⟨U, V, hUo, hVo, hαU, hγV, hUV⟩ := t2_separation hαγ
      have hUo' : IsOpen (Sum.inl '' U : Set DoubledOmegaOne) :=
        ⟨by
          have : Sum.inl ⁻¹' (Sum.inl '' U : Set DoubledOmegaOne) = U := by ext x; simp
          rw [this]; exact hUo,
         fun _ h ↦ by rcases h with ⟨_, _, h⟩; exact absurd h (by simp)⟩
      have hVo' : IsOpen (Sum.inl '' V : Set DoubledOmegaOne) :=
        ⟨by
          have : Sum.inl ⁻¹' (Sum.inl '' V : Set DoubledOmegaOne) = V := by ext x; simp
          rw [this]; exact hVo,
         fun _ h ↦ by rcases h with ⟨_, _, h⟩; exact absurd h (by simp)⟩
      refine hsep (Sum.inl '' U) (Sum.inl '' V) hUo' hVo' ⟨α, hαU, rfl⟩ ⟨γ, hγV, rfl⟩
        (hUV.image Sum.inl_injective.injOn (subset_univ _) (subset_univ _))

/-- The subspace `OmegaOne ∪ {Sum.inr false}` is compact in `DoubledOmegaOne`. -/
lemma isCompact_omegaOneFalse :
    IsCompact (range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false}) := by
  let emb : OnePoint OmegaOne → DoubledOmegaOne
    | OnePoint.infty => Sum.inr false
    | OnePoint.some α => Sum.inl α
  have hcont : Continuous emb := by
    rw [continuous_def]
    intro U hUo
    by_cases hmem : (OnePoint.infty : OnePoint OmegaOne) ∈ emb ⁻¹' U
    · rw [OnePoint.isOpen_iff_of_mem hmem]
      have hpre : OnePoint.some ⁻¹' (emb ⁻¹' U) = Sum.inl ⁻¹' U := rfl
      rw [hpre]
      obtain ⟨β, hβ⟩ := hUo.2 false hmem
      have hsub : (Sum.inl ⁻¹' U)ᶜ ⊆ Iic β := fun α hα ↦ by
        by_contra hnot
        exact hα (hβ α (lt_of_not_ge hnot))
      exact ⟨hUo.1.isClosed_compl,
        (OmegaOne.isCompact_Iic β).of_isClosed_subset hUo.1.isClosed_compl hsub⟩
    · rw [OnePoint.isOpen_iff_of_notMem hmem]
      exact hUo.1
  have hrange : range emb = range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      cases x with
      | infty => exact Or.inr rfl
      | coe α => exact Or.inl ⟨α, rfl⟩
    · rintro (⟨α, rfl⟩ | h)
      · exact ⟨OnePoint.some α, rfl⟩
      · rw [mem_singleton_iff.mp h]
        exact ⟨OnePoint.infty, rfl⟩
  rw [← hrange]
  exact isCompact_range hcont

/-- `DoubledOmegaOne` is compact (union of `OmegaOne ∪ {false}` and `{true}`). -/
lemma compactSpace_doubledOmegaOne : CompactSpace DoubledOmegaOne := by
  rw [← isCompact_univ_iff]
  have huniv : (univ : Set DoubledOmegaOne) =
      (range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false}) ∪ {Sum.inr true} := by
    ext x
    cases x with
    | inl α => simp
    | inr b => cases b <;> simp
  rw [huniv]
  exact isCompact_omegaOneFalse.union isCompact_singleton

/-- Equivalence relation on `DoubledOmegaOne × I` collapsing `DoubledOmegaOne × {0}` to an apex. -/
def dConeSetoid : Setoid (DoubledOmegaOne × I) where
  r p q := p = q ∨ (p.2 = 0 ∧ q.2 = 0)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun h ↦ h.elim (fun e ↦ Or.inl e.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun h1 h2 ↦ by
      rcases h1 with rfl | ⟨hp, hq⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hr⟩
        · exact Or.inr ⟨hp, hq⟩
        · exact Or.inr ⟨hp, hr⟩⟩

/-- The topological cone over `DoubledOmegaOne`. -/
def DoubledOmegaOneCone : Type := Quotient dConeSetoid

/-- Quotient topology on `DoubledOmegaOneCone`. -/
@[instance_reducible]
def instTopDoubledOmegaOneCone : TopologicalSpace DoubledOmegaOneCone :=
  inferInstanceAs (TopologicalSpace (Quotient dConeSetoid))

attribute [local instance] instTopDoubledOmegaOneCone

/-- Quotient projection `DoubledOmegaOne × I → DoubledOmegaOneCone`. -/
def dConeMk (p : DoubledOmegaOne × I) : DoubledOmegaOneCone := Quotient.mk dConeSetoid p

/-- Apex of `DoubledOmegaOneCone`. -/
def dConeApex : DoubledOmegaOneCone := dConeMk (Sum.inr false, 0)

lemma continuous_dConeMk : Continuous dConeMk := continuous_quot_mk

lemma dConeMk_eq_iff {p q : DoubledOmegaOne × I} :
    dConeMk p = dConeMk q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
  Quotient.eq (r := dConeSetoid)

/-- Continuous height map `DoubledOmegaOneCone → I`. -/
def dConeHeight : DoubledOmegaOneCone → I :=
  Quotient.lift Prod.snd fun p q h ↦ by
    rcases h with rfl | ⟨h1, h2⟩
    · rfl
    · exact h1.trans h2.symm

lemma continuous_dConeHeight : Continuous dConeHeight :=
  continuous_quot_lift _ continuous_snd

/-- Tube lemma at the apex: every open neighbourhood of `dConeApex` contains a uniform collar
`{dConeMk (y, t) | (t : ℝ) < ε}`. -/
private lemma exists_collar_dConeApex {U : Set DoubledOmegaOneCone}
    (hUo : IsOpen U) (hmem : dConeApex ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ (y : DoubledOmegaOne) (t : I), (t : ℝ) < ε → dConeMk (y, t) ∈ U := by
  have : CompactSpace DoubledOmegaOne := compactSpace_doubledOmegaOne
  have hpre_open : IsOpen (dConeMk ⁻¹' U) := hUo.preimage continuous_dConeMk
  have hsub : (univ : Set DoubledOmegaOne) ×ˢ ({(0 : I)} : Set I) ⊆ dConeMk ⁻¹' U := by
    rintro ⟨y, t⟩ ⟨_, ht⟩
    have ht0 : t = 0 := mem_singleton_iff.mp ht
    subst ht0
    have heq : dConeMk (y, 0) = dConeApex := dConeMk_eq_iff.mpr (Or.inr ⟨rfl, rfl⟩)
    change dConeMk (y, 0) ∈ U
    rwa [heq]
  obtain ⟨G, H, _, hHo, hG, hH, hGH⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hpre_open hsub
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hHo
  have h0W : (0 : ℝ) ∈ W := by
    have : (0 : I) ∈ (Subtype.val : I → ℝ) ⁻¹' W := by rw [hWeq]; exact hH rfl
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo 0 h0W
  refine ⟨ε, hε, fun y t ht ↦ hGH ⟨hG trivial, ?_⟩⟩
  have htW : (t : ℝ) ∈ W := hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg t.prop.1]
    exact ht)
  have : t ∈ (Subtype.val : I → ℝ) ⁻¹' W := htW
  rwa [hWeq] at this

/-- Away from height `0`, `dConeMk '' (G ×ˢ T)` is open in `DoubledOmegaOneCone` whenever
`G` is open in `DoubledOmegaOne` and `T ⊆ {0}ᶜ` is open in `I`. -/
private lemma isOpen_dConeMk_prod {G : Set DoubledOmegaOne} {T : Set I}
    (hGo : IsOpen G) (hTo : IsOpen T) (hT0 : (0 : I) ∉ T) :
    IsOpen (dConeMk '' (G ×ˢ T)) := by
  have hpre : dConeMk ⁻¹' (dConeMk '' (G ×ˢ T)) = G ×ˢ T := by
    ext ⟨y, t⟩
    constructor
    · rintro ⟨⟨y', t'⟩, ⟨hy', ht'⟩, hEq⟩
      rcases dConeMk_eq_iff.mp hEq with h | ⟨ht'0, _⟩
      · cases h; exact ⟨hy', ht'⟩
      · exact absurd (ht'0 ▸ ht') hT0
    · intro h; exact ⟨(y, t), h, rfl⟩
  change IsOpen (dConeMk ⁻¹' (dConeMk '' (G ×ˢ T)))
  rw [hpre]
  exact hGo.prod hTo

/-- `DoubledOmegaOneCone` is contractible, hence simply connected. -/
lemma simplyConnected_dCone : SimplyConnectedSpace DoubledOmegaOneCone := by
  let scale : I → I → I := fun s t ↦
    ⟨(1 - (s : ℝ)) * (t : ℝ),
      ⟨mul_nonneg (sub_nonneg.mpr s.prop.2) t.prop.1,
       (mul_le_of_le_one_left t.prop.1 (sub_le_self 1 s.prop.1)).trans t.prop.2⟩⟩
  have hscale_cont : Continuous (fun p : I × I ↦ scale p.1 p.2) :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  let Hfun : I × DoubledOmegaOneCone → DoubledOmegaOneCone := fun ⟨s, z⟩ ↦
    Quotient.liftOn z (fun p ↦ dConeMk (p.1, scale s p.2)) fun p q h ↦ by
      rcases h with rfl | ⟨h1, h2⟩
      · rfl
      · apply dConeMk_eq_iff.mpr
        refine Or.inr ⟨Subtype.ext ?_, Subtype.ext ?_⟩
        · simp [scale, h1]
        · simp [scale, h2]
  have hHcont : Continuous Hfun := by
    rw [continuous_iff_continuousAt]
    rintro ⟨s, z⟩
    obtain ⟨⟨y, t⟩, rfl⟩ := Quotient.mk_surjective z
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hUmem
    by_cases h0 : scale s t = 0
    · have hapex : dConeApex ∈ U := by
        have heq : dConeMk (y, scale s t) = dConeApex := dConeMk_eq_iff.mpr (Or.inr ⟨h0, rfl⟩)
        rwa [← heq]
      obtain ⟨ε, hε, hcol⟩ := exists_collar_dConeApex hUo hapex
      let W : Set (I × DoubledOmegaOneCone) :=
        {p | (1 - (p.1 : ℝ)) * (dConeHeight p.2 : ℝ) < ε}
      have hWo : IsOpen W := isOpen_Iio.preimage
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
          (continuous_subtypeVal.comp (continuous_dConeHeight.comp continuous_snd)))
      have hWmem : (s, dConeMk (y, t)) ∈ W := by
        change (1 - (s : ℝ)) * (t : ℝ) < ε
        have hval : (1 - (s : ℝ)) * (t : ℝ) = 0 := congrArg Subtype.val h0
        linarith
      refine Filter.mem_of_superset (hWo.mem_nhds hWmem) ?_
      rintro ⟨s', z'⟩ hz'
      obtain ⟨⟨y', t'⟩, rfl⟩ := Quotient.mk_surjective z'
      exact hcol y' (scale s' t') hz'
    · have ht0 : t ≠ 0 := fun ht ↦ h0 (Subtype.ext (by simp [scale, ht]))
      have hpre_open : IsOpen (dConeMk ⁻¹' U) := hUo.preimage continuous_dConeMk
      obtain ⟨G, H, hGo, hHo, hyG, hstH, hGH⟩ := isOpen_prod_iff.mp hpre_open y (scale s t) hUmem
      have hsc_open : IsOpen ((fun p : I × I ↦ scale p.1 p.2) ⁻¹' H) :=
        hHo.preimage hscale_cont
      obtain ⟨S, T, hSo, hTo, hsS, htT, hST⟩ := isOpen_prod_iff.mp hsc_open s t hstH
      let T' : Set I := T ∩ {(0 : I)}ᶜ
      have hT'o : IsOpen T' := hTo.inter isClosed_singleton.isOpen_compl
      have hT'0 : (0 : I) ∉ T' := fun h ↦ h.2 rfl
      have hWo : IsOpen (S ×ˢ (dConeMk '' (G ×ˢ T'))) :=
        hSo.prod (isOpen_dConeMk_prod hGo hT'o hT'0)
      refine Filter.mem_of_superset
        (hWo.mem_nhds ⟨hsS, (y, t), ⟨hyG, htT, ht0⟩, rfl⟩) ?_
      rintro ⟨s', z'⟩ ⟨hs'S, ⟨y', t'⟩, ⟨hy'G, ht'T, _⟩, rfl⟩
      have hsc : scale s' t' ∈ H := hST (show (s', t') ∈ S ×ˢ T from ⟨hs'S, ht'T⟩)
      exact hGH (show (y', scale s' t') ∈ G ×ˢ H from ⟨hy'G, hsc⟩)
  have : ContractibleSpace DoubledOmegaOneCone := by
    rw [contractible_iff_id_nullhomotopic]
    refine ⟨dConeApex, ⟨{
      toContinuousMap := ⟨Hfun, hHcont⟩
      map_zero_left := fun z ↦ by
        obtain ⟨⟨y, t⟩, rfl⟩ := Quotient.mk_surjective z
        change dConeMk (y, scale 0 t) = dConeMk (y, t)
        have : scale 0 t = t := Subtype.ext (by simp [scale])
        rw [this]
      map_one_left := fun z ↦ by
        obtain ⟨⟨y, t⟩, rfl⟩ := Quotient.mk_surjective z
        change dConeMk (y, scale 1 t) = dConeApex
        exact dConeMk_eq_iff.mpr (Or.inr ⟨Subtype.ext (by simp [scale]), rfl⟩) }⟩⟩
  exact SimplyConnectedSpace.ofContractible DoubledOmegaOneCone

/-- `DoubledOmegaOneCone` has unique sequential limits (`US`). -/
lemma uniqueSequentialLimits_dCone : UniqueSequentialLimitsSpace DoubledOmegaOneCone := by
  have hUS : UniqueSequentialLimitsSpace DoubledOmegaOne := uniqueSequentialLimits_doubledOmegaOne
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  have hheq : dConeHeight a = dConeHeight b :=
    tendsto_nhds_unique ((continuous_dConeHeight.tendsto a).comp ha)
      ((continuous_dConeHeight.tendsto b).comp hb)
  obtain ⟨⟨y₁, t₁⟩, rfl⟩ := Quotient.mk_surjective a
  obtain ⟨⟨y₂, t₂⟩, rfl⟩ := Quotient.mk_surjective b
  change t₁ = t₂ at hheq
  subst hheq
  by_cases ht0 : t₁ = 0
  · exact dConeMk_eq_iff.mpr (Or.inr ⟨ht0, ht0⟩)
  · have hUopen : ∀ W : Set DoubledOmegaOne, IsOpen W →
        IsOpen (dConeMk '' (W ×ˢ ({(0 : I)}ᶜ : Set I))) := fun W hWo ↦
      isOpen_dConeMk_prod hWo isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
    choose p hp using fun n ↦ Quotient.mk_surjective (u n)
    have hp_eq : ∀ n, u n = dConeMk (p n) := fun n ↦ (hp n).symm
    let v : ℕ → DoubledOmegaOne := fun n ↦ (p n).1
    have hv1 : Tendsto v atTop (𝓝 y₁) := by
      rw [tendsto_nhds]
      intro W hWo hy₁W
      have hev : ∀ᶠ n in atTop, u n ∈ dConeMk '' (W ×ˢ ({(0 : I)}ᶜ : Set I)) :=
        ha ((hUopen W hWo).mem_nhds ⟨(y₁, t₁), ⟨hy₁W, ht0⟩, rfl⟩)
      refine hev.mono fun n hn ↦ ?_
      rw [hp_eq n] at hn
      rcases hn with ⟨⟨y', t'⟩, ⟨hy'W, ht'0⟩, hEq⟩
      rcases dConeMk_eq_iff.mp hEq with h | ⟨ht'0', _⟩
      · have hy'eq : y' = v n := congrArg Prod.fst h
        exact hy'eq ▸ hy'W
      · exact absurd ht'0' ht'0
    have hv2 : Tendsto v atTop (𝓝 y₂) := by
      rw [tendsto_nhds]
      intro W hWo hy₂W
      have hev : ∀ᶠ n in atTop, u n ∈ dConeMk '' (W ×ˢ ({(0 : I)}ᶜ : Set I)) :=
        hb ((hUopen W hWo).mem_nhds ⟨(y₂, t₁), ⟨hy₂W, ht0⟩, rfl⟩)
      refine hev.mono fun n hn ↦ ?_
      rw [hp_eq n] at hn
      rcases hn with ⟨⟨y', t'⟩, ⟨hy'W, ht'0⟩, hEq⟩
      rcases dConeMk_eq_iff.mp hEq with h | ⟨ht'0', _⟩
      · have hy'eq : y' = v n := congrArg Prod.fst h
        exact hy'eq ▸ hy'W
      · exact absurd ht'0' ht'0
    have hy : y₁ = y₂ := hUS.eq_of_tendsto hv1 hv2
    subst hy
    rfl

/-- `DoubledOmegaOneCone` is not KC: the top slice of `OmegaOne ∪ {Sum.inr false}` is compact
yet omits its closure point `dConeMk (Sum.inr true, 1)`. -/
lemma not_kc_dCone : ¬KCSpace DoubledOmegaOneCone := by
  intro hKC
  let top : DoubledOmegaOne → DoubledOmegaOneCone := fun y ↦ dConeMk (y, 1)
  have htop_cont : Continuous top := continuous_dConeMk.comp (continuous_id.prodMk continuous_const)
  let K : Set DoubledOmegaOneCone :=
    top '' (range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false})
  have hKcomp : IsCompact K := isCompact_omegaOneFalse.image htop_cont
  have hKclosed : IsClosed K := hKC.isClosed_of_isCompact K hKcomp
  have hnotmem : dConeMk (Sum.inr true, 1) ∉ K := by
    rintro ⟨y, hy, hEq⟩
    rcases dConeMk_eq_iff.mp hEq with h | ⟨h10, _⟩
    · have hy_eq : y = Sum.inr true := congrArg Prod.fst h
      subst hy_eq
      rcases hy with ⟨_, h'⟩ | h'
      · exact absurd h' (by simp)
      · exact absurd (Sum.inr_injective (mem_singleton_iff.mp h')) (by decide)
    · exact absurd h10 one_ne_zero
  have hmem_cl : dConeMk (Sum.inr true, 1) ∈ closure K := by
    rw [mem_closure_iff]
    intro U hUo hUmem
    have hWo : IsOpen (dConeMk ⁻¹' U) := hUo.preimage continuous_dConeMk
    obtain ⟨G, H, hGo, _, htrG, h1H, hGH⟩ := isOpen_prod_iff.mp hWo (Sum.inr true) 1 hUmem
    obtain ⟨β, hβ⟩ := hGo.2 true htrG
    obtain ⟨α, hβα⟩ := exists_gt β
    have hαG : Sum.inl α ∈ G := hβ α hβα
    exact ⟨dConeMk (Sum.inl α, 1), hGH ⟨hαG, h1H⟩, Sum.inl α, Or.inl ⟨α, rfl⟩, rfl⟩
  rw [hKclosed.closure_eq] at hmem_cl
  exact hnotmem hmem_cl

/-- Proof of `TBE-OP-9092`: there exists a simply connected non-KC US space. -/
theorem op9092 : Curated100Frontier9092 :=
  ⟨DoubledOmegaOneCone, instTopDoubledOmegaOneCone, simplyConnected_dCone,
    uniqueSequentialLimits_dCone, not_kc_dCone⟩

end DoubledOmegaOneCone

end TopologyByExample.OpenProblems.Solutions.AgyProfilesWave13C
