/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Data.W.Cardinal
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Connected.PathConnected
public import TopologyByExample.Spaces.CWComplexes.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.CompactHausdorff.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
import TopologyByExample.Theorems.CompactHausdorff.Bundle09
import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
import TopologyByExample.Theorems.General.Bundle10
import TopologyByExample.Theorems.General.Bundle13
import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.General.Bundle23
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle13`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.OnePointCompactificationL2CocountableHedgehog
section _Consolidated_001

/-!
# One-point compactification of `ℝ^ℕ × S` (cocountable hedgehog with `ω₁` spines)

The cocountable hedgehog `S` has a centre point `p` and `ω₁` spines `(0, 1]` attached at `0`,
where a neighbourhood of `p` contains all of each spine outside a countable set of indices and
an initial segment `(0, ε_i)` of each spine in that countable set. Because `ℝ^ℕ` is homeomorphic
to the Hilbert space `ℓ²`, the one-point compactification `(ℝ^ℕ × S)*` realises `(ℓ² × S)*`.

It is compact, `k₂`-Hausdorff (hence has unique sequential limits), not Hausdorff, not KC (the
set `{0} × {1_i : i < ω₁} ∪ {∞}` is compact and not closed), arc connected, and locally arc
connected (hence path connected and locally path connected).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.SatW2CocountableHedgehog

/-- Points of the cocountable hedgehog with `ω₁` spines. -/
inductive Hedgehog where
  /-- The central vertex where all spines meet. -/
  | center : Hedgehog
  /-- Point at distance `t ∈ (0, 1]` along the `i`-th spine. -/
  | spine : OmegaOne → Set.Ioc (0 : ℝ) 1 → Hedgehog

/-- Topology on the cocountable hedgehog `Hedgehog`. -/
instance : TopologicalSpace Hedgehog where
  IsOpen U :=
    (∀ i : OmegaOne, IsOpen {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine i t ∈ U}) ∧
    (Hedgehog.center ∈ U →
      {i : OmegaOne | ∃ t : Set.Ioc (0 : ℝ) 1, Hedgehog.spine i t ∉ U}.Countable ∧
      ∀ i : OmegaOne, ∃ ε > (0 : ℝ), ∀ t : Set.Ioc (0 : ℝ) 1, t.val < ε → Hedgehog.spine i t ∈ U)
  isOpen_univ :=
    ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨by simp, fun _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i ↦ (hU.1 i).inter (hV.1 i), fun ⟨hcU, hcV⟩ ↦ ?_⟩
    obtain ⟨hcntU, hεU⟩ := hU.2 hcU
    obtain ⟨hcntV, hεV⟩ := hV.2 hcV
    refine ⟨(hcntU.union hcntV).mono ?_, fun i ↦ ?_⟩
    · rintro i ⟨t, ht⟩
      simp only [mem_inter_iff, not_and_or] at ht
      rcases ht with h | h
      · exact Or.inl ⟨t, h⟩
      · exact Or.inr ⟨t, h⟩
    · obtain ⟨ε₁, hε₁, h1⟩ := hεU i
      obtain ⟨ε₂, hε₂, h2⟩ := hεV i
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun t ht ↦
        ⟨h1 t (lt_of_lt_of_le ht (min_le_left _ _)),
         h2 t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun h ↦ ?_⟩
    · have heq : {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine i t ∈ ⋃₀ S} =
          ⋃ U ∈ S, {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine i t ∈ U} := by
        ext t; simp
      rw [heq]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 i
    · rcases h with ⟨U, hUS, hcU⟩
      obtain ⟨hcnt, hε⟩ := (hS U hUS).2 hcU
      refine ⟨hcnt.mono ?_, fun i ↦ ?_⟩
      · rintro i ⟨t, ht⟩
        exact ⟨t, fun hU ↦ ht (mem_sUnion.mpr ⟨U, hUS, hU⟩)⟩
      obtain ⟨ε, hεpos, hmem⟩ := hε i
      exact ⟨ε, hεpos, fun t ht ↦ mem_sUnion.mpr ⟨U, hUS, hmem t ht⟩⟩

theorem center_ne_spine {i : OmegaOne} {t : Set.Ioc (0 : ℝ) 1} :
    Hedgehog.center ≠ Hedgehog.spine i t :=
  fun h ↦ Hedgehog.noConfusion h

/-- Each spine inclusion `(0, 1] → Hedgehog` is continuous. -/
theorem continuous_spine (i : OmegaOne) : Continuous (Hedgehog.spine i) := by
  rw [continuous_def]
  intro U hU
  exact hU.1 i

/-- An open set on a single spine `i` is open in `Hedgehog`. -/
theorem isOpen_spine_image (i : OmegaOne) {s : Set (Set.Ioc (0 : ℝ) 1)} (hs : IsOpen s) :
    IsOpen (Hedgehog.spine i '' s) := by
  refine ⟨fun j ↦ ?_, fun h ↦ by rcases h with ⟨_, _, h⟩; cases h⟩
  by_cases hij : j = i
  · subst hij
    have heq : {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine j t ∈ Hedgehog.spine j '' s} = s := by
      ext t
      simp only [mem_ofPred_eq, mem_image]
      constructor
      · rintro ⟨t', ht', heq⟩
        have := (Hedgehog.spine.inj heq).2
        exact this ▸ ht'
      · intro ht
        exact ⟨t, ht, rfl⟩
    rw [heq]
    exact hs
  · have heq : {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine j t ∈ Hedgehog.spine i '' s} = ∅ := by
      ext t
      simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro t' _ heq
      exact hij (Hedgehog.spine.inj heq).1.symm
    rw [heq]
    exact isOpen_empty

/-- A star neighbourhood around `center` given a countable set `C` and radii `ε : OmegaOne → ℝ`. -/
def starNhd (C : Set OmegaOne) (ε : OmegaOne → ℝ) : Set Hedgehog :=
  {x | x = .center ∨ ∃ i t, x = .spine i t ∧ (i ∉ C ∨ t.val < ε i)}

theorem isOpen_starNhd {C : Set OmegaOne} (hC : C.Countable) {ε : OmegaOne → ℝ}
    (hε : ∀ i, 0 < ε i) : IsOpen (starNhd C ε) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨?_, fun i ↦ ⟨ε i, hε i, fun t ht ↦ Or.inr ⟨i, t, rfl, Or.inr ht⟩⟩⟩⟩
  · by_cases hi : i ∈ C
    · have heq : {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine i t ∈ starNhd C ε} =
          {t : Set.Ioc (0 : ℝ) 1 | t.val < ε i} := by
        ext t
        constructor
        · rintro (h | ⟨j, s, heq, hj | hs⟩)
          · cases h
          · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
            exact (hj hi).elim
          · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
            exact hs
        · intro ht
          exact Or.inr ⟨i, t, rfl, Or.inr ht⟩
      rw [heq]
      exact isOpen_lt continuous_subtypeVal continuous_const
    · have heq : {t : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine i t ∈ starNhd C ε} = Set.univ := by
        ext t
        exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨i, t, rfl, Or.inl hi⟩⟩
      rw [heq]
      exact isOpen_univ
  · exact hC.mono fun i ⟨t, ht⟩ ↦ by
      by_contra hi
      exact ht (Or.inr ⟨i, t, rfl, Or.inl hi⟩)

/-- `Hedgehog` is Hausdorff. -/
instance t2Space_hedgehog : T2Space Hedgehog := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  cases x with
  | center =>
    cases y with
    | center => exact (hxy rfl).elim
    | spine i t =>
      have ht2 : 0 < t.val / 2 := half_pos t.property.1
      let U := starNhd {i} (fun _ ↦ t.val / 2)
      let V := Hedgehog.spine i '' {s : Set.Ioc (0 : ℝ) 1 | t.val / 2 < s.val}
      have hUopen : IsOpen U := isOpen_starNhd (countable_singleton i) (fun _ ↦ ht2)
      have hVopen : IsOpen V :=
        isOpen_spine_image i (isOpen_lt continuous_const continuous_subtypeVal)
      have hdisj : Disjoint U V := by
        rw [disjoint_left]
        rintro _ (rfl | ⟨j, s, rfl, hj | hs⟩) ⟨s', hs', heq⟩
        · cases heq
        · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
          exact hj rfl
        · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
          have hs'' : t.val / 2 < s'.val := hs'
          linarith
      exact Filter.disjoint_of_disjoint_of_mem hdisj (hUopen.mem_nhds (Or.inl rfl))
        (hVopen.mem_nhds ⟨t, by change t.val / 2 < t.val; linarith [t.property.1], rfl⟩)
  | spine i t =>
    cases y with
    | center =>
      have ht2 : 0 < t.val / 2 := half_pos t.property.1
      let U := Hedgehog.spine i '' {s : Set.Ioc (0 : ℝ) 1 | t.val / 2 < s.val}
      let V := starNhd {i} (fun _ ↦ t.val / 2)
      have hUopen : IsOpen U :=
        isOpen_spine_image i (isOpen_lt continuous_const continuous_subtypeVal)
      have hVopen : IsOpen V := isOpen_starNhd (countable_singleton i) (fun _ ↦ ht2)
      have hdisj : Disjoint U V := by
        rw [disjoint_left]
        rintro _ ⟨s', hs', rfl⟩ (h | ⟨j, s, heq, hj | hs⟩)
        · cases h
        · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
          exact hj rfl
        · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
          have hs'' : t.val / 2 < s'.val := hs'
          linarith
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hUopen.mem_nhds ⟨t, by change t.val / 2 < t.val; linarith [t.property.1], rfl⟩)
        (hVopen.mem_nhds (Or.inl rfl))
    | spine j s =>
      by_cases hij : i = j
      · subst hij
        have hts : t ≠ s := fun h ↦ hxy (congrArg (Hedgehog.spine i) h)
        obtain ⟨u, v, hu, hv, htu, hsv, huv⟩ := t2_separation hts
        refine Filter.disjoint_of_disjoint_of_mem ?_
          ((isOpen_spine_image i hu).mem_nhds ⟨t, htu, rfl⟩)
          ((isOpen_spine_image i hv).mem_nhds ⟨s, hsv, rfl⟩)
        rw [disjoint_left]
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
        rcases Hedgehog.spine.inj heq with ⟨-, rfl⟩
        exact disjoint_left.mp huv ha hb
      · refine Filter.disjoint_of_disjoint_of_mem ?_
          ((isOpen_spine_image i isOpen_univ).mem_nhds ⟨t, trivial, rfl⟩)
          ((isOpen_spine_image j isOpen_univ).mem_nhds ⟨s, trivial, rfl⟩)
        rw [disjoint_left]
        rintro _ ⟨a, -, rfl⟩ ⟨b, -, heq⟩
        exact hij (Hedgehog.spine.inj heq).1.symm

/-- The endpoint `1` of the `i`-th spine. -/
def spineEnd (i : OmegaOne) : Hedgehog :=
  Hedgehog.spine i ⟨1, zero_lt_one, le_rfl⟩

/-- Every compact subset of `Hedgehog` contains only finitely many spine endpoints. -/
theorem finite_spineEnd_inter_isCompact {K : Set Hedgehog} (hK : IsCompact K) :
    {i : OmegaOne | spineEnd i ∈ K}.Finite := by
  by_contra hinf
  have hinf' : {i : OmegaOne | spineEnd i ∈ K}.Infinite := hinf
  let e := hinf'.natEmbedding
  let f : ℕ → OmegaOne := fun n ↦ (e n).val
  have hf_inj : Function.Injective f := fun a b h ↦ e.injective (Subtype.ext h)
  have hf_mem : ∀ n, spineEnd (f n) ∈ K := fun n ↦ (e n).property
  let C : Set OmegaOne := range f
  have hC : C.Countable := countable_range f
  let U0 : Set Hedgehog := starNhd C (fun _ ↦ 1 / 2)
  have hU0 : IsOpen U0 := isOpen_starNhd hC (fun _ ↦ by norm_num)
  let cov : Option OmegaOne → Set Hedgehog := fun
    | none => U0
    | some i => Hedgehog.spine i '' Set.univ
  have hcov_open : ∀ a, IsOpen (cov a) := by
    rintro (a | i)
    · exact hU0
    · exact isOpen_spine_image i isOpen_univ
  have hcov_sub : K ⊆ ⋃ a, cov a := by
    intro x _
    cases x with
    | center => exact mem_iUnion.mpr ⟨none, Or.inl rfl⟩
    | spine i t => exact mem_iUnion.mpr ⟨some i, ⟨t, trivial, rfl⟩⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover cov hcov_open hcov_sub
  let sIdx : Finset OmegaOne := s.biUnion fun
    | none => ∅
    | some i => {i}
  have hrange_sub : range f ⊆ (sIdx : Set OmegaOne) := by
    rintro _ ⟨n, rfl⟩
    have hmem : spineEnd (f n) ∈ ⋃ a ∈ s, cov a := hs (hf_mem n)
    simp only [mem_iUnion, exists_prop] at hmem
    rcases hmem with ⟨a, has, ha⟩
    cases a with
    | none =>
      rcases ha with h | ⟨j, t, heq, hj | ht⟩
      · cases h
      · rcases Hedgehog.spine.inj heq with ⟨rfl, -⟩
        exact (hj ⟨n, rfl⟩).elim
      · rcases Hedgehog.spine.inj heq with ⟨-, rfl⟩
        norm_num at ht
    | some i =>
      rcases ha with ⟨t, -, heq⟩
      have hfi : i = f n := (Hedgehog.spine.inj heq).1
      subst hfi
      exact Finset.mem_coe.mpr
        (Finset.mem_biUnion.mpr ⟨some (f n), has, Finset.mem_singleton_self (f n)⟩)
  exact Set.infinite_range_of_injective hf_inj (sIdx.finite_toSet.subset hrange_sub)

/-- The radial path from `center` to `spine i t` along the `i`-th spine. -/
def radialPath (i : OmegaOne) (t : Set.Ioc (0 : ℝ) 1) :
    Path Hedgehog.center (Hedgehog.spine i t) where
  toFun s :=
    if hs : (s : ℝ) = 0 then Hedgehog.center
    else Hedgehog.spine i ⟨(s : ℝ) * t.val,
      mul_pos (lt_of_le_of_ne s.property.1 (Ne.symm hs)) t.property.1,
      (mul_le_mul_of_nonneg_right s.property.2 (le_of_lt t.property.1)).trans
        (by linarith [t.property.2])⟩
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro s
    by_cases hs : (s : ℝ) = 0
    · rw [ContinuousAt, tendsto_nhds]
      intro U hU hmem
      have hcenter : Hedgehog.center ∈ U := by simpa [hs] using hmem
      obtain ⟨-, hε⟩ := hU.2 hcenter
      obtain ⟨ε, hεpos, hUε⟩ := hε i
      have hδ : 0 < ε / t.val := div_pos hεpos t.property.1
      have hopen : IsOpen {r : I | (r : ℝ) < ε / t.val} :=
        isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen.mem_nhds (by change (s : ℝ) < ε / t.val; linarith)] with r hr
      rw [mem_preimage]
      split_ifs with hr0
      · exact hcenter
      · refine hUε _ ?_
        exact (lt_div_iff₀ t.property.1).mp hr
    · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs)
      let f : I → Set.Ioc (0 : ℝ) 1 := fun r ↦
        if hr : (r : ℝ) = 0 then t
        else ⟨(r : ℝ) * t.val,
          mul_pos (lt_of_le_of_ne r.property.1 (Ne.symm hr)) t.property.1,
          (mul_le_mul_of_nonneg_right r.property.2 (le_of_lt t.property.1)).trans
            (by linarith [t.property.2])⟩
      have hcont_f : ContinuousAt f s := by
        have hopen : IsOpen {r : I | (0 : ℝ) < r} :=
          isOpen_lt continuous_const continuous_subtypeVal
        have heq : (fun r : I ↦ (f r : ℝ)) =ᶠ[𝓝 s] (fun r : I ↦ (r : ℝ) * t.val) := by
          filter_upwards [hopen.mem_nhds hspos] with r hr
          have hr' : r ≠ 0 := fun h ↦ ne_of_gt hr (by simp [h])
          simp [f, hr']
        have hval : ContinuousAt (fun r : I ↦ (f r : ℝ)) s :=
          ((continuous_subtypeVal.mul continuous_const).continuousAt).congr heq.symm
        exact Topology.IsInducing.subtypeVal.continuousAt_iff.mpr hval
      have hcont_comp : ContinuousAt (Hedgehog.spine i ∘ f) s :=
        ((continuous_spine i).continuousAt).comp hcont_f
      have hopen : IsOpen {r : I | (0 : ℝ) < r} :=
        isOpen_lt continuous_const continuous_subtypeVal
      refine hcont_comp.congr ?_
      filter_upwards [hopen.mem_nhds hspos] with r hr
      have hr' : r ≠ 0 := fun h ↦ ne_of_gt hr (by simp [h])
      simp [f, hr']
  source' := by simp
  target' := by simp

theorem radialPath_injective (i : OmegaOne) (t : Set.Ioc (0 : ℝ) 1) :
    Function.Injective (radialPath i t) := by
  intro a b hab
  simp only [radialPath, Path.coe_mk_mk] at hab
  by_cases ha : (a : ℝ) = 0 <;> by_cases hb : (b : ℝ) = 0 <;>
    simp only [ha, hb, ↓reduceDIte] at hab
  · exact Subtype.ext (ha.trans hb.symm)
  · exact (center_ne_spine hab).elim
  · exact (center_ne_spine hab.symm).elim
  · have hmul : (a : ℝ) * t.val = (b : ℝ) * t.val :=
      congrArg Subtype.val (Hedgehog.spine.inj hab).2
    exact Subtype.ext (mul_right_cancel₀ (ne_of_gt t.property.1) hmul)

theorem radialPath_mem_starNhd {C : Set OmegaOne} {ε : OmegaOne → ℝ} {i : OmegaOne}
    {t : Set.Ioc (0 : ℝ) 1} (ht : Hedgehog.spine i t ∈ starNhd C ε) (s : I) :
    radialPath i t s ∈ starNhd C ε := by
  dsimp [radialPath]
  split_ifs with hs
  · exact Or.inl rfl
  · rcases ht with h | ⟨j, t', heq, hi | hlt⟩
    · cases h
    · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
      exact Or.inr ⟨i, _, rfl, Or.inl hi⟩
    · rcases Hedgehog.spine.inj heq with ⟨rfl, rfl⟩
      refine Or.inr ⟨i, _, rfl, Or.inr ?_⟩
      calc (s : ℝ) * t.val
          ≤ 1 * t.val := mul_le_mul_of_nonneg_right s.property.2 (le_of_lt t.property.1)
        _ = t.val := one_mul _
        _ < ε i := hlt

/-- Every `starNhd C ε` is arc connected. -/
theorem arcConnectedSpace_starNhd (C : Set OmegaOne) (ε : OmegaOne → ℝ) :
    InjectivelyPathConnectedSpace (starNhd C ε) := by
  constructor
  rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
  have hne : x ≠ y := fun h ↦ hxy (Subtype.ext h)
  cases x with
  | center =>
    cases y with
    | center => exact (hne rfl).elim
    | spine i t =>
      let p : Path (⟨Hedgehog.center, hx⟩ : starNhd C ε) ⟨Hedgehog.spine i t, hy⟩ :=
        { toFun := fun s ↦ ⟨radialPath i t s, radialPath_mem_starNhd hy s⟩
          continuous_toFun := (radialPath i t).continuous.subtype_mk _
          source' := Subtype.ext (radialPath i t).source
          target' := Subtype.ext (radialPath i t).target }
      exact ⟨p, fun a b h ↦ radialPath_injective i t (congrArg Subtype.val h)⟩
  | spine i t =>
    cases y with
    | center =>
      let q := (radialPath i t).symm
      let p : Path (⟨Hedgehog.spine i t, hx⟩ : starNhd C ε) ⟨Hedgehog.center, hy⟩ :=
        { toFun := fun s ↦ ⟨q s, radialPath_mem_starNhd hx (unitInterval.symm s)⟩
          continuous_toFun := q.continuous.subtype_mk _
          source' := Subtype.ext q.source
          target' := Subtype.ext q.target }
      refine ⟨p, fun a b h ↦ ?_⟩
      have hsym : unitInterval.symm a = unitInterval.symm b :=
        radialPath_injective i t (congrArg Subtype.val h)
      simpa using congrArg unitInterval.symm hsym
    | spine j s =>
      by_cases hij : i = j
      · subst hij
        have hts : t.val ≠ s.val := fun h ↦ hne (congrArg (Hedgehog.spine i) (Subtype.ext h))
        let f : I → Set.Ioc (0 : ℝ) 1 := fun r ↦
          ⟨(1 - (r : ℝ)) * t.val + (r : ℝ) * s.val,
           by
             have h1 : 0 ≤ (1 - (r : ℝ)) * t.val :=
               mul_nonneg (sub_nonneg.mpr r.property.2) (le_of_lt t.property.1)
             have h2 : 0 ≤ (r : ℝ) * s.val := mul_nonneg r.property.1 (le_of_lt s.property.1)
             by_cases hr0 : (r : ℝ) = 0
             · simp [hr0, t.property.1]
             · linarith [mul_pos (lt_of_le_of_ne r.property.1 (Ne.symm hr0)) s.property.1],
           by nlinarith [r.property.1, r.property.2, t.property.2, s.property.2]⟩
        have hf_cont : Continuous f := by
          refine Continuous.subtype_mk ?_ _
          exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)
        have hf_mem : ∀ r : I, Hedgehog.spine i (f r) ∈ starNhd C ε := by
          intro r
          rcases hx with h | ⟨_, _, heqx, hi | hlt1⟩
          · cases h
          · rcases Hedgehog.spine.inj heqx with ⟨rfl, rfl⟩
            exact Or.inr ⟨i, f r, rfl, Or.inl hi⟩
          · rcases Hedgehog.spine.inj heqx with ⟨rfl, rfl⟩
            rcases hy with h | ⟨_, _, heqy, hi | hlt2⟩
            · cases h
            · rcases Hedgehog.spine.inj heqy with ⟨rfl, rfl⟩
              exact Or.inr ⟨i, f r, rfl, Or.inl hi⟩
            · rcases Hedgehog.spine.inj heqy with ⟨rfl, rfl⟩
              refine Or.inr ⟨i, f r, rfl, Or.inr ?_⟩
              change (1 - (r : ℝ)) * t.val + (r : ℝ) * s.val < ε i
              by_cases hr0 : (r : ℝ) = 0
              · simp [hr0, hlt1]
              · have hrpos : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 (Ne.symm hr0)
                nlinarith [r.property.2, hlt1, hlt2]
        let p : Path (⟨Hedgehog.spine i t, hx⟩ : starNhd C ε) ⟨Hedgehog.spine i s, hy⟩ :=
          { toFun := fun r ↦ ⟨Hedgehog.spine i (f r), hf_mem r⟩
            continuous_toFun := ((continuous_spine i).comp hf_cont).subtype_mk _
            source' := Subtype.ext (by simp [f])
            target' := Subtype.ext (by simp [f]) }
        refine ⟨p, fun a b h ↦ ?_⟩
        have hval : (1 - (a : ℝ)) * t.val + (a : ℝ) * s.val =
            (1 - (b : ℝ)) * t.val + (b : ℝ) * s.val :=
          congrArg Subtype.val (Hedgehog.spine.inj (congrArg Subtype.val h)).2
        have hdiff : ((a : ℝ) - (b : ℝ)) * (s.val - t.val) = 0 := by
          have : (1 - (a : ℝ)) * t.val + (a : ℝ) * s.val -
              ((1 - (b : ℝ)) * t.val + (b : ℝ) * s.val) =
              ((a : ℝ) - (b : ℝ)) * (s.val - t.val) := by ring
          linarith
        rcases mul_eq_zero.mp hdiff with h1 | h2
        · exact Subtype.ext (sub_eq_zero.mp h1)
        · exact (hts (sub_eq_zero.mp h2).symm).elim
      · let q₁ : Path (⟨Hedgehog.spine i t, hx⟩ : starNhd C ε) ⟨Hedgehog.center, Or.inl rfl⟩ :=
          { toFun := fun r ↦
              ⟨(radialPath i t).symm r, radialPath_mem_starNhd hx (unitInterval.symm r)⟩
            continuous_toFun := (radialPath i t).symm.continuous.subtype_mk _
            source' := Subtype.ext (radialPath i t).symm.source
            target' := Subtype.ext (radialPath i t).symm.target }
        let q₂ : Path (⟨Hedgehog.center, Or.inl rfl⟩ : starNhd C ε) ⟨Hedgehog.spine j s, hy⟩ :=
          { toFun := fun r ↦ ⟨radialPath j s r, radialPath_mem_starNhd hy r⟩
            continuous_toFun := (radialPath j s).continuous.subtype_mk _
            source' := Subtype.ext (radialPath j s).source
            target' := Subtype.ext (radialPath j s).target }
        refine ⟨q₁.trans q₂, fun a b hab ↦ ?_⟩
        have hval := congrArg Subtype.val hab
        simp only [Path.trans_apply] at hval
        split_ifs at hval with ha hb hb
        · have hsym : unitInterval.symm ⟨2 * (a : ℝ), _⟩ = unitInterval.symm ⟨2 * (b : ℝ), _⟩ :=
            radialPath_injective i t hval
          have h2 := congrArg (fun r : I ↦ (unitInterval.symm r : ℝ)) hsym
          simp only [unitInterval.symm_symm] at h2
          exact Subtype.ext (by linarith)
        · have hb0 : 2 * (b : ℝ) - 1 ≠ 0 := by linarith
          change radialPath i t (unitInterval.symm ⟨2 * (a : ℝ), _⟩) =
            radialPath j s ⟨2 * (b : ℝ) - 1, _⟩ at hval
          simp only [radialPath, Path.coe_mk_mk, unitInterval.coe_symm_eq, hb0, ↓reduceDIte] at hval
          by_cases ha1 : 1 - 2 * (a : ℝ) = 0
          · simp only [ha1, ↓reduceDIte] at hval
            exact (center_ne_spine hval).elim
          · simp only [ha1, ↓reduceDIte] at hval
            exact (hij (Hedgehog.spine.inj hval).1).elim
        · have ha0 : 2 * (a : ℝ) - 1 ≠ 0 := by linarith
          change radialPath j s ⟨2 * (a : ℝ) - 1, _⟩ =
            radialPath i t (unitInterval.symm ⟨2 * (b : ℝ), _⟩) at hval
          simp only [radialPath, Path.coe_mk_mk, unitInterval.coe_symm_eq, ha0, ↓reduceDIte] at hval
          by_cases hb1 : 1 - 2 * (b : ℝ) = 0
          · simp only [hb1, ↓reduceDIte] at hval
            exact (center_ne_spine hval.symm).elim
          · simp only [hb1, ↓reduceDIte] at hval
            exact (hij (Hedgehog.spine.inj hval).1.symm).elim
        · have h2 := congrArg Subtype.val (radialPath_injective j s hval)
          exact Subtype.ext (by linarith)

/-- The one-point compactification of `ℝ^ℕ × Hedgehog`. -/
abbrev Space : Type := OnePoint ((ℕ → ℝ) × Hedgehog)

instance : Nonempty Space := ⟨OnePoint.infty⟩

instance : Nontrivial Space := ⟨⟨OnePoint.infty, ((0, Hedgehog.center) : (ℕ → ℝ) × Hedgehog),
  OnePoint.infty_ne_coe (0, Hedgehog.center)⟩⟩

instance : CompactSpace Space := inferInstance

/-- If `U` is an open neighbourhood of `∞` in `OnePoint X`, then its complement in `X` is
compact. -/
theorem isCompact_preimage_compl {X : Type*} [TopologicalSpace X] {U : Set (OnePoint X)}
    (hU : IsOpen U) (hinf : OnePoint.infty ∈ U) :
    IsCompact (((↑) : X → OnePoint X) ⁻¹' Uᶜ) := by
  have heq : (((↑) : X → OnePoint X) '' (((↑) : X → OnePoint X) ⁻¹' Uᶜ))ᶜ = U := by
    ext z
    cases z with
    | infty => simp [hinf]
    | coe x => simp
  exact (OnePoint.isOpen_compl_image_coe.mp (heq.symm ▸ hU)).2

/-- `Space` is `k₂`-Hausdorff since `ℝ^ℕ × Hedgehog` is Hausdorff. -/
instance kTwoHausdorff : CompactTests.KTwoHausdorff Space := by
  have ht2 : T2Space ((ℕ → ℝ) × Hedgehog) := inferInstance
  exact TopologyByExample.SatL.kTwoHausdorff_onePoint

/-- `Space` is not Hausdorff, since `ℝ^ℕ × Hedgehog` is not locally compact. -/
theorem not_t2Space : ¬ T2Space Space := by
  intro ht2
  rw [TopologyByExample.t2Space_onePoint_iff] at ht2
  have hwlc : WeaklyLocallyCompactSpace ((ℕ → ℝ) × Hedgehog) := ht2.2
  obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds ((0 : ℕ → ℝ), Hedgehog.center)
  have hK1_nhds : Prod.fst '' K ∈ 𝓝 (0 : ℕ → ℝ) := isOpenMap_fst.image_mem_nhds hKnhds
  obtain ⟨U, hUK, hUopen, h0U⟩ := mem_nhds_iff.mp hK1_nhds
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hUopen 0 h0U
  let m : ℕ := F.sup id + 1
  have hmF : m ∉ F := fun hF ↦ by
    have : m ≤ F.sup id := Finset.le_sup (f := id) hF
    omega
  have huniv_sub : (Set.univ : Set ℝ) ⊆ (fun x : ℕ → ℝ ↦ x m) '' (Prod.fst '' K) := by
    intro r _
    refine ⟨Function.update 0 m r, hUK (hsub fun k hk ↦ ?_), by simp⟩
    have hkm : k ≠ m := fun h ↦ hmF (h ▸ hk)
    simpa [Function.update_of_ne hkm] using (hu k hk).2
  have hcomp_univ : IsCompact (Set.univ : Set ℝ) :=
    ((hKcomp.image continuous_fst).image (continuous_apply m)).of_isClosed_subset isClosed_univ
      huniv_sub
  exact NoncompactSpace.noncompact_univ hcomp_univ

/-- `Space` is not KC: `{0} × {spineEnd i} ∪ {∞}` is compact and not closed. -/
theorem not_kcSpace : ¬ KCSpace Space := by
  intro hkc
  let E : Set ((ℕ → ℝ) × Hedgehog) := {p | p.1 = 0 ∧ ∃ i, p.2 = spineEnd i}
  let K : Set Space := insert OnePoint.infty ((↑) '' E)
  have hKcomp : IsCompact K := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hU hcov
    classical
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    have hcomp_compl : IsCompact (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' (U i₀)ᶜ) :=
      isCompact_preimage_compl (hU i₀) hi₀
    have hfin_idx :
        {i : OmegaOne |
          spineEnd i ∈ Prod.snd '' (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' (U i₀)ᶜ)}.Finite :=
      finite_spineEnd_inter_isCompact (hcomp_compl.image continuous_snd)
    have hfin_diff : (K \ U i₀).Finite := by
      refine (hfin_idx.image (fun i ↦ (((0 : ℕ → ℝ), spineEnd i) : Space))).subset ?_
      rintro x ⟨hxK, hxU⟩
      rcases hxK with rfl | ⟨⟨v, h⟩, ⟨rfl, i, rfl⟩, rfl⟩
      · exact (hxU hi₀).elim
      · exact ⟨i, ⟨((0 : ℕ → ℝ), spineEnd i), hxU, rfl⟩, rfl⟩
    obtain ⟨t, ht⟩ := hfin_diff.isCompact.elim_finite_subcover U hU fun x hx ↦ hcov hx.1
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    by_cases hx0 : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht ⟨hx, hx0⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩
  have hKclosed : IsClosed K := hkc.isClosed_of_isCompact K hKcomp
  have hcl : (((0 : ℕ → ℝ), Hedgehog.center) : Space) ∈ closure K := by
    rw [mem_closure_iff]
    intro U hU hmem
    have hopen : IsOpen (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' U) :=
      hU.preimage OnePoint.continuous_coe
    obtain ⟨W₁, W₂, hW₁, hW₂, h0W₁, hcW₂, hsub⟩ :=
      isOpen_prod_iff.mp hopen 0 Hedgehog.center hmem
    obtain ⟨hcnt, -⟩ := hW₂.2 hcW₂
    have hne :
        (Set.univ \
          {i : OmegaOne | ∃ t : Set.Ioc (0 : ℝ) 1, Hedgehog.spine i t ∉ W₂}).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      exact not_countable_univ (hcnt.mono hempty)
    obtain ⟨i, -, hi⟩ := hne
    have hsi : spineEnd i ∈ W₂ := by
      by_contra hnot
      exact hi ⟨⟨1, zero_lt_one, le_rfl⟩, hnot⟩
    exact ⟨(((0 : ℕ → ℝ), spineEnd i) : Space), hsub ⟨h0W₁, hsi⟩,
      Or.inr ⟨(0, spineEnd i), ⟨rfl, i, rfl⟩, rfl⟩⟩
  rw [hKclosed.closure_eq] at hcl
  rcases hcl with h | ⟨p, ⟨-, i, hi⟩, heq⟩
  · exact OnePoint.coe_ne_infty _ h
  · have := congrArg Prod.snd (OnePoint.coe_injective heq)
    rw [hi] at this
    cases this

/-- Coordinate ray `s ↦ p + (s / (1 - s)) • e_m` on slice `h`, tending to `∞`. -/
def rayToInfty (p : ℕ → ℝ) (h : Hedgehog) (m : ℕ) :
    Path ((p, h) : Space) OnePoint.infty where
  toFun s :=
    if hs : (s : ℝ) = 1 then OnePoint.infty
    else ((Function.update p m (p m + (s : ℝ) / (1 - (s : ℝ))), h) : Space)
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro s
    by_cases hs : (s : ℝ) = 1
    · rw [ContinuousAt, tendsto_nhds]
      intro U hU hmem
      have hinf : OnePoint.infty ∈ U := by simpa [hs] using hmem
      have hK : IsCompact (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' Uᶜ) :=
        isCompact_preimage_compl hU hinf
      have hKm : IsCompact ((fun x : (ℕ → ℝ) × Hedgehog ↦ x.1 m) ''
          (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' Uᶜ)) :=
        hK.image ((continuous_apply m).comp continuous_fst)
      obtain ⟨B, hB⟩ := hKm.isBounded.subset_closedBall (0 : ℝ)
      let M : ℝ := max (|B| + |p m| + 1) 1
      have hMpos : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
      let δ : ℝ := M / (M + 1)
      have hδlt : δ < 1 := (div_lt_one (by linarith)).mpr (by linarith)
      have hopen : IsOpen {r : I | δ < (r : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      filter_upwards [hopen.mem_nhds (by change δ < (s : ℝ); rw [hs]; exact hδlt)] with r hr
      rw [mem_preimage]
      split_ifs with hr1
      · exact hinf
      · by_contra hnotU
        have h1r : 0 < 1 - (r : ℝ) := sub_pos.mpr (lt_of_le_of_ne r.property.2 hr1)
        have hgtM : M < (r : ℝ) / (1 - (r : ℝ)) := by
          rw [lt_div_iff₀ h1r]
          have h1 : M < (r : ℝ) * (M + 1) := (div_lt_iff₀ (by linarith)).mp hr
          linarith
        have hmem_m : p m + (r : ℝ) / (1 - (r : ℝ)) ∈
            (fun x : (ℕ → ℝ) × Hedgehog ↦ x.1 m) ''
              (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' Uᶜ) := by
          refine ⟨(Function.update p m (p m + (r : ℝ) / (1 - (r : ℝ))), h), hnotU, ?_⟩
          simp
        have hleB : |p m + (r : ℝ) / (1 - (r : ℝ))| ≤ B := by
          simpa [Real.dist_eq] using hB hmem_m
        have h1 : p m + (r : ℝ) / (1 - (r : ℝ)) ≤ |B| :=
          (le_abs_self _).trans (hleB.trans (le_abs_self _))
        have h2 : |B| + |p m| + 1 ≤ M := le_max_left _ _
        have h3 : -|p m| ≤ p m := neg_abs_le (p m)
        linarith
    · have h1s : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs
      let g : I → (ℕ → ℝ) × Hedgehog := fun r ↦
        (Function.update p m (p m + (r : ℝ) / (1 - (r : ℝ))), h)
      have hcont_g : ContinuousAt g s := by
        refine ContinuousAt.prodMk ?_ continuousAt_const
        rw [continuousAt_pi]
        intro k
        by_cases hkm : k = m
        · subst hkm
          have hfun : (fun r : I ↦ Function.update p k (p k + (r : ℝ) / (1 - (r : ℝ))) k) =
              fun r : I ↦ p k + (r : ℝ) / (1 - (r : ℝ)) := by
            ext r; simp
          rw [hfun]
          exact continuousAt_const.add (continuous_subtypeVal.continuousAt.div
            (continuousAt_const.sub continuous_subtypeVal.continuousAt) (by linarith))
        · have hfun : (fun r : I ↦ Function.update p m (p m + (r : ℝ) / (1 - (r : ℝ))) k) =
              fun _ ↦ p k := by
            ext r; simp [hkm]
          rw [hfun]
          exact continuousAt_const
      have hcont_comp : ContinuousAt (fun r : I ↦ (g r : Space)) s :=
        (OnePoint.continuous_coe.continuousAt).comp hcont_g
      have hopen : IsOpen {r : I | (r : ℝ) < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      refine hcont_comp.congr ?_
      filter_upwards [hopen.mem_nhds h1s] with r hr
      simp [g, ne_of_lt hr]
  source' := by simp
  target' := by simp

theorem rayToInfty_injective (p : ℕ → ℝ) (h : Hedgehog) (m : ℕ) :
    Function.Injective (rayToInfty p h m) := by
  intro a b hab
  dsimp [rayToInfty] at hab
  split_ifs at hab with ha hb hb
  · exact Subtype.ext (ha.trans hb.symm)
  · exact (OnePoint.infty_ne_coe _ hab).elim
  · exact (OnePoint.coe_ne_infty _ hab).elim
  · have hpair := OnePoint.coe_injective hab
    have hm := congrFun (congrArg Prod.fst hpair) m
    simp only [Function.update_self, add_right_inj] at hm
    have h1a : 1 - (a : ℝ) ≠ 0 := sub_ne_zero.mpr (Ne.symm ha)
    have h1b : 1 - (b : ℝ) ≠ 0 := sub_ne_zero.mpr (Ne.symm hb)
    have hmul : (a : ℝ) * (1 - (b : ℝ)) = (b : ℝ) * (1 - (a : ℝ)) :=
      (div_eq_div_iff h1a h1b).mp hm
    exact Subtype.ext (by linarith)

/-- Given an open neighbourhood `U` of `∞` and `(p, h) ∈ U`, there is a coordinate `m` avoiding
a given `Finset ℕ` whose ray `rayToInfty p h m` lies entirely in `U`. -/
theorem exists_ray_subset_open {U : Set Space} (hU : IsOpen U) (hinf : OnePoint.infty ∈ U)
    {p : ℕ → ℝ} {h : Hedgehog} (hmem : ((p, h) : Space) ∈ U) (avoid : Finset ℕ) :
    ∃ m : ℕ, m ∉ avoid ∧ ∀ s : I, rayToInfty p h m s ∈ U := by
  have hopen_slice : IsOpen {x : ℕ → ℝ | ((x, h) : Space) ∈ U} := by
    have hcont : Continuous (fun x : ℕ → ℝ ↦ ((x, h) : Space)) :=
      OnePoint.continuous_coe.comp (continuous_id.prodMk continuous_const)
    exact hU.preimage hcont
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hopen_slice p hmem
  let m : ℕ := (F ∪ avoid).sup id + 1
  have hmF : m ∉ F := fun hF ↦ by
    have : m ≤ (F ∪ avoid).sup id := Finset.le_sup (f := id) (Finset.mem_union_left avoid hF)
    omega
  have hmA : m ∉ avoid := fun hA ↦ by
    have : m ≤ (F ∪ avoid).sup id := Finset.le_sup (f := id) (Finset.mem_union_right F hA)
    omega
  refine ⟨m, hmA, fun s ↦ ?_⟩
  dsimp [rayToInfty]
  split_ifs with hs
  · exact hinf
  · apply hsub
    intro k hk
    have hkm : k ≠ m := fun h' ↦ hmF (h' ▸ hk)
    simpa [Function.update_of_ne hkm] using (hu k hk).2

/-- Every open neighbourhood of `∞` in `Space` is arc connected. -/
theorem arcConnectedSpace_open_infty {U : Set Space} (hU : IsOpen U) (hinf : OnePoint.infty ∈ U) :
    InjectivelyPathConnectedSpace U := by
  constructor
  rintro ⟨u, hu⟩ ⟨v, hv⟩ huv
  have hne : u ≠ v := fun h ↦ huv (Subtype.ext h)
  cases u with
  | none =>
    cases v with
    | none => exact (hne rfl).elim
    | some q =>
      obtain ⟨m, -, hm⟩ := exists_ray_subset_open hU hinf hv ∅
      let r := (rayToInfty q.1 q.2 m).symm
      let p : Path (⟨OnePoint.infty, hu⟩ : U) ⟨(q : Space), hv⟩ :=
        { toFun := fun s ↦ ⟨r s, hm (unitInterval.symm s)⟩
          continuous_toFun := r.continuous.subtype_mk _
          source' := Subtype.ext r.source
          target' := Subtype.ext r.target }
      refine ⟨p, fun a b h ↦ ?_⟩
      have hsym := rayToInfty_injective q.1 q.2 m (congrArg Subtype.val h)
      simpa using congrArg unitInterval.symm hsym
  | some x =>
    cases v with
    | none =>
      obtain ⟨m, -, hm⟩ := exists_ray_subset_open hU hinf hu ∅
      let r := rayToInfty x.1 x.2 m
      let p : Path (⟨(x : Space), hu⟩ : U) ⟨OnePoint.infty, hv⟩ :=
        { toFun := fun s ↦ ⟨r s, hm s⟩
          continuous_toFun := r.continuous.subtype_mk _
          source' := Subtype.ext r.source
          target' := Subtype.ext r.target }
      exact ⟨p, fun a b h ↦ rayToInfty_injective x.1 x.2 m (congrArg Subtype.val h)⟩
    | some y =>
      have hxy : x ≠ y := fun h ↦ hne (congrArg _ h)
      have hdisj_choice :
          ∃ m₁ m₂ : ℕ, (∀ s : I, rayToInfty x.1 x.2 m₁ s ∈ U) ∧
            (∀ s : I, rayToInfty y.1 y.2 m₂ s ∈ U) ∧
            ∀ a b : I, (a : ℝ) ≠ 1 → (b : ℝ) ≠ 1 →
              rayToInfty x.1 x.2 m₁ a ≠ rayToInfty y.1 y.2 m₂ b := by
        by_cases hh : x.2 = y.2
        · have hx1y1 : x.1 ≠ y.1 := fun h ↦ hxy (Prod.ext h hh)
          obtain ⟨k₀, hk₀⟩ : ∃ k₀, x.1 k₀ ≠ y.1 k₀ := Function.ne_iff.mp hx1y1
          obtain ⟨m₁, hm₁, hsub₁⟩ := exists_ray_subset_open hU hinf hu {k₀}
          obtain ⟨m₂, hm₂, hsub₂⟩ := exists_ray_subset_open hU hinf hv {k₀}
          have hm₁' : k₀ ≠ m₁ := fun h ↦ hm₁ (Finset.mem_singleton.mpr h.symm)
          have hm₂' : k₀ ≠ m₂ := fun h ↦ hm₂ (Finset.mem_singleton.mpr h.symm)
          refine ⟨m₁, m₂, hsub₁, hsub₂, fun a b ha hb heq ↦ ?_⟩
          dsimp [rayToInfty] at heq
          rw [ite_eq_right_iff.mpr fun h ↦ (ha h).elim,
              ite_eq_right_iff.mpr fun h ↦ (hb h).elim] at heq
          have hpair := OnePoint.coe_injective (X := (ℕ → ℝ) × Hedgehog) heq
          have hk := congrFun (congrArg Prod.fst hpair) k₀
          simp only [Function.update_of_ne hm₁', Function.update_of_ne hm₂'] at hk
          exact hk₀ hk
        · obtain ⟨m₁, -, hsub₁⟩ := exists_ray_subset_open hU hinf hu ∅
          obtain ⟨m₂, -, hsub₂⟩ := exists_ray_subset_open hU hinf hv ∅
          refine ⟨m₁, m₂, hsub₁, hsub₂, fun a b ha hb heq ↦ ?_⟩
          dsimp [rayToInfty] at heq
          rw [ite_eq_right_iff.mpr fun h ↦ (ha h).elim,
              ite_eq_right_iff.mpr fun h ↦ (hb h).elim] at heq
          have hpair := OnePoint.coe_injective heq
          exact hh (Prod.mk.inj hpair).2
      obtain ⟨m₁, m₂, hsub₁, hsub₂, hdisj⟩ := hdisj_choice
      let q₁ : Path (⟨(x : Space), hu⟩ : U) ⟨OnePoint.infty, hinf⟩ :=
        { toFun := fun s ↦ ⟨rayToInfty x.1 x.2 m₁ s, hsub₁ s⟩
          continuous_toFun := (rayToInfty x.1 x.2 m₁).continuous.subtype_mk _
          source' := Subtype.ext (rayToInfty x.1 x.2 m₁).source
          target' := Subtype.ext (rayToInfty x.1 x.2 m₁).target }
      let q₂ : Path (⟨OnePoint.infty, hinf⟩ : U) ⟨(y : Space), hv⟩ :=
        { toFun := fun s ↦ ⟨(rayToInfty y.1 y.2 m₂).symm s, hsub₂ (unitInterval.symm s)⟩
          continuous_toFun := (rayToInfty y.1 y.2 m₂).symm.continuous.subtype_mk _
          source' := Subtype.ext (rayToInfty y.1 y.2 m₂).symm.source
          target' := Subtype.ext (rayToInfty y.1 y.2 m₂).symm.target }
      refine ⟨q₁.trans q₂, fun a b hab ↦ ?_⟩
      have h1 := Path.trans_apply q₁ q₂ a
      have h2 := Path.trans_apply q₁ q₂ b
      have hval : ((q₁.trans q₂) a).val = ((q₁.trans q₂) b).val := congrArg Subtype.val hab
      rw [h1, h2] at hval
      split_ifs at hval with ha hb hb
      · have h2 := congrArg Subtype.val (rayToInfty_injective x.1 x.2 m₁ hval)
        exact Subtype.ext (by linarith)
      · have hb0 : (1 - (2 * (b : ℝ) - 1)) ≠ 1 := by linarith
        by_cases ha1 : 2 * (a : ℝ) = 1
        · change rayToInfty x.1 x.2 m₁ ⟨2 * (a : ℝ), _⟩ =
            rayToInfty y.1 y.2 m₂ (unitInterval.symm ⟨2 * (b : ℝ) - 1, _⟩) at hval
          dsimp [rayToInfty] at hval
          simp only [ha1, hb0, ↓reduceIte] at hval
          exact (OnePoint.infty_ne_coe _ hval).elim
        · exact (hdisj _ _ ha1 hb0 hval).elim
      · have ha0 : (1 - (2 * (a : ℝ) - 1)) ≠ 1 := by linarith
        by_cases hb1 : 2 * (b : ℝ) = 1
        · change rayToInfty y.1 y.2 m₂ (unitInterval.symm ⟨2 * (a : ℝ) - 1, _⟩) =
            rayToInfty x.1 x.2 m₁ ⟨2 * (b : ℝ), _⟩ at hval
          dsimp [rayToInfty] at hval
          simp only [hb1, ha0, ↓reduceIte] at hval
          exact (OnePoint.coe_ne_infty _ hval).elim
        · exact (hdisj _ _ hb1 ha0 hval.symm).elim
      · have hsym := rayToInfty_injective y.1 y.2 m₂ hval
        have h2 := congrArg (fun r : I ↦ (unitInterval.symm r : ℝ)) hsym
        simp only [unitInterval.symm_symm] at h2
        exact Subtype.ext (by linarith)

/-- `Space` is arc connected (hence path connected). -/
instance arcConnectedSpace : InjectivelyPathConnectedSpace Space := by
  have h := arcConnectedSpace_open_infty isOpen_univ (mem_univ OnePoint.infty)
  exact injectivelyPathConnectedSpace_of_homeomorph (Homeomorph.Set.univ Space) h

/-- A product of a convex subset of `ℕ → ℝ` and an injectively path-connected subset of `Hedgehog`
is injectively path connected. -/
theorem arcConnectedSpace_prod_convex {B : Set (ℕ → ℝ)} (hB : Convex ℝ B)
    {W : Set Hedgehog} (hW : InjectivelyPathConnectedSpace W) :
    InjectivelyPathConnectedSpace (B ×ˢ W) := by
  constructor
  rintro ⟨⟨x₁, h₁⟩, hx₁, hh₁⟩ ⟨⟨x₂, h₂⟩, hx₂, hh₂⟩ hne
  by_cases hh : h₁ = h₂
  · subst hh
    have hx : x₁ ≠ x₂ := fun h ↦ hne (Subtype.ext (Prod.ext h rfl))
    let f : I → (ℕ → ℝ) := fun r ↦ (1 - (r : ℝ)) • x₁ + (r : ℝ) • x₂
    have hf_cont : Continuous f :=
      ((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
        (continuous_subtypeVal.smul continuous_const)
    have hf_mem : ∀ r : I, f r ∈ B := fun r ↦
      hB hx₁ hx₂ (sub_nonneg.mpr r.property.2) r.property.1 (sub_add_cancel 1 (r : ℝ))
    let p : Path (⟨(x₁, h₁), hx₁, hh₁⟩ : B ×ˢ W) ⟨(x₂, h₁), hx₂, hh₂⟩ :=
      { toFun := fun r ↦ ⟨(f r, h₁), hf_mem r, hh₁⟩
        continuous_toFun := (hf_cont.prodMk continuous_const).subtype_mk _
        source' := Subtype.ext (by simp [f])
        target' := Subtype.ext (by simp [f]) }
    refine ⟨p, fun a b hab ↦ ?_⟩
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hx
    have hval := congrFun (congrArg (fun z : B ×ˢ W ↦ z.val.1) hab) k
    dsimp [p, f] at hval
    have hdiff : ((a : ℝ) - (b : ℝ)) * (x₂ k - x₁ k) = 0 := by linarith
    rcases mul_eq_zero.mp hdiff with h1 | h2
    · exact Subtype.ext (sub_eq_zero.mp h1)
    · exact (hk (sub_eq_zero.mp h2).symm).elim
  · obtain ⟨γ, hγ⟩ :=
      hW.exists_injective_path ⟨h₁, hh₁⟩ ⟨h₂, hh₂⟩ (fun h ↦ hh (congrArg Subtype.val h))
    let f : I → (ℕ → ℝ) := fun r ↦ (1 - (r : ℝ)) • x₁ + (r : ℝ) • x₂
    have hf_cont : Continuous f :=
      ((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
        (continuous_subtypeVal.smul continuous_const)
    have hf_mem : ∀ r : I, f r ∈ B := fun r ↦
      hB hx₁ hx₂ (sub_nonneg.mpr r.property.2) r.property.1 (sub_add_cancel 1 (r : ℝ))
    let p : Path (⟨(x₁, h₁), hx₁, hh₁⟩ : B ×ˢ W) ⟨(x₂, h₂), hx₂, hh₂⟩ :=
      { toFun := fun r ↦ ⟨(f r, (γ r).val), hf_mem r, (γ r).property⟩
        continuous_toFun := (hf_cont.prodMk (continuous_subtypeVal.comp γ.continuous)).subtype_mk _
        source' := Subtype.ext (Prod.ext (by simp [f]) (congrArg Subtype.val γ.source))
        target' := Subtype.ext (Prod.ext (by simp [f]) (congrArg Subtype.val γ.target)) }
    refine ⟨p, fun a b hab ↦ hγ (Subtype.ext ?_)⟩
    exact congrArg (fun z : B ×ˢ W ↦ z.val.2) hab

/-- Every open neighbourhood of a point in `Hedgehog` contains an arc-connected open
neighbourhood. -/
theorem locallyArcConnectedSpace_hedgehog : LocallyInjectivelyPathConnectedSpace Hedgehog := by
  constructor
  intro h U hU hhU
  cases h with
  | center =>
    obtain ⟨hcnt, hε⟩ := hU.2 hhU
    let C := {i : OmegaOne | ∃ t : Set.Ioc (0 : ℝ) 1, Hedgehog.spine i t ∉ U}
    choose ε hεpos hεmem using hε
    refine ⟨starNhd C ε, isOpen_starNhd hcnt hεpos, Or.inl rfl, ?_, arcConnectedSpace_starNhd C ε⟩
    rintro x (rfl | ⟨i, t, rfl, hi | hlt⟩)
    · exact hhU
    · by_contra hnot
      exact hi ⟨t, hnot⟩
    · exact hεmem i t hlt
  | spine i t =>
    have hopen : IsOpen {s : Set.Ioc (0 : ℝ) 1 | Hedgehog.spine i s ∈ U} := hU.1 i
    rw [Metric.isOpen_iff] at hopen
    obtain ⟨δ, hδpos, hball⟩ := hopen t hhU
    let J : Set (Set.Ioc (0 : ℝ) 1) := Metric.ball t δ
    have hJopen : IsOpen J := Metric.isOpen_ball
    refine ⟨Hedgehog.spine i '' J, isOpen_spine_image i hJopen,
      ⟨t, Metric.mem_ball_self hδpos, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact hball hs
    · constructor
      rintro ⟨_, ⟨a, ha, rfl⟩⟩ ⟨_, ⟨b, hb, rfl⟩⟩ hab
      have hne : a.val ≠ b.val :=
        fun h ↦ hab (Subtype.ext (congrArg (Hedgehog.spine i) (Subtype.ext h)))
      let f : I → Set.Ioc (0 : ℝ) 1 := fun r ↦
        ⟨(1 - (r : ℝ)) * a.val + (r : ℝ) * b.val,
         by
           by_cases hr0 : (r : ℝ) = 0
           · simp [hr0, a.property.1]
           · have h1 : 0 ≤ (1 - (r : ℝ)) * a.val :=
               mul_nonneg (sub_nonneg.mpr r.property.2) (le_of_lt a.property.1)
             linarith [mul_pos (lt_of_le_of_ne r.property.1 (Ne.symm hr0)) b.property.1],
         by nlinarith [r.property.1, r.property.2, a.property.2, b.property.2]⟩
      have hf_cont : Continuous f :=
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      have hf_mem : ∀ r : I, f r ∈ J := by
        intro r
        change dist (f r).val t.val < δ
        rw [Real.dist_eq]
        have ha' : |a.val - t.val| < δ := by
          simpa [J, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using ha
        have hb' : |b.val - t.val| < δ := by
          simpa [J, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hb
        have heq :
            (f r).val - t.val = (1 - (r : ℝ)) * (a.val - t.val) + (r : ℝ) * (b.val - t.val) := by
          dsimp [f]; ring
        rw [heq]
        calc |(1 - (r : ℝ)) * (a.val - t.val) + (r : ℝ) * (b.val - t.val)|
            ≤ |(1 - (r : ℝ)) * (a.val - t.val)| + |(r : ℝ) * (b.val - t.val)| := abs_add_le _ _
          _ = (1 - (r : ℝ)) * |a.val - t.val| + (r : ℝ) * |b.val - t.val| := by
              rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr r.property.2),
                abs_of_nonneg r.property.1]
          _ < (1 - (r : ℝ)) * δ + (r : ℝ) * δ := by
              by_cases hr0 : (r : ℝ) = 0
              · simp [hr0, ha']
              · have hrpos : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 (Ne.symm hr0)
                have h1 : (1 - (r : ℝ)) * |a.val - t.val| ≤ (1 - (r : ℝ)) * δ :=
                  mul_le_mul_of_nonneg_left (le_of_lt ha') (sub_nonneg.mpr r.property.2)
                have h2 : (r : ℝ) * |b.val - t.val| < (r : ℝ) * δ :=
                  mul_lt_mul_of_pos_left hb' hrpos
                linarith
          _ = δ := by ring
      let p : Path (⟨Hedgehog.spine i a, ⟨a, ha, rfl⟩⟩ : Hedgehog.spine i '' J)
          ⟨Hedgehog.spine i b, ⟨b, hb, rfl⟩⟩ :=
        { toFun := fun r ↦ ⟨Hedgehog.spine i (f r), ⟨f r, hf_mem r, rfl⟩⟩
          continuous_toFun := ((continuous_spine i).comp hf_cont).subtype_mk _
          source' := Subtype.ext (by simp [f])
          target' := Subtype.ext (by simp [f]) }
      refine ⟨p, fun r₁ r₂ heq ↦ ?_⟩
      have hval : (1 - (r₁ : ℝ)) * a.val + (r₁ : ℝ) * b.val =
          (1 - (r₂ : ℝ)) * a.val + (r₂ : ℝ) * b.val :=
        congrArg Subtype.val (Hedgehog.spine.inj (congrArg Subtype.val heq)).2
      have hdiff : ((r₁ : ℝ) - (r₂ : ℝ)) * (b.val - a.val) = 0 := by linarith
      rcases mul_eq_zero.mp hdiff with h1 | h2
      · exact Subtype.ext (sub_eq_zero.mp h1)
      · exact (hne (sub_eq_zero.mp h2).symm).elim

/-- `Space` is locally arc connected (hence locally path connected). -/
instance locallyArcConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  constructor
  intro u U hU huU
  cases u with
  | none =>
    exact ⟨U, hU, huU, subset_rfl, arcConnectedSpace_open_infty hU huU⟩
  | some x =>
    have hpre : IsOpen (((↑) : (ℕ → ℝ) × Hedgehog → Space) ⁻¹' U) :=
      hU.preimage OnePoint.continuous_coe
    obtain ⟨U₁, U₂, hU₁, hU₂, hx₁, hx₂, hsub⟩ := isOpen_prod_iff.mp hpre x.1 x.2 huU
    obtain ⟨F, v, hv, hv_sub⟩ := isOpen_pi_iff.mp hU₁ x.1 hx₁
    have hε_exists : ∀ k ∈ F, ∃ δ > (0 : ℝ), Metric.ball (x.1 k) δ ⊆ v k := fun k hk ↦
      Metric.isOpen_iff.mp (hv k hk).1 (x.1 k) (hv k hk).2
    choose δ hδpos hδsub using hε_exists
    let B : Set (ℕ → ℝ) := {y | ∀ k (hk : k ∈ F), y k ∈ Metric.ball (x.1 k) (δ k hk)}
    have hBopen : IsOpen B := by
      have heq : B = ⋂ k ∈ F.attach,
          (fun y : ℕ → ℝ ↦ y k.val) ⁻¹' Metric.ball (x.1 k.val) (δ k.val k.property) := by
        ext y
        simp [B]
      rw [heq]
      exact isOpen_biInter_finset fun k _ ↦ Metric.isOpen_ball.preimage (continuous_apply k.val)
    have hBconv : Convex ℝ B := by
      intro y₁ hy₁ y₂ hy₂ a b ha hb hab k hk
      exact (convex_ball (x.1 k) (δ k hk)) (hy₁ k hk) (hy₂ k hk) ha hb hab
    have hxB : x.1 ∈ B := fun k hk ↦ Metric.mem_ball_self (hδpos k hk)
    have hBU₁ : B ⊆ U₁ := fun y hy ↦ hv_sub fun k hk ↦ hδsub k hk (hy k hk)
    obtain ⟨W, hWopen, hxW, hWU₂, hWarc⟩ :=
      locallyArcConnectedSpace_hedgehog.exists_open x.2 U₂ hU₂ hx₂
    let V : Set Space := (↑) '' (B ×ˢ W)
    have hVopen : IsOpen V :=
      OnePoint.isOpenEmbedding_coe.isOpenMap _ (hBopen.prod hWopen)
    have hxV : (x : Space) ∈ V := ⟨x, ⟨hxB, hxW⟩, rfl⟩
    have hVU : V ⊆ U := by
      rintro _ ⟨y, ⟨hyB, hyW⟩, rfl⟩
      exact hsub ⟨hBU₁ hyB, hWU₂ hyW⟩
    have hVarc : InjectivelyPathConnectedSpace V := by
      have he : (B ×ˢ W : Set ((ℕ → ℝ) × Hedgehog)) ≃ₜ V :=
        { toFun := fun z ↦ ⟨(z.val : Space), ⟨z.val, z.property, rfl⟩⟩
          invFun := fun z ↦ ⟨Classical.choose z.property, (Classical.choose_spec z.property).1⟩
          left_inv := fun z ↦ Subtype.ext (OnePoint.coe_injective
            (Classical.choose_spec (show (z.val : Space) ∈ V from ⟨z.val, z.property, rfl⟩)).2)
          right_inv := fun z ↦ Subtype.ext (Classical.choose_spec z.property).2
          continuous_toFun := (OnePoint.continuous_coe.comp continuous_subtypeVal).subtype_mk _
          continuous_invFun := by
            rw [continuous_induced_rng]
            have hemb := OnePoint.isOpenEmbedding_coe (X := (ℕ → ℝ) × Hedgehog)
            rw [hemb.isEmbedding.continuous_iff]
            have hcomp : ((↑) : (ℕ → ℝ) × Hedgehog → Space) ∘ Subtype.val ∘
                (fun z : V ↦
                  (⟨Classical.choose z.property, (Classical.choose_spec z.property).1⟩ :
                    (B ×ˢ W : Set ((ℕ → ℝ) × Hedgehog)))) = Subtype.val := by
              ext z
              exact (Classical.choose_spec z.property).2
            rw [hcomp]
            exact continuous_subtypeVal }
      exact injectivelyPathConnectedSpace_of_homeomorph he
        (arcConnectedSpace_prod_convex hBconv hWarc)
    exact ⟨V, hVopen, hxV, hVU, hVarc⟩

end TopologyByExample.SatW2CocountableHedgehog

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.RealcompactBetaBouquet
section _Consolidated_002

/-!
# The realcompact Knaster–Kuratowski bouquet over βℕ

Its compact base gives paracompactness. The bouquet has cardinality two to the
continuum and hence is realcompact. The copy of βℕ obstructs complete normality,
radiality and countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.ListWedge.BetaBouquet

/-- There are two to the continuum many petals, each of size continuum. -/
theorem cardinal : #BetaBouquet = 2 ^ 𝔠 := by
  rw [KnasterDowkerBouquet.card, UltrafilterCardinalities.stoneCech,
    max_eq_left (cantor _).le]

/-- Paracompactness and the cardinal bound give realcompactness. -/
theorem realcompactSpace : RealcompactSpace BetaBouquet := by
  have := paracompactSpace
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.two_continuum cardinal.le)

/-- The copy of βℕ precludes complete normality. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace BetaBouquet :=
  CompactHausdorff.containsBetaNat_not_completelyNormal

/-- Perfect normality would imply complete normality. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace BetaBouquet :=
  fun _ ↦ not_completelyNormalSpace inferInstance

/-- A hereditarily paracompact Hausdorff space would be completely normal. -/
theorem not_hereditarilyParacompactSpace : ¬ HereditarilyParacompactSpace BetaBouquet :=
  fun _ ↦ not_completelyNormalSpace CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-- No radial space contains a copy of βℕ. -/
theorem not_radialSpace : ¬ RadialSpace BetaBouquet := containsBetaNat_not_radialSpace

/-- The copy of βℕ has uncountable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace BetaBouquet :=
  CompactHausdorff.containsBetaNat_not_countablyTight

/-- The compact nonmetrizable base cannot have a coarser metric topology. -/
theorem not_submetrizableSpace : ¬ SubmetrizableSpace BetaBouquet :=
  SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat

end TopologyByExample.ListWedge.BetaBouquet

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SmallFedorchuk
section _Consolidated_003

/-!
# A countably compact anticompact subspace of Fedorchuk's compactum

Close a countably infinite subset under a choice of cluster points of sequences.
The resulting subspace has cardinality at most continuum, so under CH all its compact
subsets are sequentially compact. Sequential discreteness then makes them finite.
Doubling a nonisolated point in either space preserves countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample

open OrdinalCombinatorics

namespace SmallFedorchuk

private def arity : Option ℕ → Type
  | none => ℕ
  | some _ => Empty

private theorem tree_bound : #(WType arity) ≤ 𝔠 := by
  apply WType.cardinalMk_le_of_le
  refine (Cardinal.sum_le_sum _ (fun _ : Option ℕ ↦ 𝔠) ?_).trans ?_
  · intro i
    cases i with
    | none => exact (show 𝔠 ^ #ℕ ≤ 𝔠 by rw [mk_nat, continuum_power_aleph0])
    | some n => simpa [arity] using one_le_aleph0.trans aleph0_le_continuum
  · simp only [Cardinal.sum_const, lift_id]
    exact (mul_le_mul' mk_le_aleph0 le_rfl).trans_eq aleph0_mul_continuum

variable {X : Type} [TopologicalSpace X] [CountablyCompactSpace X]

private theorem exists_cluster (u : ℕ → X) : ∃ x, MapClusterPt x atTop u := by
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt u (by simp)
  exact ⟨x, hx⟩

private def eval (e : ℕ ↪ X) : WType arity → X
  | ⟨some n, _⟩ => e n
  | ⟨none, t⟩ => (exists_cluster (fun n ↦ eval e (t n))).choose

/-- Every infinite countably compact space contains an infinite countably compact
subspace of cardinality at most continuum. -/
theorem exists_small_countablyCompact [Infinite X] :
    ∃ S : Set X, S.Infinite ∧ #S ≤ 𝔠 ∧ CountablyCompactSpace S := by
  let e := Infinite.natEmbedding X
  refine ⟨range (eval e), ?_, Cardinal.mk_range_le.trans tree_bound, ?_⟩
  · apply (infinite_range_of_injective e.injective).mono
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨some n, Empty.elim⟩, rfl⟩
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  choose t ht using fun n ↦ (u n).property
  let w : WType arity := ⟨none, t⟩
  refine ⟨⟨eval e w, mem_range_self _⟩, trivial, ?_⟩
  apply IsInducing.subtypeVal.mapClusterPt_iff.mp
  rw [MapClusterPt, map_map]
  have he : Subtype.val ∘ u = fun n ↦ eval e (t n) := funext fun n ↦ (ht n).symm
  rw [he]
  exact (exists_cluster (fun n ↦ eval e (t n))).choose_spec

private theorem exists_small (d : Diamond) :
    ∃ S : Set (Fedorchuk.Space d), S.Infinite ∧ #S ≤ 𝔠 ∧ CountablyCompactSpace S := by
  have : Infinite (Fedorchuk.Space d) := not_finite_iff_infinite.mp (Fedorchuk.not_finite d)
  exact exists_small_countablyCompact

/-- A countably compact subspace of Fedorchuk's compactum generated by a countable seed. -/
def carrier (d : Diamond) : Set (Fedorchuk.Space d) := (exists_small d).choose

/-- The chosen subspace with the subspace topology. -/
abbrev Space (d : Diamond) := ↥(carrier d)

/-- The countable seed is infinite. -/
theorem not_finite (d : Diamond) : ¬Finite (Space d) :=
  not_finite_iff_infinite.mpr (exists_small d).choose_spec.1.to_subtype

/-- The subspace is nonempty. -/
theorem nonempty (d : Diamond) : Nonempty (Space d) :=
  (exists_small d).choose_spec.1.nonempty.to_subtype

/-- The subspace is Hausdorff. -/
theorem t2Space (d : Diamond) : T2Space (Space d) := inferInstance

/-- The chosen cluster points ensure countable compactness. -/
theorem countablyCompactSpace (d : Diamond) : CountablyCompactSpace (Space d) :=
  (exists_small d).choose_spec.2.2

/-- Only continuum many well-founded countably branching trees are needed. -/
theorem cardinalityAtMostContinuum (d : Diamond) : CardinalityAtMostContinuum (Space d) :=
  (exists_small d).choose_spec.2.1

/-- Countable tightness passes to the chosen subspace. -/
theorem countablyTightSpace (d : Diamond) : CountablyTightSpace (Space d) := by
  refine ⟨fun A p hp ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hp
  obtain ⟨B, hB, hc, hb⟩ := (Fedorchuk.countablyTightSpace d).out
    (Subtype.val '' A) p.val hp
  refine ⟨Subtype.val ⁻¹' B, (preimage_mono hB).trans
    (preimage_image_eq _ Subtype.val_injective).le, hc.preimage Subtype.val_injective, ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hB.trans (image_subset_range _ _))]
  exact hb

/-- The compactum has no convergent sequence with infinite range. -/
theorem sequentiallyDiscrete_ambient (d : Diamond) :
    SequentiallyDiscreteSpace (Fedorchuk.Space d) :=
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    Fedorchuk.not_hasNontrivialConvergentSequence

/-- Under CH every compact subset is sequentially compact by its cardinality, and hence
finite by sequential discreteness. -/
theorem anticompactSpace (d : Diamond) : AnticompactSpace (Space d) where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have hcard : CardinalityAtMostContinuum K :=
      (Cardinal.mk_subtype_le _).trans (cardinalityAtMostContinuum d)
    have hs : SeqCompactSpace K :=
      CompactHausdorff.not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
        (by rw [Diamond.continuum_hypothesis d]; exact (Cardinal.cantor _).ne') hcard
    have : SequentiallyDiscreteSpace K := by
      refine ⟨fun u x hx ↦ ?_⟩
      have ht := ((continuous_subtypeVal.comp continuous_subtypeVal).tendsto x).comp hx
      exact ((sequentiallyDiscrete_ambient d).eventually_eq_of_tendsto _ _ ht).mono
        fun _ he ↦ Subtype.ext (Subtype.ext he)
    exact Set.finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end SmallFedorchuk

private theorem exists_nonisolated {X : Type} [TopologicalSpace X]
    (hc : CountablyCompactSpace X) (hi : ¬Finite X) : ∃ x : X, (𝓝[≠] x).NeBot := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  obtain ⟨p, -, hp⟩ := hc.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_refl _) infinite_univ
  rw [accPt_principal_iff_nhdsWithin, ← compl_eq_univ_sdiff] at hp
  exact ⟨p, hp⟩

namespace DoubleSmallFedorchuk

/-- Choose a nonisolated point of the countably compact subspace. -/
def point (d : Diamond) : SmallFedorchuk.Space d :=
  (exists_nonisolated (SmallFedorchuk.countablyCompactSpace d) (SmallFedorchuk.not_finite d)).choose

/-- Double a nonisolated point of the countably compact subspace. -/
abbrev Space (d : Diamond) := WithOrigins (SmallFedorchuk.Space d) (point d) Bool

/-- Either origin witnesses nonemptiness. -/
theorem nonempty (d : Diamond) : Nonempty (Space d) := inferInstance

/-- Either sheet witnesses infinitude. -/
theorem not_finite (d : Diamond) : ¬Finite (Space d) := fun _ ↦
  SmallFedorchuk.not_finite d (Finite.of_injective
    (WithOrigins.chart false : SmallFedorchuk.Space d → Space d)
    (WithOrigins.chart_injective false))

/-- Singletons are closed. -/
theorem t1Space (d : Diamond) : T1Space (Space d) := inferInstance

/-- The origins have no disjoint neighbourhoods. -/
theorem not_t2Space (d : Diamond) : ¬T2Space (Space d) := by
  have : (𝓝[≠] (point d)).NeBot :=
    (exists_nonisolated (SmallFedorchuk.countablyCompactSpace d)
      (SmallFedorchuk.not_finite d)).choose_spec
  exact WithOrigins.not_t2Space

/-- Countable compactness follows from the two-sheet cover. -/
theorem countablyCompactSpace (d : Diamond) : CountablyCompactSpace (Space d) :=
  have := SmallFedorchuk.countablyCompactSpace d
  WithOrigins.countablyCompactSpace

/-- Compact subsets project onto finite sets. -/
theorem anticompactSpace (d : Diamond) : AnticompactSpace (Space d) :=
  have := SmallFedorchuk.anticompactSpace d
  WithOrigins.anticompactSpace

/-- Countable tightness follows from the open sheets. -/
theorem countablyTightSpace (d : Diamond) : CountablyTightSpace (Space d) :=
  have := SmallFedorchuk.countablyTightSpace d
  WithOrigins.countablyTightSpace

end DoubleSmallFedorchuk

namespace DoubleFedorchuk

/-- Choose a nonisolated point of the compactum. -/
def point (d : Diamond) : Fedorchuk.Space d :=
  (exists_nonisolated inferInstance (Fedorchuk.not_finite d)).choose

/-- Double a nonisolated point of Fedorchuk's compactum. -/
abbrev Space (d : Diamond) := WithOrigins (Fedorchuk.Space d) (point d) Bool

/-- Either origin witnesses nonemptiness. -/
theorem nonempty (d : Diamond) : Nonempty (Space d) := inferInstance

/-- Singletons are closed. -/
theorem t1Space (d : Diamond) : T1Space (Space d) := inferInstance

/-- The two compact sheets cover the space. -/
theorem compactSpace (d : Diamond) : CompactSpace (Space d) := WithOrigins.compactSpace

/-- The sheets are open and locally compact. -/
theorem locallyCompactSpace (d : Diamond) : LocallyCompactSpace (Space d) := inferInstance

/-- The intersection of the two compact open sheets fails to be compact. -/
theorem not_coherentSpace (d : Diamond) : ¬CoherentSpace (Space d) := by
  have : (𝓝[≠] (point d)).NeBot :=
    (exists_nonisolated inferInstance (Fedorchuk.not_finite d)).choose_spec
  exact WithOrigins.not_coherentSpace

/-- Every convergent sequence eventually stays in an open sheet and is eventually constant. -/
theorem sequentiallyDiscreteSpace (d : Diamond) : SequentiallyDiscreteSpace (Space d) :=
  have := SmallFedorchuk.sequentiallyDiscrete_ambient d
  WithOrigins.sequentiallyDiscreteSpace

/-- Countable tightness follows from the open sheets. -/
theorem countablyTightSpace (d : Diamond) : CountablyTightSpace (Space d) :=
  have := Fedorchuk.countablyTightSpace d
  WithOrigins.countablyTightSpace

end DoubleFedorchuk

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.StoneanPairs
section _Consolidated_004

/-!
# Homeomorphisms and dense sets of Stone–Čech compactifications

The principal ultrafilters are exactly the isolated points. Their permutations
extend uniquely to homeomorphisms, and counting these permutations rules out
a finite set of orbit representatives for the compactification of the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.StoneCechNaturals

private theorem isolated {α : Type*} (x : α) : IsOpen ({pure x} : Set (Ultrafilter α)) := by
  have hv : ({pure x} : Set (Ultrafilter α)) = {u | {x} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    intro hu
    obtain ⟨a, ha, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton x) hu
    exact congrArg pure (mem_singleton_iff.mp ha)
  rw [hv]
  exact ultrafilter_isOpen_basic _

local notation "B" => Ultrafilter ℕ

private theorem preserves (h : B ≃ₜ B) (n : ℕ) : h (pure n) ∈ range (pure : ℕ → B) := by
  have ho := h.isOpenMap _ (isolated n)
  rw [image_singleton] at ho
  exact (show Dense (range (pure : ℕ → B)) from denseRange_pure).mem_of_isOpen_singleton ho

/-- Extend permutations of the discrete dense set. -/
def extend (e : Equiv.Perm ℕ) : B ≃ₜ B where
  toFun := Ultrafilter.map e
  invFun := Ultrafilter.map e.symm
  left_inv := fun u ↦ by rw [Ultrafilter.map_map, e.symm_comp_self, Ultrafilter.map_id]
  right_inv := fun u ↦ by rw [Ultrafilter.map_map, e.self_comp_symm, Ultrafilter.map_id]
  continuous_toFun := NovakInvolution.continuous_map e
  continuous_invFun := NovakInvolution.continuous_map e.symm

private theorem apply_pure (e : Equiv.Perm ℕ) (n : ℕ) :
    extend e (pure n) = pure (e n) := Ultrafilter.map_pure _ _

/-- Restriction to principal ultrafilters uniquely determines a permutation. -/
theorem bijective_extend : Function.Bijective extend := by
  constructor
  · intro e d h
    ext n
    apply Ultrafilter.pure_injective
    rw [← apply_pure, ← apply_pure, h]
  intro h
  choose f hf using preserves h
  choose g hg using preserves h.symm
  have hl : Function.LeftInverse g f := fun n ↦ Ultrafilter.pure_injective (by
    rw [hg, hf, h.symm_apply_apply])
  have hr : Function.RightInverse g f := fun n ↦ Ultrafilter.pure_injective (by
    rw [hf, hg, h.apply_symm_apply])
  let e : Equiv.Perm ℕ := ⟨f, g, hl, hr⟩
  refine ⟨e, Homeomorph.ext fun u ↦ ?_⟩
  exact congrFun (denseRange_pure.equalizer (extend e).continuous h.continuous
    (funext fun n ↦ (apply_pure e n).trans (hf n))) u

/-- There are exactly continuum many homeomorphisms. -/
theorem homeo_card : #(B ≃ₜ B) = 𝔠 := by
  rw [← mk_congr (Equiv.ofBijective extend bijective_extend), mk_perm_eq_two_power, mk_nat,
    two_power_aleph0]

/-- The homeomorphism group is uncountable. -/
theorem uncountable_homeo : ¬CountableHomeomorphismGroup B := by
  intro h
  exact aleph0_lt_continuum.not_ge (homeo_card ▸ mk_le_aleph0_iff.mpr h.out)

/-- Translation on the integers extends to a homeomorphism of infinite order. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup B := by
  let e := Equiv.intEquivNat
  let σ := e.symm.trans ((Equiv.addRight (1 : ℤ)).trans e)
  intro h
  obtain ⟨n, hn, he⟩ := h.out (extend σ)
  have step (m : ℕ) : (extend σ : B → B)^[m] (pure (e 0)) = pure (e m) := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, apply_pure]
      simp [σ]
  have h0 := step n
  rw [he, id_eq] at h0
  have := e.injective (Ultrafilter.pure_injective h0)
  omega

/-- Finitely many orbits of size at most continuum cannot exhaust the compactification. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace B := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  let f : S × (B ≃ₜ B) → B := fun z ↦ z.2 z.1.val
  have hf : Function.Surjective f := by
    intro x
    obtain ⟨s, hS, u, hu⟩ := he x
    exact ⟨(⟨s, hS⟩, u), hu⟩
  have hb := mk_le_of_surjective hf
  rw [UltrafilterCardinalities.stoneCech, mk_prod, homeo_card, lift_uzero, lift_uzero] at hb
  have hc : #S ≤ 𝔠 := (mk_le_aleph0_iff.mpr hs.countable.to_subtype).trans aleph0_le_continuum
  exact (Cardinal.cantor 𝔠).not_ge
    ((hb.trans (mul_le_mul' hc le_rfl)).trans_eq (mul_eq_self aleph0_le_continuum))

/-- A dense sequence in an interval extends to a continuous surjection. -/
theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence B := by
  let J := Icc (0 : ℝ) 5
  have : Nonempty J := ⟨⟨0, by norm_num [J]⟩⟩
  obtain ⟨g, ⟨hc, he⟩, _⟩ := existsUnique_continuous_comp_pure_eq (denseSeq J)
  have hg : Function.Surjective g := by
    apply range_eq_univ.mp
    apply eq_univ_of_forall
    intro x
    have hd := denseRange_denseSeq J x
    rw [← he] at hd
    exact closure_minimal (range_comp_subset_range _ _) (isCompact_range hc).isClosed hd
  apply CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp hc)
  intro y hy
  obtain ⟨u, hu⟩ := hg ⟨y, hy⟩
  exact ⟨u, congrArg Subtype.val hu⟩


/-- Each dense set in an ultrafilter space contains all the principal ultrafilters. -/
theorem large_density : ¬Cardinals.density (Ultrafilter (Set ℝ)) ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  let f : Set ℝ → D := fun x ↦ ⟨pure x, hd.mem_of_isOpen_singleton (isolated x)⟩
  have hi : Function.Injective f := fun _ _ he ↦
    Ultrafilter.pure_injective (congrArg Subtype.val he)
  have hle := (mk_le_of_injective hi).trans hn
  rw [mk_set, mk_real] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

/-- The space of ultrafilters on the power set of the reals is nontrivial. -/
theorem large_nontrivial : Nontrivial (Ultrafilter (Set ℝ)) :=
  Ultrafilter.pure_injective.nontrivial

end TopologyByExample.StoneCechNaturals

end

end _Consolidated_004
