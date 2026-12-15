/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.Solutions.TbeOp5568
import TopologyByExample.OpenProblems.Solutions.TbeOp5569
import TopologyByExample.OpenProblems.Solutions.TbeOp5590
import TopologyByExample.OpenProblems.Solutions.TbeOp5591
import TopologyByExample.OpenProblems.Solutions.TbeOp5631
import TopologyByExample.OpenProblems.Solutions.TbeOp5650
import TopologyByExample.OpenProblems.Solutions.TbeOp5689
import TopologyByExample.OpenProblems.Solutions.TbeOp5702
import TopologyByExample.OpenProblems.Solutions.TbeOp5708
import TopologyByExample.OpenProblems.Solutions.TbeOp5716
import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import TopologyByExample.Theorems.TriageBatch7Theorems

/-!
# Homogeneity and homeomorphism group examples

We combine facts about specific spaces from earlier solutions with product
transfer theorems. The cofinite factor obstructs Hausdorffness, and the discrete
factor obstructs connectedness and the homeomorphism fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OrbitReuse

open HomeoGroups PolishSpaces FrontierMined

private theorem disconnected (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    ¬PreconnectedSpace (ℕ × Y) := by
  intro h
  have : PreconnectedSpace ℕ := preconnectedSpace_of_prod_left (Y := Y)
  exact not_subsingleton ℕ subsingleton_of_preconnected_totallyDisconnected

private theorem noFixed (Y : Type) [TopologicalSpace Y] :
    ¬HomeomorphismFixedPointProperty (ℕ × Y) := by
  intro h
  have : HomeomorphismFixedPointProperty ℕ := (prod_hfpp_reflects (X := ℕ) (Y := Y)).1
  exact not_subsingleton ℕ discrete_hfpp_subsingleton

private theorem notHausdorff (X : Type) [TopologicalSpace X] [Nonempty X] :
    ¬T2Space (X × CofiniteTopology ℕ) :=
  fun h ↦ CofiniteNat.not_t2Space (t2Space_prod_iff.mp h).2

private theorem cofiniteProd : BihomogeneousSpace (ℕ × CofiniteTopology ℕ) := by
  have : StronglyTwoHomogeneousSpace ℕ := discrete_stronglyTwoHomogeneous
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℕ := stronglyTwoHomogeneous_bihomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  exact prod_bihomogeneous

private theorem notTwo : ¬StronglyTwoHomogeneousSpace (ℕ × CofiniteTopology ℕ) := by
  intro h
  have := stronglyTwoHomogeneous_not_connected_totallySeparated (disconnected (CofiniteTopology ℕ))
  exact notHausdorff ℕ inferInstance

private theorem longNotMetric : ¬MetrizableSpace LongLine := by
  intro h
  let := pseudoMetrizableSpaceUniformity LongLine
  have := pseudoMetrizableSpaceUniformity_countably_generated LongLine
  exact LongLine.not_compactSpace (compactSpace_iff_seqCompactSpace.mpr inferInstance)

private theorem rayNotTwo : ¬StronglyTwoHomogeneousSpace OpenLongRay :=
  fun _ ↦ SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay
    stronglyTwoHomogeneous_bihomogeneous

private theorem fewOrbits : FinitelyManyOrbitsSpace (ℕ × Prop) := by
  have : StronglyTwoHomogeneousSpace ℕ := discrete_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℕ := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace ℕ := bihomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace ℕ := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace Prop := finite_finitelyManyOrbits
  exact prod_finitelyManyOrbits

private theorem cubeFixed : HomeomorphismFixedPointProperty (ℕ → unitInterval) := by
  have := fixedPointProperty_hilbertCube
  exact fixedPointProperty_hfpp

public section

/-- TBE-OP-5026. A countable sum of cofinite spaces. -/
theorem op5026 :
    HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℕ t0_admitsGroup_t2,
    cofiniteProd, notTwo, inferInstance⟩

/-- TBE-OP-5028. The open long ray is strongly locally homogeneous and nonmetrizable. -/
theorem op5028 :
    HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable := by
  exact ⟨OpenLongRay, inferInstance,
    fun _ ↦ OpenLongRay.not_paracompactSpace paracompactSpace_of_pseudoMetrizableSpace,
    TbeOp5689.proved, inferInstance, inferInstance⟩

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- TBE-OP-5030. The compact example with discontinuous inversion has a nonopen orbit. -/
theorem op5030 :
    HomeomorphismGroupsRowMUA3x017NotCompactOpenHomeoGroupAndNotStronglyLocalHC95CF8 := by
  exact ⟨Point, inferInstance, inversion_fails, fun _ ↦ TbeOp5569.disproved slh_openOrbits,
    inferInstance, inferInstance⟩

/-- TBE-OP-5041. A disconnected bihomogeneous space with no compatible group. -/
theorem op5041 :
    HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℕ t0_admitsGroup_t2,
    cofiniteProd, disconnected _, inferInstance⟩

/-- TBE-OP-5044. A non-Hausdorff product separates two homogeneity conditions. -/
theorem op5044 :
    HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E := by
  exact ⟨ℕ × CofiniteTopology ℕ, inferInstance, cofiniteProd,
    fun _ ↦ notHausdorff ℕ inferInstance, notTwo, inferInstance⟩

/-- TBE-OP-5045. The long line is strongly 2-homogeneous and nonmetrizable. -/
theorem op5045 :
    HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable := by
  exact ⟨LongLine, inferInstance, longNotMetric, TbeOp5650.proved, inferInstance, inferInstance⟩

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- TBE-OP-5056. Homeomorphisms fix the apex of the compact example. -/
theorem op5056 :
    HomeomorphismGroupsRowMUA3x043NotCompactOpenHomeoGroupAndHomeomorphismFixHAC9257 := by
  exact ⟨Point, inferInstance, inversion_fails, TbeOp5568.proved, inferInstance, inferInstance⟩

/-- TBE-OP-5058. Countably many copies of a convergent sequence. -/
theorem op5058 :
    HomeomorphismGroupsRowMUA3x045NotCompactOpenHomeoGroupAndNotOpenOrbitsAndHC30900 := by
  exact ⟨ℕ × OnePoint ℕ, inferInstance, SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup,
    noFixed _, TbeOp5591.disproved, inferInstance⟩

/-- TBE-OP-5077. Apply the compact-open criterion to the open long ray. -/
theorem op5077 :
    HomeomorphismGroupsRowMUA4x064CompactOpenHomeoGroupAndNotStrongly2HomogenHE19E47 := by
  have := OpenLongRay.locallyInjectivelyPathConnectedSpace
  exact ⟨OpenLongRay, inferInstance, locallyCompact_locallyConnected_t2_compactOpenHomeoGroup,
    inferInstance, rayNotTwo, TbeOp5689.proved, inferInstance⟩

/-- TBE-OP-5083. The Hilbert cube has uncountably many homeomorphisms. -/
theorem op5083 :
    HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 := by
  refine ⟨ℕ → unitInterval, inferInstance, ?_, cubeFixed, TbeOp5631.proved, inferInstance⟩
  intro h
  have : StronglyTwoHomogeneousSpace (ℕ → unitInterval) := TbeOp5631.proved
  have : BihomogeneousSpace (ℕ → unitInterval) := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace (ℕ → unitInterval) := bihomogeneous_homogeneous
  have : Finite (ℕ → unitInterval) := compact_t2_homogeneous_countableHomeo_finite
  exact not_finite (ℕ → unitInterval)

/-- TBE-OP-5085. A supported homeomorphism missing a whole horizontal
section cannot change any real coordinate, by constancy on cofinite fibres. -/
theorem op5085 :
    HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 := by
  have : StronglyTwoHomogeneousSpace ℝ := real_stronglyTwoHomogeneous
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace ℝ := stronglyTwoHomogeneous_bihomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  refine ⟨ℝ × CofiniteTopology ℕ, inferInstance, fun _ ↦ notHausdorff ℝ t0_admitsGroup_t2,
    prod_bihomogeneous, ?_, inferInstance⟩
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne (CofiniteTopology ℕ)
  obtain ⟨U, ho, hu, hs, ht⟩ := h.out (0, a) (Prod.snd ⁻¹' {b}ᶜ)
    (isClosed_singleton.isOpen_compl.preimage continuous_snd) hab
  have he : (fun x : ℝ ↦ (x, a)) ⁻¹' U = {0} := by
    ext x
    constructor
    · intro hx
      obtain ⟨e, he, hf⟩ := ht (x, a) hx (0, a) hu
      have hb := hf (x, b) (fun hxb ↦ hs hxb rfl)
      have eq := CofiniteNat.eq_of_continuous
        (f := fun y ↦ (e (x, y)).1)
        (continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))) b a
      rw [he, hb] at eq
      exact eq
    · rintro rfl
      exact hu
  have ho' := ho.preimage (show Continuous (fun x : ℝ ↦ (x, a)) from
    continuous_id.prodMk continuous_const)
  rw [he] at ho'
  have hc : IsClopen ({0} : Set ℝ) := ⟨isClosed_singleton, ho'⟩
  have h1 : (1 : ℝ) ∈ ({0} : Set ℝ) := hc.eq_univ (Set.singleton_nonempty _) ▸ trivial
  exact one_ne_zero h1

