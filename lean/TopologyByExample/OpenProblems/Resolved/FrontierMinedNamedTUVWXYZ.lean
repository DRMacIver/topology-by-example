/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Pi.Irrational
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.ScatteredSobriety
public import TopologyByExample.Theorems.SparseTwin091
public import TopologyByExample.Theorems.StronglyLocallyHomogeneousCdh
public import TopologyByExample.Theorems.UniversalDendriteNonRigid

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedTUVWXYZ`

Consolidated from 18 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5766.lean
section _Consolidated_001

/-!
# TBE-OP-5766: the telophase space has finitely many homeomorphism orbits

We prove `FrontierMined.PartialMatchTelophaseHasFinitelyManyOrbits`: every point of the telophase
space (the unit interval with its right endpoint doubled) lies in the homeomorphism orbit of the
left endpoint `0`, of the midpoint `1 / 2`, or of the first right endpoint. Exchanging the two
copies of the right endpoint is a homeomorphism. For `0 < x < 1`, the power map `t ↦ t ^ a` with
`a = log (1 / 2) / log x` is a homeomorphism of `[0, 1]` fixing `0` and `1` and sending `x` to
`1 / 2`; it induces a homeomorphism of the telophase space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5766

open TopologyByExample TopologyByExample.OpenProblems Set WithOrigins

/-- Exchanging the two right endpoints of the telophase space. -/
private def swapEnds : Telophase ≃ₜ Telophase where
  toFun := Quotient.lift (s := WithOrigins.setoid unitInterval 1 Bool)
    (fun a ↦ mk a.2 (!a.1)) fun _ _ hab ↦ mk_eq_mk_iff.2 ⟨hab.1, fun hp ↦ by rw [hab.2 hp]⟩
  invFun := Quotient.lift (s := WithOrigins.setoid unitInterval 1 Bool)
    (fun a ↦ mk a.2 (!a.1)) fun _ _ hab ↦ mk_eq_mk_iff.2 ⟨hab.1, fun hp ↦ by rw [hab.2 hp]⟩
  left_inv r := by
    obtain ⟨x, i, rfl⟩ := exists_mk r
    change (mk x (!!i) : Telophase) = mk x i
    rw [Bool.not_not]
  right_inv r := by
    obtain ⟨x, i, rfl⟩ := exists_mk r
    change (mk x (!!i) : Telophase) = mk x i
    rw [Bool.not_not]
  continuous_toFun := continuous_iff.2 fun i ↦ continuous_chart (!i)
  continuous_invFun := continuous_iff.2 fun i ↦ continuous_chart (!i)

/-- The power map `t ↦ t ^ a` of `[0, 1]` for `a > 0`. -/
private noncomputable def powMap (a : ℝ) (ha : 0 < a) : unitInterval → unitInterval := fun t ↦
  ⟨(t : ℝ) ^ a, Real.rpow_nonneg t.property.1 a, Real.rpow_le_one t.property.1 t.property.2 ha.le⟩

private theorem continuous_powMap (a : ℝ) (ha : 0 < a) : Continuous (powMap a ha) :=
  (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr ha.le).subtype_mk _

/-- The power map `t ↦ t ^ a` of `[0, 1]` for `a > 0`, as a homeomorphism. -/
private noncomputable def powHomeo (a : ℝ) (ha : 0 < a) : unitInterval ≃ₜ unitInterval where
  toFun := powMap a ha
  invFun := powMap a⁻¹ (inv_pos.2 ha)
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 ha.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 ha.ne')
  continuous_toFun := continuous_powMap a ha
  continuous_invFun := continuous_powMap a⁻¹ (inv_pos.2 ha)

/-- The midpoint of `[0, 1]`. -/
private noncomputable def half : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩

/-- TBE-OP-5766 holds: every point lies in the homeomorphism orbit of `0`, `1 / 2` or the first
right endpoint. -/
theorem proved : FrontierMined.PartialMatchTelophaseHasFinitelyManyOrbits := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.2
    ⟨{mk 0 false, mk half false, origin false}, by simp, fun q ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  by_cases hx1 : x = 1
  · subst hx1
    cases i
    · exact ⟨origin false, by simp, Homeomorph.refl _, rfl⟩
    · exact ⟨origin false, by simp, swapEnds, rfl⟩
  by_cases hx0 : x = 0
  · subst hx0
    exact ⟨mk 0 false, by simp, Homeomorph.refl _, mk_eq_mk_of_ne (by simp) false i⟩
  have hx0' : 0 < (x : ℝ) := lt_of_le_of_ne x.property.1 (fun h ↦ hx0 (Subtype.ext h.symm))
  have hx1' : (x : ℝ) < 1 := lt_of_le_of_ne x.property.2 (fun h ↦ hx1 (Subtype.ext h))
  have hlog : Real.log x < 0 := Real.log_neg hx0' hx1'
  set a := Real.log (1 / 2) / Real.log x with ha_def
  have ha : 0 < a := div_pos_of_neg_of_neg (Real.log_neg (by norm_num) (by norm_num)) hlog
  let e := powHomeo a ha
  have he1 : e 1 = 1 := Subtype.ext (Real.one_rpow a)
  have hex : e x = half := by
    refine Subtype.ext ?_
    change (x : ℝ) ^ a = 1 / 2
    rw [Real.rpow_def_of_pos hx0', ha_def, mul_div_cancel₀ _ hlog.ne,
      Real.exp_log (by norm_num)]
  have hes : e.symm 1 = 1 := by rw [e.symm_apply_eq, he1]
  refine ⟨mk half false, by simp, WithOrigins.congr e.symm hes, ?_⟩
  change (mk (e.symm half) false : Telophase) = mk x i
  rw [← hex, e.symm_apply_apply]
  exact mk_eq_mk_of_ne hx1 false i

end TopologyByExample.OpenProblems.Solutions.TbeOp5766

end
end _Consolidated_001

-- Source: TbeOp5767.lean
section _Consolidated_002

/-!
# TBE-OP-5767: the telophase space has the homeomorphism fixed-point property

We prove `FrontierMined.PartialMatchTelophaseHasHomeomorphismFixedPointProperty`: every
homeomorphism of the telophase space (the unit interval with its right endpoint doubled) has a
fixed point, namely the left endpoint `0`.

The two right endpoints are the only pair of distinct points that cannot be separated by disjoint
neighbourhoods (any other two points have distinct images under the continuous projection to the
unit interval), so a homeomorphism `h` permutes them. Say `h` sends the right endpoint of the
first copy of the interval to the right endpoint of copy `j`. Then `h` maps the first copy of the
interval onto copy `j`, and reading it in coordinates gives a homeomorphism of `[0, 1]` fixing `1`.
Such a homeomorphism is increasing, so it fixes `0`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5767

open TopologyByExample TopologyByExample.OpenProblems Topology Filter Set WithOrigins

/-- Two distinct points of the telophase space that cannot be separated by disjoint
neighbourhoods are right endpoints. -/
private theorem eq_origin_of_neBot {q r : Telophase} (hqr : q ≠ r) (h : (𝓝 q ⊓ 𝓝 r).NeBot) :
    ∃ i, q = origin i := by
  obtain ⟨x, i, rfl⟩ := exists_mk q
  obtain ⟨y, j, rfl⟩ := exists_mk r
  have hxy : x = y := by
    by_contra hne
    have hmap : (map proj (𝓝 (mk x i : Telophase) ⊓ 𝓝 (mk y j))).NeBot := h.map _
    have hle : map proj (𝓝 (mk x i : Telophase) ⊓ 𝓝 (mk y j)) ≤ 𝓝 x ⊓ 𝓝 y :=
      (((continuous_proj.tendsto (mk x i : Telophase)).mono_left
        (inf_le_left (b := 𝓝 (mk y j : Telophase)))).inf
        ((continuous_proj.tendsto (mk y j : Telophase)).mono_left
          (inf_le_right (a := 𝓝 (mk x i : Telophase))))).mono_left (by rw [inf_idem])
    exact hmap.ne (le_bot_iff.1 (hle.trans (disjoint_nhds_nhds.2 hne).le_bot))
  subst hxy
  by_cases hx : x = 1
  · exact ⟨i, by rw [hx]; rfl⟩
  · exact (hqr (mk_eq_mk_of_ne hx i j)).elim

/-- The two right endpoints cannot be separated by disjoint neighbourhoods. -/
private theorem neBot_origin (i j : Bool) :
    (𝓝 (origin i : Telophase) ⊓ 𝓝 (origin j)).NeBot :=
  inf_neBot_iff.2 fun _ hU _ hV ↦ (exists_mk_mem_inter hU hV).elim fun _ h ↦ ⟨_, h.2⟩

/-- A homeomorphism sends right endpoints to right endpoints. -/
private theorem homeomorph_origin (h : Telophase ≃ₜ Telophase) (i : Bool) :
    ∃ j, h (origin i) = origin j := by
  have hne : h (origin i) ≠ h (origin (!i)) :=
    h.injective.ne (origin_injective.ne (by cases i <;> decide))
  refine eq_origin_of_neBot hne ?_
  rw [← h.map_nhds_eq, ← h.map_nhds_eq, ← map_inf h.injective]
  exact (neBot_origin i (!i)).map _

/-- TBE-OP-5767 holds: every homeomorphism of the telophase space fixes the left endpoint. -/
theorem proved : FrontierMined.PartialMatchTelophaseHasHomeomorphismFixedPointProperty := by
  refine ⟨fun h ↦ ⟨mk 0 false, ?_⟩⟩
  obtain ⟨j, hj⟩ := homeomorph_origin h false
  obtain ⟨k, hk⟩ := homeomorph_origin h true
  have hkj : k = !j := by
    have : origin k ≠ (origin j : Telophase) := by
      rw [← hk, ← hj]
      exact h.injective.ne (origin_injective.ne (by decide))
    cases j <;> cases k <;> simp_all
  subst hkj
  -- points of the first copy go to copy `j`
  have hrange : ∀ x : unitInterval, h (mk x false) ∈ range (chart j) := by
    intro x
    rw [range_chart]
    intro l hl
    have hl' : h (mk x false) ≠ h (origin true) := h.injective.ne fun hx ↦ by
      have : (origin true : Telophase) ∈ range (chart false) := ⟨x, hx⟩
      exact absurd (origin_mem_range_chart_iff.1 this) (by decide)
    rw [hk, hl] at hl'
    cases j <;> cases l <;> simp_all
  have hproj : ∀ x, mk (proj (h (mk x false))) j = h (mk x false) := fun x ↦ by
    obtain ⟨y, hy⟩ := hrange x
    rw [← hy]
    rfl
  let g : unitInterval → unitInterval := fun x ↦ proj (h (mk x false))
  have hgc : Continuous g :=
    continuous_proj.comp (h.continuous.comp (continuous_chart false))
  have hgi : Function.Injective g := fun x y hxy ↦ by
    have := congrArg (fun z ↦ (mk z j : Telophase)) hxy
    simp only [g, hproj] at this
    exact chart_injective false (h.injective this)
  have hg1 : g ⊤ = ⊤ := by
    change proj (h (origin false)) = 1
    rw [hj]
    rfl
  have hmono : StrictMono g := hgc.strictMono_of_inj_boundedOrder (by rw [hg1]; exact le_top) hgi
  -- some point of the first copy goes to `mk 0 j`
  obtain ⟨y, hy⟩ : ∃ y, g y = 0 := by
    have hpre : h.symm (mk 0 j) ∈ range (chart false) := by
      rw [range_chart]
      intro l hl
      have : mk 0 j = h (origin l) := by rw [← hl]; simp
      cases l
      · rfl
      · rw [hk] at this
        exact absurd (mk_eq_mk_iff.1 this).1 (by simp)
    obtain ⟨y, hy⟩ := hpre
    refine ⟨y, ?_⟩
    change proj (h (mk y false)) = 0
    rw [show (mk y false : Telophase) = h.symm (mk 0 j) from hy]
    simp
  have hg0 : g 0 = 0 := le_antisymm ((hmono.monotone (bot_le (a := y))).trans_eq hy) bot_le
  rw [← hproj, show proj (h (mk 0 false)) = 0 from hg0]
  exact mk_eq_mk_of_ne (by simp) j false

end TopologyByExample.OpenProblems.Solutions.TbeOp5767

end
end _Consolidated_002

-- Source: TbeOp5768.lean
section _Consolidated_003

/-!
# TBE-OP-5768: the three-sphere is countable dense homogeneous

We prove `FrontierMined.PartialMatchThreeSphereHasCountableDenseHomogeneous`: the three-sphere
`S³` (the unit sphere of the quaternions) is countable dense homogeneous. It is compact metrizable,
hence completely metrizable, and the library proves it strongly locally homogeneous
(`CWManifolds.threeSphere_stronglyLocallyHomogeneous`); strongly locally homogeneous completely
metrizable spaces are countable dense homogeneous (a classical fact, here
`StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous`). Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5768

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5768 holds: the three-sphere is countable dense homogeneous. -/
theorem proved : FrontierMined.PartialMatchThreeSphereHasCountableDenseHomogeneous := by
  have : StronglyLocallyHomogeneousSpace ThreeSphere :=
    CWManifolds.threeSphere_stronglyLocallyHomogeneous
  exact StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5768

end
end _Consolidated_003

-- Source: TbeOp5769.lean
section _Consolidated_004

/-!
# TBE-OP-5769: the 3-sphere has a homeomorphism of infinite order

We prove `¬ FrontierMined.PartialMatchThreeSphereHasTorsionHomeomorphismGroup`. The 3-sphere is
the group of unit quaternions, so left multiplication by the unit quaternion
`g = cos 1 + (sin 1) i` is a homeomorphism. Its `n`-th iterate is left multiplication by
`gⁿ = cos n + (sin n) i`; if it were the identity then `sin n = 0`, so `n = kπ` for an integer
`k ≠ 0`, making `π` rational. So the homeomorphism group is not torsion. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5769

open TopologyByExample TopologyByExample.OpenProblems

/-- The quaternion `cos t + (sin t) i`. -/
noncomputable def rotQuat (t : ℝ) : Quaternion ℝ := ⟨Real.cos t, Real.sin t, 0, 0⟩

lemma rotQuat_mul (s t : ℝ) : rotQuat s * rotQuat t = rotQuat (s + t) := by
  ext <;> simp [rotQuat, Real.cos_add, Real.sin_add] <;> ring

lemma norm_rotQuat (t : ℝ) : ‖rotQuat t‖ = 1 := by
  have h : ‖rotQuat t‖ * ‖rotQuat t‖ = 1 := by
    rw [← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    simp [rotQuat, Real.cos_sq_add_sin_sq]
  nlinarith [norm_nonneg (rotQuat t), sq_nonneg (‖rotQuat t‖ - 1)]

/-- The unit quaternion `cos 1 + (sin 1) i`, as a point of the 3-sphere. -/
noncomputable def rotPoint : ThreeSphere := ⟨rotQuat 1, by simp [norm_rotQuat]⟩

lemma coe_rotPoint_pow (n : ℕ) : ((rotPoint ^ n : ThreeSphere) : Quaternion ℝ) = rotQuat n := by
  induction n with
  | zero => ext <;> simp [rotQuat]
  | succ n ih =>
    rw [pow_succ, Metric.unitSphere.coe_mul, ih]
    change rotQuat n * rotQuat 1 = _
    rw [rotQuat_mul]; push_cast; rfl

/-- TBE-OP-5769 fails: left multiplication by the unit quaternion `cos 1 + (sin 1) i` is a
homeomorphism of the 3-sphere with no positive iterate equal to the identity. -/
theorem disproved : ¬ FrontierMined.PartialMatchThreeSphereHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hid⟩ := h (Homeomorph.mulLeft rotPoint)
  have key : ∀ m : ℕ, ((Homeomorph.mulLeft rotPoint : ThreeSphere ≃ₜ ThreeSphere) :
      ThreeSphere → ThreeSphere)^[m] 1 = rotPoint ^ m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', ih]; simp [pow_succ']
  have h1 := congrArg (fun x : ThreeSphere ↦ (x : Quaternion ℝ).imI) (congrFun hid 1)
  simp only [key, coe_rotPoint_pow, id] at h1
  have hs : Real.sin n = 0 := by simpa [rotQuat] using h1
  obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hs
  have hk0 : (k : ℝ) ≠ 0 := by
    rintro h0; rw [h0, zero_mul] at hk; exact_mod_cast hn.ne (by exact_mod_cast hk)
  refine irrational_pi ⟨(n : ℚ) / k, ?_⟩
  push_cast
  field_simp
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp5769

end
end _Consolidated_004

-- Source: TbeOp5774.lean
section _Consolidated_005

/-!
# Dimension and connectivity of the chain of topologist's sine curves

Remove the joints and a countable dispersion set from every block. Any connected set
that remains lies in the interior of one block and hence has at most one point. Local
compactness and second countability give σ-compactness, so the existence of this
dispersion set bounds the covering dimension by one.

The foot of the first sine curve is approached by an open graph branch lying in a different
path component. This distinguishes their homeomorphism orbits.

The negative path-connectedness result is due to the existing chain construction.
This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions
open Spaces.TopologistsSineCurveChain

/-- The chain admits a countable dispersion set. -/
public theorem TbeOp5774.proved :
    FrontierMined.PartialMatchTopologistsSineCurveChainHasHasCountableDispersionSet :=
  hasCountableDispersionSet

/-- The chain has covering dimension at most one. -/
public theorem TbeOp5772.proved :
    FrontierMined.PartialMatchTopologistsSineCurveChainHasDimAtMostOne := by
  have : HasCountableDispersionSet Space := hasCountableDispersionSet
  exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- The dimension bound implies finite dimensionality. -/
public theorem TbeOp5773.proved :
    FrontierMined.PartialMatchTopologistsSineCurveChainHasFiniteDimensional :=
  ⟨1, TbeOp5772.proved.out⟩

/-- Projection to a single block obstructs path connectedness. -/
public theorem TbeOp5776.disproved :
    ¬ FrontierMined.PartialMatchTopologistsSineCurveChainHasPathConnected :=
  not_pathPreconnectedSpace

/-- No contraction can join the two path components of a block under projection. -/
public theorem TbeOp5771.disproved :
    ¬ FrontierMined.PartialMatchTopologistsSineCurveChainHasContractible := by
  intro h
  have : ContractibleSpace Space := h
  exact not_pathPreconnectedSpace PolishSpaces.contractible_pathPreconnected

private theorem chain_not_openOrbits :
    ¬OpenOrbitsSpace Spaces.TopologistsSineCurveChain.Space := by
  obtain ⟨p, hp⟩ := Spaces.TopologistsSineCurveChain.exists_nonopen_orbit
  exact fun h ↦ hp (h.out p)

/-- The chain has a nonopen orbit, so it is not homogeneous. -/
public theorem TbeOp5775.disproved :
    ¬FrontierMined.PartialMatchTopologistsSineCurveChainHasHomogeneous := by
  intro h
  have : HomogeneousSpace Spaces.TopologistsSineCurveChain.Space := h
  exact chain_not_openOrbits HomeoGroups.homogeneous_openOrbits

/-- Bihomogeneity would imply homogeneity of the chain. -/
public theorem TbeOp5770.disproved :
    ¬FrontierMined.PartialMatchTopologistsSineCurveChainHasBihomogeneous := by
  intro h
  have : BihomogeneousSpace Spaces.TopologistsSineCurveChain.Space := h
  exact TbeOp5775.disproved PolishSpaces.bihomogeneous_homogeneous

/-- Strong local homogeneity would make every orbit open. -/
public theorem TbeOp5777.disproved :
    ¬FrontierMined.PartialMatchTopologistsSineCurveChainHasStronglyLocallyHomogeneous := by
  intro h
  have : StronglyLocallyHomogeneousSpace Spaces.TopologistsSineCurveChain.Space := h
  exact chain_not_openOrbits HomeoGroups.slh_openOrbits

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_005

-- Source: TbeOp5778.lean
section _Consolidated_006

/-!
# TBE-OP-5778: the torus is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchTorusHasStrongly2Homogeneous`: the torus `Circle × Circle` is
strongly 2-homogeneous, that is, any ordered pair of distinct points can be carried to any other
by a homeomorphism.

