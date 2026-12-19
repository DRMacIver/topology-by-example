/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LeafBundle002
public import TopologyByExample.Spaces.LeafBundle003
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Oscillating, paired and stick attachments on products of graphs, surfaces and spheres

For a compact connected CW-complex `Y` without cut points, attaching the oscillating
mapping cylinder at a vertex (`Attach`), attaching two of them at the ends of the prism
`Y × [0, 1]` (`Paired`), or attaching an arc at a vertex (`CWStick`) changes neither the homotopy
type nor the failure of the fixed-point property, while it fixes the behaviour of the
homeomorphism group. This file applies these three constructions to ten products already in the
library:

* `(Θ × I) × ℝP²` (oscillating);
* figure-eight `× ℝP³`, Klein bottle `× S²`, figure-eight `× S²`, figure-eight `× S³`,
  `S² × ℝP²`, `S² × ℝP³` and `S² × S³` (oscillating and paired);
* `S¹ × ℝP³` and `S¹ × S³` (stick).

The paired construction needs a motion of the base: a continuous family of homeomorphisms
fixing the marked vertex at time zero and without fixed points at time one. It comes from a
group factor (`ℝP³`, `S³`, by left translation along a path) or from a sphere factor (a
reflection through the marked point turned into the antipodal map).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWGadgetVariants

open CWComplexes CWManifolds Wild GraphStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace sphere_cwComplexSpace circle_cwComplexSpace
  Sphere.compactSpace sphere_simplyConnected
  threeSphere_cwComplexSpace threeSphere_pathConnectedSpace threeSphere_homogeneous
  threeSphere_nontrivial threeSphere_compactSpace threeSphere_simplyConnected
  realProjectiveThreeSpace_cwComplexSpace realProjectiveThreeSpace_pathConnectedSpace
  realProjectiveThreeSpace_homogeneous realProjectiveThreeSpace_nontrivial
  realProjectiveThreeSpace_compactSpace Circle.nontrivial ThetaGraph.cwComplexSpace
  ThetaGraph.preconnectedSpace ThetaGraph.dimAtMostOneSpace unitInterval_cwComplexSpace
  FigureEight.compactSpace FigureEight.cwComplexSpace CWKleinBottle.homogeneous
  CWKleinBottle.nontrivial CWKleinBottle.cwComplexSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : Nontrivial FigureEight := Bouquet.nontrivial
local instance : PathConnectedSpace FigureEight := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace CWKleinBottle := cw_connected_nonempty_pathConnected

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [HomogeneousSpace X]
    [HomogeneousSpace Y] : HomogeneousSpace (X × Y) := PolishSpaces.prod_homogeneous

local instance {X : Type} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [HomogeneousSpace X] : StronglyLocallyHomogeneousSpace X := by
  have : FiniteDimensionalSpace X := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-! ### Motions -/

section Motion

variable {X : Type} [TopologicalSpace X]

/-- A free motion at `x`: a jointly continuous family of homeomorphisms, with jointly continuous
inverses, which fixes `x` at time zero and has no fixed point at time one. -/
def IsFreeMotion (x : X) (g : I → X ≃ₜ X) : Prop :=
  Continuous (fun z : I × X ↦ g z.1 z.2) ∧ Continuous (fun z : I × X ↦ (g z.1).symm z.2) ∧
    g 0 x = x ∧ ∀ p, g 1 p ≠ p

/-- A free motion at the marked vertex gives a fixed-point-free homeomorphism of the paired
construction. -/
theorem paired_of_isFreeMotion {x : X} {g : I → X ≃ₜ X} (h : IsFreeMotion x g) :
    ¬HomeomorphismFixedPointProperty (Paired x) :=
  paired_motion g h.1 h.2.1 h.2.2.1 h.2.2.2

variable {Y : Type} [TopologicalSpace Y]

