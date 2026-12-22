/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Theorems.CompactSplitting
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Pseudocompact, σ-compact, functionally Hausdorff spaces

The canonical map of a pseudocompact σ-compact space to its Stone–Čech compactification is
surjective. If the space is also functionally Hausdorff, then the map is a continuous bijection onto
a compact Hausdorff space. By the Baire category theorem the space then has a nonempty open subset
that is locally compact, so it is not meagre in itself. If it has
fewer than continuum many points, then it is scattered, since the compact space is.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The canonical map of a pseudocompact σ-compact space to its Stone–Čech compactification is
surjective. -/
theorem surjective_stoneCechUnit [PseudocompactSpace X] [SigmaCompactSpace X] :
    Function.Surjective (stoneCechUnit : X → StoneCech X) := by
  intro p
  by_contra hp
  have hK (n : ℕ) : IsClosed (stoneCechUnit '' compactCovering X n) :=
    ((isCompact_compactCovering X n).image continuous_stoneCechUnit).isClosed
  have hpK (n : ℕ) : Disjoint {p} (stoneCechUnit '' compactCovering X n) :=
    disjoint_singleton_left.2 fun ⟨x, _, hx⟩ ↦ hp ⟨x, hx⟩
  choose g hg0 hg1 hg using fun n ↦
    exists_continuous_zero_one_of_isClosed isClosed_singleton (hK n) (hpK n)
  have hs : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n := summable_geometric_two
  have hle (n : ℕ) (y : StoneCech X) : ‖(1 / 2 : ℝ) ^ n * g n y‖ ≤ (1 / 2 : ℝ) ^ n := by
    rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (hg n y).1)]
    exact mul_le_of_le_one_right (by positivity) (hg n y).2
  let f : StoneCech X → ℝ := fun y ↦ ∑' n : ℕ, (1 / 2 : ℝ) ^ n * g n y
  have hf : Continuous f :=
    continuous_tsum (fun n ↦ continuous_const.mul (g n).continuous) hs hle
  have hfp : f p = 0 := by
    have (n : ℕ) : g n p = 0 := hg0 n rfl
    simp [f, this]
  have hpos (x : X) : 0 < f (stoneCechUnit x) := by
    obtain ⟨n, hn⟩ := mem_iUnion.1 ((iUnion_compactCovering X).symm ▸ mem_univ x)
    refine (hs.of_norm_bounded (hle · _)).tsum_pos
      (fun n ↦ mul_nonneg (by positivity) (hg n _).1) n ?_
    rw [show g n (stoneCechUnit x) = 1 from hg1 n (mem_image_of_mem _ hn)]
    positivity
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range
    (⟨fun x ↦ (f (stoneCechUnit x))⁻¹, (hf.comp continuous_stoneCechUnit).inv₀
      fun x ↦ (hpos x).ne'⟩ : C(X, ℝ))).1
  have hM' (x : X) : (f (stoneCechUnit x))⁻¹ < |M| + 1 :=
    (hM (mem_range_self x)).trans_lt ((le_abs_self M).trans_lt (lt_add_one _))
  obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open
    (isOpen_Iio.preimage hf : IsOpen (f ⁻¹' Iio (|M| + 1)⁻¹))
    ⟨p, by simp only [mem_preimage, hfp, mem_Iio]; positivity⟩
  exact (hM' x).not_gt ((lt_inv_comm₀ (hpos x) (by positivity)).1 hx)

/-- The canonical map of a functionally Hausdorff space to its Stone–Čech compactification is
injective. -/
theorem injective_stoneCechUnit [FunctionallyHausdorffSpace X] :
    Function.Injective (stoneCechUnit : X → StoneCech X) := by
  intro x y h
  by_contra hne
  obtain ⟨f, hx, hy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hne
  have key (z : X) : stoneCechExtend f.continuous (stoneCechUnit z) = f z :=
    congrFun (stoneCechExtend_extends f.continuous) z
  exact zero_ne_one (hx.symm.trans ((key x).symm.trans ((congrArg _ h).trans ((key y).trans hy))))

/-- A nonempty, functionally Hausdorff, pseudocompact and σ-compact space has a nonempty open subset
that is contained in a compact set. -/
theorem exists_isOpen_subset_isCompact [Nonempty X] [FunctionallyHausdorffSpace X]
    [PseudocompactSpace X] [SigmaCompactSpace X] :
    ∃ U K : Set X, IsOpen U ∧ U.Nonempty ∧ U ⊆ K ∧ IsCompact K := by
  have : Nonempty (StoneCech X) := ⟨stoneCechUnit (Classical.arbitrary X)⟩
  obtain ⟨n, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ ((isCompact_compactCovering X n).image continuous_stoneCechUnit).isClosed)
    (by rw [← image_iUnion, iUnion_compactCovering, image_univ,
      surjective_stoneCechUnit.range_eq])
  obtain ⟨x, rfl⟩ := surjective_stoneCechUnit y
  refine ⟨stoneCechUnit ⁻¹' interior (stoneCechUnit '' compactCovering X n), compactCovering X n,
    isOpen_interior.preimage continuous_stoneCechUnit, ⟨x, hy⟩, fun z hz ↦ ?_,
    isCompact_compactCovering X n⟩
  obtain ⟨w, hw, hwz⟩ := interior_subset hz
  exact injective_stoneCechUnit hwz ▸ hw

/-- A nonempty, functionally Hausdorff, pseudocompact and σ-compact space is of second category. -/
theorem not_isMeagre_univ_of_pseudocompactSpace [Nonempty X] [FunctionallyHausdorffSpace X]
    [PseudocompactSpace X] [SigmaCompactSpace X] : ¬ IsMeagre (univ : Set X) := by
  have : T2Space X := .of_injective_continuous injective_stoneCechUnit continuous_stoneCechUnit
  obtain ⟨U, K, hU, ⟨x, hx⟩, hUK, hK⟩ := exists_isOpen_subset_isCompact (X := X)
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  have : LocallyCompactSpace U :=
    (⟨.inclusion hUK, by rw [range_inclusion]; exact hU.preimage continuous_subtypeVal⟩ :
      IsOpenEmbedding (inclusion hUK)).locallyCompactSpace
  have : Nonempty U := ⟨⟨x, hx⟩⟩
  intro h
  have h' : IsMeagre (univ : Set U) := by
    simpa using h.preimage_of_isOpenMap continuous_subtypeVal hU.isOpenMap_subtypeVal
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty h'

/-- A nonempty, functionally Hausdorff, pseudocompact and σ-compact space is not nowhere locally
compact. -/
theorem not_nowhereLocallyCompactSpace_of_pseudocompactSpace [Nonempty X]
    [FunctionallyHausdorffSpace X] [PseudocompactSpace X] [SigmaCompactSpace X] :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨U, K, hU, hne, hUK, hK⟩ := exists_isOpen_subset_isCompact (X := X)
  exact fun h ↦ (hne.mono (interior_maximal hUK hU)).ne_empty (h.out K hK)

/-- A functionally Hausdorff, pseudocompact and σ-compact space with fewer than continuum many
points is scattered. -/
theorem scatteredSpace_of_pseudocompactSpace [FunctionallyHausdorffSpace X]
    [PseudocompactSpace X] [SigmaCompactSpace X] (hX : Cardinal.mk X < Cardinal.continuum) :
    ScatteredSpace X := by
  have hs : ScatteredSpace (StoneCech X) := CompactSplitting.scattered
    ((Cardinal.mk_congr (Equiv.ofBijective _
      ⟨injective_stoneCechUnit, surjective_stoneCechUnit (X := X)⟩)).symm.trans_lt hX)
  refine ⟨fun s h ↦ image_eq_empty.1 (hs.eq_empty_of_preperfect (stoneCechUnit '' s) ?_)⟩
  rintro _ ⟨x, hx, rfl⟩
  simpa using (h x hx).map continuous_stoneCechUnit.continuousAt injective_stoneCechUnit

end TopologyByExample