The torus is strongly locally homogeneous (a homogeneous finite-dimensional CW complex), connected,
Hausdorff, and stays connected after removing a point. In such a space the homeomorphisms supported
in a connected open set act transitively on it, so one first moves the first point into place and
then moves the second point by a homeomorphism supported in the complement of the first
(`Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous`). A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5778

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.CWComplexes
  TopologyByExample.CWManifolds

/-- TBE-OP-5778 holds: the torus `Circle × Circle` is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchTorusHasStrongly2Homogeneous := by
  have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
  have : PathConnectedSpace Circle :=
    pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
  have : CWComplexSpace (Circle × Circle) := torus_cwComplexSpace
  have : FiniteDimensionalSpace (Circle × Circle) := cw_compact_finiteDimensional
  have : HomogeneousSpace (Circle × Circle) := topologicalGroup_homogeneous (Circle × Circle)
  have : StronglyLocallyHomogeneousSpace (Circle × Circle) :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  exact Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous
    torus_compl_singleton_isPreconnected

end TopologyByExample.OpenProblems.Solutions.TbeOp5778

end
end _Consolidated_006

-- Source: TbeOp5779.lean
section _Consolidated_007

/-!
# TBE-OP-5779: the sum of two closed intervals has a fixed-point-free homeomorphism