/-- A free motion of the second factor moves the product. -/
theorem IsFreeMotion.prod_right {z : X × Y} {g : I → Y ≃ₜ Y} (h : IsFreeMotion z.2 g) :
    IsFreeMotion z (fun t ↦ (Homeomorph.refl X).prodCongr (g t)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact continuous_snd.fst.prodMk (h.1.comp (continuous_fst.prodMk continuous_snd.snd))
  · exact continuous_snd.fst.prodMk (h.2.1.comp (continuous_fst.prodMk continuous_snd.snd))
  · change (z.1, g 0 z.2) = z
    rw [h.2.2.1]
  · intro p hp
    exact h.2.2.2 p.2 (congrArg Prod.snd hp)

/-- A free motion of the first factor moves the product. -/
theorem IsFreeMotion.prod_left {z : X × Y} {g : I → X ≃ₜ X} (h : IsFreeMotion z.1 g) :
    IsFreeMotion z (fun t ↦ (g t).prodCongr (Homeomorph.refl Y)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (h.1.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk continuous_snd.snd
  · exact (h.2.1.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk continuous_snd.snd
  · change (g 0 z.1, z.2) = z
    rw [h.2.2.1]
  · intro p hp
    exact h.2.2.2 p.1 (congrArg Prod.fst hp)

/-- In a nontrivial path-connected topological group, left translation along a path from the
identity to another element is a free motion at every point. -/
theorem exists_isFreeMotion_group [Group X] [IsTopologicalGroup X] [PathConnectedSpace X]
    [Nontrivial X] (x : X) : ∃ g : I → X ≃ₜ X, IsFreeMotion x g := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine ⟨fun t ↦ Homeomorph.mulLeft (p t), ?_, ?_, ?_, ?_⟩
  · exact (p.continuous.comp continuous_fst).mul continuous_snd
  · exact (p.continuous.comp continuous_fst).inv.mul continuous_snd
  · change p 0 * x = x
    rw [p.source, one_mul]
  · intro z h
    change p 1 * z = z at h
    rw [p.target] at h
    exact ha (mul_right_cancel (h.trans (one_mul _).symm))

end Motion

section SphereMotion

local notation "S²" => EuclSphere 2
local notation "E" => EuclideanSpace ℝ (Fin 3)

private def reflectFun (v p : S²) : S² :=
  ⟨(Submodule.span ℝ ({v.val} : Set E)).reflection p.val, by
    rw [mem_sphere_zero_iff_norm, LinearIsometryEquiv.norm_map, norm_eq_of_mem_sphere p]⟩

private def reflect (v : S²) : S² ≃ₜ S² :=
  have hf : Continuous (reflectFun v) := by
    exact ((Submodule.span ℝ ({v.val} : Set E)).reflection.continuous.comp
      continuous_subtypeVal).subtype_mk (fun p ↦ (reflectFun v p).property)
  have hi : Function.LeftInverse (reflectFun v) (reflectFun v) := fun p ↦
    Subtype.ext (Submodule.reflection_reflection _ p.val)
  ⟨⟨reflectFun v, reflectFun v, hi, hi⟩, hf, hf⟩

private lemma reflected (v p : S²) :
    (reflect v p).val = (2 : ℕ) • inner ℝ v.val p.val • v.val - p.val := by
  change (Submodule.span ℝ ({v.val} : Set E)).reflection p.val = _
  rw [Submodule.reflection_singleton_apply, norm_eq_of_mem_sphere v,
    RCLike.ofReal_one, one_pow, div_one]

private lemma joint : Continuous (fun q : S² × S² ↦ reflect q.1 q.2) := by
  apply continuous_induced_rng.mpr
  change Continuous (fun q : S² × S² ↦ (reflect q.1 q.2).val)
  simp_rw [reflected]
  fun_prop

private lemma twice (v p : S²) : reflect v (reflect v p) = p :=
  (reflect v).left_inv p

private def anti : S² ≃ₜ S² :=
  let F : S² → S² := fun p ↦ ⟨-p.val, by simp⟩
  have hf : Continuous F := continuous_subtypeVal.neg.subtype_mk
    (fun p ↦ (F p).property)
  have hi : Function.LeftInverse F F := fun p ↦ Subtype.ext (neg_neg _)
  ⟨⟨F, F, hi, hi⟩, hf, hf⟩

private lemma reflect_symm (v : S²) : (reflect v).symm = reflect v := rfl

private lemma anti_symm : anti.symm = anti := rfl

private lemma apply_to (f g : I × S² → S²) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun z ↦ reflect (f z) (g z)) :=
  joint.comp (f := fun z : I × S² ↦ (f z, g z)) (hf.prodMk hg)

/-- Every point of the two-sphere carries a free motion: compose the reflections in a moving
line and in the line through the point with the antipodal map. -/
theorem exists_isFreeMotion_sphere (x : S²) : ∃ g : I → S² ≃ₜ S², IsFreeMotion x g := by
  let f : S² → ℝ := fun y ↦ inner ℝ y.val x.val
  have cf : Continuous f := continuous_subtypeVal.inner continuous_const
  have hv : inner ℝ x.val x.val = 1 := by
    rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x, one_pow]
  obtain ⟨v, h⟩ := intermediate_value_univ (anti x) x cf
    (show (0 : ℝ) ∈ Icc (f (anti x)) (f x) from by
      change inner ℝ (-x.val) x.val ≤ 0 ∧ 0 ≤ inner ℝ x.val x.val
      rw [inner_neg_left, hv]; norm_num)
  obtain ⟨p⟩ := PathConnectedSpace.joined v x
  refine ⟨fun t ↦ ((reflect (p t)).trans (reflect x)).trans anti, ?_, ?_, ?_, ?_⟩
  · simp only [Homeomorph.trans_apply]
    apply Continuous.comp (f := fun z : I × S² ↦ reflect x (reflect (p z.1) z.2))
      anti.continuous
    apply apply_to (fun _ ↦ x) (fun z ↦ reflect (p z.1) z.2) continuous_const
    exact apply_to (fun z ↦ p z.1) (fun z ↦ z.2) (p.continuous.comp continuous_fst) continuous_snd
  · simp only [Homeomorph.symm_trans_apply, reflect_symm, anti_symm]
    apply apply_to (fun z ↦ p z.1) (fun z ↦ reflect x (anti z.2))
      (p.continuous.comp continuous_fst)
    exact apply_to (fun _ ↦ x) (fun z ↦ anti z.2) continuous_const
      (anti.continuous.comp continuous_snd)
  · simp only [Homeomorph.trans_apply, p.source]
    apply Subtype.ext
    change -(reflect x (reflect v x)).val = x.val
    change inner ℝ v.val x.val = 0 at h
    rw [reflected, reflected, h, zero_smul, smul_zero, zero_sub, inner_neg_right, hv]
    simp only [Nat.reduceAdd, neg_smul, one_smul, smul_neg, sub_neg_eq_add, neg_add_rev, neg_neg]
    abel
  · intro z hz
    simp only [Homeomorph.trans_apply, p.target, twice] at hz
    have hneg : -z.val = z.val := congrArg Subtype.val hz
    have hz1 : inner ℝ z.val z.val = 1 := by
      rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere z, one_pow]
    have h0 := congrArg (fun u : E ↦ inner ℝ u z.val) hneg
    change inner ℝ (-z.val) z.val = inner ℝ z.val z.val at h0
    rw [inner_neg_left, hz1] at h0
    norm_num at h0

end SphereMotion

/-! ### Shared facts about the bases -/

section Shared

private theorem theta_not_fixedPointProperty : ¬FixedPointProperty ThetaGraph :=
  cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
    (fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace (by
      have := contractible_simplyConnected (X := ThetaGraph)
      exact simplyConnected_abelianFundamentalGroup)) (not_subsingleton ThetaGraph)

private theorem theta_infinite : ¬FiniteFundamentalGroupSpace ThetaGraph := by
  intro h
  have : TorsionFreeFundamentalGroupSpace ThetaGraph :=
    cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
  have : SimplyConnectedSpace ThetaGraph := pathConnected_finite_torsionFree_simplyConnected
  exact ThetaGraph.not_abelianFundamentalGroupSpace simplyConnected_abelianFundamentalGroup

end Shared

/-! ### Row 1: `(Θ × I) × ℝP²` with an oscillating cylinder -/

local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left

/-- The product of the theta cylinder and the real projective plane with an oscillating
mapping cylinder attached at a vertex. -/
abbrev ThetaPlaneOsc := Attach (point ((ThetaGraph × I) × RealProjectivePlane))

namespace ThetaPlaneOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace ThetaPlaneOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace ThetaPlaneOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace ThetaPlaneOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace ThetaPlaneOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty ThetaPlaneOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The theta graph has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty ThetaPlaneOsc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    (PolishSpaces.prod_not_fixedPointProperty_of_left theta_not_fixedPointProperty))

