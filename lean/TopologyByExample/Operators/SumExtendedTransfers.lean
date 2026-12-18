/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Sober
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Order.Sum.Order
import Mathlib.Tactic.TypeStar

/-!
# Extended disjoint-sum transfer equivalences

This module establishes `P (X ⊕ Y) ↔ P X ∧ P Y` for additional topological properties
beyond `TopologyByExample.Operators.Sum`: clopen and zero-set separation, covering and
refinement properties, separation and `Gδ` variants, local and homotopy properties,
networks, generalized orderability, compact generation, and point-game properties.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Topology TopologicalSpace Set Filter Sum

namespace TopologyByExample.SumExtendedTransfers

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Common sum helpers -/

private theorem isClopen_sum_union {A : Set X} {B : Set Y} (hA : IsClopen A) (hB : IsClopen B) :
    IsClopen (inl '' A ∪ inr '' B) := by
  refine ⟨?_, ?_⟩
  · rw [isClosed_sum_iff]
    constructor
    · convert hA.isClosed; ext x; simp only [preimage_union, preimage_inl_image_inr, empty_subset,
        sup_of_le_left, mem_preimage, mem_image, inl.injEq, exists_eq_right]
    · convert hB.isClosed; ext y; simp only [preimage_union, preimage_inr_image_inl, empty_subset,
        sup_of_le_right, mem_preimage, mem_image, inr.injEq, exists_eq_right]
  · rw [isOpen_sum_iff]
    constructor
    · convert hA.isOpen; ext x; simp only [preimage_union, preimage_inl_image_inr, empty_subset,
        sup_of_le_left, mem_preimage, mem_image, inl.injEq, exists_eq_right]
    · convert hB.isOpen; ext y; simp only [preimage_union, preimage_inr_image_inl, empty_subset,
        sup_of_le_right, mem_preimage, mem_image, inr.injEq, exists_eq_right]