We prove that the disjoint sum of two copies of the unit interval does not have the
homeomorphism fixed-point property: the homeomorphism exchanging the two summands moves every
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5779

open TopologyByExample TopologyByExample.OpenProblems


/-- TBE-OP-5779 fails: exchanging the two summands of `unitInterval ⊕ unitInterval` is a
homeomorphism without fixed points. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchTwoClosedIntervalsHasHomeomorphismFixedPointProperty := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm unitInterval unitInterval)
  cases x <;> simp at hx

end TopologyByExample.OpenProblems.Solutions.TbeOp5779

end
end _Consolidated_007

-- Source: TbeOp5780.lean
section _Consolidated_008

/-!
# TBE-OP-5780: the lattice with two limit points is not core-compact

We prove `¬ FrontierMined.PartialMatchTwoLimitLatticeHasCoreCompact`. Let `U` be the basic
neighbourhood of the column limit made of that limit and all lattice points. An open set `V`
containing the column limit contains a whole column `N`. Cover `U` by the basic neighbourhood of
the column limit made of the columns after `N`, together with the singletons of all lattice points:
every finite subfamily misses some point of column `N`, so `V` is not way below `U`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5780

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TwoLimitLattice

/-- TBE-OP-5780: the lattice with two limit points is not core-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchTwoLimitLatticeHasCoreCompact := by
  intro h
  obtain ⟨V, hV, hlimV, hVU, hway⟩ :=
    h.exists_wayBelowOpen _ (TwoLimitLattice.isOpen_limNhd false 0) (lim false) rfl
  obtain ⟨N, hN⟩ := hV false hlimV
  let f : ℕ → Set TwoLimitLattice := fun n ↦ {pt N n}
  let 𝒰 : Set (Set TwoLimitLattice) :=
    insert (limNhd false (N + 1)) (range fun p : ℕ × ℕ ↦ ({pt p.1 p.2} : Set TwoLimitLattice))
  have hopen : ∀ W ∈ 𝒰, IsOpen W := by
    rintro W (rfl | ⟨p, rfl⟩)
    · exact isOpen_limNhd false (N + 1)
    · exact isOpen_singleton_pt p.1 p.2
  have hcover : limNhd false 0 ⊆ ⋃₀ 𝒰 := by
    rintro (⟨m, n⟩ | i) hx
    · exact ⟨{pt m n}, Or.inr ⟨(m, n), rfl⟩, rfl⟩
    · exact ⟨limNhd false (N + 1), Or.inl rfl, hx⟩
  obtain ⟨ℱ, hℱ𝒰, hℱ, hVℱ⟩ := hway 𝒰 hopen hcover
  have hmem : ∀ n, f n ∈ ℱ := by
    intro n
    obtain ⟨W, hWℱ, hW⟩ := hVℱ (hN N n le_rfl)
    rcases hℱ𝒰 hWℱ with rfl | ⟨⟨a, b⟩, rfl⟩
    · exact absurd (show N + 1 ≤ N from hW) (Nat.not_succ_le_self N)
    · obtain ⟨rfl, rfl⟩ := pt.inj (Set.mem_singleton_iff.1 hW).symm
      exact hWℱ
  have hinj : Function.Injective f := fun a b hab ↦
    (pt.inj (Set.singleton_eq_singleton_iff.1 hab)).2
  have hfin : (Set.univ : Set ℕ).Finite :=
    (hℱ.preimage hinj.injOn).subset fun n _ ↦ hmem n
  exact Set.infinite_univ hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5780