/-- The theta graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace ThetaPlaneOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (prod_abelianFundamentalGroup_iff.mp h).1).1

/-- The theta graph has infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace ThetaPlaneOsc := by
  rw [attach_finite_iff]
  exact fun h ↦ theta_infinite
    (prod_finiteFundamentalGroup_iff.mp (prod_finiteFundamentalGroup_iff.mp h).1).1

/-- The projective plane contributes torsion to the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace ThetaPlaneOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The projective plane has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace ThetaPlaneOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ realProjectivePlane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace ThetaPlaneOsc := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.RealProjectivePlane.firstHomology

/-- The torsion in the homology of the product survives. -/
theorem homology : ¬TorsionFreeHomologySpace ThetaPlaneOsc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.RealProjectivePlane.homology

/-- The Euler characteristic of the product is nonzero. -/
theorem euler : ¬EulerCharacteristicZeroSpace ThetaPlaneOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.RealProjectivePlane.euler

end ThetaPlaneOsc

/-! ### Rows 2–3: figure-eight `× ℝP³` -/

/-- Paired oscillating cylinders on the prism over the product of the figure-eight and real
projective three-space. -/
abbrev EightP3Paired := Paired (point (FigureEight × RealProjectiveThreeSpace))

/-- The product of the figure-eight and real projective three-space with an oscillating mapping
cylinder. -/
abbrev EightP3Osc := Attach (point (FigureEight × RealProjectiveThreeSpace))

