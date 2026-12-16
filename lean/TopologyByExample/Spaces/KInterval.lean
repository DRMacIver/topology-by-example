/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# The K-topology on a closed interval

The closed interval `[-2, 2]` with the subspace topology of the K-topology on `ℝ` is Hausdorff,
second countable and submetrizable, but not regular. It is pseudocompact: a function continuous for
the K-topology is continuous for the usual topology of `[-2, 2]` (at `0` the values on `K` are
limits of values off `K`), so it is bounded.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.KTopology

namespace TopologyByExample

/-- The closed interval `[-2, 2]` with the K-topology. -/
abbrev KInterval : Type := ↥(toReal ⁻¹' Icc (-2 : ℝ) 2 : Set TopologyByExample.KTopology)

namespace KInterval

theorem t2Space : T2Space KInterval := inferInstance

theorem secondCountableTopology : SecondCountableTopology KInterval := inferInstance

/-- The real coordinate of a point. -/
def coord (x : KInterval) : ℝ := toReal x.val

theorem continuous_coord : Continuous coord := continuous_toReal.comp continuous_subtypeVal

theorem coord_injective : Function.Injective coord := fun _ _ h ↦
  Subtype.ext (toReal.injective h)

theorem submetrizableSpace : SubmetrizableSpace KInterval :=
  ⟨⟨induced coord inferInstance, continuous_iff_le_induced.1 continuous_coord,
    @IsEmbedding.metrizableSpace KInterval ℝ (induced coord inferInstance) _ _ coord
      (@IsEmbedding.mk KInterval ℝ (induced coord inferInstance) _ coord
        (@IsInducing.induced KInterval ℝ _ coord) coord_injective)⟩⟩

/-- The point with real coordinate `y`. -/
def mk (y : Icc (-2 : ℝ) 2) : KInterval := ⟨toReal.symm y, by simp⟩

theorem nhds_eq (x : KInterval) : 𝓝 x = comap Subtype.val (𝓝 x.val) := nhds_induced _ x

theorem not_regularSpace : ¬ RegularSpace KInterval := by
  intro hreg
  have h0mem : toReal (toReal.symm (0 : ℝ)) ∈ Icc (-2 : ℝ) 2 := by simp
  let z0 : KInterval := ⟨toReal.symm 0, h0mem⟩
  let C : Set KInterval := Subtype.val ⁻¹' (toReal ⁻¹' kSet)
  have hC : IsClosed C := isClosed_kSet.preimage continuous_subtypeVal
  have hz0 : z0 ∉ C := fun h ↦ toReal_symm_zero_notMem h
  have hdisj : Disjoint (𝓝ˢ C) (𝓝 z0) := disjoint_nhdsSet_nhds.2 (by rwa [hC.closure_eq])
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨W, hW, V, hV, hWV⟩ := hdisj
  rw [nhds_eq] at hV
  obtain ⟨V', hV', hVV'⟩ := mem_comap.1 hV
  obtain ⟨ε, hε, hεV⟩ := (nhds_basis_of_notMem toReal_symm_zero_notMem).mem_iff.1 hV'
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hε one_pos)
  rw [one_div] at hn
  have hpos : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.2 n.cast_add_one_pos
  have hle1 : ((n : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [n.cast_nonneg (α := ℝ)])
  have hxmem : toReal (toReal.symm ((n : ℝ) + 1)⁻¹) ∈ Icc (-2 : ℝ) 2 := by
    simp only [Equiv.apply_symm_apply, mem_Icc]
    constructor <;> linarith
  let zk : KInterval := ⟨toReal.symm ((n : ℝ) + 1)⁻¹, hxmem⟩
  have hx : toReal zk.val ∈ kSet := by simpa [zk] using inv_natCast_add_one_mem_kSet n
  have hWk : W ∈ 𝓝 zk := mem_nhdsSet_iff_forall.1 hW zk hx
  rw [nhds_eq] at hWk
  obtain ⟨W', hW', hWW'⟩ := mem_comap.1 hWk
  obtain ⟨δ, hδ, hδW⟩ := (nhds_basis_of_mem hx).mem_iff.1 hW'
  have hεn : ((n : ℝ) + 1)⁻¹ < ε := hn.trans_le (min_le_left _ _)
  have hm1 := min_le_right ε 1
  have hmε := min_le_left ε 1
  obtain ⟨z, ⟨hzδ, hzε⟩, hzK⟩ := (Set.Countable.dense_compl ℝ countable_kSet).inter_open_nonempty
    (Ioo (((n : ℝ) + 1)⁻¹ - δ) (((n : ℝ) + 1)⁻¹ + δ) ∩ Ioo (0 - min ε 1) (0 + min ε 1))
    (isOpen_Ioo.inter isOpen_Ioo)
    ⟨((n : ℝ) + 1)⁻¹, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  have hzI : toReal (toReal.symm z) ∈ Icc (-2 : ℝ) 2 := by
    simp only [Equiv.apply_symm_apply, mem_Icc]
    constructor <;> linarith [hzε.1, hzε.2]
  let w : KInterval := ⟨toReal.symm z, hzI⟩
  refine Set.disjoint_left.1 hWV (show w ∈ W from hWW' (hδW ?_)) (hVV' (hεV ?_))
  · simp only [w, zk, mem_preimage, Equiv.apply_symm_apply] at hzδ ⊢
    exact hzδ
  · simp only [w, mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
    exact ⟨⟨by simp; linarith [hzε.1], by simp; linarith [hzε.2]⟩, hzK⟩

/-- The function on the usual interval `[-2, 2]` induced by a function on `KInterval`. -/
def lift (f : C(KInterval, ℝ)) (y : Icc (-2 : ℝ) 2) : ℝ := f (mk y)

theorem continuousAt_mk {y : Icc (-2 : ℝ) 2} (hy : (y : ℝ) ≠ 0) : ContinuousAt mk y := by
  have h1 : ContinuousAt (fun y : Icc (-2 : ℝ) 2 ↦ toReal.symm (y : ℝ)) y :=
    (continuousAt_toReal_symm hy).comp continuous_subtypeVal.continuousAt
  exact tendsto_subtype_rng.2 h1

theorem continuousAt_lift_of_ne (f : C(KInterval, ℝ)) {y : Icc (-2 : ℝ) 2}
    (hy : (y : ℝ) ≠ 0) : ContinuousAt (lift f) y :=
  f.continuous.continuousAt.comp (continuousAt_mk hy)

theorem continuousAt_lift_zero (f : C(KInterval, ℝ)) :
    ContinuousAt (lift f) ⟨0, by norm_num, by norm_num⟩ := by
  set y0 : Icc (-2 : ℝ) 2 := ⟨0, by norm_num, by norm_num⟩
  rw [Metric.continuousAt_iff]
  intro ε hε
  -- continuity of `f` at the origin, off `K`
  have h0 : toReal (mk y0).val ∉ kSet := by simpa [mk, y0] using zero_notMem_kSet
  have hf0 : Tendsto f (comap Subtype.val (𝓝 (mk y0).val)) (𝓝 (f (mk y0))) := by
    rw [← nhds_eq]
    exact f.continuous.continuousAt
  obtain ⟨δ, hδ, hδf⟩ := (((nhds_basis_of_notMem h0).comap Subtype.val).tendsto_iff
    Metric.nhds_basis_ball).1 hf0 (ε / 2) (half_pos hε)
  simp only [mk, y0, Equiv.apply_symm_apply] at hδf
  refine ⟨δ, hδ, fun {y} hy ↦ ?_⟩
  have hyδ : |(y : ℝ)| < δ := by
    simpa [Subtype.dist_eq, y0, Real.dist_eq] using hy
  have off : ∀ z : Icc (-2 : ℝ) 2, |(z : ℝ)| < δ → (z : ℝ) ∉ kSet →
      dist (lift f z) (lift f y0) < ε / 2 := by
    intro z hz hzK
    have := @hδf (mk z) (by
      simp only [mk, mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
      exact ⟨⟨by linarith [neg_abs_le (z : ℝ)], by linarith [le_abs_self (z : ℝ)]⟩, hzK⟩)
    simp only [lift]
    exact this
  by_cases hyK : (y : ℝ) ∈ kSet
  · -- approximate `y ∈ K` by points off `K`
    have hy0 : (y : ℝ) ≠ 0 := fun h ↦ zero_notMem_kSet (h ▸ hyK)
    have hc := continuousAt_lift_of_ne f hy0
    rw [Metric.continuousAt_iff] at hc
    obtain ⟨η, hη, hηf⟩ := hc (ε / 2) (half_pos hε)
    have hyI : (y : ℝ) ∈ Ioo (-2 : ℝ) 2 := by
      obtain ⟨k, hk⟩ := hyK
      rw [← hk]
      have : (0 : ℝ) < ((k : ℝ) + 1)⁻¹ := inv_pos.2 k.cast_add_one_pos
      have : ((k : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [k.cast_nonneg (α := ℝ)])
      constructor <;> linarith
    set r := min η (min (δ - |(y : ℝ)|) (min ((y : ℝ) + 2) (2 - (y : ℝ)))) with hr
    have hrpos : 0 < r := lt_min hη (lt_min (by linarith) (lt_min (by linarith [hyI.1])
      (by linarith [hyI.2])))
    obtain ⟨z, hzr, hzK⟩ := (Set.Countable.dense_compl ℝ countable_kSet).inter_open_nonempty
      (Ioo ((y : ℝ) - r) ((y : ℝ) + r)) isOpen_Ioo ⟨y, by linarith, by linarith⟩
    have hr1 := min_le_left η (min (δ - |(y : ℝ)|) (min ((y : ℝ) + 2) (2 - (y : ℝ))))
    have hr2 : r ≤ δ - |(y : ℝ)| := (min_le_right _ _).trans (min_le_left _ _)
    have hr3 : r ≤ (y : ℝ) + 2 :=
      (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
    have hr4 : r ≤ 2 - (y : ℝ) :=
      (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
    let zz : Icc (-2 : ℝ) 2 := ⟨z, by linarith [hzr.1], by linarith [hzr.2]⟩
    have hzy : dist zz y < η := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      exact ⟨by simp [zz]; linarith [hzr.1], by simp [zz]; linarith [hzr.2]⟩
    have hzδ : |(zz : ℝ)| < δ := by
      have : |(zz : ℝ)| ≤ |(y : ℝ)| + |(zz : ℝ) - y| := by
        have := abs_add_le ((y : ℝ)) ((zz : ℝ) - y)
        simpa using this
      have : |(zz : ℝ) - y| < r := by
        rw [abs_lt]; exact ⟨by simp [zz]; linarith [hzr.1], by simp [zz]; linarith [hzr.2]⟩
      linarith
    have e1 := hηf hzy
    have e2 := off zz hzδ hzK
    calc dist (lift f y) (lift f y0) ≤ dist (lift f y) (lift f zz) + dist (lift f zz) (lift f y0) :=
          dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := by rw [dist_comm] at e1; exact add_lt_add e1 e2
      _ = ε := add_halves ε
  · exact (off y hyδ hyK).trans (half_lt_self hε)

theorem continuous_lift (f : C(KInterval, ℝ)) : Continuous (lift f) := by
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : (y : ℝ) = 0
  · have : y = ⟨0, by norm_num, by norm_num⟩ := Subtype.ext hy
    rw [this]
    exact continuousAt_lift_zero f
  · exact continuousAt_lift_of_ne f hy

theorem surjective_mk : Function.Surjective mk := by
  intro x
  refine ⟨⟨toReal x.val, x.property⟩, ?_⟩
  apply Subtype.ext
  simp [mk]

theorem pseudocompactSpace : PseudocompactSpace KInterval := by
  refine ⟨fun f ↦ ?_⟩
  have hc := isCompact_range (continuous_lift f)
  have hr : range f = range (lift f) := by
    ext t
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨y, rfl⟩ := surjective_mk x
      exact ⟨y, rfl⟩
    · rintro ⟨y, rfl⟩
      exact ⟨mk y, rfl⟩
  rw [hr]
  exact ⟨hc.bddAbove, hc.bddBelow⟩

/-- Every continuous self-map has a fixed point: in the real coordinate it is a continuous
self-map of the usual interval `[-2, 2]`. -/
theorem fixedPointProperty : FixedPointProperty KInterval := by
  refine ⟨fun f hf ↦ ?_⟩
  have : Nonempty (Icc (-2 : ℝ) 2) := ⟨⟨0, by norm_num, by norm_num⟩⟩
  have : PreconnectedSpace (Icc (-2 : ℝ) 2) := Subtype.preconnectedSpace isPreconnected_Icc
  have hI : FixedPointProperty (Icc (-2 : ℝ) 2) := fixedPoint_of_order
  let c : C(KInterval, ℝ) := ⟨fun x ↦ coord (f x), continuous_coord.comp hf⟩
  let F : Icc (-2 : ℝ) 2 → Icc (-2 : ℝ) 2 := fun y ↦ ⟨coord (f (mk y)), (f (mk y)).property⟩
  have hF : Continuous F := (continuous_lift c).subtype_mk _
  obtain ⟨y, hy⟩ := hI.out F hF
  refine ⟨mk y, coord_injective ?_⟩
  have h1 : coord (f (mk y)) = y := congrArg Subtype.val hy
  rw [h1]
  simp [coord, mk]

end KInterval

end TopologyByExample