end
end _Consolidated_008

-- Source: TbeOp5782.lean
section _Consolidated_009

/-!
# TBE-OP-5782: the lattice with two limit points is sober

We prove `FrontierMined.PartialMatchTwoLimitLatticeHasSober`. The lattice with two limit points
is $T_1$ and scattered. In a $T_1$ space an irreducible set with two points is dense in itself (an
open set meeting it at `x` meets the open set `{x}ᶜ` inside it as well), so in a scattered $T_1$
space every irreducible closed set is a single point, the closure of itself. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5782

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5782: the lattice with two limit points is sober. -/
theorem proved : FrontierMined.PartialMatchTwoLimitLatticeHasSober :=
  haveI := TwoLimitLattice.scatteredSpace
  Sweep29BSober.soberSpace_of_scatteredSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5782

end
end _Consolidated_009

-- Source: TbeOp5783.lean
section _Consolidated_010

/-!
# TBE-OP-5783: the lattice with two limit points is well-filtered

We prove `FrontierMined.PartialMatchTwoLimitLatticeHasWellFiltered`. The lattice with two limit
points is a scattered $T_1$ space, hence sober (an irreducible set with two points in a $T_1$ space
is dense in itself), and every sober space is well-filtered. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5783

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5783: the lattice with two limit points is well-filtered. -/
theorem proved : FrontierMined.PartialMatchTwoLimitLatticeHasWellFiltered :=
  haveI := TwoLimitLattice.scatteredSpace
  haveI : SoberSpace TwoLimitLattice := Sweep29BSober.soberSpace_of_scatteredSpace
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5783