namespace EightP3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace EightP3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace EightP3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace EightP3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace EightP3Paired := paired_infinite

/-- Translation in the group factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty EightP3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group
    (point (FigureEight × RealProjectiveThreeSpace)).2
  exact paired_of_isFreeMotion hg.prod_right

/-- The figure-eight has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty EightP3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- The figure-eight has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace EightP3Paired := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).1

/-- The figure-eight has infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace EightP3Paired := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ FigureEight.not_finiteFundamentalGroupSpace
    (prod_finiteFundamentalGroup_iff.mp h).1

/-- Real projective three-space contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace EightP3Paired := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- Real projective three-space has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace EightP3Paired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ realProjectiveThreeSpace_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace EightP3Paired := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.RealProjectiveThreeSpace.firstHomology

/-- The torsion in the homology of the product survives. -/
theorem homology : ¬TorsionFreeHomologySpace EightP3Paired := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.RealProjectiveThreeSpace.homology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace EightP3Paired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.RealProjectiveThreeSpace.euler

end EightP3Paired

namespace EightP3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace EightP3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace EightP3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace EightP3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace EightP3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty EightP3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The figure-eight has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty EightP3Osc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The figure-eight has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace EightP3Osc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).1

/-- The figure-eight has infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace EightP3Osc := by
  rw [attach_finite_iff]
  exact fun h ↦ FigureEight.not_finiteFundamentalGroupSpace
    (prod_finiteFundamentalGroup_iff.mp h).1

/-- Real projective three-space contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace EightP3Osc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- Real projective three-space has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace EightP3Osc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ realProjectiveThreeSpace_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace EightP3Osc := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.RealProjectiveThreeSpace.firstHomology

/-- The torsion in the homology of the product survives. -/
theorem homology : ¬TorsionFreeHomologySpace EightP3Osc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.RealProjectiveThreeSpace.homology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace EightP3Osc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.RealProjectiveThreeSpace.euler

end EightP3Osc

/-! ### Rows 4–5: Klein bottle `× S²` -/

/-- Paired oscillating cylinders on the prism over the product of the Klein bottle and the
sphere. -/
abbrev KleinSpherePaired := Paired (point (CWKleinBottle × EuclSphere 2))

/-- The product of the Klein bottle and the sphere with an oscillating mapping cylinder. -/
abbrev KleinSphereOsc := Attach (point (CWKleinBottle × EuclSphere 2))

namespace KleinSpherePaired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace KleinSpherePaired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace KleinSpherePaired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace KleinSpherePaired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KleinSpherePaired := paired_infinite