/-- TBE-OP-5086. The open long ray is not strongly 2-homogeneous. -/
theorem op5086 :
    HomeomorphismGroupsRowMUA4x073NotStrongly2HomogeneousAndStronglyLocallyHoH4CA8ED := by
  exact ⟨OpenLongRay, inferInstance, inferInstance, rayNotTwo, TbeOp5689.proved,
    inferInstance, inferInstance⟩

/-- TBE-OP-5093. Countably many copies of the Sierpiński space have finitely many orbits. -/
theorem op5093 :
    HomeomorphismGroupsRowMUA4x080FinitelyManyOrbitsAndNotOpenOrbitsAndNotHomH33B117 := by
  exact ⟨ℕ × Prop, inferInstance, disconnected _, fewOrbits, noFixed _,
    TbeOp5590.disproved, inferInstance⟩

/-- TBE-OP-5100. First countability rules out a compatible group on the long line. -/
theorem op5100 :
    HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 := by
  have := LongLine.locallyInjectivelyPathConnectedSpace
  exact ⟨LongLine, inferInstance, fun _ ↦ longNotMetric firstCountable_t0_admitsGroup_metrizable,
    LongLine.not_compactSpace, locallyCompact_locallyConnected_t2_compactOpenHomeoGroup,
    TbeOp5650.proved, inferInstance⟩