end
end _Consolidated_010

-- Source: TbeOp5786.lean
section _Consolidated_011

/-!
# TBE-OP-5786: the Tychonoff cube of weight $2^{\mathfrak c}$ is locally path connected

We prove `FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected`. The cube
`[0, 1]^{2^𝔠}` is a product of copies of the unit interval, each of which is path connected and
locally path connected (it is a convex subset of `ℝ`). A product of path connected, locally path
connected spaces is locally path connected: a basic open box restricts only finitely many
coordinates, and the path components of the restricted factors give a path connected box inside
it. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5786

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5786 holds: the Tychonoff cube `[0, 1]^{2^𝔠}` is locally path connected. -/
theorem proved : FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected := by
  unfold FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  exact Pi.locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5786

end
end _Consolidated_011

-- Source: TbeOp5789.lean
section _Consolidated_012

/-!
# TBE-OP-5789: van Douwen's anti-Hausdorff Fréchet space is not sober

We prove `¬ FrontierMined.PartialMatchVanDouwenSpaceHasSober`. Van Douwen's space is an infinite
$T_1$ space in which any two nonempty open sets meet. The whole space is then an irreducible closed
set, and it is not the closure of a point, since points are closed and the space has more than one
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5789

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5789: van Douwen's anti-Hausdorff Fréchet space is not sober. -/
theorem disproved : ¬ FrontierMined.PartialMatchVanDouwenSpaceHasSober :=
  Sweep29BSober.not_soberSpace_of_preirreducibleSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5789