/-- A reflection of the sphere turned into the antipodal map moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty KleinSpherePaired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point (CWKleinBottle × EuclSphere 2)).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty KleinSpherePaired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- The Klein bottle has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KleinSpherePaired := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ CWKleinBottle.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the Klein bottle. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace KleinSpherePaired := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨CWKleinBottle.torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace KleinSpherePaired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace KleinSpherePaired := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact KleinProducts.Sphere.firstHomology

/-- The torsion in the homology of the product survives. -/
theorem homology : ¬TorsionFreeHomologySpace KleinSpherePaired := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact KleinProducts.Sphere.homology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KleinSpherePaired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact KleinProducts.Sphere.eulerProduct

end KleinSpherePaired

namespace KleinSphereOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace KleinSphereOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace KleinSphereOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace KleinSphereOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace KleinSphereOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty KleinSphereOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The antipodal map of the sphere has no fixed point. -/
theorem fpp : ¬FixedPointProperty KleinSphereOsc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_right
    sphere_not_fixedPointProperty)

/-- The Klein bottle has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace KleinSphereOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ CWKleinBottle.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the Klein bottle. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace KleinSphereOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨CWKleinBottle.torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace KleinSphereOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace KleinSphereOsc := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact KleinProducts.Sphere.firstHomology

/-- The torsion in the homology of the product survives. -/
theorem homology : ¬TorsionFreeHomologySpace KleinSphereOsc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact KleinProducts.Sphere.homology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace KleinSphereOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact KleinProducts.Sphere.eulerProduct

end KleinSphereOsc

/-! ### Rows 6–7: figure-eight `× S²` -/

/-- Paired oscillating cylinders on the prism over the product of the figure-eight and the
sphere. -/
abbrev EightSpherePaired := Paired (point (FigureEight × EuclSphere 2))

/-- The product of the figure-eight and the sphere with an oscillating mapping cylinder. -/
abbrev EightSphereOsc := Attach (point (FigureEight × EuclSphere 2))

namespace EightSpherePaired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace EightSpherePaired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace EightSpherePaired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace EightSpherePaired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace EightSpherePaired := paired_infinite

/-- A reflection of the sphere turned into the antipodal map moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty EightSpherePaired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point (FigureEight × EuclSphere 2)).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty EightSpherePaired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- The figure-eight has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace EightSpherePaired := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the figure-eight. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace EightSpherePaired := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace EightSpherePaired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace EightSpherePaired := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.Sphere.firstHomology

/-- Both factors have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace EightSpherePaired := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.Sphere.homology

/-- The Euler characteristic of the product is nonzero. -/
theorem euler : ¬EulerCharacteristicZeroSpace EightSpherePaired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.Sphere.euler

end EightSpherePaired

namespace EightSphereOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace EightSphereOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace EightSphereOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace EightSphereOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace EightSphereOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty EightSphereOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The figure-eight has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty EightSphereOsc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The figure-eight has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace EightSphereOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the figure-eight. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace EightSphereOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace EightSphereOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace EightSphereOsc := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.Sphere.firstHomology

/-- Both factors have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace EightSphereOsc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.Sphere.homology

/-- The Euler characteristic of the product is nonzero. -/
theorem euler : ¬EulerCharacteristicZeroSpace EightSphereOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.Sphere.euler

end EightSphereOsc

/-! ### Rows 8–9: figure-eight `× S³` -/

/-- Paired oscillating cylinders on the prism over the product of the figure-eight and the
three-sphere. -/
abbrev EightThreePaired := Paired (point (FigureEight × ThreeSphere))

/-- The product of the figure-eight and the three-sphere with an oscillating mapping cylinder. -/
abbrev EightThreeOsc := Attach (point (FigureEight × ThreeSphere))

namespace EightThreePaired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace EightThreePaired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace EightThreePaired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace EightThreePaired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace EightThreePaired := paired_infinite

/-- Translation in the group factor moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty EightThreePaired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_group (point (FigureEight × ThreeSphere)).2
  exact paired_of_isFreeMotion hg.prod_right

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty EightThreePaired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- The figure-eight has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace EightThreePaired := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the figure-eight. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace EightThreePaired := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The three-sphere has nontrivial third homotopy group. -/
theorem asph : ¬AsphericalSpace EightThreePaired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace EightThreePaired := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.ThreeSphere.firstHomology

