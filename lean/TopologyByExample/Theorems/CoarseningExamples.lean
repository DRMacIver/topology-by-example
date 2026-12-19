/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableCoarsening
public import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.HomogeneousCuts
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Spheres and the real projective plane after cocountable coarsening

Examples showing the difference between unique sequential limits and weak
Hausdorffness in covering dimension one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CocountableAt

/-- Nontrivial connected compact metrizable inputs give nonsequential coarsenings
which also fail weak Hausdorffness. -/
theorem not_sequential_not_weakHausdorff {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [PreconnectedSpace X] [Nontrivial X]
    {p : Nonempty X → X} :
    ¬SequentialSpace (CocountableAt X p) ∧ ¬WeakHausdorffSpace (CocountableAt X p) := by
  have := HomogeneousCuts.uncountable_of_baire X
  exact ⟨fun h ↦ not_countable_iff.mpr (inferInstance : Uncountable X) (countable_of_sequential h),
    fun h ↦ not_countable_iff.mpr (inferInstance : Uncountable X) (countable_of_weakHausdorff h)⟩

private theorem sphere_antipode (d : ℕ) :
    ∃ f : EuclSphere d → EuclSphere d, Continuous f ∧ ∀ x, f x ≠ x := by
  let f : EuclSphere d → EuclSphere d := fun x ↦
    ⟨-x.val, by simp⟩
  refine ⟨f, (continuous_subtypeVal.neg).subtype_mk _, fun x hx ↦ ?_⟩
  have he : -(x.val) = x.val := congrArg Subtype.val hx
  have hz : (2 : ℝ) • x.val = 0 := by rw [two_smul]; exact eq_neg_iff_add_eq_zero.1 he.symm
  have hzero : x.val = 0 := (smul_eq_zero.mp hz).resolve_left (by norm_num)
  have hm := x.property
  simp [hzero] at hm

/-- The coarsening of every sphere of dimension at least two gains the fixed-point
property and has dimension at most one while remaining nonaspherical. -/
theorem sphere (d : ℕ) (hd : 2 ≤ d) (p : Nonempty (EuclSphere d) → EuclSphere d) :
    let Y := CocountableAt (EuclSphere d) p
    ¬FixedPointProperty (EuclSphere d) ∧ ¬DimAtMostOneSpace (EuclSphere d) ∧
      CompactSpace Y ∧ UniqueSequentialLimitsSpace Y ∧ DimAtMostOneSpace Y ∧
      FixedPointProperty Y ∧ ¬AsphericalSpace Y ∧ ¬SequentialSpace Y ∧ ¬WeakHausdorffSpace Y := by
  obtain ⟨n, rfl⟩ : ∃ n, d = n + 2 := ⟨d - 2, by omega⟩
  have := euclSphere_pathConnected (n + 1)
  obtain ⟨f, hf, hne⟩ := sphere_antipode (n + 2)
  obtain ⟨x⟩ : Nonempty (EuclSphere (n + 2)) := inferInstance
  have : Nontrivial (EuclSphere (n + 2)) := ⟨f x, x, hne x⟩
  refine ⟨fun h ↦ ?_, fun h ↦ CWManifolds.euclSphere_not_coveringDimLe_one _ hd h.out,
    compact, uniqueSequentialLimits, dimAtMostOne, fixedPoint_of_preconnected,
    fun h ↦ CWManifolds.euclSphere_not_aspherical _ hd (aspherical_iff.mp h),
    not_sequential_not_weakHausdorff⟩
  obtain ⟨y, hy⟩ := h.out f hf
  exact hne y hy

/-- The top singular homology of the coarsened sphere over a commutative ring. -/
noncomputable def sphereHomology (d : ℕ) (hd : 1 ≤ d)
    (p : Nonempty (EuclSphere d) → EuclSphere d) (R : Type) [CommRing R] :
    SingularHomology R (CocountableAt (EuclSphere d) p) d ≃ₗ[R] R :=
  (homEquiv p R d).symm.trans (singularHomologyEuclSphereTopEquiv R d hd)

/-- The coarsened projective plane has cyclic fundamental group and first homology
of order two, despite unique sequential limits and dimension at most one. -/
theorem projectivePlane (p : Nonempty RealProjectivePlane → RealProjectivePlane) :
    let Y := CocountableAt RealProjectivePlane p
    CompactSpace Y ∧ UniqueSequentialLimitsSpace Y ∧ DimAtMostOneSpace Y ∧
      ¬SequentialSpace Y ∧ ¬WeakHausdorffSpace Y ∧
      (∀ y : Y, Nonempty (FundamentalGroup Y y ≃* Multiplicative (ZMod 2))) ∧
      Nonempty (Multiplicative (SingularHomology ℤ Y 1) ≃* Multiplicative (ZMod 2)) := by
  have := RealProjectivePlane.compactSpace
  have := RealProjectivePlane.metrizableSpace
  have := RealProjectivePlane.nontrivial
  have : PathConnectedSpace RealProjectivePlane :=
    ⟨RealProjectivePlane.nonempty, RealProjectivePlane.pathPreconnectedSpace.joined⟩
  have := CWManifolds.realProjectivePlane_abelianFundamentalGroup
  obtain ⟨hs, hw⟩ := not_sequential_not_weakHausdorff (p := p)
  refine ⟨compact, uniqueSequentialLimits, dimAtMostOne, hs, hw, fun y ↦ ?_, ?_⟩
  · obtain ⟨e⟩ := CWManifolds.realProjectivePlane_fundamentalGroupMulEquiv y.val
    exact ⟨(fundamentalEquiv p y.val).symm.trans e⟩
  obtain ⟨x⟩ := RealProjectivePlane.nonempty
  obtain ⟨e⟩ := CWManifolds.realProjectivePlane_fundamentalGroupMulEquiv x
  exact ⟨(homEquiv p ℤ 1).symm.toAddEquiv.toMultiplicative.trans
    ((CWComplexes.abelianFundamentalGroupMulEquivH1 x).symm.trans e)⟩

end TopologyByExample.CocountableAt