end
end _Consolidated_012

-- Source: TbeOp5790.lean
section _Consolidated_013

/-!
# Refutation of `TBE-OP-5790` (`PartialMatchWazewskiUniversalDendriteHasRigid`)

Ważewski's universal dendrite (`UniversalDendriteConstruction.Space`) is not rigid: for any two
branch points `a, b ∈ retainedPorts`, there is a self-homeomorphism sending `a` to `b`.

## References

* T. Ważewski, *Sur les courbes de Jordan ne renfermant aucune courbe simple fermée de Jordan*,
  Ann. Soc. Polon. Math. 2 (1923), 49–170.
* J. J. Charatonik, *Monotone mappings of universal dendrites*, Topology Appl. 38 (1991),
  163–187.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5790

/-- **Refutation of `TBE-OP-5790` (`PartialMatchWazewskiUniversalDendriteHasRigid`).**
Ważewski's universal dendrite is not rigid. -/
theorem not_partialMatchWazewskiUniversalDendriteHasRigid :
    ¬ PartialMatchWazewskiUniversalDendriteHasRigid :=
  TopologyByExample.UniversalDendriteConstruction.not_rigidSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5790

end
end _Consolidated_013

-- Source: TbeOp5763.lean
section _Consolidated_014

/-!
# TBE-OP-5763: the tadpole has uncountably many autohomeomorphisms