/-- Both factors have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace EightThreePaired := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.ThreeSphere.homology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace EightThreePaired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact GraphProducts.ThreeSphere.euler

end EightThreePaired

namespace EightThreeOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace EightThreeOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace EightThreeOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace EightThreeOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace EightThreeOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty EightThreeOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The figure-eight has a fixed-point-free self-map. -/
theorem fpp : ¬FixedPointProperty EightThreeOsc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The figure-eight has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace EightThreeOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp h).1

/-- The fundamental group is that of the figure-eight. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace EightThreeOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The three-sphere has nontrivial third homotopy group. -/
theorem asph : ¬AsphericalSpace EightThreeOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace EightThreeOsc := by
  rw [trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.ThreeSphere.firstHomology

/-- Both factors have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace EightThreeOsc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.ThreeSphere.homology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace EightThreeOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact GraphProducts.ThreeSphere.euler

end EightThreeOsc

/-! ### Rows 12–13: `S² × ℝP²` -/

/-- Paired oscillating cylinders on the prism over the product of the sphere and the real
projective plane. -/
abbrev SpherePlanePaired := Paired (point (EuclSphere 2 × RealProjectivePlane))

/-- The product of the sphere and the real projective plane with an oscillating mapping cylinder. -/
abbrev SpherePlaneOsc := Attach (point (EuclSphere 2 × RealProjectivePlane))

namespace SpherePlanePaired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace SpherePlanePaired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace SpherePlanePaired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace SpherePlanePaired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SpherePlanePaired := paired_infinite

/-- A reflection of the sphere turned into the antipodal map moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SpherePlanePaired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point (EuclSphere 2 × RealProjectivePlane)).1
  exact paired_of_isFreeMotion hg.prod_left

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SpherePlanePaired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- A multiplication on the homogeneous product would induce one on the sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure SpherePlanePaired :=
  paired_noHSpace (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1)

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace SpherePlanePaired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).1

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace SpherePlanePaired := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩

/-- Both factors have finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace SpherePlanePaired := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectivePlane_finiteFundamentalGroup⟩

/-- The real projective plane contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace SpherePlanePaired := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The Euler characteristic of the product is nonzero. -/
theorem euler : ¬EulerCharacteristicZeroSpace SpherePlanePaired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact SphereManifolds.RealProjectivePlane.eulerProduct

end SpherePlanePaired

namespace SpherePlaneOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace SpherePlaneOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace SpherePlaneOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace SpherePlaneOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SpherePlaneOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SpherePlaneOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The antipodal map of the sphere has no fixed point. -/
theorem fpp : ¬FixedPointProperty SpherePlaneOsc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- A multiplication on the homogeneous product would induce one on the sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure SpherePlaneOsc :=
  attach_noHSpace (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1)

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace SpherePlaneOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).1

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace SpherePlaneOsc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩

/-- Both factors have finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace SpherePlaneOsc := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectivePlane_finiteFundamentalGroup⟩

/-- The real projective plane contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace SpherePlaneOsc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The Euler characteristic of the product is nonzero. -/
theorem euler : ¬EulerCharacteristicZeroSpace SpherePlaneOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SphereManifolds.RealProjectivePlane.eulerProduct

end SpherePlaneOsc

/-! ### Rows 14–15: `S² × ℝP³` -/

/-- Paired oscillating cylinders on the prism over the product of the sphere and real projective
three-space. -/
abbrev SphereP3Paired := Paired (point (EuclSphere 2 × RealProjectiveThreeSpace))

/-- The product of the sphere and real projective three-space with an oscillating mapping
cylinder. -/
abbrev SphereP3Osc := Attach (point (EuclSphere 2 × RealProjectiveThreeSpace))

namespace SphereP3Paired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace SphereP3Paired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace SphereP3Paired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace SphereP3Paired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SphereP3Paired := paired_infinite

/-- A reflection of the sphere turned into the antipodal map moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SphereP3Paired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point (EuclSphere 2 × RealProjectiveThreeSpace)).1
  exact paired_of_isFreeMotion hg.prod_left

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SphereP3Paired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- A multiplication on the homogeneous product would induce one on the sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure SphereP3Paired :=
  paired_noHSpace (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1)

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace SphereP3Paired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).1

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace SphereP3Paired := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectiveThreeSpace_abelianFundamentalGroup⟩