/-- TBE-OP-5101. The real direct sum witnesses failure of the compact-open condition. -/
theorem op5101 :
    HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable := by
  exact ⟨RealDirectSum, inferInstance, RealDirectSum.not_compactOpenHomeoGroup,
    TbeOp5708.disproved, inferInstance, inferInstance⟩

/-- TBE-OP-5108. The nonopen orbit in the sum precludes strong local homogeneity. -/
theorem op5108 :
    HomeomorphismGroupsRowMUA4x095FinitelyManyOrbitsAndNotHomeomorphismFixedPHA08CB4 := by
  exact ⟨ℕ × Prop, inferInstance, disconnected _, fewOrbits, noFixed _,
    fun _ ↦ TbeOp5590.disproved slh_openOrbits, inferInstance⟩

/-- TBE-OP-5113. Use the countable power of the real line. -/
theorem op5113 :
    HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 := by
  exact ⟨ℕ → ℝ, inferInstance, realPower_not_compactOpenHomeoGroup, inferInstance, inferInstance,
    inferInstance, TbeOp5716.disproved⟩

open Spaces.RationalAffinePlaneCoLineSpace in
/-- TBE-OP-5117. The rational affine plane with the co-line topology. -/
theorem op5117 :
    HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B := by
  have := t1Space
  exact ⟨Space, inferInstance, stronglyTwoHomogeneousSpace,
    not_stronglyLocallyHomogeneousSpace, inferInstance, TbeOp5702.disproved⟩

/-- TBE-OP-5118. The Hilbert cube has a nonabelian homeomorphism group. -/
theorem op5118 :
    HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 := by
  refine ⟨ℕ → unitInterval, inferInstance, ?_, cubeFixed, TbeOp5631.proved, inferInstance⟩
  intro h
  have : StronglyTwoHomogeneousSpace (ℕ → unitInterval) := TbeOp5631.proved
  have : DiscreteTopology (ℕ → unitInterval) := stronglyTwoHomogeneous_abelian_t0_discrete
  have := cubeFixed
  exact not_subsingleton (ℕ → unitInterval) discrete_hfpp_subsingleton

end

end TopologyByExample.OpenProblems.Solutions.OrbitReuse