The statement asks whether the tadpole (a circle with a closed interval attached at one point) has
a countable homeomorphism group. It does not. Each homeomorphism of `[0, 1]` fixing `0`
reparametrizes the stem and, extended by the identity on the loop, is an autohomeomorphism; the
piecewise-linear homeomorphisms sending `1/2` to `r`, for `r ∈ (0, 1)`, give uncountably many
distinct ones. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5763

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5763 fails: the tadpole does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchTadpoleHasCountableHomeomorphismGroup :=
  tadpole_not_countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5763

end
end _Consolidated_014

-- Source: TbeOp5765.lean
section _Consolidated_015

/-!
# TBE-OP-5765: the tadpole has a homeomorphism of infinite order

The statement asks whether every autohomeomorphism of the tadpole (a circle with a closed interval
attached at one point) has finite order. It does not. Reparametrize the stem by the
piecewise-linear homeomorphism of `[0, 1]` that fixes `0` and `1` and halves `[0, 1/2]`, and fix
the loop. Its `n`-th iterate sends the midpoint of the stem to the point at parameter
`1 / 2 ^ (n + 1)`, so no positive iterate is the identity. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5765

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5765 fails: the tadpole does not have a torsion homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchTadpoleHasTorsionHomeomorphismGroup :=
  tadpole_not_torsionHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5765