/-- Both factors have finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace SphereP3Paired := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectiveThreeSpace_finiteFundamentalGroup⟩

/-- Real projective three-space contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace SphereP3Paired := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SphereP3Paired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact SphereManifolds.RealProjectiveThreeSpace.eulerProduct

end SphereP3Paired

namespace SphereP3Osc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace SphereP3Osc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace SphereP3Osc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace SphereP3Osc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SphereP3Osc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SphereP3Osc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The antipodal map of the sphere has no fixed point. -/
theorem fpp : ¬FixedPointProperty SphereP3Osc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- A multiplication on the homogeneous product would induce one on the sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure SphereP3Osc :=
  attach_noHSpace (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1)

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace SphereP3Osc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).1

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace SphereP3Osc := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectiveThreeSpace_abelianFundamentalGroup⟩

/-- Both factors have finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace SphereP3Osc := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectiveThreeSpace_finiteFundamentalGroup⟩

/-- Real projective three-space contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace SphereP3Osc := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SphereP3Osc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SphereManifolds.RealProjectiveThreeSpace.eulerProduct

end SphereP3Osc

/-! ### Rows 16–17: `S² × S³` -/

/-- Paired oscillating cylinders on the prism over the product of the sphere and the
three-sphere. -/
abbrev SphereThreePaired := Paired (point (EuclSphere 2 × ThreeSphere))

/-- The product of the sphere and the three-sphere with an oscillating mapping cylinder. -/
abbrev SphereThreeOsc := Attach (point (EuclSphere 2 × ThreeSphere))

namespace SphereThreePaired

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace SphereThreePaired := paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace SphereThreePaired := paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace SphereThreePaired := paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SphereThreePaired := paired_infinite

/-- A reflection of the sphere turned into the antipodal map moves the marked vertex freely. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty SphereThreePaired := by
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere (point (EuclSphere 2 × ThreeSphere)).1
  exact paired_of_isFreeMotion hg.prod_left

/-- A fixed-point-free homeomorphism is in particular a fixed-point-free map. -/
theorem fpp : ¬FixedPointProperty SphereThreePaired :=
  fun _ ↦ hfpp HomeoGroups.fixedPointProperty_hfpp

/-- A multiplication on the homogeneous product would induce one on the sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure SphereThreePaired :=
  paired_noHSpace (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1)

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace SphereThreePaired := by
  rw [asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).1

/-- Both spheres are simply connected. -/
theorem simply : SimplyConnectedSpace SphereThreePaired := by
  rw [ContinuousMap.HomotopyEquiv.simplyConnectedSpace_iff (pairedEquiv _)]
  exact prod_simplyConnected_iff.mpr ⟨sphere_simplyConnected, threeSphere_simplyConnected⟩

/-- Both spheres have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace SphereThreePaired := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact SphereManifolds.ThreeSphere.productHomology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SphereThreePaired := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)]
  exact SphereManifolds.ThreeSphere.eulerProduct

end SphereThreePaired

namespace SphereThreeOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace SphereThreeOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace SphereThreeOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace SphereThreeOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace SphereThreeOsc :=
  attach_infinite (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty SphereThreeOsc :=
  attach_hfpp (fun z ↦ prod_compl_singleton_isPreconnected z.1 z.2)

/-- The antipodal map of the sphere has no fixed point. -/
theorem fpp : ¬FixedPointProperty SphereThreeOsc :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- A multiplication on the homogeneous product would induce one on the sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure SphereThreeOsc :=
  attach_noHSpace (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1)

/-- The sphere has nontrivial second homotopy group. -/
theorem asph : ¬AsphericalSpace SphereThreeOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).1

/-- Both spheres are simply connected. -/
theorem simply : SimplyConnectedSpace SphereThreeOsc := by
  rw [ContinuousMap.HomotopyEquiv.simplyConnectedSpace_iff (attachEquiv _)]
  exact prod_simplyConnected_iff.mpr ⟨sphere_simplyConnected, threeSphere_simplyConnected⟩