private theorem isCompact_preimage_inl {K : Set (X ⊕ Y)} (hK : IsCompact K) :
    IsCompact (inl ⁻¹' K) :=
  (IsClosedEmbedding.inl (Y := Y)).isCompact_preimage hK

private theorem isCompact_preimage_inr {K : Set (X ⊕ Y)} (hK : IsCompact K) :
    IsCompact (inr ⁻¹' K) :=
  (IsClosedEmbedding.inr (X := X)).isCompact_preimage hK

private theorem isGδ_sum_union {A : Set X} {B : Set Y} (hA : IsGδ A) (hB : IsGδ B) :
    IsGδ (inl '' A ∪ inr '' B) := by
  obtain ⟨U, hUo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hA
  obtain ⟨V, hVo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hB
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ inl '' U n ∪ inr '' V n, fun n ↦ ?_, ?_⟩
  · exact (IsOpenEmbedding.inl.isOpenMap _ (hUo n)).union
      (IsOpenEmbedding.inr.isOpenMap _ (hVo n))
  · ext (x | y) <;> simp

private theorem isZeroSet_inl_image {A : Set X} (hA : ZeroSets.IsZeroSet A) :
    ZeroSets.IsZeroSet (inl '' A : Set (X ⊕ Y)) := by
  obtain ⟨f, hf, rfl⟩ := hA
  refine ⟨Sum.elim f (fun _ ↦ 1), hf.sumElim continuous_const, ?_⟩
  ext (x | y) <;> simp

private theorem isZeroSet_inr_image {B : Set Y} (hB : ZeroSets.IsZeroSet B) :
    ZeroSets.IsZeroSet (inr '' B : Set (X ⊕ Y)) := by
  obtain ⟨g, hg, rfl⟩ := hB
  refine ⟨Sum.elim (fun _ ↦ 1) g, continuous_const.sumElim hg, ?_⟩
  ext (x | y) <;> simp

private theorem isZeroSet_sum_union {A : Set X} {B : Set Y}
    (hA : ZeroSets.IsZeroSet A) (hB : ZeroSets.IsZeroSet B) :
    ZeroSets.IsZeroSet (inl '' A ∪ inr '' B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  refine ⟨Sum.elim f g, hf.sumElim hg, ?_⟩
  ext (x | y) <;> simp

/-! ### Zero-set and clopen separation -/

/-- A disjoint sum is strongly zero-dimensional if and only if both summands are. -/
theorem stronglyZeroDimensionalSpace_sum_iff :
    StronglyZeroDimensionalSpace (X ⊕ Y) ↔
      StronglyZeroDimensionalSpace X ∧ StronglyZeroDimensionalSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun A B hA hB hd ↦ ?_⟩, ⟨fun A B hA hB hd ↦ ?_⟩⟩
    · obtain ⟨U, hU, hAU, hBU⟩ := h.out _ _ (isZeroSet_inl_image hA) (isZeroSet_inl_image hB)
        ((disjoint_image_iff inl_injective).2 hd)
      exact ⟨inl ⁻¹' U, hU.preimage continuous_inl,
        fun x hx ↦ hAU (mem_image_of_mem _ hx), fun x hx ↦ hBU (mem_image_of_mem _ hx)⟩
    · obtain ⟨U, hU, hAU, hBU⟩ := h.out _ _ (isZeroSet_inr_image hA) (isZeroSet_inr_image hB)
        ((disjoint_image_iff inr_injective).2 hd)
      exact ⟨inr ⁻¹' U, hU.preimage continuous_inr,
        fun y hy ↦ hAU (mem_image_of_mem _ hy), fun y hy ↦ hBU (mem_image_of_mem _ hy)⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun A B hA hB hd ↦ ?_⟩
    obtain ⟨U, hU, hAU, hBU⟩ := hX.out _ _ (hA.preimage continuous_inl) (hB.preimage continuous_inl)
      (hd.preimage inl)
    obtain ⟨V, hV, hAV, hBV⟩ := hY.out _ _ (hA.preimage continuous_inr) (hB.preimage continuous_inr)
      (hd.preimage inr)
    refine ⟨inl '' U ∪ inr '' V, isClopen_sum_union hU hV, ?_, ?_⟩
    · rintro (x | y) h
      · exact Or.inl (mem_image_of_mem _ (hAU h))
      · exact Or.inr (mem_image_of_mem _ (hAV h))
    · rintro (x | y) h
      · simp only [mem_compl_iff, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          or_false, inl.injEq, exists_eq_right]
        exact hBU h
      · simp only [mem_compl_iff, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          false_or, inr.injEq, exists_eq_right]
        exact hBV h

/-- A disjoint sum is ultranormal if and only if both summands are. -/
theorem ultranormalSpace_sum_iff :
    UltranormalSpace (X ⊕ Y) ↔ UltranormalSpace X ∧ UltranormalSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun A B hA hB hd ↦ ?_⟩, ⟨fun A B hA hB hd ↦ ?_⟩⟩
    · obtain ⟨U, hU, hAU, hBU⟩ := h.out _ _ (IsClosedEmbedding.inl.isClosedMap _ hA)
        (IsClosedEmbedding.inl.isClosedMap _ hB) ((disjoint_image_iff inl_injective).2 hd)
      exact ⟨inl ⁻¹' U, hU.preimage continuous_inl,
        fun x hx ↦ hAU (mem_image_of_mem _ hx), fun x hx ↦ hBU (mem_image_of_mem _ hx)⟩
    · obtain ⟨U, hU, hAU, hBU⟩ := h.out _ _ (IsClosedEmbedding.inr.isClosedMap _ hA)
        (IsClosedEmbedding.inr.isClosedMap _ hB) ((disjoint_image_iff inr_injective).2 hd)
      exact ⟨inr ⁻¹' U, hU.preimage continuous_inr,
        fun y hy ↦ hAU (mem_image_of_mem _ hy), fun y hy ↦ hBU (mem_image_of_mem _ hy)⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun A B hA hB hd ↦ ?_⟩
    obtain ⟨U, hU, hAU, hBU⟩ := hX.out _ _ (hA.preimage continuous_inl) (hB.preimage continuous_inl)
      (hd.preimage inl)
    obtain ⟨V, hV, hAV, hBV⟩ := hY.out _ _ (hA.preimage continuous_inr) (hB.preimage continuous_inr)
      (hd.preimage inr)
    refine ⟨inl '' U ∪ inr '' V, isClopen_sum_union hU hV, ?_, ?_⟩
    · rintro (x | y) h
      · exact Or.inl (mem_image_of_mem _ (hAU h))
      · exact Or.inr (mem_image_of_mem _ (hAV h))
    · rintro (x | y) h
      · simp only [mem_compl_iff, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          or_false, inl.injEq, exists_eq_right]
        exact hBU h
      · simp only [mem_compl_iff, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          false_or, inr.injEq, exists_eq_right]
        exact hBV h

/-- A disjoint sum is a zero-set F-space if and only if both summands are. -/
theorem zeroSetFSpace_sum_iff :
    ZeroSetFSpace (X ⊕ Y) ↔ ZeroSetFSpace X ∧ ZeroSetFSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun U V hU hV hd ↦ ?_⟩, ⟨fun U V hU hV hd ↦ ?_⟩⟩
    · have hU' : IsCozero (inl '' U : Set (X ⊕ Y)) := by
        change ZeroSets.IsZeroSet (inl '' U)ᶜ
        have heq : (inl '' U : Set (X ⊕ Y))ᶜ = inl '' Uᶜ ∪ inr '' univ := by
          ext (x | y) <;> simp
        rw [heq]
        exact isZeroSet_sum_union hU ZeroSets.isZeroSet_univ
      have hV' : IsCozero (inl '' V : Set (X ⊕ Y)) := by
        change ZeroSets.IsZeroSet (inl '' V)ᶜ
        have heq : (inl '' V : Set (X ⊕ Y))ᶜ = inl '' Vᶜ ∪ inr '' univ := by
          ext (x | y) <;> simp
        rw [heq]
        exact isZeroSet_sum_union hV ZeroSets.isZeroSet_univ
      obtain ⟨A, B, hA, hB, hUA, hVB, hAB⟩ := h.out _ _ hU' hV'
        ((disjoint_image_iff inl_injective).2 hd)
      exact ⟨inl ⁻¹' A, inl ⁻¹' B, hA.preimage continuous_inl, hB.preimage continuous_inl,
        fun x hx ↦ hUA (mem_image_of_mem _ hx), fun x hx ↦ hVB (mem_image_of_mem _ hx),
        hAB.preimage inl⟩
    · have hU' : IsCozero (inr '' U : Set (X ⊕ Y)) := by
        change ZeroSets.IsZeroSet (inr '' U)ᶜ
        have heq : (inr '' U : Set (X ⊕ Y))ᶜ = inl '' univ ∪ inr '' Uᶜ := by
          ext (x | y) <;> simp
        rw [heq]
        exact isZeroSet_sum_union ZeroSets.isZeroSet_univ hU
      have hV' : IsCozero (inr '' V : Set (X ⊕ Y)) := by
        change ZeroSets.IsZeroSet (inr '' V)ᶜ
        have heq : (inr '' V : Set (X ⊕ Y))ᶜ = inl '' univ ∪ inr '' Vᶜ := by
          ext (x | y) <;> simp
        rw [heq]
        exact isZeroSet_sum_union ZeroSets.isZeroSet_univ hV
      obtain ⟨A, B, hA, hB, hUA, hVB, hAB⟩ := h.out _ _ hU' hV'
        ((disjoint_image_iff inr_injective).2 hd)
      exact ⟨inr ⁻¹' A, inr ⁻¹' B, hA.preimage continuous_inr, hB.preimage continuous_inr,
        fun y hy ↦ hUA (mem_image_of_mem _ hy), fun y hy ↦ hVB (mem_image_of_mem _ hy),
        hAB.preimage inr⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun U V hU hV hd ↦ ?_⟩
    obtain ⟨AX, BX, hAX, hBX, hUX, hVX, hABX⟩ := hX.out _ _ (hU.preimage continuous_inl)
      (hV.preimage continuous_inl) (hd.preimage inl)
    obtain ⟨AY, BY, hAY, hBY, hUY, hVY, hABY⟩ := hY.out _ _ (hU.preimage continuous_inr)
      (hV.preimage continuous_inr) (hd.preimage inr)
    refine ⟨inl '' AX ∪ inr '' AY, inl '' BX ∪ inr '' BY,
      isZeroSet_sum_union hAX hAY, isZeroSet_sum_union hBX hBY, ?_, ?_, ?_⟩
    · rintro (x | y) h
      · exact Or.inl (mem_image_of_mem _ (hUX h))
      · exact Or.inr (mem_image_of_mem _ (hUY h))
    · rintro (x | y) h
      · exact Or.inl (mem_image_of_mem _ (hVX h))
      · exact Or.inr (mem_image_of_mem _ (hVY h))
    · rw [disjoint_left]
      rintro z (⟨_, hx, rfl⟩ | ⟨_, hy, rfl⟩) (⟨_, hx', h2⟩ | ⟨_, hy', h2⟩)
      · cases inl_injective h2; exact disjoint_left.mp hABX hx hx'
      · simp only [reduceCtorEq] at h2
      · simp only [reduceCtorEq] at h2
      · cases inr_injective h2; exact disjoint_left.mp hABY hy hy'

private theorem ultrametrizable_of_embedding [h : UltrametrizableSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : UltrametrizableSpace X := by
  obtain ⟨m, hm, hu⟩ := h.out
  let mX : MetricSpace X := MetricSpace.induced f hf.injective m
  refine ⟨mX, ?_, fun x y z ↦ hu (f x) (f y) (f z)⟩
  change TopologicalSpace.induced f m.toUniformSpace.toTopologicalSpace = _
  rw [hm, hf.isInducing.eq_induced]

/-- A disjoint sum is ultrametrizable if and only if both summands are. -/
theorem ultrametrizableSpace_sum_iff :
    UltrametrizableSpace (X ⊕ Y) ↔ UltrametrizableSpace X ∧ UltrametrizableSpace Y := by
  constructor
  · intro _
    exact ⟨ultrametrizable_of_embedding (IsEmbedding.inl (X := X) (Y := Y)),
      ultrametrizable_of_embedding (IsEmbedding.inr (X := X) (Y := Y))⟩
  · rintro ⟨⟨mX, hmX, huX⟩, ⟨mY, hmY, huY⟩⟩
    let d : X ⊕ Y → X ⊕ Y → ℝ
      | inl x, inl x' => min (mX.dist x x') 1
      | inr y, inr y' => min (mY.dist y y') 1
      | inl _, inr _ => 2
      | inr _, inl _ => 2
    have hd_nonneg : ∀ a b, 0 ≤ d a b := by
      rintro (x | y) (x' | y')
      · exact le_min (@dist_nonneg X mX.toPseudoMetricSpace x x') zero_le_one
      · norm_num [d]
      · norm_num [d]
      · exact le_min (@dist_nonneg Y mY.toPseudoMetricSpace y y') zero_le_one
    have hd_ultra : ∀ a b c, d a c ≤ max (d a b) (d b c) := by
      rintro (x | y) (x' | y') (x'' | y'')
      · dsimp only [d]
        calc min (mX.dist x x'') 1
            ≤ min (max (mX.dist x x') (mX.dist x' x'')) 1 := min_le_min_right 1 (huX x x' x'')
          _ = max (min (mX.dist x x') 1) (min (mX.dist x' x'') 1) := min_max_distrib_right _ _ _
      · dsimp only [d]; exact le_max_right _ _
      · dsimp only [d]; exact le_trans (min_le_right _ _) (by norm_num)
      · dsimp only [d]; exact le_max_left _ _
      · dsimp only [d]; exact le_max_left _ _
      · dsimp only [d]; exact le_trans (min_le_right _ _) (by norm_num)
      · dsimp only [d]; exact le_max_right _ _
      · dsimp only [d]
        calc min (mY.dist y y'') 1
            ≤ min (max (mY.dist y y') (mY.dist y' y'')) 1 := min_le_min_right 1 (huY y y' y'')
          _ = max (min (mY.dist y y') 1) (min (mY.dist y' y'') 1) := min_max_distrib_right _ _ _
    let m : MetricSpace (X ⊕ Y) := MetricSpace.ofDistTopology d
      (by rintro (x | y) <;> simp [d])
      (by rintro (x | y) (x' | y') <;> simp [d, @dist_comm _ mX.toPseudoMetricSpace,
        @dist_comm _ mY.toPseudoMetricSpace])
      (fun a b c ↦ le_trans (hd_ultra a b c)
        (max_le (le_add_of_nonneg_right (hd_nonneg b c))
          (le_add_of_nonneg_left (hd_nonneg a b))))
      (by
        intro s
        rw [isOpen_sum_iff]
        have hopenX : ∀ t : Set X, IsOpen t ↔
            ∀ x ∈ t, ∃ ε > 0, ∀ x', mX.dist x' x < ε → x' ∈ t := by
          intro t; rw [← hmX]; exact @Metric.isOpen_iff X mX.toPseudoMetricSpace t
        have hopenY : ∀ t : Set Y, IsOpen t ↔
            ∀ y ∈ t, ∃ ε > 0, ∀ y', mY.dist y' y < ε → y' ∈ t := by
          intro t; rw [← hmY]; exact @Metric.isOpen_iff Y mY.toPseudoMetricSpace t
        rw [hopenX, hopenY]
        constructor
        · rintro ⟨hX, hY⟩ (x | y) h
          · obtain ⟨ε, hε, hball⟩ := hX x h
            refine ⟨min ε 1, lt_min hε zero_lt_one, ?_⟩
            rintro (x' | y') hdist
            · dsimp only [d] at hdist
              rw [@dist_comm _ mX.toPseudoMetricSpace] at hdist
              have hlt : mX.dist x' x < min ε 1 := by
                rcases lt_or_ge (mX.dist x' x) 1 with h1 | h1
                · rwa [min_eq_left h1.le] at hdist
                · exfalso
                  rw [min_eq_right h1] at hdist
                  linarith [min_le_right ε 1]
              exact hball x' (lt_of_lt_of_le hlt (min_le_left _ _))
            · exfalso
              have : (2 : ℝ) < min ε 1 := hdist
              linarith [min_le_right ε 1]
          · obtain ⟨ε, hε, hball⟩ := hY y h
            refine ⟨min ε 1, lt_min hε zero_lt_one, ?_⟩
            rintro (x' | y') hdist
            · exfalso
              have : (2 : ℝ) < min ε 1 := hdist
              linarith [min_le_right ε 1]
            · dsimp only [d] at hdist
              rw [@dist_comm _ mY.toPseudoMetricSpace] at hdist
              have hlt : mY.dist y' y < min ε 1 := by
                rcases lt_or_ge (mY.dist y' y) 1 with h1 | h1
                · rwa [min_eq_left h1.le] at hdist
                · exfalso
                  rw [min_eq_right h1] at hdist
                  linarith [min_le_right ε 1]
              exact hball y' (lt_of_lt_of_le hlt (min_le_left _ _))
        · intro h
          refine ⟨fun x hx ↦ ?_, fun y hy ↦ ?_⟩
          · obtain ⟨ε, hε, hball⟩ := h (inl x) hx
            exact ⟨ε, hε, fun x' hx' ↦ hball (inl x') (by
              dsimp only [d]
              rw [@dist_comm _ mX.toPseudoMetricSpace]
              exact lt_of_le_of_lt (min_le_left _ _) hx')⟩
          · obtain ⟨ε, hε, hball⟩ := h (inr y) hy
            exact ⟨ε, hε, fun y' hy' ↦ hball (inr y') (by
              dsimp only [d]
              rw [@dist_comm _ mY.toPseudoMetricSpace]
              exact lt_of_le_of_lt (min_le_left _ _) hy')⟩)
      (by
        rintro (x | y) (x' | y') h
        · have h0 : mX.dist x x' = 0 := by
            rcases le_or_gt (mX.dist x x') 1 with h1 | h1
            · simpa only [dist_eq_zero, min_eq_left h1, d] using h
            · simp only [min_eq_right h1.le, one_ne_zero, d] at h
          exact congrArg inl (@eq_of_dist_eq_zero X mX _ _ h0)
        · norm_num [d] at h
        · norm_num [d] at h
        · have h0 : mY.dist y y' = 0 := by
            rcases le_or_gt (mY.dist y y') 1 with h1 | h1
            · simpa only [dist_eq_zero, min_eq_left h1, d] using h
            · simp only [min_eq_right h1.le, one_ne_zero, d] at h
          exact congrArg inr (@eq_of_dist_eq_zero Y mY _ _ h0))
    exact ⟨m, rfl, hd_ultra⟩

/-! ### Separation, normality and Gδ properties -/

/-- A disjoint sum is R₁ (preregular) if and only if both summands are. -/
theorem r1Space_sum_iff : R1Space (X ⊕ Y) ↔ R1Space X ∧ R1Space Y := by
  constructor
  · intro _
    exact ⟨(IsEmbedding.inl (X := X) (Y := Y)).isInducing.r1Space,
      (IsEmbedding.inr (X := X) (Y := Y)).isInducing.r1Space⟩
  · rintro ⟨_, _⟩
    refine ⟨fun a b ↦ ?_⟩
    cases a with
    | inl x =>
      cases b with
      | inl x' =>
        rcases specializes_or_disjoint_nhds x x' with h | h
        · exact Or.inl (h.map continuous_inl)
        · refine Or.inr ?_
          rw [nhds_inl, nhds_inl]
          exact (Filter.disjoint_map inl_injective).2 h
      | inr y =>
        refine Or.inr (Filter.disjoint_iff.2 ⟨range inl,
          IsOpenEmbedding.inl.isOpen_range.mem_nhds (mem_range_self x), range inr,
          IsOpenEmbedding.inr.isOpen_range.mem_nhds (mem_range_self y),
          isCompl_range_inl_range_inr.disjoint⟩)
    | inr y =>
      cases b with
      | inl x =>
        refine Or.inr (Filter.disjoint_iff.2 ⟨range inr,
          IsOpenEmbedding.inr.isOpen_range.mem_nhds (mem_range_self y), range inl,
          IsOpenEmbedding.inl.isOpen_range.mem_nhds (mem_range_self x),
          isCompl_range_inl_range_inr.disjoint.symm⟩)
      | inr y' =>
        rcases specializes_or_disjoint_nhds y y' with h | h
        · exact Or.inl (h.map continuous_inr)
        · refine Or.inr ?_
          rw [nhds_inr, nhds_inr]
          exact (Filter.disjoint_map inr_injective).2 h

/-- A disjoint sum is semi-Hausdorff if and only if both summands are. -/
theorem semiHausdorffSpace_sum_iff :
    SemiHausdorffSpace (X ⊕ Y) ↔ SemiHausdorffSpace X ∧ SemiHausdorffSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun x x' hne ↦ ?_⟩, ⟨fun y y' hne ↦ ?_⟩⟩
    · obtain ⟨U, hU, hx, hx'⟩ := h.out (inl_injective.ne hne)
      exact ⟨inl ⁻¹' U, (isRegularOpen_sum_iff.1 hU).1, hx, hx'⟩
    · obtain ⟨U, hU, hy, hy'⟩ := h.out (inr_injective.ne hne)
      exact ⟨inr ⁻¹' U, (isRegularOpen_sum_iff.1 hU).2, hy, hy'⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun a b hne ↦ ?_⟩
    cases a with
    | inl x =>
      cases b with
      | inl x' =>
        obtain ⟨U, hU, hx, hx'⟩ := hX.out (ne_of_apply_ne inl hne)
        refine ⟨inl '' U, isRegularOpen_sum_iff.2 ⟨?_, ?_⟩, mem_image_of_mem _ hx, by simpa⟩
        · simp only [preimage_image_eq _ inl_injective, hU]
        · simp only [preimage_inr_image_inl, isRegularOpen_empty]
      | inr y =>
        exact ⟨range inl, by rw [IsRegularOpen, IsClosedEmbedding.inl.isClosed_range.closure_eq,
          IsOpenEmbedding.inl.isOpen_range.interior_eq], mem_range_self x, by simp⟩
    | inr y =>
      cases b with
      | inl x =>
        exact ⟨range inr, by rw [IsRegularOpen, IsClosedEmbedding.inr.isClosed_range.closure_eq,
          IsOpenEmbedding.inr.isOpen_range.interior_eq], mem_range_self y, by simp⟩
      | inr y' =>
        obtain ⟨V, hV, hy, hy'⟩ := hY.out (ne_of_apply_ne inr hne)
        refine ⟨inr '' V, isRegularOpen_sum_iff.2 ⟨?_, ?_⟩, mem_image_of_mem _ hy, by simpa⟩
        · simp only [preimage_inl_image_inr, isRegularOpen_empty]
        · simp only [preimage_image_eq _ inr_injective, hV]

/-- A disjoint sum is pseudonormal if and only if both summands are. -/
theorem pseudonormalSpace_sum_iff :
    PseudonormalSpace (X ⊕ Y) ↔ PseudonormalSpace X ∧ PseudonormalSpace Y := by
  constructor
  · intro _
    exact ⟨PseudonormalSpace.of_isClosedEmbedding (IsClosedEmbedding.inl (X := X) (Y := Y)),
      PseudonormalSpace.of_isClosedEmbedding (IsClosedEmbedding.inr (X := X) (Y := Y))⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun s t hsc hs ht hd ↦ ?_⟩
    exact SeparatedNhds.sum
      (hX.out (hsc.preimage inl_injective) (hs.preimage continuous_inl)
        (ht.preimage continuous_inl) (hd.preimage inl))
      (hY.out (hsc.preimage inr_injective) (hs.preimage continuous_inr)
        (ht.preimage continuous_inr) (hd.preimage inr))

/-- A disjoint sum is collectionwise normal if and only if both summands are. -/
theorem collectionwiseNormalSpace_sum_iff :
    CollectionwiseNormalSpace (X ⊕ Y) ↔
      CollectionwiseNormalSpace X ∧ CollectionwiseNormalSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun S hSc hSd ↦ ?_⟩, ⟨fun S hSc hSd ↦ ?_⟩⟩
    · have hdisc : IsDiscreteFamily (fun s : ((inl '' ·) '' S : Set (Set (X ⊕ Y))) ↦ s.val) := by
        rintro (x | y)
        · obtain ⟨U, hUo, hxU, hU⟩ := hSd x
          refine ⟨inl '' U, IsOpenEmbedding.inl.isOpenMap _ hUo, mem_image_of_mem _ hxU, ?_⟩
          rintro ⟨_, sx, hsx, rfl⟩ ⟨_, tx, htx, rfl⟩ hs ht
          have hs' : (U ∩ sx).Nonempty := by
            obtain ⟨_, ⟨a, ha, rfl⟩, ⟨a', ha', heq⟩⟩ := hs
            cases inl_injective heq; exact ⟨a, ha, ha'⟩
          have ht' : (U ∩ tx).Nonempty := by
            obtain ⟨_, ⟨a, ha, rfl⟩, ⟨a', ha', heq⟩⟩ := ht
            cases inl_injective heq; exact ⟨a, ha, ha'⟩
          have hst : (⟨sx, hsx⟩ : S) = ⟨tx, htx⟩ := hU ⟨sx, hsx⟩ ⟨tx, htx⟩ hs' ht'
          exact Subtype.ext (congrArg (inl '' ·) (congrArg Subtype.val hst))
        · refine ⟨range inr, IsOpenEmbedding.inr.isOpen_range, mem_range_self y, ?_⟩
          rintro ⟨_, sx, _, rfl⟩ _ hs _
          obtain ⟨_, ⟨_, rfl⟩, ⟨_, _, h2⟩⟩ := hs
          simp only [reduceCtorEq] at h2
      obtain ⟨U, hUo, hSU, hUp⟩ := h.expand ((inl '' ·) '' S)
        (by rintro _ ⟨s, hs, rfl⟩; exact IsClosedEmbedding.inl.isClosedMap _ (hSc s hs)) hdisc
      refine ⟨fun s ↦ inl ⁻¹' U ⟨inl '' s.val, mem_image_of_mem _ s.property⟩,
        fun s ↦ (hUo _).preimage continuous_inl,
        fun s x hx ↦ hSU ⟨inl '' s.val, mem_image_of_mem _ s.property⟩ (mem_image_of_mem _ hx),
        fun s t hne ↦ (hUp (fun heq ↦ hne (Subtype.ext (image_injective.mpr inl_injective
          (congrArg Subtype.val heq))))).preimage inl⟩
    · have hdisc : IsDiscreteFamily (fun s : ((inr '' ·) '' S : Set (Set (X ⊕ Y))) ↦ s.val) := by
        rintro (x | y)
        · refine ⟨range inl, IsOpenEmbedding.inl.isOpen_range, mem_range_self x, ?_⟩
          rintro ⟨_, sy, _, rfl⟩ _ hs _
          obtain ⟨_, ⟨_, rfl⟩, ⟨_, _, h2⟩⟩ := hs
          simp only [reduceCtorEq] at h2
        · obtain ⟨U, hUo, hyU, hU⟩ := hSd y
          refine ⟨inr '' U, IsOpenEmbedding.inr.isOpenMap _ hUo, mem_image_of_mem _ hyU, ?_⟩
          rintro ⟨_, sy, hsy, rfl⟩ ⟨_, ty, hty, rfl⟩ hs ht
          have hs' : (U ∩ sy).Nonempty := by
            obtain ⟨_, ⟨b, hb, rfl⟩, ⟨b', hb', heq⟩⟩ := hs
            cases inr_injective heq; exact ⟨b, hb, hb'⟩
          have ht' : (U ∩ ty).Nonempty := by
            obtain ⟨_, ⟨b, hb, rfl⟩, ⟨b', hb', heq⟩⟩ := ht
            cases inr_injective heq; exact ⟨b, hb, hb'⟩
          have hst : (⟨sy, hsy⟩ : S) = ⟨ty, hty⟩ := hU ⟨sy, hsy⟩ ⟨ty, hty⟩ hs' ht'
          exact Subtype.ext (congrArg (inr '' ·) (congrArg Subtype.val hst))
      obtain ⟨U, hUo, hSU, hUp⟩ := h.expand ((inr '' ·) '' S)
        (by rintro _ ⟨s, hs, rfl⟩; exact IsClosedEmbedding.inr.isClosedMap _ (hSc s hs)) hdisc
      refine ⟨fun s ↦ inr ⁻¹' U ⟨inr '' s.val, mem_image_of_mem _ s.property⟩,
        fun s ↦ (hUo _).preimage continuous_inr,
        fun s y hy ↦ hSU ⟨inr '' s.val, mem_image_of_mem _ s.property⟩ (mem_image_of_mem _ hy),
        fun s t hne ↦ (hUp (fun heq ↦ hne (Subtype.ext (image_injective.mpr inr_injective
          (congrArg Subtype.val heq))))).preimage inr⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun S hSc hSd ↦ ?_⟩
    let SX : Set (Set X) := {t | ∃ s ∈ S, t = inl ⁻¹' s ∧ t.Nonempty}
    let SY : Set (Set Y) := {t | ∃ s ∈ S, t = inr ⁻¹' s ∧ t.Nonempty}
    have hSX_uniq : ∀ {s₁ s₂ : S} {x : X}, x ∈ inl ⁻¹' s₁.val → x ∈ inl ⁻¹' s₂.val → s₁ = s₂ := by
      intro s₁ s₂ x h1 h2
      obtain ⟨U, _, hxU, hU⟩ := hSd (inl x)
      exact hU s₁ s₂ ⟨inl x, hxU, h1⟩ ⟨inl x, hxU, h2⟩
    have hSY_uniq : ∀ {s₁ s₂ : S} {y : Y}, y ∈ inr ⁻¹' s₁.val → y ∈ inr ⁻¹' s₂.val → s₁ = s₂ := by
      intro s₁ s₂ y h1 h2
      obtain ⟨U, _, hyU, hU⟩ := hSd (inr y)
      exact hU s₁ s₂ ⟨inr y, hyU, h1⟩ ⟨inr y, hyU, h2⟩
    have hdiscX : IsDiscreteFamily (fun t : SX ↦ t.val) := fun x ↦ by
      obtain ⟨U, hUo, hxU, hU⟩ := hSd (inl x)
      refine ⟨inl ⁻¹' U, hUo.preimage continuous_inl, hxU, ?_⟩
      rintro ⟨_, s₁, hs₁, rfl, _⟩ ⟨_, s₂, hs₂, rfl, _⟩ ⟨a, haU, ha1⟩ ⟨b, hbU, hb2⟩
      have heq : (⟨s₁, hs₁⟩ : S) = ⟨s₂, hs₂⟩ :=
        hU ⟨s₁, hs₁⟩ ⟨s₂, hs₂⟩ ⟨inl a, haU, ha1⟩ ⟨inl b, hbU, hb2⟩
      exact Subtype.ext (congrArg (inl ⁻¹' ·) (congrArg Subtype.val heq))
    have hdiscY : IsDiscreteFamily (fun t : SY ↦ t.val) := fun y ↦ by
      obtain ⟨U, hUo, hyU, hU⟩ := hSd (inr y)
      refine ⟨inr ⁻¹' U, hUo.preimage continuous_inr, hyU, ?_⟩
      rintro ⟨_, s₁, hs₁, rfl, _⟩ ⟨_, s₂, hs₂, rfl, _⟩ ⟨a, haU, ha1⟩ ⟨b, hbU, hb2⟩
      have heq : (⟨s₁, hs₁⟩ : S) = ⟨s₂, hs₂⟩ :=
        hU ⟨s₁, hs₁⟩ ⟨s₂, hs₂⟩ ⟨inr a, haU, ha1⟩ ⟨inr b, hbU, hb2⟩
      exact Subtype.ext (congrArg (inr ⁻¹' ·) (congrArg Subtype.val heq))
    obtain ⟨UX, hUXo, hXsub, hUXp⟩ := hX.expand SX
      (by rintro _ ⟨s, hs, rfl, _⟩; exact (hSc s hs).preimage continuous_inl) hdiscX
    obtain ⟨UY, hUYo, hYsub, hUYp⟩ := hY.expand SY
      (by rintro _ ⟨s, hs, rfl, _⟩; exact (hSc s hs).preimage continuous_inr) hdiscY
    classical
    let VX : S → Set X := fun s ↦ if h : (inl ⁻¹' s.val).Nonempty then
      UX ⟨inl ⁻¹' s.val, s.val, s.property, rfl, h⟩ else ∅
    let VY : S → Set Y := fun s ↦ if h : (inr ⁻¹' s.val).Nonempty then
      UY ⟨inr ⁻¹' s.val, s.val, s.property, rfl, h⟩ else ∅
    refine ⟨fun s ↦ inl '' VX s ∪ inr '' VY s,
      fun s ↦ (IsOpenEmbedding.inl.isOpenMap _ (by
          dsimp only [VX]; split_ifs
          · exact hUXo _
          · exact isOpen_empty)).union
        (IsOpenEmbedding.inr.isOpenMap _ (by
          dsimp only [VY]; split_ifs
          · exact hUYo _
          · exact isOpen_empty)),
      fun s ↦ ?_, fun s t hne ↦ ?_⟩
    · rintro (x | y) h
      · have hneX : (inl ⁻¹' s.val).Nonempty := ⟨x, h⟩
        exact Or.inl (mem_image_of_mem _ (by simp only [VX, hneX, dite_true]; exact hXsub _ h))
      · have hneY : (inr ⁻¹' s.val).Nonempty := ⟨y, h⟩
        exact Or.inr (mem_image_of_mem _ (by simp only [VY, hneY, dite_true]; exact hYsub _ h))
    · dsimp only
      rw [disjoint_left]
      rintro z (⟨_, hx, rfl⟩ | ⟨_, hy, rfl⟩) (⟨_, hx', h2⟩ | ⟨_, hy', h2⟩)
      · cases inl_injective h2
        dsimp only [VX] at hx hx'
        split_ifs at hx hx' with hsX htX
        · refine disjoint_left.mp (hUXp (fun heq ↦ hne ?_)) hx hx'
          obtain ⟨a, ha⟩ := hsX
          have hsubeq : inl ⁻¹' s.val = inl ⁻¹' t.val := congrArg Subtype.val heq
          have ha' : a ∈ inl ⁻¹' t.val := hsubeq ▸ ha
          exact hSX_uniq ha ha'
        · exact False.elim hx'
        · exact False.elim hx
        · exact False.elim hx
      · simp only [reduceCtorEq] at h2
      · simp only [reduceCtorEq] at h2
      · cases inr_injective h2
        dsimp only [VY] at hy hy'
        split_ifs at hy hy' with hsY htY
        · refine disjoint_left.mp (hUYp (fun heq ↦ hne ?_)) hy hy'
          obtain ⟨b, hb⟩ := hsY
          have hsubeq : inr ⁻¹' s.val = inr ⁻¹' t.val := congrArg Subtype.val heq
          have hb' : b ∈ inr ⁻¹' t.val := hsubeq ▸ hb
          exact hSY_uniq hb hb'
        · exact False.elim hy'
        · exact False.elim hy
        · exact False.elim hy

/-- A disjoint sum is a shrinking space if and only if both summands are. -/
theorem shrinkingSpace_sum_iff :
    ShrinkingSpace (X ⊕ Y) ↔ ShrinkingSpace X ∧ ShrinkingSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun U hUo hUc ↦ ?_⟩, ⟨fun U hUo hUc ↦ ?_⟩⟩
    · let U' : Set (Set (X ⊕ Y)) := insert (range inr) ((inl '' ·) '' U)
      have hU'o : ∀ u ∈ U', IsOpen u := by
        rintro u (rfl | ⟨v, hv, rfl⟩)
        · exact IsOpenEmbedding.inr.isOpen_range
        · exact IsOpenEmbedding.inl.isOpenMap _ (hUo v hv)
      have hU'c : ⋃₀ U' = univ := by
        ext (x | y)
        · simp only [mem_sUnion, mem_univ, iff_true]
          obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ x)
          exact ⟨inl '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hxv⟩
        · exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.mpr ⟨range inr, Or.inl rfl, mem_range_self y⟩⟩
      obtain ⟨W, hW, hWc⟩ := h.shrink U' hU'o hU'c
      refine ⟨fun u ↦ inl ⁻¹' W (inl '' u), fun u hu ↦ ?_, fun x ↦ ?_⟩
      · obtain ⟨hWo, hWcl⟩ := hW (inl '' u) (Or.inr ⟨u, hu, rfl⟩)
        refine ⟨hWo.preimage continuous_inl, ?_⟩
        rw [← IsOpenEmbedding.inl.isOpenMap.preimage_closure_eq_closure_preimage continuous_inl]
        intro x hx
        simpa only [mem_image, inl.injEq, exists_eq_right] using hWcl hx
      · obtain ⟨v, hv, hxv⟩ := hWc (inl x)
        rcases hv with rfl | ⟨u, hu, rfl⟩
        · exfalso
          have : inl x ∈ range (inr : Y → X ⊕ Y) := (hW _ (Or.inl rfl)).2 (subset_closure hxv)
          simp only [mem_range, reduceCtorEq, exists_false] at this
        · exact ⟨u, hu, hxv⟩
    · let U' : Set (Set (X ⊕ Y)) := insert (range inl) ((inr '' ·) '' U)
      have hU'o : ∀ u ∈ U', IsOpen u := by
        rintro u (rfl | ⟨v, hv, rfl⟩)
        · exact IsOpenEmbedding.inl.isOpen_range
        · exact IsOpenEmbedding.inr.isOpenMap _ (hUo v hv)
      have hU'c : ⋃₀ U' = univ := by
        ext (x | y)
        · exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.mpr ⟨range inl, Or.inl rfl, mem_range_self x⟩⟩
        · simp only [mem_sUnion, mem_univ, iff_true]
          obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ y)
          exact ⟨inr '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hyv⟩
      obtain ⟨W, hW, hWc⟩ := h.shrink U' hU'o hU'c
      refine ⟨fun u ↦ inr ⁻¹' W (inr '' u), fun u hu ↦ ?_, fun y ↦ ?_⟩
      · obtain ⟨hWo, hWcl⟩ := hW (inr '' u) (Or.inr ⟨u, hu, rfl⟩)
        refine ⟨hWo.preimage continuous_inr, ?_⟩
        rw [← IsOpenEmbedding.inr.isOpenMap.preimage_closure_eq_closure_preimage continuous_inr]
        intro y hy
        simpa only [mem_image, inr.injEq, exists_eq_right] using hWcl hy
      · obtain ⟨v, hv, hyv⟩ := hWc (inr y)
        rcases hv with rfl | ⟨u, hu, rfl⟩
        · exfalso
          have : inr y ∈ range (inl : X → X ⊕ Y) := (hW _ (Or.inl rfl)).2 (subset_closure hyv)
          simp only [mem_range, reduceCtorEq, exists_false] at this
        · exact ⟨u, hu, hyv⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun U hUo hUc ↦ ?_⟩
    obtain ⟨WX, hWX, hWXc⟩ := hX.shrink ((inl ⁻¹' ·) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inl)
      (by rw [sUnion_image, ← preimage_sUnion, hUc, preimage_univ])
    obtain ⟨WY, hWY, hWYc⟩ := hY.shrink ((inr ⁻¹' ·) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inr)
      (by rw [sUnion_image, ← preimage_sUnion, hUc, preimage_univ])
    refine ⟨fun u ↦ inl '' WX (inl ⁻¹' u) ∪ inr '' WY (inr ⁻¹' u), fun u hu ↦ ?_, fun z ↦ ?_⟩
    · obtain ⟨hWXo, hWXcl⟩ := hWX _ ⟨u, hu, rfl⟩
      obtain ⟨hWYo, hWYcl⟩ := hWY _ ⟨u, hu, rfl⟩
      refine ⟨(IsOpenEmbedding.inl.isOpenMap _ hWXo).union
        (IsOpenEmbedding.inr.isOpenMap _ hWYo), ?_⟩
      rw [closure_union, IsClosedEmbedding.inl.closure_image_eq,
        IsClosedEmbedding.inr.closure_image_eq]
      exact union_subset (image_subset_iff.2 hWXcl) (image_subset_iff.2 hWYcl)
    · cases z with
      | inl x =>
        obtain ⟨_, ⟨u, hu, rfl⟩, hxu⟩ := hWXc x
        exact ⟨u, hu, Or.inl (mem_image_of_mem _ hxu)⟩
      | inr y =>
        obtain ⟨_, ⟨u, hu, rfl⟩, hyu⟩ := hWYc y
        exact ⟨u, hu, Or.inr (mem_image_of_mem _ hyu)⟩

/-- A disjoint sum is a Gδ-space if and only if both summands are. -/
theorem gDeltaSpace_sum_iff : GDeltaSpace (X ⊕ Y) ↔ GDeltaSpace X ∧ GDeltaSpace Y := by
  constructor
  · intro _
    exact ⟨GDeltaSpace.of_isInducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing,
      GDeltaSpace.of_isInducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun s hs ↦ ?_⟩
    have heq : s = inl '' (inl ⁻¹' s) ∪ inr '' (inr ⁻¹' s) := by ext (x | y) <;> simp
    rw [heq]
    exact isGδ_sum_union (hX.out (hs.preimage continuous_inl)) (hY.out (hs.preimage continuous_inr))

/-- Every point of a disjoint sum is Gδ if and only if the same holds in both summands. -/
theorem gDeltaPoints_sum_iff :
    (∀ z : X ⊕ Y, IsGδ ({z} : Set (X ⊕ Y))) ↔
      (∀ x : X, IsGδ ({x} : Set X)) ∧ (∀ y : Y, IsGδ ({y} : Set Y)) := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_, fun y ↦ ?_⟩
    · have heq : (inl : X → X ⊕ Y) ⁻¹' {inl x} = {x} := by ext a; simp only [mem_preimage,
        mem_singleton_iff, inl.injEq]
      rw [← heq]
      exact (h (inl x)).preimage continuous_inl
    · have heq : (inr : Y → X ⊕ Y) ⁻¹' {inr y} = {y} := by ext b; simp only [mem_preimage,
        mem_singleton_iff, inr.injEq]
      rw [← heq]
      exact (h (inr y)).preimage continuous_inr
  · rintro ⟨hX, hY⟩ (x | y)
    · have heq : ({inl x} : Set (X ⊕ Y)) = inl '' {x} ∪ inr '' ∅ := by ext (a | b) <;> simp
      rw [heq]
      exact isGδ_sum_union (hX x) isOpen_empty.isGδ
    · have heq : ({inr y} : Set (X ⊕ Y)) = inl '' ∅ ∪ inr '' {y} := by ext (a | b) <;> simp
      rw [heq]
      exact isGδ_sum_union isOpen_empty.isGδ (hY y)

/-- A disjoint sum has a Gδ diagonal if and only if both summands do. -/
theorem gDeltaDiagonal_sum_iff :
    IsGδ (diagonal (X ⊕ Y)) ↔ IsGδ (diagonal X) ∧ IsGδ (diagonal Y) := by
  constructor
  · intro h
    refine ⟨?_, ?_⟩
    · have heq : Prod.map (inl : X → X ⊕ Y) inl ⁻¹' diagonal (X ⊕ Y) = diagonal X := by
        ext ⟨a, b⟩; simp only [diagonal, preimage_ofPred_eq, Prod.map_fst, Prod.map_snd, inl.injEq,
            mem_ofPred_eq]
      rw [← heq]
      exact h.preimage (continuous_inl.prodMap continuous_inl)
    · have heq : Prod.map (inr : Y → X ⊕ Y) inr ⁻¹' diagonal (X ⊕ Y) = diagonal Y := by
        ext ⟨a, b⟩; simp only [diagonal, preimage_ofPred_eq, Prod.map_fst, Prod.map_snd, inr.injEq,
            mem_ofPred_eq]
      rw [← heq]
      exact h.preimage (continuous_inr.prodMap continuous_inr)
  · rintro ⟨hX, hY⟩
    obtain ⟨U, hUo, hUX⟩ := isGδ_iff_eq_iInter_nat.mp hX
    obtain ⟨V, hVo, hVY⟩ := isGδ_iff_eq_iInter_nat.mp hY
    refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ Prod.map inl inl '' U n ∪ Prod.map inr inr '' V n,
      fun n ↦ ?_, ?_⟩
    · exact ((IsOpenEmbedding.inl.prodMap IsOpenEmbedding.inl).isOpenMap _ (hUo n)).union
        ((IsOpenEmbedding.inr.prodMap IsOpenEmbedding.inr).isOpenMap _ (hVo n))
    · ext ⟨a | a, b | b⟩
      · constructor
        · intro h
          have hab : (a, b) ∈ ⋂ k, U k := hUX ▸ (inl_injective h : (a, b) ∈ diagonal X)
          exact mem_iInter.mpr fun n ↦ Or.inl ⟨(a, b), mem_iInter.mp hab n, rfl⟩
        · intro h
          have hab : (a, b) ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ by
            rcases mem_iInter.mp h n with ⟨⟨a', b'⟩, h1, h2⟩ | ⟨⟨_, _⟩, _, h2⟩
            · obtain ⟨h2a, h2b⟩ := Prod.mk.inj h2
              cases inl_injective h2a
              cases inl_injective h2b
              exact h1
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at h2
          have : (a, b) ∈ diagonal X := hUX.symm ▸ hab
          exact congrArg inl this
      · simp only [diagonal, mem_ofPred_eq, reduceCtorEq, mem_iInter, mem_union, mem_image,
          Prod.exists, Prod.map_apply, Prod.mk.injEq, inl.injEq, and_false, exists_false,
          inr.injEq, false_and, or_self, forall_const]
      · simp only [diagonal, mem_ofPred_eq, reduceCtorEq, mem_iInter, mem_union, mem_image,
          Prod.exists, Prod.map_apply, Prod.mk.injEq, inl.injEq, false_and, and_false,
          exists_false, inr.injEq, or_self, forall_const]
      · constructor
        · intro h
          have hab : (a, b) ∈ ⋂ k, V k := hVY ▸ (inr_injective h : (a, b) ∈ diagonal Y)
          exact mem_iInter.mpr fun n ↦ Or.inr ⟨(a, b), mem_iInter.mp hab n, rfl⟩
        · intro h
          have hab : (a, b) ∈ ⋂ n, V n := mem_iInter.mpr fun n ↦ by
            rcases mem_iInter.mp h n with ⟨⟨_, _⟩, _, h2⟩ | ⟨⟨a', b'⟩, h1, h2⟩
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at h2
            · obtain ⟨h2a, h2b⟩ := Prod.mk.inj h2
              cases inr_injective h2a
              cases inr_injective h2b
              exact h1
          have : (a, b) ∈ diagonal Y := hVY.symm ▸ hab
          exact congrArg inr this

/-- Every countable subset of a disjoint sum is closed if and only if the same holds in both
summands. -/
theorem countableSetsClosed_sum_iff :
    CountableSetsClosed (X ⊕ Y) ↔ CountableSetsClosed X ∧ CountableSetsClosed Y := by
  constructor
  · intro h
    refine ⟨⟨fun A hA ↦ ?_⟩, ⟨fun B hB ↦ ?_⟩⟩
    · simpa [preimage_image_eq _ inl_injective] using
        (h.out _ (hA.image inl)).preimage continuous_inl
    · simpa [preimage_image_eq _ inr_injective] using
        (h.out _ (hB.image inr)).preimage continuous_inr
  · rintro ⟨hX, hY⟩
    refine ⟨fun A hA ↦ ?_⟩
    rw [isClosed_sum_iff]
    exact ⟨hX.out _ (hA.preimage inl_injective), hY.out _ (hA.preimage inr_injective)⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- A disjoint sum has cardinality less than `2 ^ 𝔠` if and only if both summands do. -/
theorem cardinalityLessThanTwoPowContinuum_sum_iff :
    Cardinal.mk (X ⊕ Y) < 2 ^ Cardinal.continuum ↔
      Cardinal.mk X < 2 ^ Cardinal.continuum ∧ Cardinal.mk Y < 2 ^ Cardinal.continuum := by
  have hinf : Cardinal.aleph0 ≤ (2 : Cardinal.{max u v}) ^ Cardinal.continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le
  have hlX : Cardinal.lift.{v} (Cardinal.mk X) < 2 ^ Cardinal.continuum ↔
      Cardinal.mk X < 2 ^ Cardinal.continuum := by
    have : Cardinal.lift.{v} ((2 : Cardinal.{u}) ^ Cardinal.continuum) =
        (2 : Cardinal.{max u v}) ^ Cardinal.continuum := by
      simp only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum]
    rw [← this, Cardinal.lift_lt]
  have hlY : Cardinal.lift.{u} (Cardinal.mk Y) < 2 ^ Cardinal.continuum ↔
      Cardinal.mk Y < 2 ^ Cardinal.continuum := by
    have : Cardinal.lift.{u} ((2 : Cardinal.{v}) ^ Cardinal.continuum) =
        (2 : Cardinal.{max u v}) ^ Cardinal.continuum := by
      simp only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum]
    rw [← this, Cardinal.lift_lt]
  rw [Cardinal.mk_sum, ← hlX, ← hlY]
  exact ⟨fun h ↦ ⟨(le_add_right le_rfl).trans_lt h,
      (le_add_left le_rfl).trans_lt h⟩,
    fun ⟨hX, hY⟩ ↦ Cardinal.add_lt_of_lt hinf hX hY⟩

/-- A disjoint sum is quasi-sober if and only if both summands are. -/
theorem quasiSober_sum_iff : QuasiSober (X ⊕ Y) ↔ QuasiSober X ∧ QuasiSober Y := by
  constructor
  · intro h
    refine ⟨⟨fun {S} hSirr hScl ↦ ?_⟩, ⟨fun {S} hSirr hScl ↦ ?_⟩⟩
    · obtain ⟨z, hz⟩ := h.sober (hSirr.image inl continuous_inl.continuousOn)
        (IsClosedEmbedding.inl.isClosedMap _ hScl)
      have hzmem : z ∈ inl '' S := hz.mem
      obtain ⟨x, -, rfl⟩ := hzmem
      refine ⟨x, ?_⟩
      change closure {x} = S
      have h1 : inl ⁻¹' closure {inl x} = inl ⁻¹' (inl '' S) := congrArg (inl ⁻¹' ·) hz
      rw [preimage_image_eq _ inl_injective,
        IsOpenEmbedding.inl.isOpenMap.preimage_closure_eq_closure_preimage continuous_inl] at h1
      have h2 : (inl : X → X ⊕ Y) ⁻¹' {inl x} = {x} := by ext a; simp only [mem_preimage,
          mem_singleton_iff, inl.injEq]
      rwa [h2] at h1
    · obtain ⟨z, hz⟩ := h.sober (hSirr.image inr continuous_inr.continuousOn)
        (IsClosedEmbedding.inr.isClosedMap _ hScl)
      have hzmem : z ∈ inr '' S := hz.mem
      obtain ⟨y, -, rfl⟩ := hzmem
      refine ⟨y, ?_⟩
      change closure {y} = S
      have h1 : inr ⁻¹' closure {inr y} = inr ⁻¹' (inr '' S) := congrArg (inr ⁻¹' ·) hz
      rw [preimage_image_eq _ inr_injective,
        IsOpenEmbedding.inr.isOpenMap.preimage_closure_eq_closure_preimage continuous_inr] at h1
      have h2 : (inr : Y → X ⊕ Y) ⁻¹' {inr y} = {y} := by ext b; simp only [mem_preimage,
          mem_singleton_iff, inr.injEq]
      rwa [h2] at h1
  · rintro ⟨hX, hY⟩
    refine ⟨fun {S} hSirr hScl ↦ ?_⟩
    have hcov : S ⊆ range inl ∪ range inr := by
      intro z _; cases z <;> simp
    rcases isPreirreducible_iff_isClosed_union_isClosed.mp hSirr.isPreirreducible
        (range inl) (range inr)
        IsClosedEmbedding.inl.isClosed_range IsClosedEmbedding.inr.isClosed_range hcov with hL | hR
    · have hS'ne : (inl ⁻¹' S).Nonempty := by
        obtain ⟨z, hz⟩ := hSirr.nonempty
        obtain ⟨x, rfl⟩ := hL hz
        exact ⟨x, hz⟩
      have hS'irr : IsIrreducible (inl ⁻¹' S) :=
        ⟨hS'ne, fun U V hUo hVo hU hV ↦ by
          obtain ⟨z, hzS, hzU, hzV⟩ := hSirr.isPreirreducible (inl '' U) (inl '' V)
            (IsOpenEmbedding.inl.isOpenMap _ hUo) (IsOpenEmbedding.inl.isOpenMap _ hVo)
            (by obtain ⟨x, hxS, hxU⟩ := hU; exact ⟨inl x, hxS, mem_image_of_mem _ hxU⟩)
            (by obtain ⟨x, hxS, hxV⟩ := hV; exact ⟨inl x, hxS, mem_image_of_mem _ hxV⟩)
          obtain ⟨x, hxU, rfl⟩ := hzU
          obtain ⟨x', hxV, heq⟩ := hzV
          cases inl_injective heq
          exact ⟨x, hzS, hxU, hxV⟩⟩
      obtain ⟨x, hx⟩ := hX.sober hS'irr (hScl.preimage continuous_inl)
      refine ⟨inl x, ?_⟩
      change closure {inl x} = S
      have heq : S = inl '' (inl ⁻¹' S) := by
        ext z; constructor
        · intro hz; obtain ⟨a, rfl⟩ := hL hz; exact ⟨a, hz, rfl⟩
        · rintro ⟨a, ha, rfl⟩; exact ha
      have hx' : closure {x} = inl ⁻¹' S := hx
      rw [heq, ← hx', ← IsClosedEmbedding.inl.closure_image_eq, image_singleton]
    · have hS'ne : (inr ⁻¹' S).Nonempty := by
        obtain ⟨z, hz⟩ := hSirr.nonempty
        obtain ⟨y, rfl⟩ := hR hz
        exact ⟨y, hz⟩
      have hS'irr : IsIrreducible (inr ⁻¹' S) :=
        ⟨hS'ne, fun U V hUo hVo hU hV ↦ by
          obtain ⟨z, hzS, hzU, hzV⟩ := hSirr.isPreirreducible (inr '' U) (inr '' V)
            (IsOpenEmbedding.inr.isOpenMap _ hUo) (IsOpenEmbedding.inr.isOpenMap _ hVo)
            (by obtain ⟨y, hyS, hyU⟩ := hU; exact ⟨inr y, hyS, mem_image_of_mem _ hyU⟩)
            (by obtain ⟨y, hyS, hyV⟩ := hV; exact ⟨inr y, hyS, mem_image_of_mem _ hyV⟩)
          obtain ⟨y, hyU, rfl⟩ := hzU
          obtain ⟨y', hyV, heq⟩ := hzV
          cases inr_injective heq
          exact ⟨y, hzS, hyU, hyV⟩⟩
      obtain ⟨y, hy⟩ := hY.sober hS'irr (hScl.preimage continuous_inr)
      refine ⟨inr y, ?_⟩
      change closure {inr y} = S
      have heq : S = inr '' (inr ⁻¹' S) := by
        ext z; constructor
        · intro hz; obtain ⟨b, rfl⟩ := hR hz; exact ⟨b, hz, rfl⟩
        · rintro ⟨b, hb, rfl⟩; exact hb
      have hy' : closure {y} = inr ⁻¹' S := hy
      rw [heq, ← hy', ← IsClosedEmbedding.inr.closure_image_eq, image_singleton]

/-- A disjoint sum is Čech-complete if and only if both summands are. -/
theorem cechCompleteSpace_sum_iff :
    CechCompleteSpace (X ⊕ Y) ↔ CechCompleteSpace X ∧ CechCompleteSpace Y := by
  constructor
  · intro h
    have : T35Space (X ⊕ Y) := h.t35
    obtain ⟨U, hU, hUc⟩ := h.covers
    refine ⟨⟨(IsEmbedding.inl (X := X) (Y := Y)).t35Space, fun n x ↦ inl ⁻¹' U n (inl x),
      fun n x ↦ continuous_inl.continuousAt.preimage_mem_nhds (hU n (inl x)), fun f hf ↦ ?_⟩,
      ⟨(IsEmbedding.inr (X := X) (Y := Y)).t35Space, fun n y ↦ inr ⁻¹' U n (inr y),
      fun n y ↦ continuous_inr.continuousAt.preimage_mem_nhds (hU n (inr y)), fun f hf ↦ ?_⟩⟩
    · obtain ⟨z, hz⟩ := hUc (f.map inl) fun n ↦ by
        obtain ⟨x, hx⟩ := hf n
        exact ⟨inl x, hx⟩
      have hmem : range (inl : X → X ⊕ Y) ∈ 𝓝 z := by
        have hle : ((f.map inl : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) ≤ 𝓝 z := hz
        by_contra hnot
        cases z with
        | inl x => exact hnot (IsOpenEmbedding.inl.isOpen_range.mem_nhds (mem_range_self x))
        | inr y =>
          have h1 : range (inr : Y → X ⊕ Y) ∈
              ((f.map inl : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) :=
            hle (IsOpenEmbedding.inr.isOpen_range.mem_nhds (mem_range_self y))
          simp only [Ultrafilter.coe_map, mem_map, preimage_inl_range_inr, empty_notMem] at h1
      cases z with
      | inl x =>
        refine ⟨x, ?_⟩
        rw [nhds_inl] at hz
        intro s hs
        have h1 : inl '' s ∈ ((f.map inl : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) :=
          hz (image_mem_map hs)
        simpa only [Ultrafilter.mem_coe, Ultrafilter.coe_map, mem_map,
            preimage_image_eq _ inl_injective] using h1
      | inr y =>
        exact absurd (mem_of_mem_nhds hmem) (by simp)
    · obtain ⟨z, hz⟩ := hUc (f.map inr) fun n ↦ by
        obtain ⟨y, hy⟩ := hf n
        exact ⟨inr y, hy⟩
      cases z with
      | inl x =>
        have h1 : range (inl : X → X ⊕ Y) ∈
            ((f.map inr : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) :=
          hz (IsOpenEmbedding.inl.isOpen_range.mem_nhds (mem_range_self x))
        simp only [Ultrafilter.coe_map, mem_map, preimage_inr_range_inl, empty_notMem] at h1
      | inr y =>
        refine ⟨y, ?_⟩
        rw [nhds_inr] at hz
        intro s hs
        have h1 : inr '' s ∈ ((f.map inr : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) :=
          hz (image_mem_map hs)
        simpa only [Ultrafilter.mem_coe, Ultrafilter.coe_map, mem_map,
            preimage_image_eq _ inr_injective] using h1
  · rintro ⟨hX, hY⟩
    have : T35Space X := hX.t35
    have : T35Space Y := hY.t35
    have : T0Space (X ⊕ Y) := t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩
    have : CompletelyRegularSpace (X ⊕ Y) :=
      completelyRegularSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
    have : T35Space (X ⊕ Y) := ⟨⟩
    obtain ⟨UX, hUX, hUXc⟩ := hX.covers
    obtain ⟨UY, hUY, hUYc⟩ := hY.covers
    let U : ℕ → X ⊕ Y → Set (X ⊕ Y)
      | n, inl x => inl '' UX n x
      | n, inr y => inr '' UY n y
    refine ⟨inferInstance, U, fun n z ↦ ?_, fun f hf ↦ ?_⟩
    · cases z with
      | inl x => exact IsOpenEmbedding.inl.isOpenMap.image_mem_nhds (hUX n x)
      | inr y => exact IsOpenEmbedding.inr.isOpenMap.image_mem_nhds (hUY n y)
    · rcases f.mem_or_compl_mem (range (inl : X → X ⊕ Y)) with hL | hR
      · have hne : NeBot (comap inl (f : Filter (X ⊕ Y))) :=
          comap_neBot fun t ht ↦ by
            obtain ⟨z, hz1, hz2⟩ := Ultrafilter.nonempty_of_mem (f.inter_mem ht hL)
            obtain ⟨x, rfl⟩ := hz2
            exact ⟨x, hz1⟩
        let g : Ultrafilter X := Ultrafilter.of (comap inl (f : Filter (X ⊕ Y)))
        have hg : (g : Filter X) ≤ comap inl (f : Filter (X ⊕ Y)) := Ultrafilter.of_le _
        have hmap : ((g.map inl : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) = (f : Filter (X ⊕ Y)) :=
          Ultrafilter.unique (f := f) (g := ((g.map inl : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)))
            (map_le_iff_le_comap.mpr hg)
        obtain ⟨x, hx⟩ := hUXc g fun n ↦ by
          obtain ⟨z, hz⟩ := hf n
          cases z with
          | inl a =>
            refine ⟨a, hg (mem_comap.mpr ⟨inl '' UX n a, hz, ?_⟩)⟩
            simp only [preimage_image_eq _ inl_injective, Std.le_refl]
          | inr b =>
            exfalso
            obtain ⟨w, hw1, hw2⟩ := Ultrafilter.nonempty_of_mem (f.inter_mem hz hL)
            obtain ⟨_, _, h1⟩ := hw1
            obtain ⟨_, h2⟩ := hw2
            exact absurd (h1.trans h2.symm) (by simp only [reduceCtorEq, not_false_eq_true])
        refine ⟨inl x, ?_⟩
        rw [← hmap, nhds_inl]
        exact map_mono hx
      · have hR' : range (inr : Y → X ⊕ Y) ∈ f := by
          rwa [isCompl_range_inl_range_inr.compl_eq] at hR
        have hne : NeBot (comap inr (f : Filter (X ⊕ Y))) :=
          comap_neBot fun t ht ↦ by
            obtain ⟨z, hz1, hz2⟩ := Ultrafilter.nonempty_of_mem (f.inter_mem ht hR')
            obtain ⟨y, rfl⟩ := hz2
            exact ⟨y, hz1⟩
        let g : Ultrafilter Y := Ultrafilter.of (comap inr (f : Filter (X ⊕ Y)))
        have hg : (g : Filter Y) ≤ comap inr (f : Filter (X ⊕ Y)) := Ultrafilter.of_le _
        have hmap : ((g.map inr : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)) = (f : Filter (X ⊕ Y)) :=
          Ultrafilter.unique (f := f) (g := ((g.map inr : Ultrafilter (X ⊕ Y)) : Filter (X ⊕ Y)))
            (map_le_iff_le_comap.mpr hg)
        obtain ⟨y, hy⟩ := hUYc g fun n ↦ by
          obtain ⟨z, hz⟩ := hf n
          cases z with
          | inl a =>
            exfalso
            obtain ⟨w, hw1, hw2⟩ := Ultrafilter.nonempty_of_mem (f.inter_mem hz hR')
            obtain ⟨_, _, h1⟩ := hw1
            obtain ⟨_, h2⟩ := hw2
            exact absurd (h1.trans h2.symm) (by simp only [reduceCtorEq, not_false_eq_true])
          | inr b =>
            refine ⟨b, hg (mem_comap.mpr ⟨inr '' UY n b, hz, ?_⟩)⟩
            simp only [preimage_image_eq _ inr_injective, Std.le_refl]
        refine ⟨inr y, ?_⟩
        rw [← hmap, nhds_inr]
        exact map_mono hy

/-! ### Covering and refinement properties -/

private theorem openRefinement_inl_restrict {U : Set (Set X)} {V : Set (Set (X ⊕ Y))}
    (hV : OpenRefinement (insert (range inr) ((inl '' ·) '' U)) V) :
    OpenRefinement U ((inl ⁻¹' ·) '' {v ∈ V | (v ∩ range inl).Nonempty}) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨v, ⟨hv, _⟩, rfl⟩
    exact (hV.isOpen v hv).preimage continuous_inl
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV.cover.symm ▸ mem_univ (inl x))
    exact ⟨inl ⁻¹' v, ⟨v, ⟨hv, inl x, hxv, mem_range_self x⟩, rfl⟩, hxv⟩
  · rintro _ ⟨v, ⟨hv, z, hzv, x, rfl⟩, rfl⟩
    obtain ⟨u, hu, hvu⟩ := hV.refines v hv
    rcases hu with rfl | ⟨w, hw, rfl⟩
    · exfalso; have := hvu hzv; simp only [mem_range, reduceCtorEq, exists_false] at this
    · exact ⟨w, hw, fun a ha ↦ by simpa only [mem_image, inl.injEq, exists_eq_right] using hvu ha⟩

private theorem openRefinement_inr_restrict {U : Set (Set Y)} {V : Set (Set (X ⊕ Y))}
    (hV : OpenRefinement (insert (range inl) ((inr '' ·) '' U)) V) :
    OpenRefinement U ((inr ⁻¹' ·) '' {v ∈ V | (v ∩ range inr).Nonempty}) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨v, ⟨hv, _⟩, rfl⟩
    exact (hV.isOpen v hv).preimage continuous_inr
  · ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (hV.cover.symm ▸ mem_univ (inr y))
    exact ⟨inr ⁻¹' v, ⟨v, ⟨hv, inr y, hyv, mem_range_self y⟩, rfl⟩, hyv⟩
  · rintro _ ⟨v, ⟨hv, z, hzv, y, rfl⟩, rfl⟩
    obtain ⟨u, hu, hvu⟩ := hV.refines v hv
    rcases hu with rfl | ⟨w, hw, rfl⟩
    · exfalso; have := hvu hzv; simp only [mem_range, reduceCtorEq, exists_false] at this
    · exact ⟨w, hw, fun b hb ↦ by simpa only [mem_image, inr.injEq, exists_eq_right] using hvu hb⟩

private theorem openRefinement_sum_combine {U : Set (Set (X ⊕ Y))}
    {VX : Set (Set X)} {VY : Set (Set Y)}
    (hVX : OpenRefinement ((inl ⁻¹' ·) '' U) VX)
    (hVY : OpenRefinement ((inr ⁻¹' ·) '' U) VY) :
    OpenRefinement U ((inl '' ·) '' VX ∪ (inr '' ·) '' VY) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact IsOpenEmbedding.inl.isOpenMap _ (hVX.isOpen v hv)
    · exact IsOpenEmbedding.inr.isOpenMap _ (hVY.isOpen v hv)
  · ext (x | y)
    · simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hVX.cover.symm ▸ mem_univ x)
      exact ⟨inl '' v, Or.inl ⟨v, hv, rfl⟩, mem_image_of_mem _ hxv⟩
    · simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (hVY.cover.symm ▸ mem_univ y)
      exact ⟨inr '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hyv⟩
  · rintro _ (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVX.refines v hv
      exact ⟨u, hu, image_subset_iff.2 hvu⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVY.refines v hv
      exact ⟨u, hu, image_subset_iff.2 hvu⟩

private theorem coverRefinable_sum_left {P : (ℕ → Set (Set (X ⊕ Y))) → Prop}
    {PX : (ℕ → Set (Set X)) → Prop} (h : CoverRefinable (X ⊕ Y) P)
    (hP : ∀ V, P V → PX (fun n ↦ (inl ⁻¹' ·) '' {v ∈ V n | (v ∩ range inl).Nonempty})) :
    CoverRefinable X PX := by
  refine ⟨fun U hUo hUc ↦ ?_⟩
  let U' : Set (Set (X ⊕ Y)) := insert (range inr) ((inl '' ·) '' U)
  have hU'o : ∀ u ∈ U', IsOpen u := by
    rintro u (rfl | ⟨v, hv, rfl⟩)
    · exact IsOpenEmbedding.inr.isOpen_range
    · exact IsOpenEmbedding.inl.isOpenMap _ (hUo v hv)
  have hU'c : ⋃₀ U' = univ := by
    ext (x | y)
    · simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ x)
      exact ⟨inl '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hxv⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.mpr ⟨range inr, Or.inl rfl, mem_range_self y⟩⟩
  obtain ⟨V, hV, hPV⟩ := h.refineCover U' hU'o hU'c
  exact ⟨_, fun n ↦ openRefinement_inl_restrict (hV n), hP V hPV⟩

private theorem coverRefinable_sum_right {P : (ℕ → Set (Set (X ⊕ Y))) → Prop}
    {PY : (ℕ → Set (Set Y)) → Prop} (h : CoverRefinable (X ⊕ Y) P)
    (hP : ∀ V, P V → PY (fun n ↦ (inr ⁻¹' ·) '' {v ∈ V n | (v ∩ range inr).Nonempty})) :
    CoverRefinable Y PY := by
  refine ⟨fun U hUo hUc ↦ ?_⟩
  let U' : Set (Set (X ⊕ Y)) := insert (range inl) ((inr '' ·) '' U)
  have hU'o : ∀ u ∈ U', IsOpen u := by
    rintro u (rfl | ⟨v, hv, rfl⟩)
    · exact IsOpenEmbedding.inl.isOpen_range
    · exact IsOpenEmbedding.inr.isOpenMap _ (hUo v hv)
  have hU'c : ⋃₀ U' = univ := by
    ext (x | y)
    · exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.mpr ⟨range inl, Or.inl rfl, mem_range_self x⟩⟩
    · simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ y)
      exact ⟨inr '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hyv⟩
  obtain ⟨V, hV, hPV⟩ := h.refineCover U' hU'o hU'c
  exact ⟨_, fun n ↦ openRefinement_inr_restrict (hV n), hP V hPV⟩

private theorem coverRefinable_of_sum {PX : (ℕ → Set (Set X)) → Prop}
    {PY : (ℕ → Set (Set Y)) → Prop} {P : (ℕ → Set (Set (X ⊕ Y))) → Prop}
    (hX : CoverRefinable X PX) (hY : CoverRefinable Y PY)
    (hP : ∀ VX VY, PX VX → PY VY →
      P (fun n ↦ (inl '' ·) '' VX n ∪ (inr '' ·) '' VY n)) :
    CoverRefinable (X ⊕ Y) P := by
  refine ⟨fun U hUo hUc ↦ ?_⟩
  obtain ⟨VX, hVX, hPVX⟩ := hX.refineCover ((inl ⁻¹' ·) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inl)
    (by rw [sUnion_image, ← preimage_sUnion, hUc, preimage_univ])
  obtain ⟨VY, hVY, hPVY⟩ := hY.refineCover ((inr ⁻¹' ·) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inr)
    (by rw [sUnion_image, ← preimage_sUnion, hUc, preimage_univ])
  exact ⟨_, fun n ↦ openRefinement_sum_combine (hVX n) (hVY n), hP VX VY hPVX hPVY⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem mem_restrict_inl_subset (V : Set (Set (X ⊕ Y))) (x : X) :
    {w ∈ (inl ⁻¹' ·) '' {v ∈ V | (v ∩ range inl).Nonempty} | x ∈ w} ⊆
      (inl ⁻¹' ·) '' {v ∈ V | inl x ∈ v} := by
  rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, hx⟩
  exact ⟨v, ⟨hv, hx⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem mem_restrict_inr_subset (V : Set (Set (X ⊕ Y))) (y : Y) :
    {w ∈ (inr ⁻¹' ·) '' {v ∈ V | (v ∩ range inr).Nonempty} | y ∈ w} ⊆
      (inr ⁻¹' ·) '' {v ∈ V | inr y ∈ v} := by
  rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, hy⟩
  exact ⟨v, ⟨hv, hy⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem mem_combine_inl_subset (VX : Set (Set X)) (VY : Set (Set Y)) (x : X) :
    {w ∈ (inl '' ·) '' VX ∪ (inr '' ·) '' VY | inl x ∈ w} ⊆
      (inl '' ·) '' {v ∈ VX | x ∈ v} := by
  rintro _ ⟨(⟨v, hv, rfl⟩ | ⟨v, _, rfl⟩), hx⟩
  · obtain ⟨x', hx', heq⟩ := hx
    cases inl_injective heq
    exact ⟨v, ⟨hv, hx'⟩, rfl⟩
  · simp only [mem_image, reduceCtorEq, and_false, exists_false] at hx

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem mem_combine_inr_subset (VX : Set (Set X)) (VY : Set (Set Y)) (y : Y) :
    {w ∈ (inl '' ·) '' VX ∪ (inr '' ·) '' VY | inr y ∈ w} ⊆
      (inr '' ·) '' {v ∈ VY | y ∈ v} := by
  rintro _ ⟨(⟨v, _, rfl⟩ | ⟨v, hv, rfl⟩), hy⟩
  · simp only [mem_image, reduceCtorEq, and_false, exists_false] at hy
  · obtain ⟨y', hy', heq⟩ := hy
    cases inr_injective heq
    exact ⟨v, ⟨hv, hy'⟩, rfl⟩

/-- A disjoint sum is subparacompact if and only if both summands are. -/
theorem subparacompactSpace_sum_iff :
    SubparacompactSpace (X ⊕ Y) ↔ SubparacompactSpace X ∧ SubparacompactSpace Y := by
  constructor
  · intro h
    refine ⟨coverRefinable_sum_left h fun V hV x ↦ ?_,
      coverRefinable_sum_right h fun V hV y ↦ ?_⟩
    · obtain ⟨n, hn⟩ := hV (inl x)
      exact ⟨n, (hn.image _).anti (mem_restrict_inl_subset _ x)⟩
    · obtain ⟨n, hn⟩ := hV (inr y)
      exact ⟨n, (hn.image _).anti (mem_restrict_inr_subset _ y)⟩
  · rintro ⟨hX, hY⟩
    refine coverRefinable_of_sum hX hY fun VX VY hVX hVY z ↦ ?_
    cases z with
    | inl x =>
      obtain ⟨n, hn⟩ := hVX x
      exact ⟨n, (hn.image _).anti (mem_combine_inl_subset _ _ x)⟩
    | inr y =>
      obtain ⟨n, hn⟩ := hVY y
      exact ⟨n, (hn.image _).anti (mem_combine_inr_subset _ _ y)⟩

/-- A disjoint sum is submetacompact if and only if both summands are. -/
theorem submetacompactSpace_sum_iff :
    SubmetacompactSpace (X ⊕ Y) ↔ SubmetacompactSpace X ∧ SubmetacompactSpace Y := by
  constructor
  · intro h
    refine ⟨coverRefinable_sum_left h fun V hV x ↦ ?_,
      coverRefinable_sum_right h fun V hV y ↦ ?_⟩
    · obtain ⟨n, hn⟩ := hV (inl x)
      exact ⟨n, (hn.image _).subset (mem_restrict_inl_subset _ x)⟩
    · obtain ⟨n, hn⟩ := hV (inr y)
      exact ⟨n, (hn.image _).subset (mem_restrict_inr_subset _ y)⟩
  · rintro ⟨hX, hY⟩
    refine coverRefinable_of_sum hX hY fun VX VY hVX hVY z ↦ ?_
    cases z with
    | inl x =>
      obtain ⟨n, hn⟩ := hVX x
      exact ⟨n, (hn.image _).subset (mem_combine_inl_subset _ _ x)⟩
    | inr y =>
      obtain ⟨n, hn⟩ := hVY y
      exact ⟨n, (hn.image _).subset (mem_combine_inr_subset _ _ y)⟩

/-- A disjoint sum is ultraparacompact if and only if both summands are. -/
theorem ultraparacompactSpace_sum_iff :
    UltraparacompactSpace (X ⊕ Y) ↔ UltraparacompactSpace X ∧ UltraparacompactSpace Y := by
  constructor
  · intro h
    refine ⟨coverRefinable_sum_left h fun V hV x ↦
        ((hV (inl x)).image _).anti (mem_restrict_inl_subset _ x),
      coverRefinable_sum_right h fun V hV y ↦
        ((hV (inr y)).image _).anti (mem_restrict_inr_subset _ y)⟩
  · rintro ⟨hX, hY⟩
    refine coverRefinable_of_sum hX hY fun VX VY hVX hVY z ↦ ?_
    cases z with
    | inl x => exact ((hVX x).image _).anti (mem_combine_inl_subset _ _ x)
    | inr y => exact ((hVY y).image _).anti (mem_combine_inr_subset _ _ y)

/-- A disjoint sum is meta-Lindelöf if and only if both summands are. -/
theorem metaLindelofSpace_sum_iff :
    MetaLindelofSpace (X ⊕ Y) ↔ MetaLindelofSpace X ∧ MetaLindelofSpace Y := by
  constructor
  · intro h
    refine ⟨coverRefinable_sum_left h fun V hV x ↦
        ((hV (inl x)).image _).mono (mem_restrict_inl_subset _ x),
      coverRefinable_sum_right h fun V hV y ↦
        ((hV (inr y)).image _).mono (mem_restrict_inr_subset _ y)⟩
  · rintro ⟨hX, hY⟩
    refine coverRefinable_of_sum hX hY fun VX VY hVX hVY z ↦ ?_
    cases z with
    | inl x => exact ((hVX x).image _).mono (mem_combine_inl_subset _ _ x)
    | inr y => exact ((hVY y).image _).mono (mem_combine_inr_subset _ _ y)

/-- A disjoint sum is para-Lindelöf if and only if both summands are. -/
theorem paraLindelofSpace_sum_iff :
    ParaLindelofSpace (X ⊕ Y) ↔ ParaLindelofSpace X ∧ ParaLindelofSpace Y := by
  constructor
  · intro h
    refine ⟨coverRefinable_sum_left h fun V hV x ↦ ?_,
      coverRefinable_sum_right h fun V hV y ↦ ?_⟩
    · obtain ⟨t, ht, htc⟩ := hV (inl x)
      refine ⟨inl ⁻¹' t, continuous_inl.continuousAt.preimage_mem_nhds ht,
        (htc.image (inl ⁻¹' ·)).mono ?_⟩
      rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, a, hav, hat⟩
      exact ⟨v, ⟨hv, inl a, hav, hat⟩, rfl⟩
    · obtain ⟨t, ht, htc⟩ := hV (inr y)
      refine ⟨inr ⁻¹' t, continuous_inr.continuousAt.preimage_mem_nhds ht,
        (htc.image (inr ⁻¹' ·)).mono ?_⟩
      rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, b, hbv, hbt⟩
      exact ⟨v, ⟨hv, inr b, hbv, hbt⟩, rfl⟩
  · rintro ⟨hX, hY⟩
    refine coverRefinable_of_sum hX hY fun VX VY hVX hVY z ↦ ?_
    cases z with
    | inl x =>
      obtain ⟨t, ht, htc⟩ := hVX x
      refine ⟨inl '' t, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds ht,
        (htc.image (inl '' ·)).mono ?_⟩
      rintro _ ⟨(⟨v, hv, rfl⟩ | ⟨v, _, rfl⟩), _, ⟨a, ha, rfl⟩, ⟨a', ha', heq⟩⟩
      · cases inl_injective heq; exact ⟨v, ⟨hv, a, ha, ha'⟩, rfl⟩
      · simp only [reduceCtorEq] at heq
    | inr y =>
      obtain ⟨t, ht, htc⟩ := hVY y
      refine ⟨inr '' t, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds ht,
        (htc.image (inr '' ·)).mono ?_⟩
      rintro _ ⟨(⟨v, _, rfl⟩ | ⟨v, hv, rfl⟩), _, ⟨b, hb, rfl⟩, ⟨b', hb', heq⟩⟩
      · simp only [reduceCtorEq] at heq
      · cases inr_injective heq; exact ⟨v, ⟨hv, b, hb, hb'⟩, rfl⟩

/-- A disjoint sum is strongly paracompact if and only if both summands are. -/
theorem stronglyParacompactSpace_sum_iff :
    StronglyParacompactSpace (X ⊕ Y) ↔
      StronglyParacompactSpace X ∧ StronglyParacompactSpace Y := by
  constructor
  · intro h
    refine ⟨coverRefinable_sum_left h fun V hV t ht ↦ ?_,
      coverRefinable_sum_right h fun V hV t ht ↦ ?_⟩
    · obtain ⟨v₀, ⟨hv₀, _⟩, rfl⟩ := ht
      refine ((hV v₀ hv₀).image (inl ⁻¹' ·)).subset ?_
      rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, a, hav, hav₀⟩
      exact ⟨v, ⟨hv, inl a, hav, hav₀⟩, rfl⟩
    · obtain ⟨v₀, ⟨hv₀, _⟩, rfl⟩ := ht
      refine ((hV v₀ hv₀).image (inr ⁻¹' ·)).subset ?_
      rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, b, hbv, hbv₀⟩
      exact ⟨v, ⟨hv, inr b, hbv, hbv₀⟩, rfl⟩
  · rintro ⟨hX, hY⟩
    refine coverRefinable_of_sum hX hY fun VX VY hVX hVY t ht ↦ ?_
    rcases ht with ⟨t₀, ht₀, rfl⟩ | ⟨t₀, ht₀, rfl⟩
    · refine ((hVX t₀ ht₀).image (inl '' ·)).subset ?_
      rintro _ ⟨(⟨v, hv, rfl⟩ | ⟨v, _, rfl⟩), _, ⟨a, ha, rfl⟩, ⟨a', ha', heq⟩⟩
      · cases inl_injective heq; exact ⟨v, ⟨hv, a, ha, ha'⟩, rfl⟩
      · simp only [reduceCtorEq] at heq
    · refine ((hVY t₀ ht₀).image (inr '' ·)).subset ?_
      rintro _ ⟨(⟨v, _, rfl⟩ | ⟨v, hv, rfl⟩), _, ⟨b, hb, rfl⟩, ⟨b', hb', heq⟩⟩
      · simp only [reduceCtorEq] at heq
      · cases inr_injective heq; exact ⟨v, ⟨hv, b, hb, hb'⟩, rfl⟩

/-- A disjoint sum is weakly Lindelöf if and only if both summands are. -/
theorem weaklyLindelofSpace_sum_iff :
    WeaklyLindelofSpace (X ⊕ Y) ↔ WeaklyLindelofSpace X ∧ WeaklyLindelofSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun U hUo hUc ↦ ?_⟩, ⟨fun U hUo hUc ↦ ?_⟩⟩
    · let U' : Set (Set (X ⊕ Y)) := insert (range inr) ((inl '' ·) '' U)
      have hU'o : ∀ u ∈ U', IsOpen u := by
        rintro u (rfl | ⟨v, hv, rfl⟩)
        · exact IsOpenEmbedding.inr.isOpen_range
        · exact IsOpenEmbedding.inl.isOpenMap _ (hUo v hv)
      have hU'c : ⋃₀ U' = univ := by
        ext (x | y)
        · simp only [mem_sUnion, mem_univ, iff_true]
          obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ x)
          exact ⟨inl '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hxv⟩
        · exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.mpr ⟨range inr, Or.inl rfl, mem_range_self y⟩⟩
      obtain ⟨V, hVU, hVc, hVd⟩ := h.out U' hU'o hU'c
      refine ⟨{u ∈ U | inl '' u ∈ V}, fun _ hu ↦ hu.1, ?_, ?_⟩
      · refine (hVc.image (inl ⁻¹' ·)).mono ?_
        rintro u ⟨_, huV⟩
        exact ⟨inl '' u, huV, preimage_image_eq u inl_injective⟩
      · rw [dense_iff_inter_open]
        intro W hWo ⟨x, hxW⟩
        obtain ⟨z, hzW, hzV⟩ := dense_iff_inter_open.mp hVd (inl '' W)
          (IsOpenEmbedding.inl.isOpenMap _ hWo) ⟨inl x, mem_image_of_mem _ hxW⟩
        obtain ⟨a, haW, rfl⟩ := hzW
        obtain ⟨v, hvV, hav⟩ := mem_sUnion.mp hzV
        rcases hVU hvV with rfl | ⟨u, hu, rfl⟩
        · simp only [mem_range, reduceCtorEq, exists_false] at hav
        · obtain ⟨a', ha'u, heq⟩ := hav
          cases inl_injective heq
          exact ⟨a, haW, mem_sUnion.mpr ⟨u, ⟨hu, hvV⟩, ha'u⟩⟩
    · let U' : Set (Set (X ⊕ Y)) := insert (range inl) ((inr '' ·) '' U)
      have hU'o : ∀ u ∈ U', IsOpen u := by
        rintro u (rfl | ⟨v, hv, rfl⟩)
        · exact IsOpenEmbedding.inl.isOpen_range
        · exact IsOpenEmbedding.inr.isOpenMap _ (hUo v hv)
      have hU'c : ⋃₀ U' = univ := by
        ext (x | y)
        · exact ⟨fun _ ↦ trivial, fun _ ↦ mem_sUnion.mpr ⟨range inl, Or.inl rfl, mem_range_self x⟩⟩
        · simp only [mem_sUnion, mem_univ, iff_true]
          obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ y)
          exact ⟨inr '' v, Or.inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hyv⟩
      obtain ⟨V, hVU, hVc, hVd⟩ := h.out U' hU'o hU'c
      refine ⟨{u ∈ U | inr '' u ∈ V}, fun _ hu ↦ hu.1, ?_, ?_⟩
      · refine (hVc.image (inr ⁻¹' ·)).mono ?_
        rintro u ⟨_, huV⟩
        exact ⟨inr '' u, huV, preimage_image_eq u inr_injective⟩
      · rw [dense_iff_inter_open]
        intro W hWo ⟨y, hyW⟩
        obtain ⟨z, hzW, hzV⟩ := dense_iff_inter_open.mp hVd (inr '' W)
          (IsOpenEmbedding.inr.isOpenMap _ hWo) ⟨inr y, mem_image_of_mem _ hyW⟩
        obtain ⟨b, hbW, rfl⟩ := hzW
        obtain ⟨v, hvV, hbv⟩ := mem_sUnion.mp hzV
        rcases hVU hvV with rfl | ⟨u, hu, rfl⟩
        · simp only [mem_range, reduceCtorEq, exists_false] at hbv
        · obtain ⟨b', hb'u, heq⟩ := hbv
          cases inr_injective heq
          exact ⟨b, hbW, mem_sUnion.mpr ⟨u, ⟨hu, hvV⟩, hb'u⟩⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun U hUo hUc ↦ ?_⟩
    obtain ⟨sX, hsXc, hsXd⟩ := hX.elim (fun u : U ↦ inl ⁻¹' u.val)
      (fun u ↦ (hUo u.val u.property).preimage continuous_inl) fun x ↦ by
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ (inl x))
        exact ⟨⟨u, hu⟩, hxu⟩
    obtain ⟨sY, hsYc, hsYd⟩ := hY.elim (fun u : U ↦ inr ⁻¹' u.val)
      (fun u ↦ (hUo u.val u.property).preimage continuous_inr) fun y ↦ by
        obtain ⟨u, hu, hyu⟩ := mem_sUnion.mp (hUc.symm ▸ mem_univ (inr y))
        exact ⟨⟨u, hu⟩, hyu⟩
    refine ⟨Subtype.val '' (sX ∪ sY), by rintro _ ⟨u, _, rfl⟩; exact u.property,
      (hsXc.union hsYc).image _, ?_⟩
    rw [dense_iff_inter_open]
    intro W hWo ⟨z, hzW⟩
    cases z with
    | inl x =>
      obtain ⟨a, haW, haU⟩ := dense_iff_inter_open.mp hsXd (inl ⁻¹' W)
        (hWo.preimage continuous_inl) ⟨x, hzW⟩
      obtain ⟨u, hu, hau⟩ := mem_iUnion₂.mp haU
      exact ⟨inl a, haW, mem_sUnion.mpr ⟨u.val, ⟨u, Or.inl hu, rfl⟩, hau⟩⟩
    | inr y =>
      obtain ⟨b, hbW, hbU⟩ := dense_iff_inter_open.mp hsYd (inr ⁻¹' W)
        (hWo.preimage continuous_inr) ⟨y, hzW⟩
      obtain ⟨u, hu, hbu⟩ := mem_iUnion₂.mp hbU
      exact ⟨inr b, hbW, mem_sUnion.mpr ⟨u.val, ⟨u, Or.inr hu, rfl⟩, hbu⟩⟩

/-! ### Local, connectedness, and homotopy properties -/

/-- A disjoint sum has connected quasicomponents if and only if both summands do. -/
theorem connectedQuasicomponents_sum_iff :
    ConnectedQuasicomponents (X ⊕ Y) ↔
      ConnectedQuasicomponents X ∧ ConnectedQuasicomponents Y := by
  have hcomp_inl : ∀ x : X, connectedComponent (inl x : X ⊕ Y) = inl '' connectedComponent x := by
    intro x
    refine subset_antisymm ?_ ?_
    · have hsub : connectedComponent (inl x : X ⊕ Y) ⊆ range inl :=
        (isClopen_range_inl (X := X) (Y := Y)).connectedComponent_subset (mem_range_self x)
      intro z hz
      obtain ⟨a, rfl⟩ := hsub hz
      refine mem_image_of_mem _ ?_
      have hconn : IsConnected (inl ⁻¹' connectedComponent (inl x : X ⊕ Y)) := by
        refine ⟨⟨x, mem_connectedComponent⟩, ?_⟩
        have himg : inl '' (inl ⁻¹' connectedComponent (inl x : X ⊕ Y)) =
            connectedComponent (inl x : X ⊕ Y) := by
          ext w; constructor
          · rintro ⟨b, hb, rfl⟩; exact hb
          · intro hw; obtain ⟨b, rfl⟩ := hsub hw; exact ⟨b, hw, rfl⟩
        rw [← (IsEmbedding.inl (X := X) (Y := Y)).isInducing.isPreconnected_image, himg]
        exact isPreconnected_connectedComponent
      exact hconn.isPreconnected.subset_connectedComponent mem_connectedComponent hz
    · exact continuous_inl.image_connectedComponent_subset x
  have hcomp_inr : ∀ y : Y, connectedComponent (inr y : X ⊕ Y) = inr '' connectedComponent y := by
    intro y
    refine subset_antisymm ?_ ?_
    · have hsub : connectedComponent (inr y : X ⊕ Y) ⊆ range inr :=
        (isClopen_range_inr (X := X) (Y := Y)).connectedComponent_subset (mem_range_self y)
      intro z hz
      obtain ⟨b, rfl⟩ := hsub hz
      refine mem_image_of_mem _ ?_
      have hconn : IsConnected (inr ⁻¹' connectedComponent (inr y : X ⊕ Y)) := by
        refine ⟨⟨y, mem_connectedComponent⟩, ?_⟩
        have himg : inr '' (inr ⁻¹' connectedComponent (inr y : X ⊕ Y)) =
            connectedComponent (inr y : X ⊕ Y) := by
          ext w; constructor
          · rintro ⟨b, hb, rfl⟩; exact hb
          · intro hw; obtain ⟨b, rfl⟩ := hsub hw; exact ⟨b, hw, rfl⟩
        rw [← (IsEmbedding.inr (X := X) (Y := Y)).isInducing.isPreconnected_image, himg]
        exact isPreconnected_connectedComponent
      exact hconn.isPreconnected.subset_connectedComponent mem_connectedComponent hz
    · exact continuous_inr.image_connectedComponent_subset y
  constructor
  · intro h
    refine ⟨⟨fun {x x'} hx' ↦ ?_⟩, ⟨fun {y y'} hy' ↦ ?_⟩⟩
    · have hnot : inl x' ∉ connectedComponent (inl x : X ⊕ Y) := by
        rw [hcomp_inl]; simpa only [mem_image, inl.injEq, exists_eq_right]
      obtain ⟨s, hs, hx, hx's⟩ := h.out hnot
      exact ⟨inl ⁻¹' s, hs.preimage continuous_inl, hx, hx's⟩
    · have hnot : inr y' ∉ connectedComponent (inr y : X ⊕ Y) := by
        rw [hcomp_inr]; simpa only [mem_image, inr.injEq, exists_eq_right]
      obtain ⟨s, hs, hy, hy's⟩ := h.out hnot
      exact ⟨inr ⁻¹' s, hs.preimage continuous_inr, hy, hy's⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun {a b} hab ↦ ?_⟩
    cases a with
    | inl x =>
      cases b with
      | inl x' =>
        have hnot : x' ∉ connectedComponent x := fun h ↦ hab (hcomp_inl x ▸ mem_image_of_mem _ h)
        obtain ⟨s, hs, hx, hx'⟩ := hX.out hnot
        exact ⟨inl '' s, by simpa using isClopen_sum_union hs (B := (∅ : Set Y)) isClopen_empty,
          mem_image_of_mem _ hx, by simpa only [mem_image, inl.injEq, exists_eq_right]⟩
      | inr y =>
        exact ⟨range inl, isClopen_range_inl, mem_range_self x, by simp⟩
    | inr y =>
      cases b with
      | inl x =>
        exact ⟨range inr, isClopen_range_inr, mem_range_self y, by simp⟩
      | inr y' =>
        have hnot : y' ∉ connectedComponent y := fun h ↦ hab (hcomp_inr y ▸ mem_image_of_mem _ h)
        obtain ⟨s, hs, hy, hy'⟩ := hY.out hnot
        exact ⟨inr '' s, by simpa using isClopen_sum_union (A := (∅ : Set X)) isClopen_empty hs,
          mem_image_of_mem _ hy, by simpa only [mem_image, inr.injEq, exists_eq_right]⟩

private theorem isConnected_subset_range_inl {s : Set (X ⊕ Y)} {x : X}
    (hs : IsConnected s) (hx : inl x ∈ s) : s ⊆ range inl := by
  have hcov : s ⊆ range inl ∪ range inr := fun z _ ↦ by cases z <;> simp
  exact hs.isPreconnected.subset_left_of_subset_union IsOpenEmbedding.inl.isOpen_range
    IsOpenEmbedding.inr.isOpen_range isCompl_range_inl_range_inr.disjoint hcov
    ⟨inl x, hx, mem_range_self x⟩

private theorem isConnected_subset_range_inr {s : Set (X ⊕ Y)} {y : Y}
    (hs : IsConnected s) (hy : inr y ∈ s) : s ⊆ range inr := by
  have hcov : s ⊆ range inr ∪ range inl := fun z _ ↦ by cases z <;> simp
  exact hs.isPreconnected.subset_left_of_subset_union IsOpenEmbedding.inr.isOpen_range
    IsOpenEmbedding.inl.isOpen_range isCompl_range_inl_range_inr.disjoint.symm hcov
    ⟨inr y, hy, mem_range_self y⟩

private noncomputable def inlHomeoSubtype (s : Set X) : s ≃ₜ (inl '' s : Set (X ⊕ Y)) :=
  (IsEmbedding.inl (Y := Y)).homeomorphImage s

private noncomputable def inrHomeoSubtype (s : Set Y) : s ≃ₜ (inr '' s : Set (X ⊕ Y)) :=
  (IsEmbedding.inr (X := X)).homeomorphImage s

private noncomputable def preimageInlHomeo {s : Set (X ⊕ Y)} (hsub : s ⊆ range inl) :
    (inl ⁻¹' s : Set X) ≃ₜ s :=
  (inlHomeoSubtype (inl ⁻¹' s)).trans (Homeomorph.setCongr (by
    ext z; constructor
    · rintro ⟨a, ha, rfl⟩; exact ha
    · intro hz; obtain ⟨a, rfl⟩ := hsub hz; exact ⟨a, hz, rfl⟩))

private noncomputable def preimageInrHomeo {s : Set (X ⊕ Y)} (hsub : s ⊆ range inr) :
    (inr ⁻¹' s : Set Y) ≃ₜ s :=
  (inrHomeoSubtype (inr ⁻¹' s)).trans (Homeomorph.setCongr (by
    ext z; constructor
    · rintro ⟨b, hb, rfl⟩; exact hb
    · intro hz; obtain ⟨b, rfl⟩ := hsub hz; exact ⟨b, hz, rfl⟩))

/-- A disjoint sum has open components if and only if both summands do. -/
theorem openComponents_sum_iff :
    LocalHomotopy.OpenComponents (X ⊕ Y) ↔
      LocalHomotopy.OpenComponents X ∧ LocalHomotopy.OpenComponents Y := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_, fun y ↦ ?_⟩
    · obtain ⟨s, hs, hsc⟩ := h (inl x)
      have hsub := isConnected_subset_range_inl hsc (mem_of_mem_nhds hs)
      refine ⟨inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs, ?_⟩
      have heq : inl '' (inl ⁻¹' s) = s := by
        ext z; constructor
        · rintro ⟨a, ha, rfl⟩; exact ha
        · intro hz; obtain ⟨a, rfl⟩ := hsub hz; exact ⟨a, hz, rfl⟩
      refine ⟨⟨x, show inl x ∈ s from mem_of_mem_nhds hs⟩, ?_⟩
      rw [← (IsEmbedding.inl (X := X) (Y := Y)).isInducing.isPreconnected_image, heq]
      exact hsc.isPreconnected
    · obtain ⟨s, hs, hsc⟩ := h (inr y)
      have hsub := isConnected_subset_range_inr hsc (mem_of_mem_nhds hs)
      refine ⟨inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs, ?_⟩
      have heq : inr '' (inr ⁻¹' s) = s := by
        ext z; constructor
        · rintro ⟨b, hb, rfl⟩; exact hb
        · intro hz; obtain ⟨b, rfl⟩ := hsub hz; exact ⟨b, hz, rfl⟩
      refine ⟨⟨y, show inr y ∈ s from mem_of_mem_nhds hs⟩, ?_⟩
      rw [← (IsEmbedding.inr (X := X) (Y := Y)).isInducing.isPreconnected_image, heq]
      exact hsc.isPreconnected
  · rintro ⟨hX, hY⟩ (x | y)
    · obtain ⟨s, hs, hsc⟩ := hX x
      exact ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        hsc.image _ continuous_inl.continuousOn⟩
    · obtain ⟨s, hs, hsc⟩ := hY y
      exact ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        hsc.image _ continuous_inr.continuousOn⟩

/-- A disjoint sum is weakly locally contractible if and only if both summands are. -/
theorem weakLocalContractible_sum_iff :
    LocalHomotopy.WeakLocalContractible (X ⊕ Y) ↔
      LocalHomotopy.WeakLocalContractible X ∧ LocalHomotopy.WeakLocalContractible Y := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_, fun y ↦ ?_⟩
    · obtain ⟨s, hs, hsc⟩ := h (inl x)
      have : ContractibleSpace s := hsc
      have hconn : IsConnected s := isConnected_iff_connectedSpace.mpr inferInstance
      have hsub := isConnected_subset_range_inl hconn (mem_of_mem_nhds hs)
      exact ⟨inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs,
        (preimageInlHomeo hsub).contractibleSpace_iff.mpr hsc⟩
    · obtain ⟨s, hs, hsc⟩ := h (inr y)
      have : ContractibleSpace s := hsc
      have hconn : IsConnected s := isConnected_iff_connectedSpace.mpr inferInstance
      have hsub := isConnected_subset_range_inr hconn (mem_of_mem_nhds hs)
      exact ⟨inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs,
        (preimageInrHomeo hsub).contractibleSpace_iff.mpr hsc⟩
  · rintro ⟨hX, hY⟩ (x | y)
    · obtain ⟨s, hs, hsc⟩ := hX x
      exact ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        (inlHomeoSubtype s).contractibleSpace_iff.mp hsc⟩
    · obtain ⟨s, hs, hsc⟩ := hY y
      exact ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        (inrHomeoSubtype s).contractibleSpace_iff.mp hsc⟩

/-- A disjoint sum is weakly locally simply connected if and only if both summands are. -/
theorem weakLocalSimple_sum_iff :
    LocalHomotopy.WeakLocalSimple (X ⊕ Y) ↔
      LocalHomotopy.WeakLocalSimple X ∧ LocalHomotopy.WeakLocalSimple Y := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_, fun y ↦ ?_⟩
    · obtain ⟨s, hs, hsc⟩ := h (inl x)
      have : SimplyConnectedSpace s := hsc
      have hconn : IsConnected s := isConnected_iff_connectedSpace.mpr inferInstance
      have hsub := isConnected_subset_range_inl hconn (mem_of_mem_nhds hs)
      exact ⟨inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs,
        (preimageInlHomeo hsub).toHomotopyEquiv.simplyConnectedSpace_iff.mpr hsc⟩
    · obtain ⟨s, hs, hsc⟩ := h (inr y)
      have : SimplyConnectedSpace s := hsc
      have hconn : IsConnected s := isConnected_iff_connectedSpace.mpr inferInstance
      have hsub := isConnected_subset_range_inr hconn (mem_of_mem_nhds hs)
      exact ⟨inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs,
        (preimageInrHomeo hsub).toHomotopyEquiv.simplyConnectedSpace_iff.mpr hsc⟩
  · rintro ⟨hX, hY⟩ (x | y)
    · obtain ⟨s, hs, hsc⟩ := hX x
      exact ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        (inlHomeoSubtype s).toHomotopyEquiv.simplyConnectedSpace_iff.mp hsc⟩
    · obtain ⟨s, hs, hsc⟩ := hY y
      exact ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        (inrHomeoSubtype s).toHomotopyEquiv.simplyConnectedSpace_iff.mp hsc⟩

/-- A disjoint sum is locally Hausdorff if and only if both summands are. -/
theorem locallyHausdorffSpace_sum_iff :
    LocallyHausdorffSpace (X ⊕ Y) ↔ LocallyHausdorffSpace X ∧ LocallyHausdorffSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · obtain ⟨s, hs, hst⟩ := h.out (inl x)
      have : T2Space s := hst
      refine ⟨inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs, ?_⟩
      exact (IsEmbedding.inl.restrictPreimage s).t2Space
    · obtain ⟨s, hs, hst⟩ := h.out (inr y)
      have : T2Space s := hst
      refine ⟨inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs, ?_⟩
      exact (IsEmbedding.inr.restrictPreimage s).t2Space
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨s, hs, hst⟩ := hX.out x
      have : T2Space s := hst
      exact ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        (inlHomeoSubtype s).symm.isEmbedding.t2Space⟩
    | inr y =>
      obtain ⟨s, hs, hst⟩ := hY.out y
      have : T2Space s := hst
      exact ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        (inrHomeoSubtype s).symm.isEmbedding.t2Space⟩

/-- A disjoint sum is locally metrizable if and only if both summands are. -/
theorem locallyMetrizableSpace_sum_iff :
    LocallyMetrizableSpace (X ⊕ Y) ↔ LocallyMetrizableSpace X ∧ LocallyMetrizableSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · obtain ⟨s, hs, hst⟩ := h.out (inl x)
      have : MetrizableSpace s := hst
      exact ⟨inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs,
        (IsEmbedding.inl.restrictPreimage s).metrizableSpace⟩
    · obtain ⟨s, hs, hst⟩ := h.out (inr y)
      have : MetrizableSpace s := hst
      exact ⟨inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs,
        (IsEmbedding.inr.restrictPreimage s).metrizableSpace⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨s, hs, hst⟩ := hX.out x
      have : MetrizableSpace s := hst
      exact ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        (inlHomeoSubtype s).symm.isEmbedding.metrizableSpace⟩
    | inr y =>
      obtain ⟨s, hs, hst⟩ := hY.out y
      have : MetrizableSpace s := hst
      exact ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        (inrHomeoSubtype s).symm.isEmbedding.metrizableSpace⟩

/-- A disjoint sum is locally pseudometrizable if and only if both summands are. -/
theorem locallyPseudoMetrizableSpace_sum_iff :
    LocallyPseudoMetrizableSpace (X ⊕ Y) ↔
      LocallyPseudoMetrizableSpace X ∧ LocallyPseudoMetrizableSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · obtain ⟨s, hs, hst⟩ := h.out (inl x)
      have : PseudoMetrizableSpace s := hst
      exact ⟨inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs,
        (IsEmbedding.inl.restrictPreimage s).isInducing.pseudoMetrizableSpace⟩
    · obtain ⟨s, hs, hst⟩ := h.out (inr y)
      have : PseudoMetrizableSpace s := hst
      exact ⟨inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs,
        (IsEmbedding.inr.restrictPreimage s).isInducing.pseudoMetrizableSpace⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨s, hs, hst⟩ := hX.out x
      have : PseudoMetrizableSpace s := hst
      exact ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        (inlHomeoSubtype s).symm.isInducing.pseudoMetrizableSpace⟩
    | inr y =>
      obtain ⟨s, hs, hst⟩ := hY.out y
      have : PseudoMetrizableSpace s := hst
      exact ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        (inrHomeoSubtype s).symm.isInducing.pseudoMetrizableSpace⟩

private theorem arcConnected_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) [h : ArcConnectedSpace A] : ArcConnectedSpace B := by
  refine ⟨fun b₁ b₂ hne ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_arc (e.symm b₁) (e.symm b₂) (e.symm.injective.ne hne)
  exact ⟨(p.map e.continuous).cast (e.apply_symm_apply b₁).symm (e.apply_symm_apply b₂).symm,
    e.isEmbedding.comp hp⟩

/-- A disjoint sum is locally arc-connected if and only if both summands are. -/
theorem locallyArcConnectedSpace_sum_iff :
    LocallyArcConnectedSpace (X ⊕ Y) ↔
      LocallyArcConnectedSpace X ∧ LocallyArcConnectedSpace Y := by
  constructor
  · intro h
    refine ⟨⟨fun x U hUo hxU ↦ ?_⟩, ⟨fun y U hUo hyU ↦ ?_⟩⟩
    · obtain ⟨V, hVo, hxV, hVU, hVa⟩ := h.exists_open (inl x) (inl '' U)
        (IsOpenEmbedding.inl.isOpenMap _ hUo) (mem_image_of_mem _ hxU)
      have hsub : V ⊆ range inl := hVU.trans (image_subset_range _ _)
      refine ⟨inl ⁻¹' V, hVo.preimage continuous_inl, hxV,
        fun a ha ↦ by simpa only [mem_image, inl.injEq, exists_eq_right] using hVU ha,
        arcConnected_of_homeomorph (preimageInlHomeo hsub).symm⟩
    · obtain ⟨V, hVo, hyV, hVU, hVa⟩ := h.exists_open (inr y) (inr '' U)
        (IsOpenEmbedding.inr.isOpenMap _ hUo) (mem_image_of_mem _ hyU)
      have hsub : V ⊆ range inr := hVU.trans (image_subset_range _ _)
      refine ⟨inr ⁻¹' V, hVo.preimage continuous_inr, hyV,
        fun b hb ↦ by simpa only [mem_image, inr.injEq, exists_eq_right] using hVU hb,
        arcConnected_of_homeomorph (preimageInrHomeo hsub).symm⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun z U hUo hzU ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨V, hVo, hxV, hVU, hVa⟩ := hX.exists_open x (inl ⁻¹' U)
        (hUo.preimage continuous_inl) hzU
      exact ⟨inl '' V, IsOpenEmbedding.inl.isOpenMap _ hVo, mem_image_of_mem _ hxV,
        image_subset_iff.2 hVU, arcConnected_of_homeomorph (inlHomeoSubtype V)⟩
    | inr y =>
      obtain ⟨V, hVo, hyV, hVU, hVa⟩ := hY.exists_open y (inr ⁻¹' U)
        (hUo.preimage continuous_inr) hzU
      exact ⟨inr '' V, IsOpenEmbedding.inr.isOpenMap _ hVo, mem_image_of_mem _ hyV,
        image_subset_iff.2 hVU, arcConnected_of_homeomorph (inrHomeoSubtype V)⟩

/-! ### Order, networks, and semimetrizability -/

/-- A disjoint sum is a generalized ordered space if and only if both summands are. -/
theorem generalizedOrderedSpace_sum_iff :
    GeneralizedOrderedSpace (X ⊕ Y) ↔
      GeneralizedOrderedSpace X ∧ GeneralizedOrderedSpace Y := by
  constructor
  · intro _
    exact ⟨generalizedOrdered_of_embedding (IsEmbedding.inl (X := X) (Y := Y)),
      generalizedOrdered_of_embedding (IsEmbedding.inr (X := X) (Y := Y))⟩
  · rintro ⟨hX, hY⟩
    have : T1Space X := hX.toT1Space
    have : T1Space Y := hY.toT1Space
    have : T1Space (X ⊕ Y) := t1Space_sum_iff.2 ⟨inferInstance, inferInstance⟩
    obtain ⟨oX, hoX⟩ := hX.out
    obtain ⟨oY, hoY⟩ := hY.out
    let : LinearOrder X := oX
    let : LinearOrder Y := oY
    let : LinearOrder (X ⊕ₗ Y) := inferInstance
    let oSum : LinearOrder (X ⊕ Y) := LinearOrder.lift' toLex toLex.injective
    refine ⟨oSum, fun z U hU ↦ ?_⟩
    cases z with
    | inl x =>
      rw [nhds_inl] at hU
      obtain ⟨V, hV, hVc, hVU⟩ := hoX x (inl ⁻¹' U) hU
      refine ⟨inl '' V, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hV, ?_, image_subset_iff.2 hVU⟩
      refine @Set.OrdConnected.mk _ oSum.toPreorder _ fun _ ha _ hb z hz ↦ ?_
      obtain ⟨a, ha, rfl⟩ := ha
      obtain ⟨b, hb, rfl⟩ := hb
      cases z with
      | inl c =>
        exact mem_image_of_mem _ (hVc.out ha hb
          ⟨Sum.Lex.inl_le_inl_iff.mp hz.1, Sum.Lex.inl_le_inl_iff.mp hz.2⟩)
      | inr d => exact absurd hz.2 (not_le.mpr (Sum.Lex.sep b d))
    | inr y =>
      rw [nhds_inr] at hU
      obtain ⟨V, hV, hVc, hVU⟩ := hoY y (inr ⁻¹' U) hU
      refine ⟨inr '' V, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hV, ?_, image_subset_iff.2 hVU⟩
      refine @Set.OrdConnected.mk _ oSum.toPreorder _ fun _ ha _ hb z hz ↦ ?_
      obtain ⟨a, ha, rfl⟩ := ha
      obtain ⟨b, hb, rfl⟩ := hb
      cases z with
      | inl c => exact absurd hz.1 (not_le.mpr (Sum.Lex.sep c a))
      | inr d =>
        exact mem_image_of_mem _ (hVc.out ha hb
          ⟨Sum.Lex.inr_le_inr_iff.mp hz.1, Sum.Lex.inr_le_inr_iff.mp hz.2⟩)

private theorem isNetwork_sum {NX : Set (Set X)} {NY : Set (Set Y)}
    (hX : Cardinals.IsNetwork NX) (hY : Cardinals.IsNetwork NY) :
    Cardinals.IsNetwork ((inl '' ·) '' NX ∪ (inr '' ·) '' NY) := by
  rintro (x | y) U hUo hxU
  · obtain ⟨s, hs, hxs, hsu⟩ := hX x (inl ⁻¹' U) (hUo.preimage continuous_inl) hxU
    exact ⟨inl '' s, Or.inl ⟨s, hs, rfl⟩, mem_image_of_mem _ hxs, image_subset_iff.2 hsu⟩
  · obtain ⟨s, hs, hys, hsu⟩ := hY y (inr ⁻¹' U) (hUo.preimage continuous_inr) hxU
    exact ⟨inr '' s, Or.inr ⟨s, hs, rfl⟩, mem_image_of_mem _ hys, image_subset_iff.2 hsu⟩

private theorem isKNetwork_preimage_inl {N : Set (Set (X ⊕ Y))} (hN : IsKNetwork N) :
    IsKNetwork ((inl ⁻¹' ·) '' N) := by
  intro K hK U hUo hKU
  obtain ⟨F, hFN, hFf, hKF, hFU⟩ := hN (inl '' K) (hK.image continuous_inl) (inl '' U)
    (IsOpenEmbedding.inl.isOpenMap _ hUo) (image_mono hKU)
  refine ⟨(inl ⁻¹' ·) '' F, image_mono hFN, hFf.image _, ?_, ?_⟩
  · intro x hx
    obtain ⟨s, hsF, hxs⟩ := mem_sUnion.mp (hKF (mem_image_of_mem _ hx))
    exact mem_sUnion.mpr ⟨inl ⁻¹' s, mem_image_of_mem _ hsF, hxs⟩
  · rintro x hx
    obtain ⟨_, ⟨s, hsF, rfl⟩, hxs⟩ := mem_sUnion.mp hx
    simpa only [mem_image, inl.injEq, exists_eq_right] using hFU (mem_sUnion.mpr ⟨s, hsF, hxs⟩)

private theorem isKNetwork_preimage_inr {N : Set (Set (X ⊕ Y))} (hN : IsKNetwork N) :
    IsKNetwork ((inr ⁻¹' ·) '' N) := by
  intro K hK U hUo hKU
  obtain ⟨F, hFN, hFf, hKF, hFU⟩ := hN (inr '' K) (hK.image continuous_inr) (inr '' U)
    (IsOpenEmbedding.inr.isOpenMap _ hUo) (image_mono hKU)
  refine ⟨(inr ⁻¹' ·) '' F, image_mono hFN, hFf.image _, ?_, ?_⟩
  · intro y hy
    obtain ⟨s, hsF, hys⟩ := mem_sUnion.mp (hKF (mem_image_of_mem _ hy))
    exact mem_sUnion.mpr ⟨inr ⁻¹' s, mem_image_of_mem _ hsF, hys⟩
  · rintro y hy
    obtain ⟨_, ⟨s, hsF, rfl⟩, hys⟩ := mem_sUnion.mp hy
    simpa only [mem_image, inr.injEq, exists_eq_right] using hFU (mem_sUnion.mpr ⟨s, hsF, hys⟩)

private theorem isKNetwork_sum {NX : Set (Set X)} {NY : Set (Set Y)}
    (hX : IsKNetwork NX) (hY : IsKNetwork NY) :
    IsKNetwork ((inl '' ·) '' NX ∪ (inr '' ·) '' NY) := by
  intro K hK U hUo hKU
  obtain ⟨FX, hFX, hFXf, hKFX, hFXU⟩ := hX (inl ⁻¹' K) (isCompact_preimage_inl hK) (inl ⁻¹' U)
    (hUo.preimage continuous_inl) (preimage_mono hKU)
  obtain ⟨FY, hFY, hFYf, hKFY, hFYU⟩ := hY (inr ⁻¹' K) (isCompact_preimage_inr hK) (inr ⁻¹' U)
    (hUo.preimage continuous_inr) (preimage_mono hKU)
  refine ⟨(inl '' ·) '' FX ∪ (inr '' ·) '' FY,
    union_subset_union (image_mono hFX) (image_mono hFY),
    (hFXf.image _).union (hFYf.image _), ?_, ?_⟩
  · rintro (x | y) h
    · obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hKFX h)
      exact mem_sUnion.mpr ⟨inl '' s, Or.inl (mem_image_of_mem _ hs), mem_image_of_mem _ hxs⟩
    · obtain ⟨s, hs, hys⟩ := mem_sUnion.mp (hKFY h)
      exact mem_sUnion.mpr ⟨inr '' s, Or.inr (mem_image_of_mem _ hs), mem_image_of_mem _ hys⟩
  · rintro z hz
    obtain ⟨_, (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩), hzs⟩ := mem_sUnion.mp hz
    · obtain ⟨x, hx, rfl⟩ := hzs
      exact hFXU (mem_sUnion.mpr ⟨s, hs, hx⟩)
    · obtain ⟨y, hy, rfl⟩ := hzs
      exact hFYU (mem_sUnion.mpr ⟨s, hs, hy⟩)

private theorem locallyFinite_preimage_inl {B : Set (Set (X ⊕ Y))}
    (hB : LocallyFinite (fun b : B ↦ (b : Set (X ⊕ Y)))) :
    LocallyFinite (fun b : ((inl ⁻¹' ·) '' B) ↦ (b : Set X)) := by
  intro x
  obtain ⟨t, ht, htf⟩ := hB (inl x)
  refine ⟨inl ⁻¹' t, continuous_inl.continuousAt.preimage_mem_nhds ht, ?_⟩
  let φ : B → Set X := fun b ↦ inl ⁻¹' b.val
  have hsub : Subtype.val '' {b : ((inl ⁻¹' ·) '' B) | (b.val ∩ inl ⁻¹' t).Nonempty} ⊆
      φ '' {b : B | (b.val ∩ t).Nonempty} := by
    rintro _ ⟨⟨w, ⟨v, hv, rfl⟩⟩, ⟨a, hav, hat⟩, rfl⟩
    exact ⟨⟨v, hv⟩, ⟨inl a, hav, hat⟩, rfl⟩
  exact ((htf.image φ).subset hsub).of_finite_image Subtype.val_injective.injOn

private theorem locallyFinite_preimage_inr {B : Set (Set (X ⊕ Y))}
    (hB : LocallyFinite (fun b : B ↦ (b : Set (X ⊕ Y)))) :
    LocallyFinite (fun b : ((inr ⁻¹' ·) '' B) ↦ (b : Set Y)) := by
  intro y
  obtain ⟨t, ht, htf⟩ := hB (inr y)
  refine ⟨inr ⁻¹' t, continuous_inr.continuousAt.preimage_mem_nhds ht, ?_⟩
  let φ : B → Set Y := fun b ↦ inr ⁻¹' b.val
  have hsub : Subtype.val '' {b : ((inr ⁻¹' ·) '' B) | (b.val ∩ inr ⁻¹' t).Nonempty} ⊆
      φ '' {b : B | (b.val ∩ t).Nonempty} := by
    rintro _ ⟨⟨w, ⟨v, hv, rfl⟩⟩, ⟨b, hbv, hbt⟩, rfl⟩
    exact ⟨⟨v, hv⟩, ⟨inr b, hbv, hbt⟩, rfl⟩
  exact ((htf.image φ).subset hsub).of_finite_image Subtype.val_injective.injOn

private theorem locallyFinite_sum_combine {BX : Set (Set X)} {BY : Set (Set Y)}
    (hBX : LocallyFinite (fun b : BX ↦ (b : Set X)))
    (hBY : LocallyFinite (fun b : BY ↦ (b : Set Y))) :
    LocallyFinite (fun b : (((inl '' ·) '' BX ∪ (inr '' ·) '' BY : Set (Set (X ⊕ Y)))) ↦
      (b : Set (X ⊕ Y))) := by
  rintro (x | y)
  · obtain ⟨t, ht, htf⟩ := hBX x
    refine ⟨inl '' t, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds ht, ?_⟩
    let φ : BX → Set (X ⊕ Y) := fun b ↦ inl '' b.val
    have hsub : Subtype.val '' {b : (((inl '' ·) '' BX ∪ (inr '' ·) '' BY : Set (Set (X ⊕ Y)))) |
        (b.val ∩ inl '' t).Nonempty} ⊆ φ '' {b : BX | (b.val ∩ t).Nonempty} := by
      rintro _ ⟨⟨w, (⟨v, hv, rfl⟩ | ⟨v, _, rfl⟩)⟩, ⟨_, ⟨a, ha, rfl⟩, ⟨a', ha', heq⟩⟩, rfl⟩
      · cases inl_injective heq; exact ⟨⟨v, hv⟩, ⟨a, ha, ha'⟩, rfl⟩
      · simp only [reduceCtorEq] at heq
    exact ((htf.image φ).subset hsub).of_finite_image Subtype.val_injective.injOn
  · obtain ⟨t, ht, htf⟩ := hBY y
    refine ⟨inr '' t, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds ht, ?_⟩
    let φ : BY → Set (X ⊕ Y) := fun b ↦ inr '' b.val
    have hsub : Subtype.val '' {b : (((inl '' ·) '' BX ∪ (inr '' ·) '' BY : Set (Set (X ⊕ Y)))) |
        (b.val ∩ inr '' t).Nonempty} ⊆ φ '' {b : BY | (b.val ∩ t).Nonempty} := by
      rintro _ ⟨⟨w, (⟨v, _, rfl⟩ | ⟨v, hv, rfl⟩)⟩, ⟨_, ⟨b, hb, rfl⟩, ⟨b', hb', heq⟩⟩, rfl⟩
      · simp only [reduceCtorEq] at heq
      · cases inr_injective heq; exact ⟨⟨v, hv⟩, ⟨b, hb, hb'⟩, rfl⟩
    exact ((htf.image φ).subset hsub).of_finite_image Subtype.val_injective.injOn

/-- A disjoint sum has a countable network if and only if both summands do. -/
theorem countableNetwork_sum_iff :
    CountableNetwork (X ⊕ Y) ↔ CountableNetwork X ∧ CountableNetwork Y := by
  constructor
  · rintro ⟨N, hNc, hN⟩
    exact ⟨⟨_, hNc.image _, network_preimage IsEmbedding.inl.isInducing hN⟩,
      ⟨_, hNc.image _, network_preimage IsEmbedding.inr.isInducing hN⟩⟩
  · rintro ⟨⟨NX, hNXc, hNX⟩, ⟨NY, hNYc, hNY⟩⟩
    exact ⟨_, (hNXc.image _).union (hNYc.image _), isNetwork_sum hNX hNY⟩

/-- A disjoint sum has a countable k-network if and only if both summands do. -/
theorem countableKNetwork_sum_iff :
    CountableKNetwork (X ⊕ Y) ↔ CountableKNetwork X ∧ CountableKNetwork Y := by
  constructor
  · rintro ⟨N, hNc, hN⟩
    exact ⟨⟨_, hNc.image _, isKNetwork_preimage_inl hN⟩,
      ⟨_, hNc.image _, isKNetwork_preimage_inr hN⟩⟩
  · rintro ⟨⟨NX, hNXc, hNX⟩, ⟨NY, hNYc, hNY⟩⟩
    exact ⟨_, (hNXc.image _).union (hNYc.image _), isKNetwork_sum hNX hNY⟩

/-- A disjoint sum has a σ-locally finite network if and only if both summands do. -/
theorem sigmaLocallyFiniteNetwork_sum_iff :
    SigmaLocallyFiniteNetwork (X ⊕ Y) ↔
      SigmaLocallyFiniteNetwork X ∧ SigmaLocallyFiniteNetwork Y := by
  constructor
  · rintro ⟨B, hBN, hBlf⟩
    refine ⟨⟨fun n ↦ (inl ⁻¹' ·) '' B n, ?_, fun n ↦ locallyFinite_preimage_inl (hBlf n)⟩,
      ⟨fun n ↦ (inr ⁻¹' ·) '' B n, ?_, fun n ↦ locallyFinite_preimage_inr (hBlf n)⟩⟩
    · rw [← image_iUnion]
      exact network_preimage IsEmbedding.inl.isInducing hBN
    · rw [← image_iUnion]
      exact network_preimage IsEmbedding.inr.isInducing hBN
  · rintro ⟨⟨BX, hBXN, hBXlf⟩, ⟨BY, hBYN, hBYlf⟩⟩
    refine ⟨fun n ↦ (inl '' ·) '' BX n ∪ (inr '' ·) '' BY n, ?_,
      fun n ↦ locallyFinite_sum_combine (hBXlf n) (hBYlf n)⟩
    rw [iUnion_union_distrib, ← image_iUnion, ← image_iUnion]
    exact isNetwork_sum hBXN hBYN

/-- A disjoint sum has a σ-locally finite k-network if and only if both summands do. -/
theorem sigmaLocallyFiniteKNetwork_sum_iff :
    SigmaLocallyFiniteKNetwork (X ⊕ Y) ↔
      SigmaLocallyFiniteKNetwork X ∧ SigmaLocallyFiniteKNetwork Y := by
  constructor
  · rintro ⟨B, hBN, hBlf⟩
    refine ⟨⟨fun n ↦ (inl ⁻¹' ·) '' B n, ?_, fun n ↦ locallyFinite_preimage_inl (hBlf n)⟩,
      ⟨fun n ↦ (inr ⁻¹' ·) '' B n, ?_, fun n ↦ locallyFinite_preimage_inr (hBlf n)⟩⟩
    · rw [← image_iUnion]
      exact isKNetwork_preimage_inl hBN
    · rw [← image_iUnion]
      exact isKNetwork_preimage_inr hBN
  · rintro ⟨⟨BX, hBXN, hBXlf⟩, ⟨BY, hBYN, hBYlf⟩⟩
    refine ⟨fun n ↦ (inl '' ·) '' BX n ∪ (inr '' ·) '' BY n, ?_,
      fun n ↦ locallyFinite_sum_combine (hBXlf n) (hBYlf n)⟩
    rw [iUnion_union_distrib, ← image_iUnion, ← image_iUnion]
    exact isKNetwork_sum hBXN hBYN

/-- A disjoint sum is semimetrizable if and only if both summands are. -/
theorem semimetrizable_sum_iff :
    Develop.Semi (X ⊕ Y) ↔ Develop.Semi X ∧ Develop.Semi Y := by
  constructor
  · rintro ⟨hT1, B, hBsym, hBbas⟩
    have : T1Space (X ⊕ Y) := hT1
    refine ⟨⟨(IsEmbedding.inl (X := X) (Y := Y)).t1Space, fun n x ↦ inl ⁻¹' B n (inl x),
      fun n x x' h ↦ hBsym n (inl x) (inl x') h, fun x ↦ ?_⟩,
      ⟨(IsEmbedding.inr (X := X) (Y := Y)).t1Space, fun n y ↦ inr ⁻¹' B n (inr y),
      fun n y y' h ↦ hBsym n (inr y) (inr y') h, fun y ↦ ?_⟩⟩
    · rw [(IsEmbedding.inl (X := X) (Y := Y)).nhds_eq_comap]
      exact (hBbas (inl x)).comap inl
    · rw [(IsEmbedding.inr (X := X) (Y := Y)).nhds_eq_comap]
      exact (hBbas (inr y)).comap inr
  · rintro ⟨⟨hT1X, BX, hBXsym, hBXbas⟩, ⟨hT1Y, BY, hBYsym, hBYbas⟩⟩
    have : T1Space X := hT1X
    have : T1Space Y := hT1Y
    let B : ℕ → X ⊕ Y → Set (X ⊕ Y)
      | n, inl x => inl '' BX n x
      | n, inr y => inr '' BY n y
    refine ⟨t1Space_sum_iff.2 ⟨hT1X, hT1Y⟩, B, ?_, ?_⟩
    · rintro n (x | y) (x' | y') h
      · obtain ⟨a, ha, heq⟩ := h; cases inl_injective heq
        exact mem_image_of_mem _ (hBXsym n x x' ha)
      · simp only [mem_image, reduceCtorEq, and_false, exists_false, B] at h
      · simp only [mem_image, reduceCtorEq, and_false, exists_false, B] at h
      · obtain ⟨b, hb, heq⟩ := h; cases inr_injective heq
        exact mem_image_of_mem _ (hBYsym n y y' hb)
    · rintro (x | y)
      · rw [nhds_inl]; exact (hBXbas x).map inl
      · rw [nhds_inr]; exact (hBYbas y).map inr

/-! ### Compact generation and hemicompactness -/

/-- A disjoint sum is hemicompact if and only if both summands are. -/
theorem hemicompact_sum_iff :
    CompactTests.Hemicompact (X ⊕ Y) ↔
      CompactTests.Hemicompact X ∧ CompactTests.Hemicompact Y := by
  constructor
  · rintro ⟨K, hKc, hK⟩
    refine ⟨⟨fun n ↦ inl ⁻¹' K n, fun n ↦ isCompact_preimage_inl (hKc n), fun A hA ↦ ?_⟩,
      ⟨fun n ↦ inr ⁻¹' K n, fun n ↦ isCompact_preimage_inr (hKc n), fun B hB ↦ ?_⟩⟩
    · obtain ⟨n, hn⟩ := hK (inl '' A) (hA.image continuous_inl)
      exact ⟨n, image_subset_iff.1 hn⟩
    · obtain ⟨n, hn⟩ := hK (inr '' B) (hB.image continuous_inr)
      exact ⟨n, image_subset_iff.1 hn⟩
  · rintro ⟨⟨KX, hKXc, hKX⟩, ⟨KY, hKYc, hKY⟩⟩
    refine ⟨fun n ↦ inl '' KX (Nat.unpair n).1 ∪ inr '' KY (Nat.unpair n).2,
      fun n ↦ ((hKXc _).image continuous_inl).union ((hKYc _).image continuous_inr), fun A hA ↦ ?_⟩
    obtain ⟨i, hi⟩ := hKX (inl ⁻¹' A) (isCompact_preimage_inl hA)
    obtain ⟨j, hj⟩ := hKY (inr ⁻¹' A) (isCompact_preimage_inr hA)
    refine ⟨Nat.pair i j, ?_⟩
    dsimp only
    rw [Nat.unpair_pair]
    rintro (x | y) h
    · exact Or.inl (mem_image_of_mem _ (hi h))
    · exact Or.inr (mem_image_of_mem _ (hj h))

/-- A disjoint sum is a `kω`-space (with or without Hausdorff stages) if and only if both
summands are. -/
theorem kOmega_sum_iff (b : Bool) :
    CompactTests.KOmega b (X ⊕ Y) ↔
      CompactTests.KOmega b X ∧ CompactTests.KOmega b Y := by
  constructor
  · rintro ⟨K, hKmono, hKc, hKh, hKcov, hKdet⟩
    refine ⟨⟨fun n ↦ inl ⁻¹' K n, fun m n hmn ↦ preimage_mono (hKmono hmn),
        fun n ↦ isCompact_preimage_inl (hKc n), fun hb n ↦ ?_,
        by rw [← preimage_iUnion, hKcov, preimage_univ], fun A hA ↦ ?_⟩,
      ⟨fun n ↦ inr ⁻¹' K n, fun m n hmn ↦ preimage_mono (hKmono hmn),
        fun n ↦ isCompact_preimage_inr (hKc n), fun hb n ↦ ?_,
        by rw [← preimage_iUnion, hKcov, preimage_univ], fun B hB ↦ ?_⟩⟩
    · have : T2Space (K n) := hKh hb n
      exact (IsEmbedding.inl.restrictPreimage (K n)).t2Space
    · have hcl : IsClosed (inl '' A : Set (X ⊕ Y)) := by
        refine hKdet (inl '' A) fun n ↦ ?_
        let f : K n → X ⊕ Y := Subtype.val
        have hopen : IsOpen (f ⁻¹' range inl) :=
          IsOpenEmbedding.inl.isOpen_range.preimage continuous_subtypeVal
        have hclosed : IsClosed (f ⁻¹' range inl) :=
          IsClosedEmbedding.inl.isClosed_range.preimage continuous_subtypeVal
        let g : (f ⁻¹' range inl : Set (K n)) → (inl ⁻¹' K n : Set X) := fun z ↦
          ⟨Classical.choose z.property, by
            have := Classical.choose_spec z.property
            change inl (Classical.choose z.property) ∈ K n
            rw [this]; exact z.val.property⟩
        have hg_cont : Continuous g := by
          rw [continuous_induced_rng]
          refine (IsEmbedding.inl (X := X) (Y := Y)).continuous_iff.2 ?_
          have heq : inl ∘ Subtype.val ∘ g = Subtype.val ∘ Subtype.val := by
            ext z; exact Classical.choose_spec z.property
          rw [heq]
          exact continuous_subtypeVal.comp continuous_subtypeVal
        have h1 : IsClosed (g ⁻¹' ((Subtype.val : (inl ⁻¹' K n : Set X) → X) ⁻¹' A)) :=
          (hA n).preimage hg_cont
        have h2 : Subtype.val '' (g ⁻¹' ((Subtype.val : (inl ⁻¹' K n : Set X) → X) ⁻¹' A)) =
            f ⁻¹' (inl '' A) := by
          ext ⟨z, hz⟩
          constructor
          · rintro ⟨⟨⟨z', hz'⟩, hz'L⟩, hmem, heq⟩
            cases heq
            change Classical.choose hz'L ∈ A at hmem
            exact ⟨Classical.choose hz'L, hmem, Classical.choose_spec hz'L⟩
          · rintro ⟨x, hxA, rfl⟩
            refine ⟨⟨⟨inl x, hz⟩, mem_range_self (f := (inl : X → X ⊕ Y)) x⟩, ?_, rfl⟩
            change Classical.choose (mem_range_self (f := (inl : X → X ⊕ Y)) x) ∈ A
            have heq : Classical.choose (mem_range_self (f := (inl : X → X ⊕ Y)) x) = x :=
              inl_injective (Classical.choose_spec (mem_range_self (f := (inl : X → X ⊕ Y)) x))
            rwa [heq]
        rw [← h2]
        exact hclosed.isClosedEmbedding_subtypeVal.isClosedMap _ h1
      simpa only [preimage_image_eq _ inl_injective] using hcl.preimage continuous_inl
    · have : T2Space (K n) := hKh hb n
      exact (IsEmbedding.inr.restrictPreimage (K n)).t2Space
    · have hcl : IsClosed (inr '' B : Set (X ⊕ Y)) := by
        refine hKdet (inr '' B) fun n ↦ ?_
        let f : K n → X ⊕ Y := Subtype.val
        have hclosed : IsClosed (f ⁻¹' range inr) :=
          IsClosedEmbedding.inr.isClosed_range.preimage continuous_subtypeVal
        let g : (f ⁻¹' range inr : Set (K n)) → (inr ⁻¹' K n : Set Y) := fun z ↦
          ⟨Classical.choose z.property, by
            have := Classical.choose_spec z.property
            change inr (Classical.choose z.property) ∈ K n
            rw [this]; exact z.val.property⟩
        have hg_cont : Continuous g := by
          rw [continuous_induced_rng]
          refine (IsEmbedding.inr (X := X) (Y := Y)).continuous_iff.2 ?_
          have heq : inr ∘ Subtype.val ∘ g = Subtype.val ∘ Subtype.val := by
            ext z; exact Classical.choose_spec z.property
          rw [heq]
          exact continuous_subtypeVal.comp continuous_subtypeVal
        have h1 : IsClosed (g ⁻¹' ((Subtype.val : (inr ⁻¹' K n : Set Y) → Y) ⁻¹' B)) :=
          (hB n).preimage hg_cont
        have h2 : Subtype.val '' (g ⁻¹' ((Subtype.val : (inr ⁻¹' K n : Set Y) → Y) ⁻¹' B)) =
            f ⁻¹' (inr '' B) := by
          ext ⟨z, hz⟩
          constructor
          · rintro ⟨⟨⟨z', hz'⟩, hz'R⟩, hmem, heq⟩
            cases heq
            change Classical.choose hz'R ∈ B at hmem
            exact ⟨Classical.choose hz'R, hmem, Classical.choose_spec hz'R⟩
          · rintro ⟨y, hyB, rfl⟩
            refine ⟨⟨⟨inr y, hz⟩, mem_range_self (f := (inr : Y → X ⊕ Y)) y⟩, ?_, rfl⟩
            change Classical.choose (mem_range_self (f := (inr : Y → X ⊕ Y)) y) ∈ B
            have heq : Classical.choose (mem_range_self (f := (inr : Y → X ⊕ Y)) y) = y :=
              inr_injective (Classical.choose_spec (mem_range_self (f := (inr : Y → X ⊕ Y)) y))
            rwa [heq]
        rw [← h2]
        exact hclosed.isClosedEmbedding_subtypeVal.isClosedMap _ h1
      simpa only [preimage_image_eq _ inr_injective] using hcl.preimage continuous_inr
  · rintro ⟨⟨KX, hKXmono, hKXc, hKXh, hKXcov, hKXdet⟩,
      ⟨KY, hKYmono, hKYc, hKYh, hKYcov, hKYdet⟩⟩
    refine ⟨fun n ↦ inl '' KX n ∪ inr '' KY n,
      fun m n hmn ↦ union_subset_union (image_mono (hKXmono hmn)) (image_mono (hKYmono hmn)),
      fun n ↦ ((hKXc n).image continuous_inl).union ((hKYc n).image continuous_inr),
      fun hb n ↦ ?_, ?_, fun A hA ↦ ?_⟩
    · have : T2Space (KX n) := hKXh hb n
      have : T2Space (KY n) := hKYh hb n
      refine ⟨fun a b hne ↦ ?_⟩
      rcases a with ⟨x | y, ha⟩ <;> rcases b with ⟨x' | y', hb'⟩
      · have hx : x ∈ KX n := by simpa only [mem_union, mem_image, inl.injEq, exists_eq_right,
          reduceCtorEq, and_false, exists_false, or_false] using ha
        have hx' : x' ∈ KX n := by simpa only [mem_union, mem_image, inl.injEq, exists_eq_right,
            reduceCtorEq, and_false, exists_false, or_false] using hb'
        have hnex : (⟨x, hx⟩ : KX n) ≠ ⟨x', hx'⟩ := fun h ↦
          hne (Subtype.ext (congrArg (fun p : KX n ↦ inl p.val) h))
        obtain ⟨u, v, huo, hvo, hxu, hx'v, huv⟩ := t2_separation hnex
        rw [isOpen_induced_iff] at huo hvo
        obtain ⟨U, hUo, rfl⟩ := huo
        obtain ⟨V, hVo, rfl⟩ := hvo
        refine ⟨Subtype.val ⁻¹' (inl '' U), Subtype.val ⁻¹' (inl '' V),
          (IsOpenEmbedding.inl.isOpenMap _ hUo).preimage continuous_subtypeVal,
          (IsOpenEmbedding.inl.isOpenMap _ hVo).preimage continuous_subtypeVal,
          mem_image_of_mem _ hxu, mem_image_of_mem _ hx'v, ?_⟩
        rw [disjoint_left]
        rintro ⟨z, hz⟩ ⟨a, haU, h1⟩ ⟨a', ha'V, h2⟩
        cases h1; cases inl_injective h2
        have haK : a ∈ KX n := by simpa only [mem_union, mem_image, inl.injEq, exists_eq_right,
            reduceCtorEq, and_false, exists_false, or_false] using hz
        exact disjoint_left.mp huv (show (⟨a, haK⟩ : KX n) ∈ Subtype.val ⁻¹' U from haU) ha'V
      · refine ⟨Subtype.val ⁻¹' range inl, Subtype.val ⁻¹' range inr,
          IsOpenEmbedding.inl.isOpen_range.preimage continuous_subtypeVal,
          IsOpenEmbedding.inr.isOpen_range.preimage continuous_subtypeVal,
          mem_range_self x, mem_range_self y',
          isCompl_range_inl_range_inr.disjoint.preimage Subtype.val⟩
      · refine ⟨Subtype.val ⁻¹' range inr, Subtype.val ⁻¹' range inl,
          IsOpenEmbedding.inr.isOpen_range.preimage continuous_subtypeVal,
          IsOpenEmbedding.inl.isOpen_range.preimage continuous_subtypeVal,
          mem_range_self y, mem_range_self x',
          isCompl_range_inl_range_inr.disjoint.symm.preimage Subtype.val⟩
      · have hy : y ∈ KY n := by simpa only [mem_union, mem_image, reduceCtorEq, and_false,
          exists_false, inr.injEq, exists_eq_right, false_or] using ha
        have hy' : y' ∈ KY n := by simpa only [mem_union, mem_image, reduceCtorEq, and_false,
            exists_false, inr.injEq, exists_eq_right, false_or] using hb'
        have hney : (⟨y, hy⟩ : KY n) ≠ ⟨y', hy'⟩ := fun h ↦
          hne (Subtype.ext (congrArg (fun p : KY n ↦ inr p.val) h))
        obtain ⟨u, v, huo, hvo, hyu, hy'v, huv⟩ := t2_separation hney
        rw [isOpen_induced_iff] at huo hvo
        obtain ⟨U, hUo, rfl⟩ := huo
        obtain ⟨V, hVo, rfl⟩ := hvo
        refine ⟨Subtype.val ⁻¹' (inr '' U), Subtype.val ⁻¹' (inr '' V),
          (IsOpenEmbedding.inr.isOpenMap _ hUo).preimage continuous_subtypeVal,
          (IsOpenEmbedding.inr.isOpenMap _ hVo).preimage continuous_subtypeVal,
          mem_image_of_mem _ hyu, mem_image_of_mem _ hy'v, ?_⟩
        rw [disjoint_left]
        rintro ⟨z, hz⟩ ⟨b, hbU, h1⟩ ⟨b', hb'V, h2⟩
        cases h1; cases inr_injective h2
        have hbK : b ∈ KY n := by simpa only [mem_union, mem_image, reduceCtorEq, and_false,
            exists_false, inr.injEq, exists_eq_right, false_or] using hz
        exact disjoint_left.mp huv (show (⟨b, hbK⟩ : KY n) ∈ Subtype.val ⁻¹' U from hbU) hb'V
    · ext (x | y)
      · simp only [mem_iUnion, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          or_false, inl.injEq, exists_eq_right, mem_univ, iff_true]
        exact mem_iUnion.mp (hKXcov.symm ▸ mem_univ x)
      · simp only [mem_iUnion, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
          false_or, inr.injEq, exists_eq_right, mem_univ, iff_true]
        exact mem_iUnion.mp (hKYcov.symm ▸ mem_univ y)
    · rw [isClosed_sum_iff]
      refine ⟨hKXdet (inl ⁻¹' A) fun n ↦ ?_, hKYdet (inr ⁻¹' A) fun n ↦ ?_⟩
      · let f : KX n → (inl '' KX n ∪ inr '' KY n : Set (X ⊕ Y)) :=
          fun x ↦ ⟨inl x.val, Or.inl (mem_image_of_mem _ x.property)⟩
        have hf : Continuous f := (continuous_inl.comp continuous_subtypeVal).subtype_mk _
        exact (hA n).preimage hf
      · let f : KY n → (inl '' KX n ∪ inr '' KY n : Set (X ⊕ Y)) :=
          fun y ↦ ⟨inr y.val, Or.inr (mem_image_of_mem _ y.property)⟩
        have hf : Continuous f := (continuous_inr.comp continuous_subtypeVal).subtype_mk _
        exact (hA n).preimage hf

/-- A disjoint sum is a `kω,1`-space if and only if both summands are. -/
theorem kOmega1_sum_iff :
    CompactTests.KOmega false (X ⊕ Y) ↔
      CompactTests.KOmega false X ∧ CompactTests.KOmega false Y :=
  kOmega_sum_iff false

/-- A disjoint sum is a `kω,3`-space if and only if both summands are. -/
theorem kOmega3_sum_iff :
    CompactTests.KOmega true (X ⊕ Y) ↔
      CompactTests.KOmega true X ∧ CompactTests.KOmega true Y :=
  kOmega_sum_iff true

/-- A disjoint sum is a `k₁`-space (compactly coherent) if and only if both summands are. -/
theorem compactlyCoherentSpace_sum_iff :
    CompactlyCoherentSpace (X ⊕ Y) ↔
      CompactlyCoherentSpace X ∧ CompactlyCoherentSpace Y := by
  constructor
  · intro _
    refine ⟨CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_,
      CompactlyCoherentSpace.of_isClosed fun B hB ↦ ?_⟩
    · have hcl : IsClosed (inl '' A : Set (X ⊕ Y)) := by
        refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
        let f : K → X ⊕ Y := Subtype.val
        have hclosed : IsClosed (f ⁻¹' range inl) :=
          IsClosedEmbedding.inl.isClosed_range.preimage continuous_subtypeVal
        let g : (f ⁻¹' range inl : Set K) → (inl ⁻¹' K : Set X) := fun z ↦
          ⟨Classical.choose z.property, by
            have := Classical.choose_spec z.property
            change inl (Classical.choose z.property) ∈ K
            rw [this]; exact z.val.property⟩
        have hg_cont : Continuous g := by
          rw [continuous_induced_rng]
          refine (IsEmbedding.inl (X := X) (Y := Y)).continuous_iff.2 ?_
          have heq : inl ∘ Subtype.val ∘ g = Subtype.val ∘ Subtype.val := by
            ext z; exact Classical.choose_spec z.property
          rw [heq]
          exact continuous_subtypeVal.comp continuous_subtypeVal
        have h1 := (hA (inl ⁻¹' K) (isCompact_preimage_inl hK)).preimage hg_cont
        have h2 : Subtype.val '' (g ⁻¹' ((Subtype.val : (inl ⁻¹' K : Set X) → X) ⁻¹' A)) =
            f ⁻¹' (inl '' A) := by
          ext ⟨z, hz⟩
          constructor
          · rintro ⟨⟨⟨z', hz'⟩, hz'L⟩, hmem, heq⟩
            cases heq
            exact ⟨Classical.choose hz'L, hmem, Classical.choose_spec hz'L⟩
          · rintro ⟨x, hxA, rfl⟩
            refine ⟨⟨⟨inl x, hz⟩, mem_range_self x⟩, ?_, rfl⟩
            change Classical.choose (mem_range_self x) ∈ A
            rwa [inl_injective (Classical.choose_spec (mem_range_self x))]
        rw [← h2]
        exact hclosed.isClosedEmbedding_subtypeVal.isClosedMap _ h1
      simpa only [preimage_image_eq _ inl_injective] using hcl.preimage continuous_inl
    · have hcl : IsClosed (inr '' B : Set (X ⊕ Y)) := by
        refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
        let f : K → X ⊕ Y := Subtype.val
        have hclosed : IsClosed (f ⁻¹' range inr) :=
          IsClosedEmbedding.inr.isClosed_range.preimage continuous_subtypeVal
        let g : (f ⁻¹' range inr : Set K) → (inr ⁻¹' K : Set Y) := fun z ↦
          ⟨Classical.choose z.property, by
            have := Classical.choose_spec z.property
            change inr (Classical.choose z.property) ∈ K
            rw [this]; exact z.val.property⟩
        have hg_cont : Continuous g := by
          rw [continuous_induced_rng]
          refine (IsEmbedding.inr (X := X) (Y := Y)).continuous_iff.2 ?_
          have heq : inr ∘ Subtype.val ∘ g = Subtype.val ∘ Subtype.val := by
            ext z; exact Classical.choose_spec z.property
          rw [heq]
          exact continuous_subtypeVal.comp continuous_subtypeVal
        have h1 := (hB (inr ⁻¹' K) (isCompact_preimage_inr hK)).preimage hg_cont
        have h2 : Subtype.val '' (g ⁻¹' ((Subtype.val : (inr ⁻¹' K : Set Y) → Y) ⁻¹' B)) =
            f ⁻¹' (inr '' B) := by
          ext ⟨z, hz⟩
          constructor
          · rintro ⟨⟨⟨z', hz'⟩, hz'R⟩, hmem, heq⟩
            cases heq
            exact ⟨Classical.choose hz'R, hmem, Classical.choose_spec hz'R⟩
          · rintro ⟨y, hyB, rfl⟩
            refine ⟨⟨⟨inr y, hz⟩, mem_range_self y⟩, ?_, rfl⟩
            change Classical.choose (mem_range_self y) ∈ B
            rwa [inr_injective (Classical.choose_spec (mem_range_self y))]
        rw [← h2]
        exact hclosed.isClosedEmbedding_subtypeVal.isClosedMap _ h1
      simpa only [preimage_image_eq _ inr_injective] using hcl.preimage continuous_inr
  · rintro ⟨_, _⟩
    refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
    rw [isClosed_sum_iff]
    refine ⟨(CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_,
      (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_⟩
    · let f : K → (inl '' K : Set (X ⊕ Y)) := fun x ↦ ⟨inl x.val, mem_image_of_mem _ x.property⟩
      have hf : Continuous f := (continuous_inl.comp continuous_subtypeVal).subtype_mk _
      exact (hA _ (hK.image continuous_inl)).preimage hf
    · let f : K → (inr '' K : Set (X ⊕ Y)) := fun y ↦ ⟨inr y.val, mem_image_of_mem _ y.property⟩
      have hf : Continuous f := (continuous_inr.comp continuous_subtypeVal).subtype_mk _
      exact (hA _ (hK.image continuous_inr)).preimage hf

/-- A disjoint sum is a `k₂`-space (compactly generated) if and only if both summands are. -/
theorem compactlyGeneratedSpace_sum_iff {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    CompactlyGeneratedSpace (X ⊕ Y) ↔
      CompactlyGeneratedSpace X ∧ CompactlyGeneratedSpace Y := by
  constructor
  · intro _
    refine ⟨compactlyGeneratedSpace_of_isClosed fun A hA ↦ ?_,
      compactlyGeneratedSpace_of_isClosed fun B hB ↦ ?_⟩
    · have hcl : IsClosed (inl '' A : Set (X ⊕ Y)) := by
        refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
        have hK1 : IsClosed (f ⁻¹' range inl) := IsClosedEmbedding.inl.isClosed_range.preimage hf
        have : CompactSpace (f ⁻¹' range inl) := isCompact_iff_compactSpace.mp hK1.isCompact
        let g : (f ⁻¹' range inl : Set K) → X := fun k ↦ Classical.choose k.property
        have hg : Continuous g := by
          refine (IsEmbedding.inl (X := X) (Y := Y)).continuous_iff.2 ?_
          have heq : inl ∘ g = f ∘ Subtype.val := by ext k; exact Classical.choose_spec k.property
          rw [heq]; exact hf.comp continuous_subtypeVal
        have h1 : IsClosed (g ⁻¹' A) := hA (f ⁻¹' range inl) g hg
        have h2 : Subtype.val '' (g ⁻¹' A) = f ⁻¹' (inl '' A) := by
          ext k
          constructor
          · rintro ⟨⟨k', hk'⟩, hmem, rfl⟩
            exact ⟨Classical.choose hk', hmem, Classical.choose_spec hk'⟩
          · rintro ⟨x, hxA, hfk⟩
            refine ⟨⟨k, ⟨x, hfk⟩⟩, ?_, rfl⟩
            change Classical.choose (⟨x, hfk⟩ : f k ∈ range inl) ∈ A
            rwa [inl_injective
              ((Classical.choose_spec (⟨x, hfk⟩ : f k ∈ range inl)).trans hfk.symm)]
        rw [← h2]
        exact hK1.isClosedEmbedding_subtypeVal.isClosedMap _ h1
      simpa only [preimage_image_eq _ inl_injective] using hcl.preimage continuous_inl
    · have hcl : IsClosed (inr '' B : Set (X ⊕ Y)) := by
        refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
        have hK1 : IsClosed (f ⁻¹' range inr) := IsClosedEmbedding.inr.isClosed_range.preimage hf
        have : CompactSpace (f ⁻¹' range inr) := isCompact_iff_compactSpace.mp hK1.isCompact
        let g : (f ⁻¹' range inr : Set K) → Y := fun k ↦ Classical.choose k.property
        have hg : Continuous g := by
          refine (IsEmbedding.inr (X := X) (Y := Y)).continuous_iff.2 ?_
          have heq : inr ∘ g = f ∘ Subtype.val := by ext k; exact Classical.choose_spec k.property
          rw [heq]; exact hf.comp continuous_subtypeVal
        have h1 : IsClosed (g ⁻¹' B) := hB (f ⁻¹' range inr) g hg
        have h2 : Subtype.val '' (g ⁻¹' B) = f ⁻¹' (inr '' B) := by
          ext k
          constructor
          · rintro ⟨⟨k', hk'⟩, hmem, rfl⟩
            exact ⟨Classical.choose hk', hmem, Classical.choose_spec hk'⟩
          · rintro ⟨y, hyB, hfk⟩
            refine ⟨⟨k, ⟨y, hfk⟩⟩, ?_, rfl⟩
            change Classical.choose (⟨y, hfk⟩ : f k ∈ range inr) ∈ B
            rwa [inr_injective
              ((Classical.choose_spec (⟨y, hfk⟩ : f k ∈ range inr)).trans hfk.symm)]
        rw [← h2]
        exact hK1.isClosedEmbedding_subtypeVal.isClosedMap _ h1
      simpa only [preimage_image_eq _ inr_injective] using hcl.preimage continuous_inr
  · rintro ⟨_, _⟩
    refine compactlyGeneratedSpace_of_isClosed fun A hA ↦ ?_
    rw [isClosed_sum_iff]
    refine ⟨CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
        hA K (inl ∘ f) (continuous_inl.comp hf),
      CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
        hA K (inr ∘ f) (continuous_inr.comp hf)⟩

/-- A disjoint sum is weak Hausdorff if and only if both summands are. -/
theorem weakHausdorffSpace_sum_iff {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    WeakHausdorffSpace (X ⊕ Y) ↔ WeakHausdorffSpace X ∧ WeakHausdorffSpace Y := by
  constructor
  · intro _
    refine ⟨⟨fun K _ _ _ g hg ↦ ?_⟩, ⟨fun K _ _ _ g hg ↦ ?_⟩⟩
    · have hcl := WeakHausdorffSpace.isClosed_range (X := X ⊕ Y) (continuous_inl.comp hg)
      have heq : (inl : X → X ⊕ Y) ⁻¹' range (inl ∘ g) = range g := by
        ext x; simp only [range_comp, preimage_image_eq _ inl_injective, mem_range]
      rw [← heq]
      exact hcl.preimage continuous_inl
    · have hcl := WeakHausdorffSpace.isClosed_range (X := X ⊕ Y) (continuous_inr.comp hg)
      have heq : (inr : Y → X ⊕ Y) ⁻¹' range (inr ∘ g) = range g := by
        ext y; simp only [range_comp, preimage_image_eq _ inr_injective, mem_range]
      rw [← heq]
      exact hcl.preimage continuous_inr
  · rintro ⟨_, _⟩
    refine ⟨fun K _ _ _ g hg ↦ ?_⟩
    rw [isClosed_sum_iff]
    refine ⟨?_, ?_⟩
    · have hK1 : IsClosed (g ⁻¹' range inl) := IsClosedEmbedding.inl.isClosed_range.preimage hg
      have : CompactSpace (g ⁻¹' range inl) := isCompact_iff_compactSpace.mp hK1.isCompact
      let f : (g ⁻¹' range inl : Set K) → X := fun k ↦ Classical.choose k.property
      have hf : Continuous f := by
        refine (IsEmbedding.inl (X := X) (Y := Y)).continuous_iff.2 ?_
        have heq : inl ∘ f = g ∘ Subtype.val := by ext k; exact Classical.choose_spec k.property
        rw [heq]; exact hg.comp continuous_subtypeVal
      have hcl := WeakHausdorffSpace.isClosed_range hf
      have heq : range f = inl ⁻¹' range g := by
        ext x
        constructor
        · rintro ⟨⟨k, hk⟩, rfl⟩
          exact ⟨k, (Classical.choose_spec hk).symm⟩
        · rintro ⟨k, hgk⟩
          refine ⟨⟨k, ⟨x, hgk.symm⟩⟩, ?_⟩
          exact inl_injective ((Classical.choose_spec (⟨x, hgk.symm⟩ : g k ∈ range inl)).trans hgk)
      rwa [← heq]
    · have hK1 : IsClosed (g ⁻¹' range inr) := IsClosedEmbedding.inr.isClosed_range.preimage hg
      have : CompactSpace (g ⁻¹' range inr) := isCompact_iff_compactSpace.mp hK1.isCompact
      let f : (g ⁻¹' range inr : Set K) → Y := fun k ↦ Classical.choose k.property
      have hf : Continuous f := by
        refine (IsEmbedding.inr (X := X) (Y := Y)).continuous_iff.2 ?_
        have heq : inr ∘ f = g ∘ Subtype.val := by ext k; exact Classical.choose_spec k.property
        rw [heq]; exact hg.comp continuous_subtypeVal
      have hcl := WeakHausdorffSpace.isClosed_range hf
      have heq : range f = inr ⁻¹' range g := by
        ext y
        constructor
        · rintro ⟨⟨k, hk⟩, rfl⟩
          exact ⟨k, (Classical.choose_spec hk).symm⟩
        · rintro ⟨k, hgk⟩
          refine ⟨⟨k, ⟨y, hgk.symm⟩⟩, ?_⟩
          exact inr_injective ((Classical.choose_spec (⟨y, hgk.symm⟩ : g k ∈ range inr)).trans hgk)
      rwa [← heq]

/-- A disjoint sum is compactly generated weak Hausdorff (CGWH) if and only if both summands are. -/
theorem cgwh_sum_iff {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactlyGeneratedSpace (X ⊕ Y) ∧ WeakHausdorffSpace (X ⊕ Y)) ↔
      (CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) ∧
      (CompactlyGeneratedSpace Y ∧ WeakHausdorffSpace Y) := by
  rw [compactlyGeneratedSpace_sum_iff, weakHausdorffSpace_sum_iff]
  tauto

/-! ### Point-game and uniformity properties -/

/-- A disjoint sum is a W-space if and only if both summands are. -/
theorem wSpace_sum_iff : WSpace (X ⊕ Y) ↔ WSpace X ∧ WSpace Y := by
  constructor
  · intro _
    exact ⟨WSpace.of_inducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing,
      WSpace.of_inducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨U, hU, hw⟩ := hX.out x
      let proj : X ⊕ Y → X := Sum.elim id (fun _ ↦ x)
      refine ⟨fun n t ↦ inl '' U n (proj ∘ t),
        fun n t ↦ IsOpenEmbedding.inl.isOpenMap.image_mem_nhds (hU n _), fun s hs ↦ ?_⟩
      have hmem : ∀ n, ∃ a, s n = inl a ∧ a ∈ U n (proj ∘ past s n) := fun n ↦ by
        obtain ⟨a, ha, heq⟩ := hs n; exact ⟨a, heq.symm, ha⟩
      choose a ha_eq ha_mem using hmem
      have hseq : s = inl ∘ a := funext ha_eq
      have hproj : ∀ n, proj ∘ past s n = past a n := fun n ↦ by
        ext i; simp only [Function.comp_apply, past, ha_eq, elim_inl, id_eq, proj]
      have hconv : Tendsto a atTop (𝓝 x) := hw a fun n ↦ hproj n ▸ ha_mem n
      rw [hseq]
      exact (continuous_inl.tendsto x).comp hconv
    | inr y =>
      obtain ⟨V, hV, hw⟩ := hY.out y
      let proj : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
      refine ⟨fun n t ↦ inr '' V n (proj ∘ t),
        fun n t ↦ IsOpenEmbedding.inr.isOpenMap.image_mem_nhds (hV n _), fun s hs ↦ ?_⟩
      have hmem : ∀ n, ∃ b, s n = inr b ∧ b ∈ V n (proj ∘ past s n) := fun n ↦ by
        obtain ⟨b, hb, heq⟩ := hs n; exact ⟨b, heq.symm, hb⟩
      choose b hb_eq hb_mem using hmem
      have hseq : s = inr ∘ b := funext hb_eq
      have hproj : ∀ n, proj ∘ past s n = past b n := fun n ↦ by
        ext i; simp only [Function.comp_apply, past, hb_eq, elim_inr, id_eq, proj]
      have hconv : Tendsto b atTop (𝓝 y) := hw b fun n ↦ hproj n ▸ hb_mem n
      rw [hseq]
      exact (continuous_inr.tendsto y).comp hconv

/-- A disjoint sum embeds in a W-group if and only if both summands do. -/
theorem embedsInWGroup_sum_iff {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    EmbedsInWGroup (X ⊕ Y) ↔ EmbedsInWGroup X ∧ EmbedsInWGroup Y := by
  constructor
  · rintro ⟨G, tG, hG, hW, e, he⟩
    exact ⟨⟨G, tG, hG, hW, e ∘ inl, he.comp IsEmbedding.inl⟩,
      ⟨G, tG, hG, hW, e ∘ inr, he.comp IsEmbedding.inr⟩⟩
  · rintro ⟨⟨G, tG, hG, hWG, f, hf⟩, ⟨H, tH, hH, hWH, k, hk⟩⟩
    obtain ⟨gG, hgG⟩ := hG.out
    obtain ⟨gH, hgH⟩ := hH.out
    let : TopologicalSpace G := tG
    let : TopologicalSpace H := tH
    let : Group G := gG
    let : Group H := gH
    have : IsTopologicalGroup G := hgG
    have : IsTopologicalGroup H := hgH
    let K := ULift.{u} (Equiv.Perm Bool)
    let : TopologicalSpace K := ⊥
    have : DiscreteTopology K := ⟨rfl⟩
    let : Group K := Equiv.ulift.group
    have : IsTopologicalGroup K :=
      { continuous_mul := continuous_of_discreteTopology
        continuous_inv := continuous_of_discreteTopology }
    have : WSpace K := WSpace.of_first
    let e : X ⊕ Y → (G × H) × K := Sum.elim
      (fun x ↦ ((f x, 1), ULift.up 1))
      (fun y ↦ ((1, k y), ULift.up (Equiv.swap false true)))
    refine ⟨(G × H) × K, inferInstance, ⟨inferInstance, inferInstance⟩,
      WSpace.prod (WSpace.prod hWG hWH) inferInstance, e, ?_⟩
    have hne : (ULift.up (1 : Equiv.Perm Bool) : K) ≠ ULift.up (Equiv.swap false true) := by
      intro h
      have h1 : (1 : Equiv.Perm Bool) false = Equiv.swap false true false :=
        congrArg (fun p : K ↦ p.down false) h
      simp only [Equiv.Perm.coe_one, id_eq, Equiv.swap_apply_left, Bool.false_eq_true] at h1
    refine IsEmbedding.mk (isInducing_iff_nhds.2 fun z ↦ ?_) ?_
    · cases z with
      | inl x =>
        rw [nhds_inl, nhds_prod_eq, nhds_prod_eq, @nhds_discrete K _ _]
        refine le_antisymm ?_ ?_
        · rw [← tendsto_iff_comap]
          have h1 : Tendsto (e ∘ inl) (𝓝 x) ((𝓝 (f x) ×ˢ 𝓝 (1 : H)) ×ˢ pure (ULift.up 1)) := by
            rw [← @nhds_discrete K _ _, ← nhds_prod_eq, ← nhds_prod_eq]
            exact ((hf.continuous.tendsto x).prodMk_nhds tendsto_const_nhds).prodMk_nhds
              tendsto_const_nhds
          exact tendsto_map'_iff.mpr h1
        · intro s hs
          rw [Filter.mem_map] at hs
          rw [hf.isInducing.nhds_eq_comap] at hs
          obtain ⟨U, hU, hUs⟩ := Filter.mem_comap.mp hs
          refine Filter.mem_comap.mpr ⟨(U ×ˢ univ) ×ˢ {ULift.up (1 : Equiv.Perm Bool)},
            Filter.prod_mem_prod (Filter.prod_mem_prod hU univ_mem) (mem_pure.mpr rfl), ?_⟩
          rintro (a | b) h
          · exact hUs h.1.1
          · exact absurd h.2.symm hne
      | inr y =>
        rw [nhds_inr, nhds_prod_eq, nhds_prod_eq, @nhds_discrete K _ _]
        refine le_antisymm ?_ ?_
        · rw [← tendsto_iff_comap]
          have h1 : Tendsto (e ∘ inr) (𝓝 y)
              ((𝓝 (1 : G) ×ˢ 𝓝 (k y)) ×ˢ pure (ULift.up (Equiv.swap false true))) := by
            rw [← @nhds_discrete K _ _, ← nhds_prod_eq, ← nhds_prod_eq]
            exact (tendsto_const_nhds.prodMk_nhds (hk.continuous.tendsto y)).prodMk_nhds
              tendsto_const_nhds
          exact tendsto_map'_iff.mpr h1
        · intro s hs
          rw [Filter.mem_map] at hs
          rw [hk.isInducing.nhds_eq_comap] at hs
          obtain ⟨V, hV, hVs⟩ := Filter.mem_comap.mp hs
          refine Filter.mem_comap.mpr ⟨(univ ×ˢ V) ×ˢ {ULift.up (Equiv.swap false true)},
            Filter.prod_mem_prod (Filter.prod_mem_prod univ_mem hV) (mem_pure.mpr rfl), ?_⟩
          rintro (a | b) h
          · exact absurd h.2 hne
          · exact hVs h.1.2
    · rintro (a | b) (a' | b') h
      · exact congrArg inl (hf.injective (congrArg (fun p ↦ p.1.1) h))
      · exact absurd (congrArg Prod.snd h) hne
      · exact absurd (congrArg Prod.snd h).symm hne
      · exact congrArg inr (hk.injective (congrArg (fun p ↦ p.1.2) h))

@[instance_reducible]
private def sumUniformSpace (uX : UniformSpace X) (uY : UniformSpace Y) : UniformSpace (X ⊕ Y) :=
  @UniformSpace.ofCore (X ⊕ Y)
    { uniformity :=
        Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
        Filter.map (Prod.map inr inr) (@uniformity Y uY)
      refl := by
        intro s hs
        simp only [Filter.mem_sup, Filter.mem_map] at hs
        rintro ⟨a, b⟩ hab
        cases hab
        cases a with
        | inl x => exact @refl_mem_uniformity X uX x (Prod.map inl inl ⁻¹' s) hs.1
        | inr y => exact @refl_mem_uniformity Y uY y (Prod.map inr inr ⁻¹' s) hs.2
      symm := by
        rw [tendsto_sup]
        constructor
        · refine le_trans ?_ le_sup_left
          rw [Filter.map_map]
          have heq : Prod.swap ∘ Prod.map (inl : X → X ⊕ Y) (inl : X → X ⊕ Y) =
              Prod.map (inl : X → X ⊕ Y) (inl : X → X ⊕ Y) ∘ Prod.swap := rfl
          rw [heq, ← Filter.map_map]
          exact Filter.map_mono (@symm_le_uniformity X uX)
        · refine le_trans ?_ le_sup_right
          rw [Filter.map_map]
          have heq : Prod.swap ∘ Prod.map (inr : Y → X ⊕ Y) (inr : Y → X ⊕ Y) =
              Prod.map (inr : Y → X ⊕ Y) (inr : Y → X ⊕ Y) ∘ Prod.swap := rfl
          rw [heq, ← Filter.map_map]
          exact Filter.map_mono (@symm_le_uniformity Y uY)
      comp := by
        intro s hs
        simp only [Filter.mem_sup, Filter.mem_map] at hs
        obtain ⟨tX, htX, hcompX⟩ := @comp_mem_uniformity_sets X uX _ hs.1
        obtain ⟨tY, htY, hcompY⟩ := @comp_mem_uniformity_sets Y uY _ hs.2
        refine (Filter.mem_lift'_sets
          (fun _ _ h ↦ SetRel.comp_subset_comp h h)).mpr
          ⟨Prod.map inl inl '' tX ∪ Prod.map inr inr '' tY, ?_, ?_⟩
        · simp only [Filter.mem_sup, Filter.mem_map]
          exact ⟨Filter.mem_of_superset htX fun p hp ↦ Or.inl ⟨p, hp, rfl⟩,
            Filter.mem_of_superset htY fun p hp ↦ Or.inr ⟨p, hp, rfl⟩⟩
        · rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
          rcases hab with ⟨⟨x1, x2⟩, hx12, h1⟩ | ⟨⟨y1, y2⟩, hy12, h1⟩
          · rcases hbc with ⟨⟨x2', x3⟩, hx23, h2⟩ | ⟨⟨y2', y3⟩, _, h2⟩
            · cases h1; cases h2
              exact hcompX (show (x1, x3) ∈ SetRel.comp tX tX from ⟨x2, hx12, hx23⟩)
            · cases h1; simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, false_and] at h2
          · rcases hbc with ⟨⟨x2', x3⟩, _, h2⟩ | ⟨⟨y2', y3⟩, hy23, h2⟩
            · cases h1; simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, false_and] at h2
            · cases h1; cases h2
              exact hcompY (show (y1, y3) ∈ SetRel.comp tY tY from ⟨y2, hy12, hy23⟩) }

private theorem sumUniformSpace_toTopologicalSpace {uX : UniformSpace X} {uY : UniformSpace Y}
    (huX : uX.toTopologicalSpace = ‹TopologicalSpace X›)
    (huY : uY.toTopologicalSpace = ‹TopologicalSpace Y›) :
    (sumUniformSpace uX uY).toTopologicalSpace = instTopologicalSpaceSum := by
  let uSum := sumUniformSpace uX uY
  ext U
  rw [@isOpen_iff_mem_nhds (X ⊕ Y) uSum.toTopologicalSpace, isOpen_sum_iff]
  have hUX : IsOpen (inl ⁻¹' U) ↔
      ∀ x ∈ inl ⁻¹' U, inl ⁻¹' U ∈ @nhds X uX.toTopologicalSpace x := by
    rw [← huX]; exact @isOpen_iff_mem_nhds X uX.toTopologicalSpace _
  have hUY : IsOpen (inr ⁻¹' U) ↔
      ∀ y ∈ inr ⁻¹' U, inr ⁻¹' U ∈ @nhds Y uY.toTopologicalSpace y := by
    rw [← huY]; exact @isOpen_iff_mem_nhds Y uY.toTopologicalSpace _
  rw [hUX, hUY]
  have hnhdsX : ∀ x : X, U ∈ @nhds (X ⊕ Y) uSum.toTopologicalSpace (inl x) ↔
      inl ⁻¹' U ∈ @nhds X uX.toTopologicalSpace x := by
    intro x
    rw [@UniformSpace.mem_nhds_iff (X ⊕ Y) uSum, @UniformSpace.mem_nhds_iff X uX]
    constructor
    · rintro ⟨V, hV, hVU⟩
      change V ∈ Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
        Filter.map (Prod.map inr inr) (@uniformity Y uY) at hV
      have hV' : Prod.map inl inl ⁻¹' V ∈ @uniformity X uX ∧
          Prod.map inr inr ⁻¹' V ∈ @uniformity Y uY := by
        simpa only [mem_sup, mem_map] using hV
      refine ⟨Prod.map inl inl ⁻¹' V, hV'.1, fun x' hx' ↦ hVU hx'⟩
    · rintro ⟨VX, hVX, hVXU⟩
      refine ⟨Prod.map inl inl '' VX ∪ Prod.map inr inr '' univ, ?_, ?_⟩
      · change Prod.map inl inl '' VX ∪ Prod.map inr inr '' univ ∈
          Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
          Filter.map (Prod.map inr inr) (@uniformity Y uY)
        simp only [Filter.mem_sup, Filter.mem_map]
        exact ⟨Filter.mem_of_superset hVX fun p hp ↦ Or.inl ⟨p, hp, rfl⟩,
          Filter.mem_of_superset Filter.univ_mem fun p hp ↦ Or.inr ⟨p, hp, rfl⟩⟩
      · rintro (x' | y') h
        · rcases h with ⟨⟨a, b⟩, hab, heq⟩ | ⟨⟨_, _⟩, _, heq⟩
          · cases heq; exact hVXU hab
          · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
        · rcases h with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨_, _⟩, _, heq⟩ <;> simp at heq
  have hnhdsY : ∀ y : Y, U ∈ @nhds (X ⊕ Y) uSum.toTopologicalSpace (inr y) ↔
      inr ⁻¹' U ∈ @nhds Y uY.toTopologicalSpace y := by
    intro y
    rw [@UniformSpace.mem_nhds_iff (X ⊕ Y) uSum, @UniformSpace.mem_nhds_iff Y uY]
    constructor
    · rintro ⟨V, hV, hVU⟩
      change V ∈ Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
        Filter.map (Prod.map inr inr) (@uniformity Y uY) at hV
      have hV' : Prod.map inl inl ⁻¹' V ∈ @uniformity X uX ∧
          Prod.map inr inr ⁻¹' V ∈ @uniformity Y uY := by
        simpa only [mem_sup, mem_map] using hV
      refine ⟨Prod.map inr inr ⁻¹' V, hV'.2, fun y' hy' ↦ hVU hy'⟩
    · rintro ⟨VY, hVY, hVYU⟩
      refine ⟨Prod.map inl inl '' univ ∪ Prod.map inr inr '' VY, ?_, ?_⟩
      · change Prod.map inl inl '' univ ∪ Prod.map inr inr '' VY ∈
          Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
          Filter.map (Prod.map inr inr) (@uniformity Y uY)
        simp only [Filter.mem_sup, Filter.mem_map]
        exact ⟨Filter.mem_of_superset Filter.univ_mem fun p hp ↦ Or.inl ⟨p, hp, rfl⟩,
          Filter.mem_of_superset hVY fun p hp ↦ Or.inr ⟨p, hp, rfl⟩⟩
      · rintro (x' | y') h
        · rcases h with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨_, _⟩, _, heq⟩ <;> simp at heq
        · rcases h with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨a, b⟩, hab, heq⟩
          · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
          · cases heq; exact hVYU hab
  constructor
  · intro h
    exact ⟨fun x hx ↦ (hnhdsX x).1 (h (inl x) hx), fun y hy ↦ (hnhdsY y).1 (h (inr y) hy)⟩
  · rintro ⟨h1, h2⟩ (x | y) h
    · exact (hnhdsX x).2 (h1 x h)
    · exact (hnhdsY y).2 (h2 y h)

/-- A disjoint sum is proximal if and only if both summands are. -/
theorem proximalSpace_sum_iff :
    ProximalSpace (X ⊕ Y) ↔ ProximalSpace X ∧ ProximalSpace Y := by
  constructor
  · intro _
    exact ⟨ProximalSpace.of_closedEmbedding (IsClosedEmbedding.inl (X := X) (Y := Y)),
      ProximalSpace.of_closedEmbedding (IsClosedEmbedding.inr (X := X) (Y := Y))⟩
  · rintro ⟨⟨uX, huX, DX, hDX, hwX⟩, ⟨uY, huY, DY, hDY, hwY⟩⟩
    let uSum : UniformSpace (X ⊕ Y) := sumUniformSpace uX uY
    have htop : uSum.toTopologicalSpace = instTopologicalSpaceSum :=
      sumUniformSpace_toTopologicalSpace huX huY
    let D : (n : ℕ) → (Fin n → X ⊕ Y) → Set ((X ⊕ Y) × (X ⊕ Y))
      | 0, _ => Prod.map inl inl '' DX 0 finZeroElim ∪ Prod.map inr inr '' DY 0 finZeroElim
      | n + 1, h => match h ⟨0, Nat.zero_lt_succ n⟩ with
        | inl x₀ =>
          Prod.map inl inl '' DX (n + 1) (fun i ↦ Sum.elim id (fun _ ↦ x₀) (h i)) ∪
          Prod.map inr inr '' univ
        | inr y₀ =>
          Prod.map inl inl '' univ ∪
          Prod.map inr inr '' DY (n + 1) (fun i ↦ Sum.elim (fun _ ↦ y₀) id (h i))
    refine ⟨uSum, htop, D, fun n h ↦ ?_, fun s hs z hz ↦ ?_⟩
    · cases n with
      | zero =>
        change Prod.map inl inl '' DX 0 finZeroElim ∪ Prod.map inr inr '' DY 0 finZeroElim ∈
          Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
          Filter.map (Prod.map inr inr) (@uniformity Y uY)
        simp only [Filter.mem_sup, Filter.mem_map]
        exact ⟨Filter.mem_of_superset (hDX 0 finZeroElim) fun p hp ↦ Or.inl ⟨p, hp, rfl⟩,
          Filter.mem_of_superset (hDY 0 finZeroElim) fun p hp ↦ Or.inr ⟨p, hp, rfl⟩⟩
      | succ n =>
        dsimp only [D]
        cases h ⟨0, Nat.zero_lt_succ n⟩ with
        | inl x₀ =>
          change _ ∈ Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
            Filter.map (Prod.map inr inr) (@uniformity Y uY)
          simp only [Filter.mem_sup, Filter.mem_map]
          exact ⟨Filter.mem_of_superset (hDX (n + 1) _) fun p hp ↦ Or.inl ⟨p, hp, rfl⟩,
            Filter.mem_of_superset Filter.univ_mem fun p hp ↦ Or.inr ⟨p, hp, rfl⟩⟩
        | inr y₀ =>
          change _ ∈ Filter.map (Prod.map inl inl) (@uniformity X uX) ⊔
            Filter.map (Prod.map inr inr) (@uniformity Y uY)
          simp only [Filter.mem_sup, Filter.mem_map]
          exact ⟨Filter.mem_of_superset Filter.univ_mem fun p hp ↦ Or.inl ⟨p, hp, rfl⟩,
            Filter.mem_of_superset (hDY (n + 1) _) fun p hp ↦ Or.inr ⟨p, hp, rfl⟩⟩
    · have hsame : ∀ a b n h, (a, b) ∈ D n h →
        (∃ x₁ x₂, a = inl x₁ ∧ b = inl x₂) ∨ (∃ y₁ y₂, a = inr y₁ ∧ b = inr y₂) := by
        intro a b n h hab
        cases n with
        | zero =>
          rcases hab with ⟨⟨x1, x2⟩, _, heq⟩ | ⟨⟨y1, y2⟩, _, heq⟩
          · cases heq; exact Or.inl ⟨x1, x2, rfl, rfl⟩
          · cases heq; exact Or.inr ⟨y1, y2, rfl, rfl⟩
        | succ n =>
          dsimp only [D] at hab
          cases h0' : h ⟨0, Nat.zero_lt_succ n⟩ with
          | inl x₀ =>
            rw [h0'] at hab
            rcases hab with ⟨⟨x1, x2⟩, _, heq⟩ | ⟨⟨y1, y2⟩, _, heq⟩
            · cases heq; exact Or.inl ⟨x1, x2, rfl, rfl⟩
            · cases heq; exact Or.inr ⟨y1, y2, rfl, rfl⟩
          | inr y₀ =>
            rw [h0'] at hab
            rcases hab with ⟨⟨x1, x2⟩, _, heq⟩ | ⟨⟨y1, y2⟩, _, heq⟩
            · cases heq; exact Or.inl ⟨x1, x2, rfl, rfl⟩
            · cases heq; exact Or.inr ⟨y1, y2, rfl, rfl⟩
      cases h0 : s 0 with
      | inl x₀ =>
        have hall : ∀ n, ∃ x, s n = inl x := by
          intro n; induction n with
          | zero => exact ⟨x₀, h0⟩
          | succ n ih =>
            obtain ⟨x, hx⟩ := ih
            rcases hsame _ _ n (past s n) (hs n) with ⟨_, x', _, h2⟩ | ⟨_, _, h1, _⟩
            · exact ⟨x', h2⟩
            · rw [hx] at h1; simp only [reduceCtorEq] at h1
        choose a ha using hall
        have hzL : ∃ zx, z = inl zx := by
          rcases hsame _ _ 0 (past s 0) (hz 0) with ⟨_, zx, _, h2⟩ | ⟨_, _, h1, _⟩
          · exact ⟨zx, h2⟩
          · rw [h0] at h1; simp only [reduceCtorEq] at h1
        obtain ⟨zx, rfl⟩ := hzL
        have hstepX : ∀ n, (a n, a (n + 1)) ∈ DX n (past a n) := by
          intro n
          have hsn := hs n
          rw [ha n, ha (n + 1)] at hsn
          cases n with
          | zero =>
            rcases hsn with ⟨⟨x1, x2⟩, h12, heq⟩ | ⟨⟨_, _⟩, _, heq⟩
            · cases heq
              have hf : past a 0 = finZeroElim := by ext i; exact Fin.elim0 i
              rwa [hf]
            · simp only [Prod.map_apply, zero_add, Prod.mk.injEq, reduceCtorEq, and_self] at heq
          | succ n =>
            dsimp only [D] at hsn
            have hpast0 : past s (n + 1) ⟨0, Nat.zero_lt_succ n⟩ = inl x₀ := by
              simp only [past, h0]
            rw [hpast0] at hsn
            rcases hsn with ⟨⟨x1, x2⟩, h12, heq⟩ | ⟨⟨_, _⟩, _, heq⟩
            · cases heq
              have hf : (fun i : Fin (n + 1) ↦ Sum.elim id (fun _ ↦ x₀) (past s (n + 1) i)) =
                  past a (n + 1) := by ext i; simp only [past, ha, elim_inl, id_eq]
              rwa [hf] at h12
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
        have hzX : ∀ n, (a n, zx) ∈ DX n (past a n) := by
          intro n
          have hzn := hz n
          rw [ha n] at hzn
          cases n with
          | zero =>
            rcases hzn with ⟨⟨x1, x2⟩, h12, heq⟩ | ⟨⟨_, _⟩, _, heq⟩
            · cases heq
              have hf : past a 0 = finZeroElim := by ext i; exact Fin.elim0 i
              rwa [hf]
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
          | succ n =>
            dsimp only [D] at hzn
            have hpast0 : past s (n + 1) ⟨0, Nat.zero_lt_succ n⟩ = inl x₀ := by
              simp only [past, h0]
            rw [hpast0] at hzn
            rcases hzn with ⟨⟨x1, x2⟩, h12, heq⟩ | ⟨⟨_, _⟩, _, heq⟩
            · cases heq
              have hf : (fun i : Fin (n + 1) ↦ Sum.elim id (fun _ ↦ x₀) (past s (n + 1) i)) =
                  past a (n + 1) := by ext i; simp only [past, ha, elim_inl, id_eq]
              rwa [hf] at h12
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
        obtain ⟨x, hx⟩ := hwX a hstepX zx hzX
        refine ⟨inl x, ?_⟩
        have hseq : s = inl ∘ a := funext ha
        rw [hseq]
        exact (continuous_inl.tendsto x).comp hx
      | inr y₀ =>
        have hall : ∀ n, ∃ y, s n = inr y := by
          intro n; induction n with
          | zero => exact ⟨y₀, h0⟩
          | succ n ih =>
            obtain ⟨y, hy⟩ := ih
            rcases hsame _ _ n (past s n) (hs n) with ⟨_, _, h1, _⟩ | ⟨_, y', _, h2⟩
            · rw [hy] at h1; simp only [reduceCtorEq] at h1
            · exact ⟨y', h2⟩
        choose b hb using hall
        have hzR : ∃ zy, z = inr zy := by
          rcases hsame _ _ 0 (past s 0) (hz 0) with ⟨_, _, h1, _⟩ | ⟨_, zy, _, h2⟩
          · rw [h0] at h1; simp only [reduceCtorEq] at h1
          · exact ⟨zy, h2⟩
        obtain ⟨zy, rfl⟩ := hzR
        have hstepY : ∀ n, (b n, b (n + 1)) ∈ DY n (past b n) := by
          intro n
          have hsn := hs n
          rw [hb n, hb (n + 1)] at hsn
          cases n with
          | zero =>
            rcases hsn with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨y1, y2⟩, h12, heq⟩
            · simp only [Prod.map_apply, zero_add, Prod.mk.injEq, reduceCtorEq, and_self] at heq
            · cases heq
              have hf : past b 0 = finZeroElim := by ext i; exact Fin.elim0 i
              rwa [hf]
          | succ n =>
            dsimp only [D] at hsn
            have hpast0 : past s (n + 1) ⟨0, Nat.zero_lt_succ n⟩ = inr y₀ := by
              simp only [past, h0]
            rw [hpast0] at hsn
            rcases hsn with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨y1, y2⟩, h12, heq⟩
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
            · cases heq
              have hf : (fun i : Fin (n + 1) ↦ Sum.elim (fun _ ↦ y₀) id (past s (n + 1) i)) =
                  past b (n + 1) := by ext i; simp only [past, hb, elim_inr, id_eq]
              rwa [hf] at h12
        have hzY : ∀ n, (b n, zy) ∈ DY n (past b n) := by
          intro n
          have hzn := hz n
          rw [hb n] at hzn
          cases n with
          | zero =>
            rcases hzn with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨y1, y2⟩, h12, heq⟩
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
            · cases heq
              have hf : past b 0 = finZeroElim := by ext i; exact Fin.elim0 i
              rwa [hf]
          | succ n =>
            dsimp only [D] at hzn
            have hpast0 : past s (n + 1) ⟨0, Nat.zero_lt_succ n⟩ = inr y₀ := by
              simp only [past, h0]
            rw [hpast0] at hzn
            rcases hzn with ⟨⟨_, _⟩, _, heq⟩ | ⟨⟨y1, y2⟩, h12, heq⟩
            · simp only [Prod.map_apply, Prod.mk.injEq, reduceCtorEq, and_self] at heq
            · cases heq
              have hf : (fun i : Fin (n + 1) ↦ Sum.elim (fun _ ↦ y₀) id (past s (n + 1) i)) =
                  past b (n + 1) := by ext i; simp only [past, hb, elim_inr, id_eq]
              rwa [hf] at h12
        obtain ⟨y, hy⟩ := hwY b hstepY zy hzY
        refine ⟨inr y, ?_⟩
        have hseq : s = inr ∘ b := funext hb
        rw [hseq]
        exact (continuous_inr.tendsto y).comp hy

end TopologyByExample.SumExtendedTransfers