end
end _Consolidated_015

-- Source: TbeOp5787.lean
section _Consolidated_016

/-!
# TBE-OP-5787: the uncountable bouquet of circles is not Lindelöf

We prove `¬ FrontierMined.PartialMatchUncountableBouquetHasLindelof`. The uncountable bouquet is
the wedge of `ω₁` circles with the weak topology, in which a set is closed when its trace on every
petal is closed. Every set of midpoints of petals meets each petal in at most one point, so it is
closed. The midpoints thus form an uncountable closed discrete set, which cannot exist in a
Lindelöf space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5787

open Set Filter Topology
open scoped unitInterval
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  Bouquet

/-- Every set of midpoints of the petals of a bouquet of circles is closed. -/
theorem isClosed_of_subset_range_midpoint {ι : Type*} {t : Set (Bouquet ι)}
    (ht : t ⊆ range Bouquet.midpoint) : IsClosed t := by
  refine (isClosed_iff t).2 fun i ↦ Set.Subsingleton.isClosed ?_
  have key : ∀ u : I, petal i u ∈ t → u.val = 1 / 2 := by
    intro u hu
    obtain ⟨j, hj⟩ := ht hu
    by_cases hu0 : 0 < u.val ∧ u.val < 1
    · rw [petal_of_mem_Ioo i hu0.1 hu0.2, Bouquet.midpoint] at hj
      simp only [pt.injEq, Subtype.mk.injEq] at hj
      exact hj.2.symm
    · rw [petal_of_not_mem_Ioo i hu0, Bouquet.midpoint] at hj
      exact absurd hj (by simp)
  intro a ha b hb
  exact Subtype.ext ((key a ha).trans (key b hb).symm)

/-- Distinct petals have distinct midpoints. -/
theorem midpoint_injective {ι : Type*} : Function.Injective (Bouquet.midpoint : ι → Bouquet ι) := by
  intro a b h
  simp only [Bouquet.midpoint, pt.injEq] at h
  exact h.1

/-- TBE-OP-5787: the uncountable bouquet of circles is not Lindelöf. -/
theorem disproved : ¬ FrontierMined.PartialMatchUncountableBouquetHasLindelof :=
  fun h ↦ not_countable_univ (by
    simpa using (@Sweep29BDiscrete.countable_of_forall_isClosed _ _ h _ fun _ ht ↦
      isClosed_of_subset_range_midpoint ht).preimage (midpoint_injective (ι := OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5787

end
end _Consolidated_016

-- Source: TbeOp5764.lean
section _Consolidated_017

/-!
# TBE-OP-5764: the tadpole has a countable dispersion set

We prove `FrontierMined.PartialMatchTadpoleHasHasCountableDispersionSet`.
Take the function equal to `min t (1 - t)` at parameter `t` along the loop and to `t` along the
stem (and `0` at the branch point); it is continuous and takes each value at most three times.
A continuous real function with countable fibres on a completely regular Hausdorff space makes
the preimage of the rationals a countable dispersion set: a connected set avoiding it is mapped
onto a connected set of irrationals, a single point, so it lies in one countable fibre and is a
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5764

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5764 holds: the tadpole has a countable dispersion set. -/
theorem proved : FrontierMined.PartialMatchTadpoleHasHasCountableDispersionSet := by
  have := Tadpole.compactSpace
  exact Sweep29CDispersion.hasCountableDispersionSet_of_countable_fibers
    Sweep29CDispersion.continuous_tadpoleHeight Sweep29CDispersion.tadpoleHeight_fiber

end TopologyByExample.OpenProblems.Solutions.TbeOp5764

end
end _Consolidated_017

-- Source: TbeOp5781.lean
section _Consolidated_018

/-!
# TBE-OP-5781: the lattice with two limit points is not locally compact

We prove `¬ FrontierMined.PartialMatchTwoLimitLatticeHasLocallyCompact`. A locally compact space
is core-compact, and the lattice with two limit points is not core-compact (TBE-OP-5780): an open
set containing the column limit contains a whole column, which cannot be covered by finitely many
members of the cover of the neighbourhood of that limit by the later columns and the singletons of
lattice points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5781

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5781: the lattice with two limit points is not locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchTwoLimitLatticeHasLocallyCompact :=
  fun h ↦ TbeOp5780.disproved (@coreCompactSpace_of_locallyCompactSpace _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5781

end
end _Consolidated_018