/-- Both spheres have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace SphereThreeOsc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SphereManifolds.ThreeSphere.productHomology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace SphereThreeOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SphereManifolds.ThreeSphere.eulerProduct

end SphereThreeOsc

/-! ### Rows 10–11: `S¹ × ℝP³` and `S¹ × S³` with an attached arc -/

/-- The product of the circle and real projective three-space with an arc attached at a vertex. -/
abbrev CircleP3Stick := CWStick (Circle × RealProjectiveThreeSpace) (point _)

namespace CircleP3Stick

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace CircleP3Stick := point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace CircleP3Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CircleP3Stick :=
  (cwStick_connectedSpace
    (x₀ := point (Circle × RealProjectiveThreeSpace))).toPreconnectedSpace

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace CircleP3Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectiveThreeSpace_abelianFundamentalGroup⟩)

/-- The circle contributes an infinite cyclic factor. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CircleP3Stick :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp
    (cwStick_finiteFundamentalGroup_iff.mp h)).1

/-- Real projective three-space contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace CircleP3Stick :=
  fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- Real projective three-space has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace CircleP3Stick :=
  fun h ↦ realProjectiveThreeSpace_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The product of two topological groups is homogeneous, so the multiplication moves to the
point of attachment. -/
theorem hspace : AdmitsHSpaceStructure CircleP3Stick := by
  have : AdmitsHSpaceStructure (Circle × RealProjectiveThreeSpace) :=
    prod_admitsHSpaceStructure_iff.mpr
      ⟨circle_hSpace, realProjectiveThreeSpace_admitsHSpaceStructure⟩
  exact cwStick_admitsHSpaceStructure

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CircleP3Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr circleCrossRP3_eulerCharacteristicZero

/-- A rotation of the circle has no fixed point. -/
theorem fpp : ¬FixedPointProperty CircleP3Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    circle_noFpp)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty CircleP3Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- No homeomorphism takes the attachment point to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace CircleP3Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The punctured product and the open arc each lie in one orbit. -/
theorem orbits : FinitelyManyOrbitsSpace CircleP3Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end CircleP3Stick

/-- The product of the circle and the three-sphere with an arc attached at a vertex. -/
abbrev CircleThreeStick := CWStick (Circle × ThreeSphere) (point _)

namespace CircleThreeStick

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace CircleThreeStick := point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace CircleThreeStick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CircleThreeStick :=
  (cwStick_connectedSpace (x₀ := point (Circle × ThreeSphere))).toPreconnectedSpace

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace CircleThreeStick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩)

/-- The circle contributes an infinite cyclic factor. -/
theorem infinite : ¬FiniteFundamentalGroupSpace CircleThreeStick :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp
    (cwStick_finiteFundamentalGroup_iff.mp h)).1

/-- The fundamental group is infinite cyclic. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CircleThreeStick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)

/-- The three-sphere has nontrivial third homotopy group. -/
theorem asph : ¬AsphericalSpace CircleThreeStick :=
  fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The product of two topological groups is homogeneous, so the multiplication moves to the
point of attachment. -/
theorem hspace : AdmitsHSpaceStructure CircleThreeStick := by
  have : AdmitsHSpaceStructure (Circle × ThreeSphere) :=
    prod_admitsHSpaceStructure_iff.mpr ⟨circle_hSpace, threeSphere_admitsHSpaceStructure⟩
  exact cwStick_admitsHSpaceStructure

/-- Both factors have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace CircleThreeStick :=
  cwStick_torsionFreeHomology_iff.mpr circleCrossThreeSphere_torsionFreeHomology

/-- The Euler characteristic of the product vanishes. -/
theorem euler : EulerCharacteristicZeroSpace CircleThreeStick :=
  cwStick_eulerCharacteristicZero_iff.mpr circleCrossThreeSphere_eulerCharacteristicZero

/-- A rotation of the circle has no fixed point. -/
theorem fpp : ¬FixedPointProperty CircleThreeStick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    circle_noFpp)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty CircleThreeStick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- No homeomorphism takes the attachment point to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace CircleThreeStick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The punctured product and the open arc each lie in one orbit. -/
theorem orbits : FinitelyManyOrbitsSpace CircleThreeStick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end CircleThreeStick

end TopologyByExample.CWGadgetVariants
