/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.HighDimDispersionPartition
import all TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.Polish.Bundle12
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle02
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle05`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ErdosFamily
section _Consolidated_001

/-!
# Erdős stars with a Polish space of labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.ErdosFamily

open ClosedSetMetricCollapse
open CompleteErdosInfinity

/-- Two copies of the label space index the branches. -/
public abbrev Z (X : Type) := X × Bool

/-- The complete metric used on the Boolean factor. -/
@[expose, instance_reducible] public noncomputable def boolMetric : MetricSpace Bool :=
  completelyMetrizableMetric Bool

attribute [local instance high] boolMetric

noncomputable local instance (priority := high) : UniformSpace Bool :=
  boolMetric.toUniformSpace

local instance : CompleteSpace Bool := complete_completelyMetrizableMetric _

variable {X : Type} [MetricSpace X]

/-- The whole fibre over infinity. -/
@[expose] public noncomputable def locus (X : Type) : Set (CompleteErdosInfinity × Z X) :=
  Prod.fst ⁻¹' {point}

/-- The Erdős star, with all points at infinity joined in one tip. -/
@[expose] public noncomputable def Space (X : Type) [MetricSpace X] : Type :=
  ClosedSetMetricCollapse.Space (locus X)

public noncomputable instance : MetricSpace (Space X) :=
  inferInstanceAs (MetricSpace (ClosedSetMetricCollapse.Space (locus X)))

variable [Nonempty X]

private theorem locus_nonempty (X : Type) [Nonempty X] : (locus X).Nonempty :=
  ⟨(point, Classical.arbitrary X, false), rfl⟩

private theorem locus_closed (X : Type) [MetricSpace X] : IsClosed (locus X) :=
  isClosed_singleton.preimage continuous_fst

/-- The common tip of the branches. -/
public noncomputable def tip (X : Type) [MetricSpace X] [Nonempty X] : Space X :=
  apex (locus X) (locus_nonempty X)

/-- A copy of the pointed extension of complete Erdős space. -/
@[expose] public noncomputable def branch (z : Z X) (x : CompleteErdosInfinity) : Space X :=
  mk (locus X) (x, z)

omit [Nonempty X] in
/-- Every branch map is continuous. -/
public theorem continuous_branch (z : Z X) : Continuous (branch z) :=
  (continuous_mk (locus X)).comp (continuous_id.prodMk continuous_const)

/-- The point at infinity on every branch maps to the tip. -/
@[simp] public theorem branch_point (z : Z X) : branch z point = tip X :=
  (mk_eq_apex_iff (locus X) (locus_closed X) (locus_nonempty X) _).mpr rfl

omit [Nonempty X] in
/-- The branches cover the star. -/
public theorem exists_branch (y : Space X) : ∃ z x, branch z x = y := by
  obtain ⟨⟨x, z⟩, h⟩ := surjective_mk (locus X) y
  exact ⟨z, x, h⟩

public instance : PreconnectedSpace (Space X) := by
  apply preconnectedSpace_of_transversal (locus X) (locus_closed X) (locus_nonempty X)
  rintro V hv ⟨⟨x, z⟩, hx⟩
  have hc : Continuous (fun t : CompleteErdosInfinity ↦ (t, z)) :=
    continuous_id.prodMk continuous_const
  have he := (hv.preimage hc).eq_univ ⟨x, hx⟩
  exact ⟨(point, z), (show point ∈ (fun t ↦ (t, z)) ⁻¹' V by rw [he]; trivial), rfl⟩

/-- Away from the tip the star is totally disconnected. -/
public theorem isTotallyDisconnected_compl_tip [TotallyDisconnectedSpace X] :
    IsTotallyDisconnected ({tip X}ᶜ : Set (Space X)) := by
  let A := ({point}ᶜ : Set CompleteErdosInfinity)
  have : TotallyDisconnectedSpace A :=
    totallyDisconnectedSpace_subtype_iff.mpr isTotallyDisconnected_compl_point
  let f : ((locus X)ᶜ : Set (CompleteErdosInfinity × Z X)) → A × Z X :=
    fun p ↦ (⟨p.val.1, p.property⟩, p.val.2)
  have hf : Continuous f :=
    (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
  have hi : Function.Injective f := fun _ _ h ↦
    Subtype.ext (Prod.ext (congrArg (fun t : A × Z X ↦ t.1.val) h)
      (congrArg (fun t : A × Z X ↦ t.2) h))
  let e := punctureHomeomorph (locus X) (locus_closed X) (locus_nonempty X)
  apply totallyDisconnectedSpace_subtype_iff.mp
  constructor
  exact isTotallyDisconnected_of_image (hf.comp e.symm.continuous).continuousOn
    (hi.comp e.symm.injective) (isTotallyDisconnected_of_totallyDisconnectedSpace _)

/-- The common tip is a dispersion point. -/
public theorem hasDispersionPoint [TotallyDisconnectedSpace X] : HasDispersionPoint (Space X) :=
  ⟨⟨tip X, isTotallyDisconnected_compl_tip⟩⟩

/-- The collapsed metric is complete and separable. -/
public theorem polishSpace_space [SecondCountableTopology X] [CompleteSpace X] :
    PolishSpace (Space X) :=
  polishSpace (locus X) (locus_nonempty X)

/-- The star is separable. -/
public theorem separableSpace [SecondCountableTopology X] [CompleteSpace X] :
    SeparableSpace (Space X) := by
  have := polishSpace_space (X := X)
  infer_instance

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace [SecondCountableTopology X] [CompleteSpace X] :
    IsCompletelyMetrizableSpace (Space X) := by
  have := polishSpace_space (X := X)
  infer_instance

/-- A slice away from the tip contains a closed copy of the dimension obstruction. -/
public theorem closed_label [CompleteSpace X] :
    IsClosedEmbedding (fun z : X ↦ branch (z, false) (ofErdos 0)) := by
  have h : Isometry (fun z : X ↦ ((z, false) : Z X)) := by
    rw [isometry_iff_dist_eq]
    intro z w
    simp [Prod.dist_eq]
  have hs : IsClosedEmbedding (fun z : Z X ↦ branch z (ofErdos 0)) :=
    Spaces.HighDimDispersionPolishSpace.closed_slice
      (isClosed_singleton (x := point)) (singleton_nonempty _) (ofErdos_ne_point 0)
      (locus_nonempty X)
  exact hs.comp h.isUniformEmbedding.isClosedEmbedding

private theorem distance_locus (x : CompleteErdosInfinity) (z : Z X) :
    infDist (x, z) (locus X) = dist x point := by
  apply le_antisymm
  · simpa [Prod.dist_eq] using
      (infDist_le_dist_of_mem (x := (x, z)) (show (point, z) ∈ (locus X) from rfl))
  apply (le_infDist (locus_nonempty X)).mpr
  rintro ⟨y, w⟩ hy
  change y = point at hy
  subst y
  exact le_max_left _ _

private def flip (z : Z X) : Z X := (z.1, !z.2)

private theorem flip_dist (z w : Z X) (x y : CompleteErdosInfinity) :
    dist (branch (flip z) x) (branch (flip w) y) = dist (branch z x) (branch w y) := by
  have he : dist (flip z) (flip w) = dist z w := by
    have h (a b : Bool) : dist (!a) (!b) = dist a b := by
      cases a <;> cases b <;> simp [dist_comm]
    simp only [flip, Prod.dist_eq, h]
  change dist (mk (locus X) (x, flip z)) (mk (locus X) (y, flip w)) =
    dist (mk (locus X) (x, z)) (mk (locus X) (y, w))
  rw [dist_mk, dist_mk, distance_locus, distance_locus, distance_locus, distance_locus]
  exact congrArg (fun d ↦ min (max (dist x y) d) (dist x point + dist y point)) he

/-- Interchanging the two copies of the index space gives a nonidentity isometry. -/
public theorem not_rigid : ¬ RigidSpace (Space X) := by
  classical
  choose z x hx using exists_branch (X := X)
  let f (u : Space X) := branch (flip (z u)) (x u)
  have hf (w : Z X) (a : CompleteErdosInfinity) :
      f (branch w a) = branch (flip w) a := by
    unfold f
    rw [← dist_eq_zero, flip_dist, hx, dist_self]
  have hinv : Function.Involutive f := by
    intro u
    obtain ⟨w, a, rfl⟩ := exists_branch u
    simp [hf, flip]
  have hc : Isometry f := isometry_iff_dist_eq.mpr fun u v ↦ by
    unfold f
    rw [flip_dist, hx, hx]
  let g : Space X ≃ₜ (Space X) := ⟨⟨f, f, hinv, hinv⟩, hc.continuous, hc.continuous⟩
  intro h
  let r := Classical.arbitrary X
  have he : f (branch (r, false) (ofErdos 0)) = branch (r, false) (ofErdos 0) :=
    congrArg (fun e : Space X ≃ₜ (Space X) ↦ e (branch (r, false) (ofErdos 0))) (RigidSpace.out g)
  rw [hf] at he
  have hi := mk_injective_on_compl (locus X) (locus_closed X) (locus_nonempty X)
    (x₁ := (ofErdos 0, flip (r, false))) (x₂ := (ofErdos 0, r, false))
    (ofErdos_ne_point 0) (ofErdos_ne_point 0) he
  exact (by decide : true ≠ false) (congrArg (fun t : CompleteErdosInfinity × Z X ↦ t.2.2) hi)

/-- Maps moving the tip are constant on every branch. -/
public theorem fixedPointProperty [TotallyDisconnectedSpace X] : FixedPointProperty (Space X) :=
  CompleteErdosInfinity.fixed_of_branches isTotallyDisconnected_compl_tip branch
    continuous_branch branch_point exists_branch

end TopologyByExample.ErdosFamily

end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerLiphamProfile
section _Consolidated_002

/-!
# Lipham-space profile facts for Miller's biconnected set

Under the continuum hypothesis, the fixed countable dense seed of Miller's
planar biconnected set is a countable dispersion set: any nondegenerate
connected subset is dense by wide connectedness, hence meets the trace of any
stage separating curve, and every point of Miller's set on that curve lies in
the countable seed.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MillerBiconnectedSet

open MillerPlane MillerCH

/-- Under CH, the fixed countable seed of Miller's construction is a countable dispersion set
of `MillerBiconnectedSet`. -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet MillerBiconnectedSet := by
  change HasCountableDispersionSet millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  let enumSep := (exists_separator_enumeration hCH).choose
  let enumTrace := (exists_trace_enumeration hCH).choose
  let M : Set carrier := millerSetOf enumSep enumTrace
  change HasCountableDispersionSet M
  let D : Set M := (Subtype.val : M → carrier) ⁻¹' seed
  have hD_cnt : D.Countable := seed_countable.preimage Subtype.val_injective
  refine ⟨D, hD_cnt, ?_⟩
  intro C hCsub hCconn
  by_contra hnot
  have hwide : WidelyConnectedSpace M :=
    widelyConnectedSpace_constructedSet hCH
  have hCdense : Dense C := hwide.dense_of_preconnected C hCconn hnot
  let a : OmegaOne := ⊥
  let S : Set M := (Subtype.val : M → carrier) ⁻¹'
    ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages enumSep enumTrace a).curve.curve)
  have hS_sep : MillerTheory.SeparatingSet S :=
    (stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype
      (dense_millerSetOf enumSep enumTrace)
  obtain ⟨z, hzS, hzC⟩ := hS_sep.inter_nonempty hCconn hCdense
  have hz_trace : z.val ∈ (enumTrace a).val :=
    mem_trace_of_mem_curve enumSep enumTrace a z.property hzS
  have hz_seed : z ∈ D := (enumTrace a).property.1 hz_trace
  exact hCsub hzC hz_seed

end TopologyByExample.MillerBiconnectedSet

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PowerDimensions
section _Consolidated_003

/-!
# Closed arcs and dimension of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open PolishSpaces

/-- A closed arc yields a closed Hilbert cube in the countable power. -/
theorem countablePower_dimensions_of_closedArc {f : unitInterval → X} (hf : IsClosedEmbedding f) :
    ¬FiniteDimensionalSpace (ℕ → X) ∧ ¬CountableDimensionalSpace (ℕ → X) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  have h := IsClosedEmbedding.piMap fun _ : ℕ ↦ hf
  refine ⟨fun _ ↦ not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding h), fun _ ↦ ?_,
    fun _ ↦ not_weaklyInfiniteDimensionalSpace_hilbertCube
      (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding h)⟩
  have : CountableDimensionalSpace (ℕ → unitInterval) :=
    countableDimensionalSpace_of_isEmbedding h.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- A nonconstant path in a Hausdorff space forces all three obstructions. -/
theorem countablePower_dimensions_of_not_totallyPathDisconnected [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) :
    ¬FiniteDimensionalSpace (ℕ → X) ∧ ¬CountableDimensionalSpace (ℕ → X) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  by_contra he
  apply h
  constructor
  rintro x y ⟨p⟩
  by_contra hxy
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective p hxy
  exact he (countablePower_dimensions_of_closedArc (r.continuous.isClosedEmbedding hr))

open WithOrigins

/-- Every line with at least one origin contains a closed arc avoiding all origins. -/
theorem LineWithOrigins.countablePower_dimensions {I : Type*} [Nonempty I] :
    ¬FiniteDimensionalSpace (ℕ → LineWithOrigins I) ∧
      ¬CountableDimensionalSpace (ℕ → LineWithOrigins I) ∧
      ¬WeaklyInfiniteDimensionalSpace (ℕ → LineWithOrigins I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  let g : unitInterval → ℝ := fun x ↦ x.val + 1
  have hg : IsClosedEmbedding g := (show Continuous g by unfold g; fun_prop).isClosedEmbedding
    (fun x y he ↦ Subtype.ext (add_right_cancel he))
  let f : unitInterval → LineWithOrigins I := chart i ∘ g
  have hr : range f = proj ⁻¹' range g := by
    ext y
    obtain ⟨x, j, rfl⟩ := exists_mk y
    rw [mem_preimage, proj_mk]
    constructor
    · rintro ⟨z, hz⟩
      exact ⟨z, (mk_eq_mk_iff.mp hz).1⟩
    · rintro ⟨z, rfl⟩
      exact ⟨z, mk_eq_mk_of_ne (ne_of_gt (add_pos_of_nonneg_of_pos z.property.1 one_pos)) i j⟩
  exact countablePower_dimensions_of_closedArc (f := f)
    ⟨(isOpenEmbedding_chart i).isEmbedding.comp hg.isEmbedding,
      hr.symm ▸ hg.isClosed_range.preimage continuous_proj⟩

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.RealLineIllustrations
section _Consolidated_004

/-!
# Exact statements for the real-line illustrations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookIllustrations

/-- Infinite accumulation without condensation in the reciprocal-interval union. -/
theorem reciprocal_accumulation :
    AccPt (0 : ℝ) (𝓟 ReciprocalSubsets.intervalUnion) ∧
    (∀ U ∈ 𝓝 (0 : ℝ), (U ∩ ReciprocalSubsets.intervalUnion).Infinite) ∧
    ∃ U ∈ 𝓝 (0 : ℝ), (U ∩ ReciprocalSubsets.intervalUnion).Countable :=
  ⟨BookReciprocals.accPt_intervalUnion, fun _ h ↦ BookReciprocals.infinite_intervalUnion_in_nhds h,
    BookReciprocals.countable_intervalUnion_in_some_nhds⟩

/-- The reciprocal sequence is Cauchy without a cluster point in its own subspace. -/
theorem reciprocal_sequence :
    CauchySeq BookReciprocals.sequence ∧
    (∀ x, ¬MapClusterPt x atTop BookReciprocals.sequence) ∧
    ¬CompleteSpace ReciprocalSubsets.reciprocalSet :=
  ⟨BookReciprocals.cauchySeq_sequence, BookReciprocals.not_mapClusterPt_sequence,
    BookReciprocals.not_completeSpace_reciprocal⟩

/-- A continuous bijection between a discrete set and the convergent sequence. -/
theorem harmonic_bijection :
    Function.Bijective BookConvergentSequence.enumeration ∧
    Continuous BookConvergentSequence.enumeration ∧ IsEmpty (ℕ ≃ₜ FortSpaces.harmonicSet) :=
  ⟨BookConvergentSequence.enumeration_bijective, BookConvergentSequence.continuous_enumeration,
    BookConvergentSequence.not_homeomorphic⟩

/-- The specific even-reciprocal witness to failure of extremal disconnectedness. -/
theorem even_reciprocals :
    IsOpen (range BookConvergentSequence.evenPoint) ∧
    closure (range BookConvergentSequence.evenPoint) =
      insert BookConvergentSequence.zeroPoint (range BookConvergentSequence.evenPoint) ∧
    ¬IsOpen (closure (range BookConvergentSequence.evenPoint)) :=
  ⟨BookConvergentSequence.isOpen_range_evenPoint, BookConvergentSequence.closure_evenPoint,
    BookConvergentSequence.not_isOpen_closure_evenPoint⟩

/-- The alternating enumeration has zero as a cluster point but not as a limit. -/
theorem alternating_sequence :
    range BookReciprocals.alternating = AlternatingReciprocals.subset ∧
    AccPt (0 : ℝ) (𝓟 (range BookReciprocals.alternating)) ∧
    (∀ U ∈ 𝓝 (0 : ℝ), (U ∩ range BookReciprocals.alternating).Infinite) ∧
    MapClusterPt (0 : ℝ) atTop BookReciprocals.alternating ∧
    ¬Tendsto BookReciprocals.alternating atTop (𝓝 (0 : ℝ)) :=
  ⟨BookReciprocals.range_alternating, BookReciprocals.accPt_alternating_range,
    fun _ h ↦ BookReciprocals.infinite_alternating_in_nhds h,
    BookReciprocals.alternating_cluster_zero,
    BookReciprocals.alternating_not_tendsto_zero⟩

/-- The shrinking intervals and the failure of interior to preserve countable intersections. -/
theorem shrinking_intervals :
    (∀ n, Nonempty (BookIntervals.shrinking n ≃ₜ ℝ)) ∧
    (⋂ n, BookIntervals.shrinking n) = {1} ∧
    interior (⋂ n, BookIntervals.shrinking n) = ∅ ∧
    (⋂ n, interior (BookIntervals.shrinking n)) = {1} :=
  ⟨fun n ↦ ⟨BookIntervals.shrinkingHomeomorph n⟩, BookIntervals.iInter_shrinking,
    BookIntervals.interior_iInter_shrinking, BookIntervals.iInter_interior_shrinking⟩

/-- A union of two regular open intervals need not be regular open. -/
theorem regular_open_union :
    interior (closure BookIntervals.leftOpen) = BookIntervals.leftOpen ∧
    interior (closure BookIntervals.rightOpen) = BookIntervals.rightOpen ∧
    PuncturedInterval.subset ≠ interior (closure PuncturedInterval.subset) :=
  ⟨BookIntervals.component_interiors_closures.1, BookIntervals.component_interiors_closures.2,
    BookIntervals.punctured_ne_interior_closure⟩

/-- Regular closed intervals and their intersection and interior-of-union comparisons. -/
theorem adjoining_closed_intervals :
    closure (interior (Icc (0 : ℝ) (1 / 2))) = Icc 0 (1 / 2) ∧
    closure (interior (Icc (1 / 2 : ℝ) 1)) = Icc (1 / 2) 1 ∧
    Icc (0 : ℝ) (1 / 2) ∩ Icc (1 / 2) 1 = {1 / 2} ∧
    closure (interior ({1 / 2} : Set ℝ)) ≠ {1 / 2} ∧
    interior (Icc (0 : ℝ) (1 / 2)) ∪ interior (Icc (1 / 2) 1) = PuncturedInterval.subset ∧
    interior (Icc (0 : ℝ) (1 / 2) ∪ Icc (1 / 2) 1) = Ioo 0 1 :=
  ⟨BookIntervals.component_closures_interiors.1, BookIntervals.component_closures_interiors.2,
    BookIntervals.closed_intersection, BookIntervals.singleton_not_regularClosed,
    BookIntervals.interiors_union, BookIntervals.interior_union⟩

/-- Mutual embeddings do not imply homeomorphism, even for two real intervals. -/
theorem mutual_interval_embeddings :
    IsEmbedding BookEmbeddings.openToClosed ∧ IsEmbedding BookEmbeddings.closedToOpen ∧
    range (fun x ↦ (BookEmbeddings.closedToOpen x).val) = Icc (1 / 4 : ℝ) (3 / 4) ∧
    IsEmpty (Ioo (0 : ℝ) 1 ≃ₜ Icc (0 : ℝ) 1) :=
  ⟨BookEmbeddings.isEmbedding_openToClosed, BookEmbeddings.isEmbedding_closedToOpen,
    BookEmbeddings.range_closedToOpen_val, BookEmbeddings.not_homeomorphic_intervals⟩

/-- An ordinary complete and a reciprocal incomplete metric with the same discrete topology. -/
theorem reciprocal_metric :
    (∀ n m, BookReciprocals.reciprocalMetric.dist n m =
      |(n : ℝ) - m| / (((n : ℝ) + 1) * ((m : ℝ) + 1))) ∧
    BookReciprocals.reciprocalMetric.toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace ℕ) ∧
    ¬@CompleteSpace ℕ BookReciprocals.reciprocalMetric.toUniformSpace ∧ CompleteSpace ℕ ∧
    @CauchySeq ℕ ℕ BookReciprocals.reciprocalMetric.toUniformSpace inferInstance (fun n ↦ n) :=
  ⟨BookReciprocals.reciprocalMetric_dist, BookReciprocals.reciprocalMetric_topology,
    BookReciprocals.reciprocalMetric_not_complete, BookReciprocals.ordinaryMetric_complete,
    BookReciprocals.reciprocalMetric_cauchy⟩

/-- The closure of a capped open ball differs from the corresponding closed ball. -/
theorem capped_balls :
    @Metric.ball ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1 = Ioo (-1) 1 ∧
    closure (@Metric.ball ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1) =
      Icc (-1) 1 ∧
    @Metric.closedBall ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1 = univ :=
  ⟨BoundedMetrics.real_capped_unit_ball, BoundedMetrics.real_closure_capped_unit_ball,
    BoundedMetrics.real_capped_unit_closedBall⟩

/-- The exact topology and distances of every fractional iteration. -/
theorem iterated_metrics (X : Type*) [MetricSpace X] (n : ℕ) :
    (BoundedMetrics.iteratedMetric X n).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) ∧
    (∀ x y : X, (BoundedMetrics.iteratedMetric X n).dist x y =
      dist x y / (1 + (n : ℝ) * dist x y)) ∧
    ∀ x y : X, (BoundedMetrics.iteratedMetric X (n + 1)).dist x y < 1 :=
  ⟨BoundedMetrics.iteratedMetric_topology X n, BoundedMetrics.iteratedMetric_dist X n,
    BoundedMetrics.iteratedMetric_dist_lt_one X n⟩

/-- The compressed real metric's explicit Cauchy sequence and distance comparison. -/
theorem compressed_sequence :
    (∀ x y : ℝ, CompressedRealMetric.metric.dist x y ≤ dist x y) ∧
    @CauchySeq ℝ ℕ CompressedRealMetric.metric.toUniformSpace inferInstance
      (fun n ↦ (n : ℝ)) ∧
    ∀ x : ℝ, ¬MapClusterPt x atTop (fun n : ℕ ↦ (n : ℝ)) :=
  ⟨CompressedRealMetric.metric_dist_le, CompressedRealMetric.metric_cauchy_nat,
    CompressedRealMetric.metric_nat_not_mapClusterPt⟩

end TopologyByExample.BookIllustrations

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.UniformConeProduct
section _Consolidated_005

/-!
# The uniform cone as a continuous image of a cylinder

Collapsing the zero-height face is continuous for the uniform cone topology.
With a nonempty base it is surjective, giving pseudocompactness from the compact
factor theorem without identifying the topology with a quotient topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Collapse the cylinder's zero-height face to the apex. -/
def collapse (p : X × unitInterval) : UniformCone X := radial p.1 p.2

/-- Cylinder collapse is continuous even when the base is not compact. -/
theorem continuous_collapse : Continuous (collapse : X × unitInterval → UniformCone X) := by
  have hpositive : ContinuousOn (collapse : X × unitInterval → UniformCone X)
      {p | 0 < p.2.val} := by
    rw [continuousOn_iff_continuous_domRestrict]
    have hx : Continuous (fun p : {p : X × unitInterval | 0 < p.2.val} ↦ p.val.1) :=
      continuous_fst.comp continuous_subtypeVal
    have ht : Continuous (fun p : {p : X × unitInterval | 0 < p.2.val} ↦
        (⟨p.val.2.val, p.property, p.val.2.property.2⟩ : ConeHeight)) :=
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
    convert continuous_of.comp (hx.prodMk ht) using 1
    · funext p
      exact dite_eq_left p.property
  rw [continuous_iff_continuousAt]
  intro p
  have hheight : Continuous (fun p : X × unitInterval ↦ p.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  by_cases hp : 0 < p.2.val
  · exact (hpositive p hp).continuousAt ((isOpen_lt continuous_const hheight).mem_nhds hp)
  · have ht : p.2 = 0 := Subtype.ext (le_antisymm (not_lt.mp hp) p.2.property.1)
    have hc : collapse p = apex := by simp only [collapse, ht, radial_zero]
    rw [continuousAt_def, hc]
    intro U hU
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
    apply mem_of_superset ((isOpen_lt hheight continuous_const).mem_nhds
      (show p.2.val < ε by rw [ht]; exact hε))
    intro q hq
    apply hstrip
    simpa only [mem_ofPred_eq, collapse, height_radial] using hq

omit [TopologicalSpace X] in
/-- Every point of a cone over a nonempty space is represented in the cylinder. -/
theorem surjective_collapse [Nonempty X] :
    Function.Surjective (collapse : X × unitInterval → UniformCone X) := by
  intro z
  cases z with
  | none => exact ⟨(Classical.arbitrary X, 0), radial_zero _⟩
  | some p =>
    refine ⟨(p.1, ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩), ?_⟩
    simp only [collapse, radial, dite_eq_left p.2.property.1]
    rfl

/-- Pseudocompactness passes from a nonempty base to its uniform-height cone. -/
theorem pseudocompactSpace [Nonempty X] [PseudocompactSpace X] :
    PseudocompactSpace (UniformCone X) := by
  let : PseudocompactSpace (X × unitInterval) := PseudocompactSpace.prod_of_compactSpace
  exact PseudocompactSpace.of_surjective continuous_collapse surjective_collapse

end TopologyByExample.UniformCone

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.UniformConeTransfers
section _Consolidated_006

/-!
# Additional transfer theorems for the uniform-height cone

This file collects separation, local-connectedness, arc-connectedness, and
closed-base reflection transfers for `TopologyByExample.UniformCone`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-! ### Closed-base reflection transfers -/

/-- T₀ passes from the uniform-height cone to its base. -/
theorem t0Space_of [T0Space (UniformCone X)] : T0Space X :=
  isEmbedding_base.t0Space

/-- T₁ passes from the uniform-height cone to its base. -/
theorem t1Space_of [T1Space (UniformCone X)] : T1Space X :=
  isEmbedding_base.t1Space

/-- Hausdorffness passes from the uniform-height cone to its base. -/
theorem t2Space_of [T2Space (UniformCone X)] : T2Space X :=
  isEmbedding_base.t2Space

/-- The Urysohn property passes from the uniform-height cone to its base. -/
theorem t25Space_of [T25Space (UniformCone X)] : T25Space X :=
  isEmbedding_base.t25Space

/-- Functional Hausdorffness passes from the uniform-height cone to its base. -/
theorem functionallyHausdorffSpace_of [FunctionallyHausdorffSpace (UniformCone X)] :
    FunctionallyHausdorffSpace X :=
  FunctionallyHausdorffSpace.of_injective_continuous isEmbedding_base.injective continuous_base

/-- Regularity passes from the uniform-height cone to its base. -/
theorem regularSpace_of [RegularSpace (UniformCone X)] : RegularSpace X :=
  isEmbedding_base.isInducing.regularSpace

/-- Complete regularity passes from the uniform-height cone to its base. -/
theorem completelyRegularSpace_of [CompletelyRegularSpace (UniformCone X)] :
    CompletelyRegularSpace X :=
  isEmbedding_base.isInducing.completelyRegularSpace

/-- Normality passes from the uniform-height cone to its closed base. -/
theorem normalSpace_of [NormalSpace (UniformCone X)] : NormalSpace X :=
  isClosedEmbedding_base.normalSpace

/-- Complete normality passes from the uniform-height cone to its base. -/
theorem completelyNormalSpace_of [CompletelyNormalSpace (UniformCone X)] :
    CompletelyNormalSpace X :=
  isEmbedding_base.isInducing.completelyNormalSpace

/-- Perfect normality passes from the uniform-height cone to its base. -/
theorem perfectlyNormalSpace_of [PerfectlyNormalSpace (UniformCone X)] :
    PerfectlyNormalSpace X :=
  isEmbedding_base.isInducing.perfectlyNormalSpace

/-- Countable metacompactness passes from the uniform-height cone to its closed base. -/
theorem countablyMetacompactSpace_of [CountablyMetacompactSpace (UniformCone X)] :
    CountablyMetacompactSpace X :=
  isClosedEmbedding_base.countablyMetacompactSpace

/-! ### Forward separation transfers -/

/-- The uniform-height cone preserves T₀. -/
theorem t0Space [T0Space X] : T0Space (UniformCone X) := by
  refine ⟨fun z w hzw ↦ ?_⟩
  have hh : height z = height w := (hzw.map continuous_height).eq
  cases z with
  | none =>
    cases w with
    | none => rfl
    | some q => exact False.elim (ne_of_lt q.2.property.1 hh)
  | some p =>
    cases w with
    | none => exact False.elim (ne_of_gt p.2.property.1 hh)
    | some q =>
      have hinsep : Inseparable p q := by
        rw [inseparable_iff_forall_isOpen]
        intro U hU
        have h := hzw.mem_open_iff (isOpen_image_of hU)
        change of p ∈ of '' U ↔ of q ∈ of '' U at h
        simpa only [of_injective.mem_set_image] using h
      exact congrArg of hinsep.eq

/-- The uniform-height cone preserves T₁. -/
theorem t1Space [T1Space X] : T1Space (UniformCone X) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | none => exact isClosed_singleton_apex
  | some p =>
    have hcl : IsClosed ({p} : Set (X × ConeHeight)) := isClosed_singleton
    have hbd : ∀ q ∈ ({p} : Set (X × ConeHeight)), p.2.val ≤ q.2.val := by
      rintro q rfl; exact le_rfl
    change IsClosed ({of p} : Set (UniformCone X))
    simpa only [image_singleton] using isClosed_image_of hcl p.2.property.1 hbd

/-- Extend a cylinder function that is constantly `1` below height `ε` by `1` at the apex. -/
private def extendOne (f : X × ConeHeight → unitInterval) : UniformCone X → unitInterval
  | none => 1
  | some p => f p

private theorem continuous_extendOne {f : X × ConeHeight → unitInterval} (hf : Continuous f)
    {ε : ℝ} (hε : 0 < ε) (he : ∀ p : X × ConeHeight, p.2.val < ε → f p = 1) :
    Continuous (extendOne f) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨hU.preimage hf, fun ha ↦ ⟨ε, hε, fun p hp ↦ ?_⟩⟩
  change f p ∈ U
  rw [he p hp]
  exact ha

/-- The uniform-height cone preserves complete regularity. -/
theorem completelyRegularSpace [CompletelyRegularSpace X] :
    CompletelyRegularSpace (UniformCone X) := by
  rw [completelyRegularSpace_iff_isOpen]
  intro z U hU hz
  cases z with
  | none =>
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset (hU.mem_nhds hz)
    let g : ℝ → unitInterval := fun t ↦
      ⟨max 0 (min 1 (t / ε)), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
    have hg : Continuous g :=
      (continuous_const.max (continuous_const.min (continuous_id.div_const ε))).subtype_mk _
    refine ⟨g ∘ height, hg.comp continuous_height, ?_, ?_⟩
    · apply Subtype.ext
      change max (0 : ℝ) (min 1 (0 / ε)) = 0
      simp
    · intro w hwU
      have hge : ε ≤ height w := le_of_not_gt fun h ↦ hwU (hεU h)
      apply Subtype.ext
      change max (0 : ℝ) (min 1 (height w / ε)) = 1
      have h1 : 1 ≤ height w / ε := (one_le_div hε).mpr hge
      rw [min_eq_left h1, max_eq_right zero_le_one]
  | some p =>
    obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen
      p (of ⁻¹' U) ((isOpen_iff U).mp hU).1 hz
    let a : ℝ := p.2.val / 2
    have ha : 0 < a := half_pos p.2.property.1
    have hap : a < p.2.val := half_lt_self p.2.property.1
    let g : ℝ → unitInterval := fun t ↦
      ⟨max 0 (min 1 ((p.2.val - t) / (p.2.val - a))), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
    have hg : Continuous g :=
      (continuous_const.max (continuous_const.min
        ((continuous_const.sub continuous_id).div_const (p.2.val - a)))).subtype_mk _
    have hg0 : g p.2.val = 0 := by
      apply Subtype.ext
      change max (0 : ℝ) (min 1 ((p.2.val - p.2.val) / (p.2.val - a))) = 0
      simp
    have hg1 : ∀ t : ℝ, t ≤ a → g t = 1 := by
      intro t ht
      apply Subtype.ext
      change max (0 : ℝ) (min 1 ((p.2.val - t) / (p.2.val - a))) = 1
      have hpos : 0 < p.2.val - a := sub_pos.mpr hap
      have h1 : 1 ≤ (p.2.val - t) / (p.2.val - a) := (one_le_div hpos).mpr (by linarith)
      rw [min_eq_left h1, max_eq_right zero_le_one]
    let F : X × ConeHeight → unitInterval := fun q ↦ max (f q) (g q.2.val)
    have hF : Continuous F := hf.max (hg.comp (continuous_subtypeVal.comp continuous_snd))
    have hF1 : ∀ q : X × ConeHeight, q.2.val < a → F q = 1 := by
      intro q hq
      change max (f q) (g q.2.val) = 1
      rw [hg1 q.2.val hq.le]
      exact max_eq_right (unitInterval.le_one _)
    refine ⟨extendOne F, continuous_extendOne hF ha hF1, ?_, ?_⟩
    · change max (f p) (g p.2.val) = 0
      rw [hf0, hg0, max_self]
    · intro w hwU
      cases w with
      | none => rfl
      | some q =>
        change max (f q) (g q.2.val) = 1
        rw [hf1 hwU]
        exact max_eq_left (unitInterval.le_one _)

/-- The uniform-height cone preserves the Urysohn property. -/
theorem t25Space [T25Space X] : T25Space (UniformCone X) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun z w hzw ↦ ?_
  have sep_apex : ∀ p : X × ConeHeight,
      ∃ U ∈ 𝓝 (apex : UniformCone X), ∃ V ∈ 𝓝 (of p),
        Disjoint (closure U) (closure V) := by
    intro p
    let a := p.2.val / 3
    let b := 2 * p.2.val / 3
    have ha : 0 < a := by dsimp [a]; linarith [p.2.property.1]
    have hab : a < b := by dsimp [a, b]; linarith [p.2.property.1]
    have hbp : b < p.2.val := by dsimp [b]; linarith [p.2.property.1]
    refine ⟨{u | height u < a},
      (isOpen_lt continuous_height continuous_const).mem_nhds ha,
      {u | b < height u},
      (isOpen_lt continuous_const continuous_height).mem_nhds hbp, ?_⟩
    have hclU : closure {u : UniformCone X | height u < a} ⊆ {u | height u ≤ a} :=
      closure_minimal (fun u (hu : height u < a) ↦ le_of_lt hu)
        (isClosed_le continuous_height continuous_const)
    have hclV : closure {u : UniformCone X | b < height u} ⊆ {u | b ≤ height u} :=
      closure_minimal (fun u (hu : b < height u) ↦ le_of_lt hu)
        (isClosed_le continuous_const continuous_height)
    exact disjoint_left.mpr fun u hu hv ↦ by
      have h1 : height u ≤ a := hclU hu
      have h2 : b ≤ height u := hclV hv
      exact not_lt.mpr (h2.trans h1) hab
  cases z with
  | none =>
    cases w with
    | none => exact False.elim (hzw rfl)
    | some q => exact sep_apex q
  | some p =>
    cases w with
    | none =>
      obtain ⟨U, hU, V, hV, hd⟩ := sep_apex p
      exact ⟨V, hV, U, hU, hd.symm⟩
    | some q =>
      have hpq : p ≠ q := fun h ↦ hzw (congrArg of h)
      obtain ⟨U, hU, V, hV, hd⟩ := exists_nhds_disjoint_closure hpq
      let δ := min p.2.val q.2.val / 2
      have hδ : 0 < δ := half_pos (lt_min p.2.property.1 q.2.property.1)
      have hc : Continuous (fun r : X × ConeHeight ↦ r.2.val) :=
        continuous_subtypeVal.comp continuous_snd
      let U' := U ∩ {r : X × ConeHeight | δ < r.2.val}
      let V' := V ∩ {r : X × ConeHeight | δ < r.2.val}
      have hU' : U' ∈ 𝓝 p := inter_mem hU
        ((isOpen_lt continuous_const hc).mem_nhds
          (by dsimp [δ]; linarith [min_le_left p.2.val q.2.val, p.2.property.1]))
      have hV' : V' ∈ 𝓝 q := inter_mem hV
        ((isOpen_lt continuous_const hc).mem_nhds
          (by dsimp [δ]; linarith [min_le_right p.2.val q.2.val, q.2.property.1]))
      let KU := closure U ∩ {r : X × ConeHeight | δ ≤ r.2.val}
      let KV := closure V ∩ {r : X × ConeHeight | δ ≤ r.2.val}
      have hKU_cl : IsClosed (of '' KU) :=
        isClosed_image_of (isClosed_closure.inter (isClosed_le continuous_const hc)) hδ
          (fun _ h ↦ h.2)
      have hKV_cl : IsClosed (of '' KV) :=
        isClosed_image_of (isClosed_closure.inter (isClosed_le continuous_const hc)) hδ
          (fun _ h ↦ h.2)
      have hU'_sub : of '' U' ⊆ of '' KU :=
        image_mono fun r hr ↦ ⟨subset_closure hr.1, le_of_lt (show δ < r.2.val from hr.2)⟩
      have hV'_sub : of '' V' ⊆ of '' KV :=
        image_mono fun r hr ↦ ⟨subset_closure hr.1, le_of_lt (show δ < r.2.val from hr.2)⟩
      refine ⟨of '' U', isOpenEmbedding_of.isOpenMap.image_mem_nhds hU',
        of '' V', isOpenEmbedding_of.isOpenMap.image_mem_nhds hV', ?_⟩
      refine Disjoint.mono (closure_minimal hU'_sub hKU_cl) (closure_minimal hV'_sub hKV_cl) ?_
      rw [disjoint_left]
      rintro _ ⟨r, hr, rfl⟩ ⟨s, hs, hsr⟩
      have hrs : r = s := of_injective hsr.symm
      subst hrs
      exact disjoint_left.mp hd hr.1 hs.1

/-- The uniform-height cone preserves functional Hausdorffness. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (UniformCone X) := by
  rw [functionallyHausdorffSpace_iff_real]
  intro z w hzw
  by_cases hh : height z = height w
  · cases z with
    | none =>
      cases w with
      | none => exact False.elim (hzw rfl)
      | some q => exact False.elim (ne_of_lt q.2.property.1 hh)
    | some p =>
      cases w with
      | none => exact False.elim (ne_of_gt p.2.property.1 hh)
      | some q =>
        have hpx : p.1 ≠ q.1 := fun h ↦ hzw (congrArg of (Prod.ext h (Subtype.ext hh)))
        obtain ⟨φ, hφp, hφq⟩ := FunctionallyHausdorffSpace.exists_continuousMap p.1 q.1 hpx
        let a : ℝ := p.2.val / 2
        have ha : 0 < a := half_pos p.2.property.1
        have hap : a < p.2.val := half_lt_self p.2.property.1
        let g : ℝ → unitInterval := fun t ↦
          ⟨max 0 (min 1 ((p.2.val - t) / (p.2.val - a))), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩
        have hg : Continuous g :=
          (continuous_const.max (continuous_const.min
            ((continuous_const.sub continuous_id).div_const (p.2.val - a)))).subtype_mk _
        have hg0 : g p.2.val = 0 := by
          apply Subtype.ext
          change max (0 : ℝ) (min 1 ((p.2.val - p.2.val) / (p.2.val - a))) = 0
          simp
        have hg1 : ∀ t : ℝ, t ≤ a → g t = 1 := by
          intro t ht
          apply Subtype.ext
          change max (0 : ℝ) (min 1 ((p.2.val - t) / (p.2.val - a))) = 1
          have hpos : 0 < p.2.val - a := sub_pos.mpr hap
          have h1 : 1 ≤ (p.2.val - t) / (p.2.val - a) := (one_le_div hpos).mpr (by linarith)
          rw [min_eq_left h1, max_eq_right zero_le_one]
        let F : X × ConeHeight → unitInterval := fun r ↦ max (φ r.1) (g r.2.val)
        have hF : Continuous F := (φ.continuous.comp continuous_fst).max
          (hg.comp (continuous_subtypeVal.comp continuous_snd))
        have hF1 : ∀ r : X × ConeHeight, r.2.val < a → F r = 1 := by
          intro r hr
          change max (φ r.1) (g r.2.val) = 1
          rw [hg1 r.2.val hr.le]
          exact max_eq_right (unitInterval.le_one _)
        refine ⟨⟨fun u ↦ (extendOne F u : ℝ),
          continuous_subtypeVal.comp (continuous_extendOne hF ha hF1)⟩, ?_⟩
        change (max (φ p.1) (g p.2.val) : unitInterval).val ≠
          (max (φ q.1) (g q.2.val) : unitInterval).val
        have hqp_h : q.2.val = p.2.val := hh.symm
        rw [hqp_h, hg0, hφp, hφq, max_self, max_eq_left zero_le_one]
        norm_num
  · exact ⟨⟨height, continuous_height⟩, hh⟩

/-! ### Unconditional arc connectedness and local path/arc connectedness -/

/-- Rescaled radial segment from `apex` to `of p`. -/
private def radialTo (p : X × ConeHeight) : Path apex (of p) where
  toFun t := radial p.1 ⟨t.val * p.2.val, mul_nonneg t.property.1 p.2.property.1.le,
    (mul_le_mul_of_nonneg_right t.property.2 p.2.property.1.le).trans
      ((one_mul _).le.trans p.2.property.2)⟩
  continuous_toFun := (continuous_radial p.1).comp
    ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
  source' := by simp [radial]
  target' := by simp [radial, p.2.property.1]

private theorem radialTo_injective (p : X × ConeHeight) :
    Function.Injective (radialTo p) := by
  intro s t h
  have hh := congrArg height h
  simp only [radialTo, Path.coe_mk_mk, height_radial] at hh
  exact Subtype.ext (mul_right_cancel₀ (ne_of_gt p.2.property.1) hh)

private theorem height_radialTo (p : X × ConeHeight) (t : unitInterval) :
    height (radialTo p t) = t.val * p.2.val := by
  simp [radialTo]

/-- Any two distinct points of a uniform-height cone are joined by an injective path whose
height never exceeds the maximum of their heights. -/
theorem exists_injective_path_height_le (z w : UniformCone X) (hzw : z ≠ w) :
    ∃ γ : Path z w, Function.Injective γ ∧ ∀ t, height (γ t) ≤ max (height z) (height w) := by
  cases z with
  | none =>
    cases w with
    | none => exact False.elim (hzw rfl)
    | some q =>
      refine ⟨radialTo q, radialTo_injective q, fun t ↦ ?_⟩
      change height (radialTo q t) ≤ max (height (apex : UniformCone X)) (height (of q))
      rw [height_radialTo]
      calc t.val * q.2.val ≤ 1 * q.2.val :=
            mul_le_mul_of_nonneg_right t.property.2 q.2.property.1.le
        _ = q.2.val := one_mul _
        _ ≤ max (height (apex : UniformCone X)) (height (of q)) := le_max_right _ _
  | some p =>
    cases w with
    | none =>
      refine ⟨(radialTo p).symm, (radialTo_injective p).comp unitInterval.symm_bijective.injective,
        fun t ↦ ?_⟩
      change height (radialTo p (unitInterval.symm t)) ≤
        max (height (of p)) (height (apex : UniformCone X))
      rw [height_radialTo]
      calc (unitInterval.symm t).val * p.2.val ≤ 1 * p.2.val :=
            mul_le_mul_of_nonneg_right (unitInterval.symm t).property.2 p.2.property.1.le
        _ = p.2.val := one_mul _
        _ ≤ max (height (of p)) (height (apex : UniformCone X)) := le_max_left _ _
    | some q =>
      by_cases hpx : p.1 = q.1
      · have hne_h : p.2.val ≠ q.2.val := fun hh ↦
          hzw (congrArg of (Prod.ext hpx (Subtype.ext hh)))
        let γ : Path (of p) (of q) :=
          { toFun := fun t ↦ radial p.1
              ⟨(1 - t.val) * p.2.val + t.val * q.2.val,
                add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) p.2.property.1.le)
                  (mul_nonneg t.property.1 q.2.property.1.le),
                by nlinarith [t.property.1, t.property.2, p.2.property.2, q.2.property.2]⟩
            continuous_toFun := (continuous_radial p.1).comp
              ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
                (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
            source' := by simp [radial, p.2.property.1]
            target' := by simp [radial, q.2.property.1, hpx] }
        refine ⟨γ, ?_, ?_⟩
        · intro s t hst
          have hh : (1 - s.val) * p.2.val + s.val * q.2.val =
              (1 - t.val) * p.2.val + t.val * q.2.val := by
            have h := congrArg height hst
            change height (radial p.1 _) = height (radial p.1 _) at h
            simpa only [height_radial] using h
          have hlin : (t.val - s.val) * (q.2.val - p.2.val) = 0 := by linarith
          have hts : t.val - s.val = 0 :=
            (mul_eq_zero.mp hlin).resolve_right (sub_ne_zero.mpr (Ne.symm hne_h))
          exact Subtype.ext (sub_eq_zero.mp hts).symm
        · intro t
          change height (radial p.1 _) ≤ max (height (of p)) (height (of q))
          rw [height_radial, height_of, height_of]
          have h1 : (1 - t.val) * p.2.val + t.val * q.2.val ≤
              (1 - t.val) * max p.2.val q.2.val + t.val * max p.2.val q.2.val := by
            gcongr
            · exact sub_nonneg.mpr t.property.2
            · exact le_max_left _ _
            · exact t.property.1
            · exact le_max_right _ _
          linarith
      · let a := (radialTo p).symm
        let b := radialTo q
        have ha : Function.Injective a :=
          (radialTo_injective p).comp unitInterval.symm_bijective.injective
        have hb : Function.Injective b := radialTo_injective q
        refine ⟨a.trans b, injective_path_trans a b ha hb ?_, ?_⟩
        · intro s t hst
          by_cases hs : s = 1
          · subst hs
            have hbt : b t = apex := hst.symm.trans a.target
            exact ⟨rfl, hb (hbt.trans b.source.symm)⟩
          · by_cases ht : t = 0
            · subst ht
              have has : a s = apex := hst.trans b.source
              exact ⟨ha (has.trans a.target.symm), rfl⟩
            · have hspos : 0 < (unitInterval.symm s).val * p.2.val := by
                have h1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hs (Subtype.ext h))
                exact mul_pos (sub_pos.mpr h1) p.2.property.1
              have htpos : 0 < t.val * q.2.val :=
                mul_pos (lt_of_le_of_ne t.property.1 (fun h ↦ ht (Subtype.ext h.symm)))
                  q.2.property.1
              change radial p.1 _ = radial q.1 _ at hst
              simp only [radial, dite_eq_left hspos, dite_eq_left htpos] at hst
              exact False.elim (hpx (Prod.mk.inj (of_injective hst)).1)
        · intro t
          change height (a.trans b t) ≤ max (height (of p)) (height (of q))
          rw [Path.trans_apply]
          split_ifs with h
          · change height (radialTo p _) ≤ _
            rw [height_radialTo]
            calc _ ≤ 1 * p.2.val := mul_le_mul_of_nonneg_right
                    (unitInterval.le_one _) p.2.property.1.le
              _ = p.2.val := one_mul _
              _ ≤ max (height (of p)) (height (of q)) := le_max_left _ _
          · change height (radialTo q _) ≤ _
            rw [height_radialTo]
            calc _ ≤ 1 * q.2.val := mul_le_mul_of_nonneg_right
                    (unitInterval.le_one _) q.2.property.1.le
              _ = q.2.val := one_mul _
              _ ≤ max (height (of p)) (height (of q)) := le_max_right _ _

/-- The uniform-height cone over any space is arc connected. -/
theorem injectivelyPathConnectedSpace_any : InjectivelyPathConnectedSpace (UniformCone X) :=
  ⟨fun z w hzw ↦ let ⟨γ, hγ, _⟩ := exists_injective_path_height_le z w hzw; ⟨γ, hγ⟩⟩

/-- Every open strip `{z | height z < ε}` is arc connected. -/
theorem injectivelyPathConnectedSpace_strip {ε : ℝ} :
    InjectivelyPathConnectedSpace {z : UniformCone X | height z < ε} := by
  refine ⟨fun ⟨z, hz⟩ ⟨w, hw⟩ hzw ↦ ?_⟩
  have hne : z ≠ w := fun h ↦ hzw (Subtype.ext h)
  obtain ⟨γ, hγ, hle⟩ := exists_injective_path_height_le z w hne
  refine ⟨⟨⟨fun t ↦ ⟨γ t, lt_of_le_of_lt (hle t) (max_lt hz hw)⟩,
      γ.continuous.subtype_mk _⟩, Subtype.ext γ.source, Subtype.ext γ.target⟩, ?_⟩
  intro s t hst
  exact hγ (congrArg Subtype.val hst)

/-- Local path connectedness passes to the uniform-height cone. -/
theorem locallyPathConnectedSpace [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (UniformCone X) := by
  have : LocallyPathConnectedSpace ConeHeight :=
    (convex_Ioc (0 : ℝ) 1).locallyPathConnectedSpace
  constructor
  intro z
  rw [hasBasis_self]
  intro U hU
  obtain ⟨W, hWU, hWo, hzW⟩ := mem_nhds_iff.mp hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset (hWo.mem_nhds hzW)
    have hArc : InjectivelyPathConnectedSpace {u : UniformCone X | height u < ε}
        := injectivelyPathConnectedSpace_strip
    have : PathConnectedSpace {u : UniformCone X | height u < ε} := by
      have : Nonempty {u : UniformCone X | height u < ε} := ⟨⟨apex, hε⟩⟩
      exact PathPreconnectedSpace.pathConnectedSpace
    exact ⟨{u | height u < ε}, strip_mem_nhds hε,
      isPathConnected_iff_pathConnectedSpace.mpr this, hstrip.trans hWU⟩
  | some p =>
    have hp : of ⁻¹' W ∈ 𝓝 p := ((isOpen_iff W).mp hWo).1.mem_nhds hzW
    obtain ⟨V, hVn, hVpc, hVW⟩ :=
      (hasBasis_self.mp (LocallyPathConnectedSpace.path_connected_basis p)) (of ⁻¹' W) hp
    exact ⟨of '' V, isOpenEmbedding_of.isOpenMap.image_mem_nhds hVn,
      hVpc.image continuous_of, (image_subset_iff.mpr hVW).trans hWU⟩

/-- Local arc connectedness passes to the uniform-height cone. -/
theorem locallyInjectivelyPathConnectedSpace [LocallyInjectivelyPathConnectedSpace X] :
    LocallyInjectivelyPathConnectedSpace (UniformCone X) := by
  have : LocallyInjectivelyPathConnectedSpace ConeHeight := by
    refine ⟨fun t U hU ht ↦ ?_⟩
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hU
    have htW : t.val ∈ W := by rwa [← hWU] at ht
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hWo t.val htW
    let V : Set ConeHeight := {s | s.val ∈ Ioo (t.val - δ) (t.val + δ)}
    have hVo : IsOpen V := isOpen_Ioo.preimage continuous_subtypeVal
    have htV : t ∈ V := ⟨by linarith, by linarith⟩
    have hVU : V ⊆ U := by
      intro s hs
      rw [← hWU]
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      exact ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have hVarc : InjectivelyPathConnectedSpace V := by
      have : PathPreconnectedSpace V := by
        refine ⟨fun a b ↦ ?_⟩
        have hpos : ∀ u : unitInterval, 0 < (1 - u.val) * a.val.val + u.val * b.val.val := by
          intro u
          by_cases hu : u.val = 0
          · simpa [hu] using a.val.property.1
          · have hu_pos : 0 < u.val := lt_of_le_of_ne u.property.1 (Ne.symm hu)
            exact add_pos_of_nonneg_of_pos
              (mul_nonneg (sub_nonneg.mpr u.property.2) a.val.property.1.le)
              (mul_pos hu_pos b.val.property.1)
        have hle1 : ∀ u : unitInterval, (1 - u.val) * a.val.val + u.val * b.val.val ≤ 1 := by
          intro u
          nlinarith [u.property.1, u.property.2, a.val.property.2, b.val.property.2]
        have hlo : ∀ u : unitInterval, t.val - δ < (1 - u.val) * a.val.val + u.val * b.val.val := by
          intro u
          have ha : t.val - δ < a.val.val := a.property.1
          have hb : t.val - δ < b.val.val := b.property.1
          have hmin : t.val - δ < min a.val.val b.val.val := lt_min ha hb
          have hge : min a.val.val b.val.val ≤ (1 - u.val) * a.val.val + u.val * b.val.val := by
            have := mul_le_mul_of_nonneg_left (min_le_left a.val.val b.val.val)
              (sub_nonneg.mpr u.property.2)
            have := mul_le_mul_of_nonneg_left (min_le_right a.val.val b.val.val) u.property.1
            linarith
          exact lt_of_lt_of_le hmin hge
        have hhi : ∀ u : unitInterval, (1 - u.val) * a.val.val + u.val * b.val.val < t.val + δ := by
          intro u
          have ha : a.val.val < t.val + δ := a.property.2
          have hb : b.val.val < t.val + δ := b.property.2
          have hmax : max a.val.val b.val.val < t.val + δ := max_lt ha hb
          have hle : (1 - u.val) * a.val.val + u.val * b.val.val ≤ max a.val.val b.val.val := by
            have := mul_le_mul_of_nonneg_left (le_max_left a.val.val b.val.val)
              (sub_nonneg.mpr u.property.2)
            have := mul_le_mul_of_nonneg_left (le_max_right a.val.val b.val.val) u.property.1
            linarith
          exact lt_of_le_of_lt hle hmax
        refine ⟨⟨⟨fun u ↦ ⟨⟨(1 - u.val) * a.val.val + u.val * b.val.val,
            ⟨hpos u, hle1 u⟩⟩, ⟨hlo u, hhi u⟩⟩,
          ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _).subtype_mk _⟩,
          by ext; simp, by ext; simp⟩⟩
      exact injectivelyPathConnectedSpace_of_t2_pathPreconnected
    exact ⟨V, hVo, htV, hVU, hVarc⟩
  refine ⟨fun z U hU hz ↦ ?_⟩
  cases z with
  | none =>
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset (hU.mem_nhds hz)
    exact ⟨{u | height u < ε}, isOpen_lt continuous_height continuous_const, hε, hstrip,
      injectivelyPathConnectedSpace_strip⟩
  | some p =>
    obtain ⟨V, hVo, hpV, hVU, hVarc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open p (of ⁻¹' U) ((isOpen_iff U).mp hU).1 hz
    refine ⟨of '' V, isOpen_image_of hVo, mem_image_of_mem of hpV,
      image_subset_iff.mpr hVU, ?_⟩
    refine ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ hab ↦ ?_⟩
    obtain ⟨pa, hpa, rfl⟩ := ha
    obtain ⟨pb, hpb, rfl⟩ := hb
    have hne : (⟨pa, hpa⟩ : V) ≠ ⟨pb, hpb⟩ := fun h ↦
      hab (Subtype.ext (congrArg (fun x : V ↦ of x.val) h))
    obtain ⟨γ, hγ⟩ := hVarc.exists_injective_path ⟨pa, hpa⟩ ⟨pb, hpb⟩ hne
    refine ⟨⟨⟨fun t ↦ ⟨of (γ t).val, mem_image_of_mem of (γ t).property⟩,
        (continuous_of.comp continuous_subtypeVal).comp γ.continuous |>.subtype_mk _⟩,
      Subtype.ext (congrArg (fun x : V ↦ of x.val) γ.source),
      Subtype.ext (congrArg (fun x : V ↦ of x.val) γ.target)⟩, ?_⟩
    intro s t hst
    exact hγ (Subtype.ext (of_injective (congrArg Subtype.val hst)))

/-- The uniform-height cone over a nonempty space is not biconnected. -/
theorem not_biconnectedSpace [Nonempty X] : ¬BiconnectedSpace (UniformCone X) := by
  intro hb
  obtain ⟨x⟩ := ‹Nonempty X›
  let c₁ : unitInterval := ⟨1 / 3, by norm_num, by norm_num⟩
  let c₂ : unitInterval := ⟨2 / 3, by norm_num, by norm_num⟩
  let A : Set (UniformCone X) := radial x '' Icc (0 : unitInterval) c₁
  let B : Set (UniformCone X) := radial x '' Icc c₂ (1 : unitInterval)
  have hAc : IsPreconnected A := isPreconnected_Icc.image _ (continuous_radial x).continuousOn
  have hBc : IsPreconnected B := isPreconnected_Icc.image _ (continuous_radial x).continuousOn
  have hdis : Disjoint A B := by
    rw [disjoint_left]
    rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, hst⟩
    have hh := congrArg height hst
    simp only [height_radial] at hh
    have hs1 : (s : ℝ) ≤ 1 / 3 := hs.2
    have ht1 : (2 / 3 : ℝ) ≤ t := ht.1
    linarith
  rcases BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdis with hA | hB
  · have h0 : (0 : unitInterval) ≤ c₁ := by change (0 : ℝ) ≤ 1 / 3; norm_num
    have h1 := congrArg height (hA ⟨0, ⟨le_rfl, h0⟩, rfl⟩ ⟨c₁, ⟨h0, le_rfl⟩, rfl⟩)
    simp only [height_radial] at h1
    change (0 : ℝ) = 1 / 3 at h1
    norm_num at h1
  · have h2 : c₂ ≤ (1 : unitInterval) := by change (2 / 3 : ℝ) ≤ 1; norm_num
    have h3 := congrArg height (hB ⟨c₂, ⟨le_rfl, h2⟩, rfl⟩ ⟨1, ⟨h2, le_rfl⟩, rfl⟩)
    simp only [height_radial] at h3
    change (2 / 3 : ℝ) = 1 at h3
    norm_num at h3

end TopologyByExample.UniformCone

end

end _Consolidated_006
