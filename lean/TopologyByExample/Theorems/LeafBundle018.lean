/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Ideal
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.SparseTwin008
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.AbelianOrbitCore
public import TopologyByExample.Theorems.BiconnectedFiniteRemoval
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CompactAbelianFinite
public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountableOpenOrbits
import all TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin037
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.UltrafilterCorkscrewTree
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.LeafBundle018`

Sparse DAG bundle of 11 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AbelianOpenOrbits
section _Consolidated_001

/-!
# Abelian homeomorphism groups with open orbits

An element moving a point moves its whole orbit. Patching such elements
yields a fixed-point-free homeomorphism unless a singleton orbit exists.
Each orbit is uniquely homogeneous, which forces discreteness on a totally
disconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

/-- An abelian homeomorphism group with open orbits on a totally disconnected
space forces the discrete topology. -/
theorem discrete_of_abelian_openOrbits_totallyDisconnected [TotallyDisconnectedSpace X] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have ho : IsClopen (orbit x) :=
    CdhOrbits.isClopen_of_invariant (fun e _ ↦ (map_mem_orbit_iff e).symm)
  have := abelianHomeomorphismGroup_of_isClopen ho
  have := CdhOrbits.homogeneous_orbit x
  have := homogeneous_abelian_uniquelyHomogeneous (X := orbit x)
  have : DiscreteTopology (orbit x) := by
    by_cases h : PreconnectedSpace (orbit x)
    · have : Subsingleton (orbit x) := subsingleton_of_preconnected_totallyDisconnected
      infer_instance
    exact uniquelyHomogeneous_disconnected_discrete h
  let y : orbit x := ⟨x, mem_orbit_self x⟩
  simpa [y] using ho.isOpen.isOpenMap_subtypeVal _ (isOpen_discrete ({y} : Set (orbit x)))

/-- Open orbits, commutativity and the homeomorphism fixed-point property
force an isolated point. -/
theorem hasIsolatedPoint_of_abelian_openOrbits_hfpp [HomeomorphismFixedPointProperty X] :
    HasIsolatedPoint X := by
  classical
  constructor
  by_contra! hn
  let q := Quotient.mk (homeoOrbitSetoid X)
  have ho (x) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = orbit x :=
      Set.ext fun _ ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have step (u : Quotient (homeoOrbitSetoid X)) : ∃ f : X ≃ₜ X, ∀ y, q y = u → f y ≠ y := by
    obtain ⟨x, rfl⟩ := Quotient.mk_surjective u
    obtain ⟨f, hf⟩ : ∃ f : X ≃ₜ X, f x ≠ x := by
      by_contra! h
      have he : orbit x = {x} := Subset.antisymm
        (by rintro _ ⟨e, rfl⟩; exact h e) (singleton_subset_iff.mpr (mem_orbit_self _))
      exact hn x (he ▸ (show IsOpen (orbit x) from OpenOrbitsSpace.out x))
    refine ⟨f, fun y hy ↦ ?_⟩
    obtain ⟨g, rfl⟩ := Quotient.exact hy.symm
    have he : f (g x) = g (f x) := congrArg (fun e : X ≃ₜ X ↦ e x)
      (AbelianHomeomorphismGroup.out g f)
    rw [he]
    exact fun h ↦ hf (g.injective h)
  choose f hf using step
  have hq (g : X ≃ₜ X) (x : X) : q (g x) = q x := Eq.symm (Quotient.sound ⟨g, rfl⟩)
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hq, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hq, Homeomorph.apply_symm_apply]
      continuous_toFun := continuous_choose q ho f
      continuous_invFun := continuous_choose q ho (fun u ↦ (f u).symm) }
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out e
  exact hf (q x) x rfl hx

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.AbelianMinimal
section _Consolidated_002

/-!
# Dense orbits for abelian homeomorphism groups

A compact metrizable space with abelian homeomorphism group and finitely many
dense orbits covering it is homogeneous. A Baire argument supplies open sets
whose images under all homeomorphisms are uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.HomeoGroups

namespace AbelianMinimal

variable {X : Type*} [MetricSpace X] [CompactSpace X] [AbelianHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

omit [FinitelyManyOrbitsSpace X] [CompactSpace X] in
private theorem swap (f g : X ≃ₜ X) (x : X) : f (g x) = g (f x) :=
  DFunLike.congr_fun (AbelianHomeomorphismGroup.out g f) x

private theorem small_open [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ x ∈ U, ∀ y ∈ U, ∀ g : X ≃ₜ X, dist (g x) (g y) ≤ ε := by
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have : Finite S := hS.to_subtype
  have : Nonempty C(X, X) := ⟨ContinuousMap.id X⟩
  let f := denseSeq C(X, X)
  let A (i : S × ℕ) := {x : X | ∀ g : X ≃ₜ X, dist (g x) (f i.2 (g i.1)) ≤ ε / 2}
  have hc (i : S × ℕ) : IsClosed (A i) := by
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun g ↦ isClosed_le (g.continuous.dist continuous_const) continuous_const
  have hu : ⋃ i, A i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨s, hs, h, rfl⟩ := hcov x
    obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq C(X, X))
      h.toContinuousMap _ (half_pos hε)
    refine mem_iUnion.mpr ⟨(⟨s, hs⟩, n), ?_⟩
    intro g
    rw [swap g h]
    exact (ContinuousMap.dist_apply_le_dist (f := h.toContinuousMap) (g := f n) (g s)).trans hn.le
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hc hu
  refine ⟨_, isOpen_interior, hi, fun x hx y hy g ↦ ?_⟩
  have hx' := (show x ∈ A i from interior_subset hx) g
  have hy' := (show y ∈ A i from interior_subset hy) g
  exact (dist_triangle_right (g x) (g y) (f i.2 (g i.1))).trans
    ((add_le_add hx' hy').trans_eq (add_halves ε))

private theorem cauchy_maps (x y : X) (hx : Dense (range fun g : X ≃ₜ X ↦ g x))
    (hy : Dense (range fun g : X ≃ₜ X ↦ g y)) (u : ℕ → X ≃ₜ X)
    (hu : Tendsto (fun n ↦ u n x) atTop (𝓝 y)) :
    CauchySeq (fun n ↦ (u n).toContinuousMap) := by
  have : Nonempty X := ⟨x⟩
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨U, ho, hn, hsmall⟩ := small_open (X := X) (half_pos hε)
  obtain ⟨_, hz, g, rfl⟩ := dense_iff_inter_open.mp hy U ho hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hu.eventually
    ((ho.preimage g.continuous).eventually_mem hz))
  refine ⟨N, fun m hm n hn ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
  apply ContinuousMap.dist_le_iff_of_nonempty.mpr
  intro z
  refine closure_minimal ?_ (isClosed_le
    ((u m).continuous.dist (u n).continuous) (continuous_const (y := ε / 2))) (hx z)
  rintro _ ⟨k, rfl⟩
  change dist (u m (k x)) (u n (k x)) ≤ ε / 2
  rw [swap (u m) k, swap (u n) k]
  simpa using hsmall _ (hN m hm) _ (hN n hn) (g.symm.trans k)

omit [FinitelyManyOrbitsSpace X] in
private theorem cauchy_inverses (u : ℕ → X ≃ₜ X)
    (hu : CauchySeq (fun n ↦ (u n).toContinuousMap)) :
    CauchySeq (fun n ↦ (u n).symm.toContinuousMap) := by
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
  refine ⟨N, fun m hm n hn ↦ (ContinuousMap.dist_lt_iff hε).mpr ?_⟩
  intro x
  obtain ⟨z, rfl⟩ := ((u n).trans (u m)).surjective x
  change dist ((u m).symm (u m (u n z))) ((u n).symm (u m (u n z))) < ε
  rw [(u m).symm_apply_apply, swap (u m) (u n), (u n).symm_apply_apply]
  exact (ContinuousMap.dist_lt_iff hε).mp (hN n hn m hm) z

end AbelianMinimal

open AbelianMinimal

/-- In a compact metrizable space with abelian homeomorphism group and finitely many
orbits, density of each orbit implies homogeneity. -/
theorem homogeneous_of_dense_orbits {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hd : ∀ x : X, Dense (range fun g : X ≃ₜ X ↦ g x)) : HomogeneousSpace X := by
  let := metrizableSpaceMetric X
  constructor
  intro x y
  obtain ⟨v, hv, hlim⟩ := mem_closure_iff_seq_limit.mp (hd x y)
  choose u hu using hv
  have ht : Tendsto (fun n ↦ u n x) atTop (𝓝 y) := by simpa only [hu] using hlim
  have hc := cauchy_maps x y (hd x) (hd y) u ht
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete hc
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete (cauchy_inverses u hc)
  let e : X ≃ₜ X :=
    { toFun := f
      invFun := g
      left_inv := fun z ↦ tendsto_nhds_unique
        (hg.eval (hf.eval (tendsto_const_nhds (x := z)))) (by simp)
      right_inv := fun z ↦ tendsto_nhds_unique
        (hf.eval (hg.eval (tendsto_const_nhds (x := z)))) (by simp)
      continuous_toFun := f.continuous
      continuous_invFun := g.continuous }
  exact ⟨e, tendsto_nhds_unique (hf.eval (tendsto_const_nhds (x := x))) ht⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.AbelianOrbitFinite
section _Consolidated_003

/-!
# Finite-orbit compact metrizable spaces with abelian torsion homeomorphism group

An infinite such space would contain an infinite clopen homogeneous subspace
whose own homeomorphism group is abelian, which is impossible by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open AbelianOrbit TopologicalSpace

/-- A compact metrizable space with finitely many orbits and abelian torsion
homeomorphism group is finite. -/
theorem finite_of_compact_metrizable_abelian_torsion_finiteOrbits {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  obtain ⟨x, hi, hc, hd⟩ := exists_clopen_hull (X := X)
  have : CompactSpace (hull x) := isCompact_iff_compactSpace.mp hc.isClosed.isCompact
  have := abelianHomeomorphismGroup_of_isClopen hc
  have := finite_orbits_hull x
  have := homogeneous_of_dense_orbits (dense_orbits_hull x hd)
  exact hi (Set.finite_coe_iff.mp (compact_t2_homogeneous_abelian_finite (X := hull x)))

end TopologyByExample.HomeoGroups

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactOrbitExamples
section _Consolidated_004

/-!
# Examples of finite orbit counts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups

theorem arensFort_almostDiscrete : AlmostDiscreteSpace ArensFort := by
  refine ⟨ArensFort.basePoint, ?_, fun _ h ↦ ArensFort.isOpen_singleton_of_ne h⟩
  intro ho
  obtain ⟨x,hx,hc⟩ := mem_closure_iff.mp ArensFort.basePoint_mem_closure_compl _ ho rfl
  exact hc hx

theorem fortTwoToC_almostDiscrete : AlmostDiscreteSpace FortTwoToC.Space := by
  have : Infinite (WithDiscreteTopology (Set ℝ)) :=
    Infinite.of_injective _ (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  exact FortSpaces.almostDiscreteSpace

theorem sequence_finiteOrbits :
    FinitelyManyOrbitsSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  have : FinitelyManyOrbitsSpace SequentialFan := finite_orbits_of_almostDiscrete
  have : FinitelyManyOrbitsSpace (OnePoint SequentialFan) := OnePointActions.finiteOrbits
  have : FinitelyManyOrbitsSpace ℕ :=
    finite_orbits_of_finite_exceptions ∅ finite_empty fun _ _ ↦ isOpen_discrete _
  have : FinitelyManyOrbitsSpace (OnePoint SequentialFan × ℕ) := prod_finitelyManyOrbits
  exact OnePointActions.finiteOrbits

end TopologyByExample.HomeoGroups

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
section _Consolidated_005

/-!
# Fixed points of homeomorphisms of ultrafilter corkscrew trees

A prescribed ordinary point can be excluded by collapsing a clopen neighbourhood
of it to the lower end of its chart. This leaves the upper boundary unchanged,
so the same ultrafilter limit still gives connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.UltrafilterCorkscrew.HalfCorkscrew

namespace TopologyByExample.UltrafilterCorkscrewTree

variable {B : Type}

private def apexRoot : UltrafilterCorkscrewTree B → ℕ
  | .apex n => n
  | .base _ => 0
  | .child w _ => apexRoot w

variable [TopologicalSpace B]

private theorem reroute (w x : UltrafilterCorkscrewTree B) :
    ∃ φ : HalfCorkscrew → UltrafilterCorkscrewTree B, Continuous φ ∧ φ .neg = w ∧
      (∀ n, φ (topPt n) = apex n) ∧
      ∀ r : HalfCorkscrew.Ord, φ r.val = w ∨ (φ r.val = child w r ∧ child w r ≠ x) := by
  classical
  by_cases h : ∃ r, child w r = x
  · obtain ⟨r, rfl⟩ := h
    have hmem : r.val ∈ (topPts univ)ᶜ := by
      rintro ⟨n, _, he⟩
      exact r.property.2 n he.symm
    obtain ⟨W, hW, hr, hsub, hneg⟩ := exists_isClopen_subset_of_ne_neg r.property.1
      (isClosed_topPts univ).isOpen_compl hmem
    refine ⟨W.piecewise (fun _ ↦ w) (copy w), ?_, ?_, ?_, ?_⟩
    · exact Continuous.piecewise (by simp [hW.frontier_eq]) continuous_const (continuous_copy w)
    · rw [piecewise_eq_of_notMem _ _ _ hneg, copy_neg]
    · intro n
      have hn : topPt n ∉ W := fun h ↦ hsub h ⟨n, trivial, rfl⟩
      rw [piecewise_eq_of_notMem _ _ _ hn, copy_topPt]
    · intro q
      by_cases hq : q.val ∈ W
      · exact Or.inl (piecewise_eq_of_mem _ _ _ hq)
      · refine Or.inr ⟨?_, fun he ↦ ?_⟩
        · rw [piecewise_eq_of_notMem _ _ _ hq, copy_ord]
        · cases he
          exact hq hr
  · exact ⟨copy w, continuous_copy w, copy_neg w, copy_topPt w,
      fun r ↦ Or.inr ⟨copy_ord w r, fun he ↦ h ⟨r, he⟩⟩⟩

/-- Over a totally disconnected seed, every homeomorphism of the ultrafilter corkscrew
tree has a fixed point. -/
theorem homeomorphismFixedPointProperty [TotallyDisconnectedSpace B] :
    HomeomorphismFixedPointProperty (UltrafilterCorkscrewTree B) := by
  classical
  apply TreeFixedPoint.of_pruning apex apexRoot apex_injective
    (fun _ hD ↦ isTotallyDisconnected_compl_apex hD)
  intro D hD u hu
  let S := {w : UltrafilterCorkscrewTree B | apexRoot w ∈ D ∧ w ≠ u (apexRoot w)}
  have hmem (n : ℕ) (hn : n ∈ D) : apex n ∈ S := ⟨hn, (hu n).symm⟩
  refine ⟨S, isPreconnected_iff_preconnectedSpace.mpr ?_, hmem, fun _ h ↦ h⟩
  have hSC : StronglyConnectedSpace S := by
    refine ⟨fun f x y ↦ ?_⟩
    have hlim (w : S) :
        Tendsto (fun n : ℕ ↦ if hn : n ∈ D then f ⟨apex n, hmem n hn⟩ else 0)
          (freeU : Filter ℕ) (𝓝 (f w)) := by
      obtain ⟨g, hg, hneg, htop, hchild⟩ := reroute w.val (u (apexRoot w.val))
      let φ : {z : HalfCorkscrew // ∀ n, z = topPt n → n ∈ D} → S :=
        fun z ↦ ⟨g z.val, by
          rcases halfCorkscrew_cases z.val with hz | ⟨n, hz⟩ | ⟨q, hz⟩
          · rw [hz, hneg]
            exact w.property
          · rw [hz, htop]
            exact hmem n (z.property n hz)
          · rw [hz]
            rcases hchild q with he | ⟨he, hne⟩
            · rw [he]
              exact w.property
            · rw [he]
              exact ⟨w.property.1, hne⟩⟩
      have hφ : Continuous φ := (hg.comp continuous_subtypeVal).subtype_mk _
      have ht := tendsto_topPt_of_continuous hD (f.continuous.comp hφ)
      refine (ht.congr fun n ↦ ?_).trans (by
        have : φ ⟨.neg, fun n h ↦ (topPt_ne_neg n h.symm).elim⟩ = w := Subtype.ext hneg
        rw [Function.comp_apply, this])
      by_cases hn : n ∈ D
      · simp only [Function.comp_apply, dite_eq_left hn]
        exact congrArg f (Subtype.ext (htop n))
      · simp only [dite_eq_right hn]
    exact tendsto_nhds_unique (hlim x) (hlim y)
  infer_instance

end TopologyByExample.UltrafilterCorkscrewTree

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.DispersionHomeoFixed
section _Consolidated_006

/-!
# Dispersion points are fixed in T₁ spaces

The component-complement argument for uniqueness also appears in the project's notes
on dispersion sets. Removing any point other than the dispersion point leaves a
preconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- Every homeomorphism fixes the dispersion point of a T₁ space. -/
theorem fixes_dispersion_point {X : Type*} [TopologicalSpace X] [T1Space X] [PreconnectedSpace X]
    {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : X ≃ₜ X) : e p = p := by
  by_contra h
  have hn : Nontrivial X := ⟨e p, p, h⟩
  have hi : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hs := hp _ (connectedComponentIn_subset ({p}ᶜ : Set X) (e p))
    isPreconnected_connectedComponentIn
  have hc := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
    (show e p ∉ ({p} : Set X) from h)
  rw [hs.eq_singleton_of_mem (mem_connectedComponentIn h)] at hc
  have he : e '' ({p}ᶜ : Set X) = {e p}ᶜ := by
    rw [Set.image_compl_eq e.bijective, image_singleton]
  have ht := e.isEmbedding.isTotallyDisconnected_image.mpr hp
  rw [he] at ht
  exact (finite_singleton (e p)).infinite_compl.not_finite (ht _ subset_rfl hc).finite

/-- A T₁ space with a dispersion point has the homeomorphism fixed-point property. -/
theorem hasDispersionPoint_hfpp {X : Type*} [TopologicalSpace X] [T1Space X]
    [h : HasDispersionPoint X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨fun e ↦ ⟨p, fixes_dispersion_point hp e⟩⟩

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.HomogeneousMoreArrow
section _Consolidated_007

/-!
# Reflections of clopen segments in the double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace DoubleArrow

open Prod.Lex

private def side (x : DoubleArrow) : Bool := (ofLex x.val).2

private theorem le_coordinates (x y : DoubleArrow) :
    x ≤ y ↔ (proj x).val < (proj y).val ∨
      ((proj x).val = (proj y).val ∧ side x ≤ side y) := by
  change toLex (proj x, side x) ≤ toLex (proj y, side y) ↔ _
  rw [toLex_le_toLex]
  simp only [Subtype.val_inj]
  rfl

private theorem flip_exists {c : unitInterval} (hc : 0 < c)
    (x : Iic (lower c hc)) : ∃ y : Iic (lower c hc),
    (proj y.val).val = c.val - (proj x.val).val ∧ side y.val = !side x.val := by
  obtain ⟨p, hp⟩ := x
  change p ≤ lower c hc at hp
  have hle := (monotone_proj hp)
  change (proj p).val ≤ c.val at hle
  let d : unitInterval := ⟨c.val - (proj p).val, sub_nonneg.mpr hle,
    (sub_le_self _ (proj p).property.1).trans c.property.2⟩
  have hd : d ≤ c := sub_le_self _ (proj p).property.1
  cases p using DoubleArrow.induction with
  | lower t ht =>
    have hd' : d < c := sub_lt_self _ (show 0 < t.val from ht)
    exact ⟨⟨upper d (hd'.trans_le unitInterval.le_one'), upper_le_lower.mpr hd'⟩, rfl, rfl⟩
  | upper t ht =>
    have hd' : 0 < d := sub_pos.mpr (show t.val < c.val from upper_le_lower.mp hp)
    exact ⟨⟨lower d hd', lower_le_lower.mpr hd⟩, rfl, rfl⟩

private theorem reflect {c : unitInterval} (hc : 0 < c) :
    ∃ e : Iic (lower c hc) ≃ₜ Iic (lower c hc),
    (∀ x, side (e x).val = !side x.val) ∧
    (e ⟨lower c hc, self_mem_Iic⟩).val = upper 0 zero_lt_one := by
  choose f hcoord hside using flip_exists hc
  have hinv : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply le_antisymm <;> rw [le_coordinates] <;> right <;>
      simp only [hcoord, hside, Bool.not_not, le_refl, and_true] <;> ring
  let e : Iic (lower c hc) ≃o (Iic (lower c hc))ᵒᵈ :=
    { toEquiv := hinv.toPerm.trans OrderDual.toDual
      map_rel_iff' := by
        intro x y
        change (f y).val ≤ (f x).val ↔ x.val ≤ y.val
        rw [le_coordinates, le_coordinates, hcoord, hcoord, hside, hside,
          sub_lt_sub_iff_left, sub_right_inj, eq_comm (a := (proj y.val).val)]
        cases side x.val <;> cases side y.val <;> simp }
  refine ⟨⟨hinv.toPerm, e.continuous, e.continuous⟩, hside, ?_⟩
  let x : Iic (lower c hc) := ⟨lower c hc, self_mem_Iic⟩
  change (f x).val = _
  have hz : (proj (f x).val).val = 0 := (hcoord x).trans (sub_self _)
  have hm : (f x).val ∈ proj ⁻¹' {0} := Subtype.ext hz
  rw [proj_preimage_zero] at hm
  exact hm

private theorem extend {s : Set DoubleArrow} (hs : IsClopen s) (e : s ≃ₜ s) :
    ∃ g : DoubleArrow ≃ₜ DoubleArrow, ∀ x : s, g x.val = (e x).val := by
  classical
  let F (e : s ≃ₜ s) (x : DoubleArrow) := if h : x ∈ s then (e ⟨x, h⟩).val else x
  have hinv (e : s ≃ₜ s) (x) : F e.symm (F e x) = x := by
    by_cases h : x ∈ s
    · simp only [F, dite_eq_left h, Subtype.coe_prop, ↓reduceDIte, Subtype.coe_eta,
        Homeomorph.symm_apply_apply]
    simp [F, h]
  have hc (e : s ≃ₜ s) : Continuous (F e) := by
    constructor
    intro U hu
    have he : F e ⁻¹' U =
        Subtype.val '' (e ⁻¹' (Subtype.val ⁻¹' U)) ∪ (sᶜ ∩ U) := by
      ext x
      by_cases h : x ∈ s
      · simp [F, h]
      simp [F, h]
    rw [he]
    exact (hs.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _
      ((hu.preimage continuous_subtypeVal).preimage e.continuous)).union (hs.compl.isOpen.inter hu)
  exact ⟨⟨⟨F e, F e.symm, hinv e, hinv e.symm⟩, hc _, hc _⟩, fun x ↦
    show F e x.val = _ by simp [F]⟩

private theorem move_lower {c : unitInterval} (hc : 0 < c) :
    ∃ e : DoubleArrow ≃ₜ DoubleArrow, e (lower c hc) = upper 0 zero_lt_one := by
  have hopen : IsOpen (Iic (lower c hc)) := by
    rcases unitInterval.le_one' (t := c) |>.lt_or_eq with h | h
    · have he : Iic (lower c hc) = Iio (upper c h) := by
        ext z
        exact ⟨fun hz ↦ (show z ≤ _ from hz).trans_lt (lower_covBy_upper).1,
          fun hz ↦ le_of_not_gt fun h' ↦ (lower_covBy_upper (hx := hc) (hx' := h)).2 h' hz⟩
      rw [he]; exact isOpen_Iio
    have he : Iic (lower c hc) = univ := by
      subst c
      exact eq_univ_of_forall fun z ↦ z.property.2
    rw [he]; exact isOpen_univ
  obtain ⟨e, _, he⟩ := reflect hc
  obtain ⟨g, hg⟩ := extend ⟨isClosed_Iic, hopen⟩ e
  exact ⟨g, (hg ⟨lower c hc, self_mem_Iic⟩).trans he⟩

private theorem move (x : DoubleArrow) :
    ∃ e : DoubleArrow ≃ₜ DoubleArrow, e x = upper 0 zero_lt_one := by
  cases x using DoubleArrow.induction with
  | lower x hx => exact move_lower hx
  | upper x hx =>
    obtain ⟨e, he, _⟩ := reflect (c := 1) zero_lt_one
    obtain ⟨g, hg⟩ := extend (s := Iic (lower 1 zero_lt_one))
      ⟨isClosed_Iic, by
        rw [show Iic (lower 1 zero_lt_one) = univ from eq_univ_of_forall fun z ↦ z.property.2]
        exact isOpen_univ⟩ e
    let p : Iic (lower 1 zero_lt_one) := ⟨upper x hx, upper_le_lower.mpr hx⟩
    have hh : side (g (upper x hx)) = false := (congrArg side (hg p)).trans (he p)
    have hex : ∀ z, side z = false →
        ∃ h : DoubleArrow ≃ₜ DoubleArrow, h z = upper 0 zero_lt_one := by
      intro z
      cases z using DoubleArrow.induction with
      | lower t ht => exact fun _ ↦ move_lower ht
      | upper t ht => exact fun h ↦ (Bool.noConfusion h)
    obtain ⟨k, hk⟩ := hex _ hh
    exact ⟨g.trans k, hk⟩

/-- Clopen initial segments can be reflected independently. -/
theorem homogeneous : HomogeneousSpace DoubleArrow := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := move x
  obtain ⟨d, hd⟩ := move y
  exact ⟨e.trans d.symm, d.symm_apply_eq.mpr (he.trans hd.symm)⟩

end DoubleArrow

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.HomogeneousMoreNegative
section _Consolidated_008

/-!
# Local invariants obstructing homogeneity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem not_homogeneous_dense {p : X} (hp : ∀ U ∈ 𝓝 p, Dense U)
    (hn : ¬ PreirreducibleSpace X) : ¬ HomogeneousSpace X := by
  intro h
  apply hn
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨e, he⟩ := h.out p y
  have hd := hp _ ((hv.preimage e.continuous).mem_nhds (show p ∈ e ⁻¹' V by simpa [he] using hy))
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ (hu.preimage e.continuous)
    ⟨e.symm x, by simpa using hx⟩
  exact ⟨e z, trivial, hz, hz'⟩

/-- The added point has only dense neighbourhoods. -/
theorem RealsCocountablePoint.not_homogeneous : ¬HomogeneousSpace RealsCocountablePoint :=
  not_homogeneous_dense (p := infty) (fun _ ↦ dense_of_mem_nhds_infty) not_preirreducibleSpace

open _root_.OnePoint in
/-- The pair of added points has only dense neighbourhoods. -/
theorem OpcRationals.not_homogeneous_square : ¬ HomogeneousSpace (OnePoint ℚ × OnePoint ℚ) := by
  apply not_homogeneous_dense (p := (∞, ∞))
  · intro U hu
    obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp hu
    exact ((dense_of_mem_nhds_infty hv).prod (dense_of_mem_nhds_infty hw)).mono hs
  intro h
  obtain ⟨U, V, hu, hv, hm, hn, hd⟩ := t2_separation (zero_ne_one : (0 : ℚ) ≠ 1)
  have he := OnePoint.isOpenEmbedding_coe (X := ℚ)
  obtain ⟨z, _, ⟨u, hu', heu⟩, v, hv', hev⟩ := h.isPreirreducible_univ
    _ _ ((he.isOpenMap _ hu).preimage (continuous_fst (Y := OnePoint ℚ)))
    ((he.isOpenMap _ hv).preimage continuous_fst) ⟨(↑(0 : ℚ), ∞), trivial, 0, hm, rfl⟩
    ⟨(↑(1 : ℚ), ∞), trivial, 1, hn, rfl⟩
  exact Set.disjoint_left.mp hd hu' (he.injective (hev.trans heu.symm) ▸ hv')

/-- Moving the open rational subspace around would cover the space by countable open sets. -/
theorem IndiscreteRationalExtension.not_homogeneous :
    ¬HomogeneousSpace IndiscreteRationalExtension := by
  intro h
  let Q : Set IndiscreteRationalExtension := IndiscreteExtension.toReal ⁻¹' range ((↑) : ℚ → ℝ)
  have hq : IsOpen Q := IndiscreteExtension.isOpen_preimage
  have hc : Q.Countable := (countable_range _).preimage IndiscreteExtension.toReal.injective
  let p : IndiscreteRationalExtension := IndiscreteExtension.toReal.symm 0
  have hp : p ∈ Q := ⟨0, Rat.cast_zero⟩
  choose e he using h.out p
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ e x '' Q) (fun x ↦ (e x).isOpenMap _ hq)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, p, hp, he x⟩)
  have : (univ : Set IndiscreteRationalExtension).Countable :=
    (hs.biUnion fun x _ ↦ hc.image (e x)).mono hcov
  exact not_countable_univ (α := ℝ) this

/-- A terminal word and a word with a proper extension have different specialisation behaviour. -/
theorem Gao.not_homogeneous : ¬HomogeneousSpace Space := by
  intro h
  let z := zero 0 le_rfl
  let y := zero (-1) (by decide)
  have hzy : z ⤳ y := specializes_iff_prefix.mpr ⟨by decide, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨e, he⟩ := h.out y z
  have hp := specializes_iff_prefix.mp (hzy.map e.continuous)
  rw [he] at hp
  have hs : ones (e z) = ∅ := by
    rcases (e z).property.2 with he | ⟨i, hi, hn, -⟩
    · exact he.1
    · exact (Finset.notMem_empty i ((hp.2 i hn.le).mpr hi)).elim
  have hl : length (e z) ≤ 0 := by
    rcases (e z).property.2 with he | ⟨i, hi, -⟩
    · exact he.2
    · exact (Finset.notMem_empty i (hs ▸ (show i ∈ ones (e z) from hi))).elim
  have hyz := e.injective (he.trans (ext (le_antisymm hl hp.1) hs).symm)
  have hh : (-1 : ℤ) = 0 := congrArg length hyz
  contradiction

/-- Some points specialise only to indistinguishable points, others do not. -/
theorem InterlockingInterval.not_homogeneous : ¬ HomogeneousSpace InterlockingInterval := by
  intro h
  let a := mk (3 / 2) 1 (by norm_num) (by norm_num)
  let b := small 1
  have hmem {m : ℕ} (hm : 0 < m) : a ∈ S m ↔ m = 1 :=
    mem_S_iff_eq one_pos hm (by norm_num [a]) (by norm_num [a])
  have hba : b ⤳ a := by
    apply specializes_of_forall_mem
    intro m hm ha
    rw [(hmem hm).mp ha]
    exact .inl (by norm_num [b])
  obtain ⟨e, he⟩ := h.out b a
  have hes := hba.map e.continuous
  rw [he] at hes
  obtain ⟨m, hm, hy⟩ := exists_mem_S (e a)
  have he' := (hmem hm).mp (specializes_iff_forall_open.mp hes _ (isOpen_S hm) hy)
  have hs : e a ⤳ a := specializes_of_forall_mem fun n hn h ↦ by
    rw [(hmem hn).mp h, ← he']; exact hy
  have h' : e a ⤳ e b := by rw [he]; exact hs
  have hab : a ⤳ b := by simpa using h'.map e.symm.continuous
  have hb : b ∈ S 2 := .inl (by norm_num [b])
  exact (show (2 : ℕ) ≠ 1 by decide)
    ((hmem (by decide)).mp (specializes_iff_forall_open.mp hab _ (isOpen_S (by decide)) hb))

private theorem first_of_one [h : HomogeneousSpace X] {p : X}
    (hp : (𝓝 p).IsCountablyGenerated) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨e, rfl⟩ := h.out p x
  rw [← e.map_nhds_eq]
  infer_instance

/-- Off the diagonal a point has a countable neighbourhood base. -/
theorem AlexandroffSquare.not_homogeneous : ¬ HomogeneousSpace AlexandroffSquare := by
  intro h
  apply not_firstCountableTopology
  apply first_of_one (p := mk 0 1)
  have hn : range (mk 0) ∈ 𝓝 (mk 0 1) := by
    refine mem_of_superset ((isOpen_vertical 0).mem_nhds ⟨rfl, one_ne_zero⟩) ?_
    exact fun p hp ↦ ⟨snd p, ext_iff'.mpr ⟨hp.1.symm, rfl⟩⟩
  rw [← nhdsWithin_eq_nhds.mpr hn, ← (isClosedEmbedding_vertical 0).isEmbedding.map_nhds_eq]
  infer_instance

/-- The positive real axis is open and carries its Euclidean topology. -/
theorem RadialInterval.not_homogeneous : ¬ HomogeneousSpace RadialInterval := by
  intro h
  apply not_firstCountableTopology
  let g : RadialInterval → ℝ := fun x ↦ (toRI.symm x).re
  have hg : Continuous g := by
    apply continuous_of_lineMap
    intro u _
    change Continuous fun t : ℝ ↦ ((t : ℂ) * u).re
    fun_prop
  have hi : IsEmbedding (lineMap 1) := by
    apply IsEmbedding.of_comp (continuous_lineMap one_ne_zero) hg
    rw [show g ∘ lineMap 1 = id by ext t; change ((t : ℂ) * 1).re = t; simp]
    exact IsEmbedding.id
  apply first_of_one (p := lineMap 1 1)
  let U := {z : RadialInterval | (toRI.symm z).im = 0 ∧ 0 < (toRI.symm z).re}
  have hu : IsOpen U := by
    apply isOpen_iff.mpr
    intro u _
    change IsOpen {t : ℝ | ((t : ℂ) * u).im = 0 ∧ 0 < ((t : ℂ) * u).re}
    by_cases h : u.im = 0
    · simpa [Complex.mul_im, Complex.mul_re, h] using
        (isOpen_lt continuous_const (continuous_id.mul (continuous_const (y := u.re))) :
          IsOpen {t : ℝ | 0 < t * u.re})
    convert isOpen_empty (X := ℝ) using 1
    ext t
    simp [Complex.mul_im, Complex.mul_re, h]
    aesop
  have hn : range (lineMap 1) ∈ 𝓝 (lineMap 1 1) := by
    have hm : lineMap 1 1 ∈ U := by
      change (((1 : ℝ) : ℂ) * 1).im = 0 ∧ 0 < (((1 : ℝ) : ℂ) * 1).re
      simp
    refine mem_of_superset (hu.mem_nhds hm) fun z hz ↦ ⟨g z, toRI.symm.injective ?_⟩
    change ((g z : ℂ) * 1) = toRI.symm z
    apply Complex.ext <;> simp [g, hz.1]
  rw [← nhdsWithin_eq_nhds.mpr hn, ← hi.map_nhds_eq]
  infer_instance

/-- The middle of the first vertical side has a connected neighbourhood base. -/
theorem NestedRectangles.not_homogeneous : ¬ HomogeneousSpace NestedRectangles := by
  intro h
  apply not_locallyConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  let p : NestedRectangles := ⟨_, side_mem 0⟩
  have hp : ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
    intro U hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
    let r := min ε (1 / 8)
    have hr : 0 < r := lt_min hε (by norm_num)
    have hr' : r ≤ 1 / 8 := min_le_right _ _
    let g (t : Ioo (-r) r) : NestedRectangles :=
      ⟨(halfWidth 0, t.val), .inr (mem_iUnion.mpr ⟨0, .inl
        ⟨abs_of_pos (halfWidth_pos _), by
          change |t.val| ≤ (0 : ℕ) + (1 : ℝ)
          norm_num
          linarith [abs_lt.mpr t.property]⟩⟩)⟩
    have hg : Continuous g := by unfold g; fun_prop
    have : PreconnectedSpace (Ioo (-r) r) := isPreconnected_iff_preconnectedSpace.mp
      isPreconnected_Ioo
    refine ⟨range g, Metric.mem_nhds_iff.mpr ⟨r, hr, ?_⟩, isPreconnected_range hg, ?_⟩
    · intro x hx
      rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq,
        Real.dist_eq] at hx
      change |x.val.1 - halfWidth 0| < r ∧ |x.val.2 - 0| < r at hx
      rw [halfWidth_zero, sub_zero, abs_lt] at hx
      have he : x.val.1 = halfWidth 0 := by
        have hpos : 0 < x.val.1 := by linarith [hx.1.1]
        rcases x.property with h | h
        · change |x.val.1| = 1 at h
          rw [abs_of_pos hpos] at h
          linarith [hx.1.2]
        obtain ⟨n, hn⟩ := mem_iUnion.mp h
        rcases hn with ⟨h, _⟩ | ⟨h, _⟩
        · rw [abs_of_pos hpos] at h
          by_cases hn : n = 0
          · rwa [hn] at h
          linarith [two_thirds_le_halfWidth hn, hx.1.2]
        linarith [hx.2, Nat.cast_nonneg (α := ℝ) n]
      exact ⟨⟨_, abs_lt.mp hx.2⟩, Subtype.ext (Prod.ext he.symm rfl)⟩
    rintro _ ⟨t, rfl⟩
    apply hsub
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    change max (dist (halfWidth 0) (halfWidth 0)) (dist t.val 0) < ε
    rw [dist_self, Real.dist_eq, sub_zero]
    exact max_lt hε ((abs_lt.mpr t.property).trans_le (min_le_left _ _))
  intro x U hu
  obtain ⟨e, rfl⟩ := h.out p x
  obtain ⟨V, hv, hc, hs⟩ := hp _ (e.continuous.continuousAt hu)
  exact ⟨e '' V, e.isOpenMap.image_mem_nhds hv, hc.image _ e.continuous.continuousOn,
    image_subset_iff.mpr hs⟩

private theorem compact_neighborhood {K : Set X} (hc : IsCompact K) {x : X} (h : K ∈ 𝓝 x) :
    ¬ NowhereLocallyCompactSpace X := by
  intro hn
  have hi := mem_interior_iff_mem_nhds.mpr h
  rw [hn.out _ hc] at hi
  exact hi

/-- A small segment in the interior of a spoke is a compact neighbourhood. -/
theorem WheelWithoutHub.not_nowhere : ¬ NowhereLocallyCompactSpace WheelWithoutHub := by
  let x : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num⟩
  have : LocallyCompactSpace (Ioo (0 : ℝ) 1) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
  exact compact_neighborhood (hc.image (continuous_radiusOpen 1))
    ((isOpenMap_radiusOpen 1).image_mem_nhds hk)

/-- A compact rectangle above the boundary contains a neighbourhood. -/
theorem Niemytzki.not_nowhere : ¬ NowhereLocallyCompactSpace Niemytzki := by
  let K : Set (ℝ × ℝ) := Icc (-1, 1) (1, 3)
  have h : ∀ q ∈ K, 0 < q.2 := fun _ h ↦ zero_lt_one.trans_le h.1.2
  apply compact_neighborhood (x := ofPlane (0, 2))
    (isCompact_Icc.image_of_continuousOn (continuousOn_ofPlane h))
  have hm : K ∈ 𝓝 (toPlane (ofPlane (0, 2))) := by
    rw [toPlane_ofPlane (by norm_num)]
    have hh : Icc (-1 : ℝ) 1 ×ˢ Icc (1 : ℝ) 3 ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
      prod_mem_nhds (Icc_mem_nhds (by norm_num) (by norm_num))
        (Icc_mem_nhds (by norm_num) (by norm_num))
    exact mem_of_superset hh fun _ h ↦ ⟨⟨h.1.1, h.2.1⟩, h.1.2, h.2.2⟩
  exact mem_of_superset (continuous_toPlane.continuousAt hm)
    fun x hx ↦ ⟨_, hx, ofPlane_toPlane _⟩

/-- A closed segment of the real axis is a compact neighbourhood of its midpoint. -/
theorem RadialMetric.not_nowhere : ¬ NowhereLocallyCompactSpace RadialMetric := by
  have hi : Isometry (fun t : ℝ ↦ toRad t) := by
    apply Isometry.of_dist_eq
    intro x y
    simp [dist_eq, rdist_of_coll (show Coll x y by simp [Coll]), ← Complex.ofReal_sub,
      Real.dist_eq]
  apply compact_neighborhood (x := toRad 1)
    ((isCompact_Icc (a := (0 : ℝ)) (b := 2)).image hi.continuous)
  refine mem_of_superset (Metric.ball_mem_nhds _ zero_lt_one) ?_
  intro z hz
  obtain ⟨w, rfl⟩ := toRad.surjective z
  rw [Metric.mem_ball, dist_eq] at hz
  have hc : Coll w 1 := by
    by_contra hn
    rw [rdist_of_not_coll hn, norm_one] at hz
    linarith [norm_nonneg w]
  have hw : (w.re : ℂ) = w := by
    simp only [Coll, Complex.one_im, mul_zero, Complex.one_re, mul_one] at hc
    exact Complex.ext rfl hc
  rw [rdist_of_coll hc, ← hw, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
    Real.norm_eq_abs, abs_lt] at hz
  exact ⟨w.re, ⟨by linarith, by linarith⟩, congrArg toRad hw⟩

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.HomogeneousMoreSlope
section _Consolidated_009

/-!
# Homogeneity of the irrational slope topology

We build a bijection by matching finite sets of points and finite lists of open sets on
the projection line. A matched pair must have the same set of membership patterns on
its projections. For any point that is still unmatched we can realise its patterns on
the opposite side, preserving membership of the axis. Conversely we can add matched
open sets as small as desired about the projections of any matched pair. The latter
ensures continuity in both directions. Only the initial pair may change axis membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace IrrationalSlope

local notation "X" => IrrationalSlope
local notation "Cuts" => Set (Set ℝ × Set ℝ)

private def rev {α : Type} (s : Set (α × α)) : Set (α × α) := {p | p.swap ∈ s}

private theorem rev_rev {α : Type} (s : Set (α × α)) : rev (rev s) = s := rfl

private theorem rev_fin {α : Type} {s : Set (α × α)} (hs : s.Finite) : (rev s).Finite :=
  hs.preimage Prod.swap_injective.injOn

private def cell (c : Cuts) (r t : ℝ) :=
  ∀ U V, (U, V) ∈ c → (r ∈ U ↔ t ∈ U)

private def fits (c : Cuts) (r t : ℝ) :=
  ∀ U V, (U, V) ∈ c → (r ∈ U ↔ t ∈ V)

private def stable (U : Set ℝ) :=
  ∀ (x : X) i, ∀ᶠ r in 𝓝 (x.proj i), r ∈ U ↔ x.proj i ∈ U

private structure Side (a : X) (s : Set (X × X)) (c : Cuts) : Prop where
  single : ∀ {x y z}, (x, y) ∈ s → (x, z) ∈ s → y = z
  axis : ∀ {x y}, (x, y) ∈ s → x ≠ a → x.y = 0 → y.y = 0
  loc : ∀ {U V}, (U, V) ∈ c → stable U
  full : ∀ (x : X) i, ∃ (y : X) (j : Bool), fits c (x.proj i) (y.proj j)
  keep : ∀ {x y}, (x, y) ∈ s → ∀ i, ∃ j, fits c (x.proj i) (y.proj j)

private structure Stage (a b : X) where
  s : Set (X × X)
  c : Cuts
  fs : s.Finite
  fc : c.Finite
  start : (a, b) ∈ s
  l : Side a s c
  r : Side b (rev s) (rev c)

variable {a b : X}

private def Stage.flip (P : Stage a b) : Stage b a :=
  ⟨rev P.s, rev P.c, rev_fin P.fs, rev_fin P.fc, P.start, P.r, P.l⟩

private instance : Preorder (Stage a b) where
  le P Q := P.s ⊆ Q.s ∧ P.c ⊆ Q.c
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h g := ⟨h.1.trans g.1, h.2.trans g.2⟩

private def seed (a b : X) : Stage a b where
  s := {(a,b)}
  c := ∅
  fs := finite_singleton _
  fc := finite_empty
  start := rfl
  l := by constructor <;> simp [fits]
  r := by constructor <;> simp [fits, rev]

private theorem near (P : Stage a b) (x : X) (i : Bool) :
    ∀ᶠ r in 𝓝 (x.proj i), cell P.c r (x.proj i) := by
  have h := (eventually_all_finite (p := fun p r ↦ r ∈ p.1 ↔ x.proj i ∈ p.1) P.fc).mpr
    (fun p hp ↦ P.l.loc hp x i)
  exact h.mono fun _ hr U V huv ↦ hr (U, V) huv

private theorem fresh_rat {F : Set X} (hf : F.Finite) {r : ℝ} {p : ℝ → Prop}
    (hp : ∀ᶠ t in 𝓝 r, p t) : ∃ q : ℚ, p q ∧ mk q 0 le_rfl ∉ F := by
  obtain ⟨δ, hd, hs⟩ := Metric.eventually_nhds_iff.mp hp
  have hh := (hf.image (fun x ↦ (x.x : ℝ))).countable.dense_compl ℝ
  obtain ⟨t, ht, ht'⟩ := hh.exists_mem_open (Metric.isOpen_ball (x := r) (ε := δ))
    ⟨r, Metric.mem_ball_self hd⟩
  have ho := (hf.image (fun x ↦ (x.x : ℝ))).isClosed.isOpen_compl
  obtain ⟨q, hq, hq'⟩ := Rat.denseRange_cast.exists_mem_open
    (ho.inter Metric.isOpen_ball) ⟨t, ht, ht'⟩
  exact ⟨q, hs hq', fun h ↦ hq ⟨mk q 0 le_rfl, h, rfl⟩⟩

private theorem fresh_pair_aux {F : Set X} (hf : F.Finite) {r t : ℝ} (hrt : r ≤ t)
    {p q : ℝ → Prop} (hp : ∀ᶠ z in 𝓝 r, p z) (hq : ∀ᶠ z in 𝓝 t, q z) :
    ∃ y : X, y ∉ F ∧ y.y ≠ 0 ∧ p (y.proj false) ∧ q (y.proj true) := by
  obtain ⟨δ, hd, hs⟩ := Metric.eventually_nhds_iff.mp hp
  obtain ⟨ε, he, hv⟩ := Metric.eventually_nhds_iff.mp hq
  have hh := (hf.image (fun x ↦ x.proj false)).countable.dense_compl ℝ
  obtain ⟨u, hu, hul, hur⟩ := hh.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r - δ < r by linarith))
  have ho := (hf.image (fun x ↦ x.proj false)).isClosed.isOpen_compl
  obtain ⟨d, hd', hd''⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds (show u ∈ _ from hu))
  let η := min d (min (u - (r - δ)) (min ((r - u)/2) ε))
  have hη : 0 < η := lt_min hd' (lt_min (sub_pos.mpr hul)
    (lt_min (by linarith) he))
  obtain ⟨y, hy, hy'⟩ := exists_proj_near (hur.le.trans hrt) hη
  have hh' : |y.proj false - u| < d ∧ |y.proj false - u| < u - (r - δ) ∧
      |y.proj false - u| < (r - u)/2 ∧ |y.proj false - u| < ε := by
    simpa only [η, lt_min_iff] using hy
  have hg : |y.proj true - t| < (r - u)/2 ∧ |y.proj true - t| < ε :=
    lt_min_iff.mp (lt_min_iff.mp (lt_min_iff.mp hy').2).2
  refine ⟨y, fun h ↦ hd'' (show y.proj false ∈ Metric.ball u d from ?_) ⟨y, h, rfl⟩, ?_,
    hs ?_, hv ?_⟩
  · simpa [Metric.mem_ball, Real.dist_eq] using hh'.1
  · intro ha
    have ht := (proj_of_y_eq_zero ha false).trans (proj_of_y_eq_zero ha true).symm
    linarith [abs_lt.mp hh'.2.2.1, abs_lt.mp hg.1]
  · rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [abs_lt.mp hh'.2.1, abs_lt.mp hh'.2.2.1]
  · simpa [Real.dist_eq] using hg.2

private theorem matching (P : Stage a b) (x z : X) :
    ∃ y : X, y ∉ insert z (Prod.snd '' P.s) ∧ (x.y = 0 ↔ y.y = 0) ∧
      (∀ i, ∃ j, fits P.c (x.proj i) (y.proj j)) ∧
      (∀ j, ∃ i, fits (rev P.c) (y.proj j) (x.proj i)) := by
  have h (i : Bool) : ∃ r : ℝ, ∀ᶠ t in 𝓝 r, fits P.c (x.proj i) t := by
    obtain ⟨y, j, hf⟩ := P.l.full x i
    refine ⟨_, (near P.flip y j).mono ?_⟩
    exact fun t ht U V huv ↦ (hf U V huv).trans (ht V U huv).symm
  obtain ⟨r, hr⟩ := h false
  have hf := (P.fs.image Prod.snd).insert z
  have hs {i : Bool} {t : ℝ} (hh : fits P.c (x.proj i) t) :
      fits (rev P.c) t (x.proj i) := fun V U h ↦ (hh U V h).symm
  by_cases hx : x.y = 0
  · obtain ⟨q, hq, hn⟩ := fresh_rat hf hr
    let y := mk q 0 le_rfl
    have hy : y.y = 0 := rfl
    have hfit (i j) : fits P.c (x.proj i) (y.proj j) := by
      rw [proj_of_y_eq_zero hx, proj_of_y_eq_zero hy]
      rwa [proj_of_y_eq_zero hx] at hq
    exact ⟨y, hn, iff_of_true hx hy, fun i ↦ ⟨false, hfit i false⟩,
      fun j ↦ ⟨false, hs (hfit false j)⟩⟩
  obtain ⟨t, ht⟩ := h true
  rcases le_total r t with hrt | htr
  · obtain ⟨y, hn, hy, h0, h1⟩ := fresh_pair_aux hf hrt hr ht
    refine ⟨y, hn, iff_of_false hx hy, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨false, h0⟩
      · exact ⟨true, h1⟩
    · rintro (_ | _)
      · exact ⟨false, hs h0⟩
      · exact ⟨true, hs h1⟩
  · obtain ⟨y, hn, hy, h0, h1⟩ := fresh_pair_aux hf htr ht hr
    refine ⟨y, hn, iff_of_false hx hy, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨true, h1⟩
      · exact ⟨false, h0⟩
    · rintro (_ | _)
      · exact ⟨true, hs h0⟩
      · exact ⟨false, hs h1⟩

private theorem Side.add {s : Set (X × X)} {c : Cuts} {x y : X}
    (h : Side a s c) (hn : ∀ z, (x, z) ∉ s) (hy : x.y = 0 → y.y = 0)
    (hk : ∀ i, ∃ j, fits c (x.proj i) (y.proj j)) : Side a (insert (x, y) s) c := by
  refine ⟨?_, ?_, h.loc, h.full, ?_⟩
  · intro u v w hv hw
    rcases hv with he | hv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      rcases hw with he | hw
      · exact (Prod.mk.inj he).2.symm
      · exact (hn _ hw).elim
    rcases hw with he | hw
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact (hn _ hv).elim
    exact h.single hv hw
  · intro u v huv
    rcases huv with he | huv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact fun _ ↦ hy
    exact h.axis huv
  · intro u v huv
    rcases huv with he | huv
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hk
    exact h.keep huv

private theorem rev_insert {α : Type} (s : Set (α × α)) (x y : α) :
    rev (insert (x,y) s) = insert (y,x) (rev s) := by
  ext ⟨u,v⟩
  simp [rev, and_comm]

private theorem extend (P : Stage a b) (x z : X) (h : ∀ y, (x, y) ∉ P.s) :
    ∃ (Q : Stage a b) (y : X), P ≤ Q ∧ (x, y) ∈ Q.s ∧ y ≠ z := by
  obtain ⟨y, hn, hy, hk, hk'⟩ := matching P x z
  rw [mem_insert_iff, not_or] at hn
  refine ⟨⟨insert (x,y) P.s, P.c, P.fs.insert _, P.fc, Or.inr P.start,
    P.l.add h hy.mp hk, ?_⟩, y, ⟨subset_insert _ _, Subset.rfl⟩, Or.inl rfl, hn.1⟩
  rw [rev_insert]
  exact P.r.add (fun z hz ↦ hn.2 ⟨(z,y), hz, rfl⟩) hy.mpr hk'

private theorem add_point (P : Stage a b) (x : X) : ∃ (Q : Stage a b) (y : X),
    P ≤ Q ∧ (x, y) ∈ Q.s := by
  by_cases h : ∃ y, (x, y) ∈ P.s
  · obtain ⟨y, hy⟩ := h
    exact ⟨P, y, le_rfl, hy⟩
  push Not at h
  obtain ⟨Q, y, hq, hy, -⟩ := extend P x b h
  exact ⟨Q, y, hq, hy⟩

private theorem interval {r : ℝ} {p : ℝ → Prop} (hp : ∀ᶠ t in 𝓝 r, p t) :
    ∃ U : Set ℝ, stable U ∧ r ∈ U ∧ ∀ t ∈ U, p t := by
  let D := range (fun z : X × Bool ↦ z.1.proj z.2)
  have hd := (show D.Countable from countable_range _).dense_compl ℝ
  obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.mp hp
  obtain ⟨l, hl, hl', hl''⟩ := hd.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r - δ < r by linarith))
  obtain ⟨u, hu, hu', hu''⟩ := hd.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show r < r + δ by linarith))
  refine ⟨Ioo l u, ?_, ⟨hl'', hu'⟩, ?_⟩
  · intro x i
    rcases lt_or_gt_of_ne (show l ≠ x.proj i from
      fun he ↦ hl ⟨(x,i), he.symm⟩) with hlo | hlo
    · rcases lt_or_gt_of_ne (show u ≠ x.proj i from
        fun he ↦ hu ⟨(x,i), he.symm⟩) with hhi | hhi
      · filter_upwards [Ioi_mem_nhds hhi] with t ht
        exact iff_of_false (fun h ↦ not_lt.mpr (le_of_lt ht) h.2)
          (fun h ↦ not_lt.mpr hhi.le h.2)
      · filter_upwards [Ioo_mem_nhds hlo hhi] with t ht
        exact iff_of_true ht ⟨hlo, hhi⟩
    · filter_upwards [Iio_mem_nhds hlo] with t ht
      exact iff_of_false (fun h ↦ not_lt.mpr (le_of_lt ht) h.1)
        (fun h ↦ not_lt.mpr hlo.le h.1)
  · rintro t ⟨ht, ht'⟩
    apply h
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith

private structure Small (s : Set (X × X)) (c : Cuts) (x : X) (ε : ℝ) (U : Set ℝ) : Prop where
  loc : stable U
  here : ∀ i, x.proj i ∈ U
  avoid : ∀ {p q}, (p,q) ∈ s → ∀ i, p.proj i ∈ U → p = x
  bound : ∀ t ∈ U, ∃ i, |t - x.proj i| < ε ∧ cell c t (x.proj i)
  spare : ∀ i, ∃ (z : X) (j : Bool), z.proj j ∉ U ∧ cell c (x.proj i) (z.proj j)

private theorem make_small (P : Stage a b) (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ U, Small P.s P.c x ε U := by
  let F := insert x (Prod.fst '' P.s)
  have hf : F.Finite := (P.fs.image Prod.fst).insert _
  have fresh (i : Bool) : ∃ z : X, z ∉ F ∧ cell P.c (z.proj false) (x.proj i) := by
    obtain ⟨q, hq, hn⟩ := fresh_rat hf (near P x i)
    exact ⟨mk q 0 le_rfl, hn, by rwa [proj_of_y_eq_zero (by rfl)]⟩
  choose z hz hz' using fresh
  let G := (F ∪ range z) \ {x}
  have hg : G.Finite := (hf.union (finite_range z)).sdiff
  let A := (fun p : X × Bool ↦ p.1.proj p.2) '' (G ×ˢ univ)
  have ha : A.Finite := (hg.prod (finite_univ (α := Bool))).image _
  have hh (i : Bool) : x.proj i ∈ Aᶜ := by
    rintro ⟨⟨q,j⟩, hq, he⟩
    exact hq.1.2 (eq_of_proj_eq (p := q) (i := j) he)
  have nh (i : Bool) : ∀ᶠ t in 𝓝 (x.proj i), t ∉ A ∧
      |t - x.proj i| < ε ∧ cell P.c t (x.proj i) := by
    filter_upwards [ha.isClosed.isOpen_compl.mem_nhds (hh i), Metric.ball_mem_nhds _ hε,
      near P x i] with t ht ht' ht''
    exact ⟨ht, by simpa [Metric.mem_ball, Real.dist_eq] using ht', ht''⟩
  choose U hU hU' hU'' using fun i ↦ interval (nh i)
  let V := U false ∪ U true
  have av {q : X} (hq : q ∈ G) (j : Bool) : q.proj j ∉ V := by
    have hm : q.proj j ∈ A := ⟨(q,j), ⟨hq, trivial⟩, rfl⟩
    rintro (h | h)
    · exact (hU'' false _ h).1 hm
    · exact (hU'' true _ h).1 hm
  refine ⟨V, ?_, ?_, ?_, ?_, ?_⟩
  · intro p i
    filter_upwards [hU false p i, hU true p i] with t h0 h1
    exact or_congr h0 h1
  · rintro (_ | _)
    · exact Or.inl (hU' _)
    · exact Or.inr (hU' _)
  · intro p q hp i hi
    by_contra hn
    exact av (q := p) ⟨Or.inl (Or.inr ⟨(p,q), hp, rfl⟩), hn⟩ i hi
  · rintro t (ht | ht)
    · exact ⟨false, (hU'' _ _ ht).2⟩
    · exact ⟨true, (hU'' _ _ ht).2⟩
  · intro i
    have hn : z i ≠ x := fun he ↦ hz i (Or.inl he)
    exact ⟨z i, false, av ⟨Or.inr (mem_range_self i), hn⟩ false,
      fun R S h ↦ (hz' i R S h).symm⟩

private theorem Side.refine {s : Set (X × X)} {c : Cuts} {x y : X}
    {U V : Set ℝ} {ε : ℝ} (h : Side a s c) (h' : Side b (rev s) (rev c))
    (hm : (x, y) ∈ s) (hu : Small s c x ε U) (hv : Small (rev s) (rev c) y ε V) :
    Side a s (insert (U,V) c) := by
  refine ⟨h.single, h.axis, ?_, ?_, ?_⟩
  · intro R S hrs
    rcases hrs with he | hrs
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hu.loc
    exact h.loc hrs
  · intro p i
    by_cases hp : p.proj i ∈ U
    · obtain ⟨k, -, hk⟩ := hu.bound _ hp
      obtain ⟨j, hj⟩ := h.keep hm k
      refine ⟨y, j, ?_⟩
      rintro R S (he | hrs)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact iff_of_true hp (hv.here j)
      exact (hk R S hrs).trans (hj R S hrs)
    obtain ⟨q, j, hj⟩ := h.full p i
    by_cases hq : q.proj j ∈ V
    · obtain ⟨k, -, hk⟩ := hv.bound _ hq
      obtain ⟨z, l, hl, hl'⟩ := hv.spare k
      refine ⟨z, l, ?_⟩
      rintro R S (he | hrs)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact iff_of_false hp hl
      exact (hj R S hrs).trans ((hk S R hrs).trans (hl' S R hrs))
    refine ⟨q, j, ?_⟩
    rintro R S (he | hrs)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact iff_of_false hp hq
    exact hj R S hrs
  · intro p q hp i
    obtain ⟨j, hj⟩ := h.keep hp i
    refine ⟨j, ?_⟩
    rintro R S (he | hrs)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      constructor
      · intro hi
        obtain rfl := hu.avoid hp i hi
        rw [h.single hp hm]
        exact hv.here _
      · intro hj
        obtain rfl := hv.avoid (p := q) (q := p) hp j hj
        have heq : p = x := h'.single (x := q) hp hm
        rw [heq]
        exact hu.here _
    exact hj R S hrs

private def tight (x : X) (ε : ℝ) (U : Set ℝ) :=
  stable U ∧ (∀ i, x.proj i ∈ U) ∧ ∀ t ∈ U, ∃ i, |t - x.proj i| < ε

private theorem Small.tight {s : Set (X × X)} {c : Cuts} {x : X} {ε : ℝ} {U : Set ℝ}
    (h : Small s c x ε U) : tight x ε U := by
  refine ⟨h.loc, h.here, ?_⟩
  intro t ht
  obtain ⟨i, hi, -⟩ := h.bound t ht
  exact ⟨i, hi⟩

private def task (g : ℕ → X → X) (a b : X) (z : X × X × ℕ) : Order.Cofinal (Stage a b) where
  carrier := {P | (∃ x y, (x,y) ∈ P.s ∧ y ≠ g z.2.2 x) ∧ (∃ w, (w,z.2.1) ∈ P.s) ∧
    ∃ y U V, (z.1,y) ∈ P.s ∧ (U,V) ∈ P.c ∧
    tight z.1 ((z.2.2 : ℝ) + 1)⁻¹ U ∧ tight y ((z.2.2 : ℝ) + 1)⁻¹ V}
  isCofinal := by
    intro T
    obtain ⟨q, _, hq⟩ := fresh_rat (T.fs.image Prod.fst)
      (Eventually.of_forall (f := 𝓝 (0 : ℝ)) fun _ ↦ trivial)
    let x := mk q 0 le_rfl
    obtain ⟨P, v, ht, hpx, hvx⟩ := extend T x (g z.2.2 x)
      (fun u hu ↦ hq ⟨(x,u), hu, rfl⟩)
    obtain ⟨Q, w, hq, hw⟩ := add_point P.flip z.2.1
    obtain ⟨R, y, hr, hy⟩ := add_point Q.flip z.1
    have hε : 0 < ((z.2.2 : ℝ) + 1)⁻¹ := by positivity
    obtain ⟨U, hu⟩ := make_small R z.1 hε
    obtain ⟨V, hv⟩ := make_small R.flip y hε
    have hle : P ≤ Q.flip :=
      ⟨fun ⦃p⦄ hp ↦ hq.1 (show p.swap ∈ P.flip.s from hp),
       fun ⦃p⦄ hp ↦ hq.2 (show p.swap ∈ P.flip.c from hp)⟩
    refine ⟨⟨R.s, insert (U,V) R.c, R.fs, R.fc.insert _, R.start, R.l.refine R.r hy hu hv, ?_⟩,
      ⟨⟨x, v, hr.1 (hle.1 hpx), hvx⟩, ⟨w, hr.1 hw⟩, y, U, V, hy, Or.inl rfl, hu.tight, hv.tight⟩,
      ((ht.trans hle).trans hr).trans ⟨Subset.rfl, subset_insert _ _⟩⟩
    rw [rev_insert]
    exact R.flip.l.refine R.flip.r (x := y) (y := z.1) hy hv hu

private theorem continuous_match (f : X → X) (a : X)
    (h : ∀ x, ∀ ε : ℝ, 0 < ε → ∃ U V, tight x ε U ∧ tight (f x) ε V ∧
      ∀ p : X, p ≠ a → p.y = 0 → (p.x : ℝ) ∈ U → (f p).y = 0 ∧ ((f p).x : ℝ) ∈ V) :
    Continuous f := by
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (hasBasis_nhds (f x)).tendsto_right_iff.mpr ?_
  intro ε hε
  obtain ⟨U, V, hu, hv, hm⟩ := h x ε hε
  have nh (i : Bool) : ∀ᶠ t in 𝓝 (x.proj i), t ∈ U :=
    (hu.1 x i).mono fun _ hi ↦ hi.mpr (hu.2.1 _)
  obtain ⟨d, hd, hs⟩ := Metric.eventually_nhds_iff.mp (nh false)
  obtain ⟨d', hd', hs'⟩ := Metric.eventually_nhds_iff.mp (nh true)
  have ht : ({a} \ {x} : Set X)ᶜ ∈ 𝓝 x :=
    ((finite_singleton a).sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [ht, (hasBasis_nhds x).mem_of_mem (lt_min hd hd')] with p hp hp'
  by_cases he : p = x
  · exact he.symm ▸ mem_nhd_self _ _
  have hne : p ≠ a := fun ha ↦ hp ⟨ha, he⟩
  obtain ⟨hy, i, hi⟩ := hp'.resolve_left he
  have hU : (p.x : ℝ) ∈ U := by
    cases i
    · apply hs
      rw [Real.dist_eq]
      exact (lt_min_iff.mp hi).1
    · apply hs'
      rw [Real.dist_eq]
      exact (lt_min_iff.mp hi).2
  obtain ⟨hy', hV⟩ := hm p hne hy hU
  exact Or.inr ⟨hy', hv.2.2 _ hV⟩

private theorem tight.mono {x : X} {δ ε : ℝ} {U : Set ℝ}
    (h : tight x δ U) (he : δ < ε) : tight x ε U := by
  refine ⟨h.1, h.2.1, fun t ht ↦ ?_⟩
  obtain ⟨i, hi⟩ := h.2.2 t ht
  exact ⟨i, hi.trans he⟩

private theorem avoiding (a b : X) (g : ℕ → X → X) :
    ∃ e : X ≃ₜ X, e a = b ∧ ∀ n, ∃ x, e x ≠ g n x := by
  let : Encodable (X × X × ℕ) := Encodable.ofCountable _
  let I := Order.idealOfCofinals (seed a b) (task g a b)
  let R (x y : X) := ∃ P ∈ I, (x,y) ∈ P.s
  have tot (x : X) : ∃ y, R x y := by
    obtain ⟨P, ⟨-, -, y, _, _, hxy, -⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (x,b,0)
    exact ⟨y, P, hp, hxy⟩
  have unique {x y z : X} (h : R x y) (h' : R x z) : y = z := by
    obtain ⟨P, hp, hy⟩ := h
    obtain ⟨Q, hq, hz⟩ := h'
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    exact T.l.single (ht.1 hy) (ht'.1 hz)
  choose f hf using tot
  have bij : Function.Bijective f := by
    constructor
    · intro x y he
      obtain ⟨P, hp, hx⟩ := hf x
      obtain ⟨Q, hq, hy⟩ := hf y
      obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
      rw [he] at hx
      exact T.r.single (x := f y) (ht.1 hx) (ht'.1 hy)
    · intro y
      obtain ⟨P, ⟨-, ⟨x, hxy⟩, -⟩, hp⟩ :=
        Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (a,y,0)
      exact ⟨x, unique (hf x) ⟨P, hp, hxy⟩⟩
  let e := Equiv.ofBijective f bij
  have hr (x : X) : R x (e x) := hf x
  have hs (y : X) : R (e.symm y) y := by simpa using hr (e.symm y)
  have small (x : X) (ε : ℝ) (he : 0 < ε) :
      ∃ P ∈ I, ∃ U V, (U,V) ∈ P.c ∧ tight x ε U ∧ tight (e x) ε V := by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    rw [one_div] at hn
    obtain ⟨P, ⟨-, -, y, U, V, hx, hc, hu, hv⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (x,b,n)
    rw [unique (hr x) ⟨P, hp, hx⟩]
    exact ⟨P, hp, U, V, hc, hu.mono hn, hv.mono hn⟩
  have ea : e a = b :=
    unique (hr a) ⟨seed a b, Order.mem_idealOfCofinals _ _, (seed a b).start⟩
  have avoid (n : ℕ) : ∃ x, e x ≠ g n x := by
    obtain ⟨P, ⟨⟨x, y, hxy, hn⟩, -⟩, hp⟩ :=
      Order.cofinal_meets_idealOfCofinals (seed a b) (task g a b) (a,b,n)
    exact ⟨x, (unique (hr x) ⟨P, hp, hxy⟩).symm ▸ hn⟩
  refine ⟨⟨e, continuous_match e a ?_, continuous_match e.symm b ?_⟩, ea, avoid⟩
  · intro x ε he
    obtain ⟨P, hp, U, V, hc, hu, hv⟩ := small x ε he
    refine ⟨U, V, hu, hv, ?_⟩
    intro p hn hy hU
    obtain ⟨Q, hq, hyq⟩ := hr p
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    have hz := T.l.axis (ht'.1 hyq) hn hy
    obtain ⟨j, hj⟩ := T.l.keep (ht'.1 hyq) false
    have hm := hj U V (ht.2 hc)
    rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hz] at hm
    exact ⟨hz, hm.mp hU⟩
  · intro y ε he
    obtain ⟨P, hp, U, V, hc, hu, hv⟩ := small (e.symm y) ε he
    rw [e.apply_symm_apply] at hv
    refine ⟨V, U, hv, hu, ?_⟩
    intro q hn hy hV
    obtain ⟨Q, hq, hyq⟩ := hs q
    obtain ⟨T, -, ht, ht'⟩ := I.directed P hp Q hq
    have hm : (q,e.symm q) ∈ rev T.s := ht'.1 hyq
    have hz := T.r.axis hm hn hy
    obtain ⟨j, hj⟩ := T.r.keep hm false
    have hk := hj V U (ht.2 hc)
    rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hz] at hk
    exact ⟨hz, hk.mp hV⟩

/-- Any two points of the irrational slope space are related by a homeomorphism,
even if exactly one of them belongs to the axis. -/
theorem homogeneous : HomogeneousSpace X := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he, -⟩ := avoiding a b fun _ ↦ id
  exact ⟨e, he⟩

/-- A further point can be matched to diagonalise against each prescribed map. -/
theorem many_endomorphisms : ¬CountableEndomorphisms X := by
  intro h
  have := h.out
  have : Nonempty C(X, X) := ⟨ContinuousMap.id _⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat C(X, X)
  obtain ⟨e, _, he⟩ := avoiding top top (fun n ↦ g n)
  obtain ⟨n, hn⟩ := hg e.toContinuousMap
  obtain ⟨x, hx⟩ := he n
  exact hx (DFunLike.congr_fun hn x).symm

end IrrationalSlope

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.KTwoHausdorffCompactOpenBasis
section _Consolidated_010

/-!
# KC spaces with compact neighbourhoods; the depth construction

A KC space in which every point has a neighbourhood base of compact sets (in particular one with a
basis of compact open sets) is Hausdorff. A `k₂`-Hausdorff space with a basis of compact open sets,
in which the complement of some point is Hausdorff, is Hausdorff: the argument builds, from a point
`p` and a point `q` inseparable from it, two continuous maps on a compact Hausdorff space whose
coincidence set is not closed (`not_kTwoHausdorff_of_depth`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatP

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A KC space with a neighbourhood base of compact sets is Hausdorff: a compact neighbourhood of
`x` missing `y` is closed, so its interior and complement separate the two points. -/
theorem t2_of_kc_locallyCompact [KCSpace X] [LocallyCompactSpace X] : T2Space X := by
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
  have h1 : T1Space X := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy => ?_
  obtain ⟨K, hK, hKsub, hKc⟩ := local_compact_nhds (isOpen_compl_singleton.mem_nhds hxy)
  have hcl : IsClosed K := KCSpace.isClosed_of_isCompact K hKc
  refine Filter.disjoint_iff.2 ⟨K, hK, Kᶜ, hcl.isOpen_compl.mem_nhds ?_, disjoint_compl_right⟩
  intro hyK
  exact hKsub hyK rfl

/-- A space with a basis of compact open sets is locally compact. -/
theorem locallyCompact_of_prespectral [PrespectralSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKU⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
    exact ⟨K, hKopen.mem_nhds hxK, hKU.trans hUn, hKcomp⟩

/-- A KC space with a basis of compact open sets is Hausdorff. -/
theorem t2_of_kc_prespectral [PrespectralSpace X] [KCSpace X] : T2Space X := by
  have := locallyCompact_of_prespectral (X := X)
  exact t2_of_kc_locallyCompact

section Depth

/-- **The depth construction.** Let `X` be `T₁`, let `C` be a compact Hausdorff neighbourhood of `q`
not containing `p`, and let `p` have a neighbourhood base `{p} ∪ O`, `O` in a filter base `𝒪` of
subsets of `X \ {p}` such that each `O \ O'` (for `O' ⊆ O`) is closed in `X \ {p}`. If `p` and `q`
are inseparable then `X` is not `k₂`-Hausdorff. The two maps are the projection of the closure `M`
of the graph of `w ↦ (O ↦ [w ∈ O])` in `C × 2^𝒪`, and the same map with the points that lie in
every `O` sent to `p`; they agree off the nonempty, nowhere dense closed set of such points. -/
theorem not_kTwoHausdorff_of_depth [T1Space X] {p q : X} {C : Set X} (hCc : IsCompact C)
    [T2Space C] (hCq : C ∈ 𝓝 q) (hpC : p ∉ C) {𝒪 : Set (Set X)}
    (hmem : ∀ O ∈ 𝒪, insert p O ∈ 𝓝 p) (hbase : ∀ N ∈ 𝓝 p, ∃ O ∈ 𝒪, insert p O ⊆ N)
    (hdir : ∀ O₁ ∈ 𝒪, ∀ O₂ ∈ 𝒪, ∃ O₃ ∈ 𝒪, O₃ ⊆ O₁ ∩ O₂)
    (hclosed : ∀ O ∈ 𝒪, ∀ O' ∈ 𝒪, O' ⊆ O → ∀ w, w ≠ p → w ∈ closure (O \ O') → w ∈ O \ O')
    (hinsep : ∀ N ∈ 𝓝 p, ∀ N' ∈ 𝓝 q, (N ∩ N').Nonempty) :
    ¬ CompactTests.KTwoHausdorff X := by
  intro hk
  classical
  have : CompactSpace C := isCompact_iff_compactSpace.1 hCc
  let D : C → (↥𝒪 → Bool) := fun w O => decide (w.val ∈ O.val)
  let e : C → C × (↥𝒪 → Bool) := fun w => (w, D w)
  let M : Set (C × (↥𝒪 → Bool)) := closure (range e)
  have : CompactSpace M := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have hcoord : ∀ O : ↥𝒪, Continuous (fun m : M => m.val.2 O) := fun O =>
    (continuous_apply O).comp (continuous_snd.comp continuous_subtypeVal)
  have hcoord' : ∀ O : ↥𝒪, Continuous (fun z : C × (↥𝒪 → Bool) => z.2 O) := fun O =>
    (continuous_apply O).comp continuous_snd
  let g : M → X := fun m => m.val.1.val
  have hg : Continuous g :=
    continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
  let Z : Set M := {m | ∀ O : ↥𝒪, m.val.2 O = true}
  have hZc : IsClosed Z := by
    have : Z = ⋂ O : ↥𝒪, {m : M | m.val.2 O = true} := by ext m; simp [Z]
    rw [this]
    exact isClosed_iInter fun O => (isClosed_discrete ({true} : Set Bool)).preimage (hcoord O)
  have hpne : ∀ w : C, w.val ≠ p := fun w h => hpC (h ▸ w.property)
  -- monotonicity on the closure of the graph
  have hmono : ∀ O₁ O₂ : ↥𝒪, O₁.val ⊆ O₂.val → ∀ m : M, m.val.2 O₁ = true → m.val.2 O₂ = true := by
    intro O₁ O₂ h m h1
    have hS : IsClosed {z : C × (↥𝒪 → Bool) | z.2 O₁ = false ∨ z.2 O₂ = true} :=
      ((isClosed_discrete ({false} : Set Bool)).preimage (hcoord' O₁)).union
        ((isClosed_discrete ({true} : Set Bool)).preimage (hcoord' O₂))
    have hsub : range e ⊆ {z : C × (↥𝒪 → Bool) | z.2 O₁ = false ∨ z.2 O₂ = true} := by
      rintro _ ⟨c, rfl⟩
      by_cases hc : c.val ∈ O₁.val
      · right; simpa [e, D] using h hc
      · left; simpa [e, D] using hc
    rcases closure_minimal hsub hS m.property with h2 | h2
    · rw [h1] at h2; exact absurd h2 (by simp)
    · exact h2
  -- the point (q, 1)
  have hqC : q ∈ C := mem_of_mem_nhds hCq
  have hq0 : ((⟨q, hqC⟩ : C), fun _ => true) ∈ M := by
    refine mem_closure_iff_nhds.2 fun s hs => ?_
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hs
    obtain ⟨t₁, ht₁, t₂, ht₂, hts⟩ := hs
    rw [nhds_pi, Filter.mem_pi'] at ht₂
    obtain ⟨J, t, ht, hJ⟩ := ht₂
    obtain ⟨u, hu, hut⟩ := mem_nhds_subtype _ _ _ |>.1 ht₁
    have hN : (⋂ O ∈ J, insert p O.val) ∈ 𝓝 p :=
      (Filter.biInter_finset_mem J).2 fun O _ => hmem O.val O.property
    obtain ⟨w, hwN, hwu, hwC⟩ := hinsep _ hN (u ∩ C) (inter_mem hu hCq)
    refine ⟨e ⟨w, hwC⟩, hts ⟨hut hwu, hJ ?_⟩, ⟨_, rfl⟩⟩
    intro O hO
    have hO' : O ∈ J := by simpa using hO
    have hwO : w ∈ O.val := by
      have := mem_iInter₂.1 hwN O hO'
      exact this.resolve_left (hpne ⟨w, hwC⟩)
    have : D ⟨w, hwC⟩ O = true := by simpa [D] using hwO
    rw [show e ⟨w, hwC⟩ = (⟨w, hwC⟩, D ⟨w, hwC⟩) from rfl]
    simp only
    rw [this]
    exact mem_of_mem_nhds (ht O)
  -- the graph misses Z
  have hgraph : ∀ c : C, ¬ ∀ O : ↥𝒪, D c O = true := by
    intro c hc
    obtain ⟨O, hO, hON⟩ := hbase {c.val}ᶜ (isOpen_compl_singleton.mem_nhds (hpne c).symm)
    have := hc ⟨O, hO⟩
    simp only [D, decide_eq_true_eq] at this
    exact hON (mem_insert_of_mem _ this) rfl
  let f : M → X := fun m => if m ∈ Z then p else g m
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.2 fun m => ?_
    by_cases hm : m ∈ Z
    · have hfm : f m = p := by simp [f, hm]
      rw [ContinuousAt, hfm]
      refine Filter.tendsto_def.2 fun N hN => ?_
      obtain ⟨O, hO, hON⟩ := hbase N hN
      have hS : {m' : M | m'.val.2 ⟨O, hO⟩ = true} ∈ 𝓝 m :=
        ((isOpen_discrete ({true} : Set Bool)).preimage (hcoord ⟨O, hO⟩)).mem_nhds (hm _)
      refine Filter.mem_of_superset hS fun m' hm'S => ?_
      change f m' ∈ N
      by_cases hm'Z : m' ∈ Z
      · rw [show f m' = p from by simp [f, hm'Z]]; exact hON (mem_insert _ _)
      · rw [show f m' = g m' from by simp [f, hm'Z]]
        simp only [Z, mem_ofPred_eq, not_forall, Bool.not_eq_true] at hm'Z
        obtain ⟨O₂, hO₂⟩ := hm'Z
        obtain ⟨O₃, hO₃, hO₃sub⟩ := hdir O hO O₂.val O₂.property
        have h3 : m'.val.2 ⟨O₃, hO₃⟩ = false := by
          by_contra hne
          have := hmono ⟨O₃, hO₃⟩ O₂ (hO₃sub.trans inter_subset_right) m'
            (by simpa using hne)
          rw [hO₂] at this; exact absurd this (by simp)
        let A : Set C := {c | c.val ∈ O ∧ c.val ∉ O₃}
        have hT : IsOpen {z : C × (↥𝒪 → Bool) | z.2 ⟨O, hO⟩ = true ∧ z.2 ⟨O₃, hO₃⟩ = false} :=
          ((isOpen_discrete ({true} : Set Bool)).preimage (hcoord' ⟨O, hO⟩)).inter
            ((isOpen_discrete ({false} : Set Bool)).preimage (hcoord' ⟨O₃, hO₃⟩))
        have hwA : m'.val.1 ∈ closure A := by
          refine mem_closure_iff.2 fun V hV hwV => ?_
          obtain ⟨z, ⟨hzV, hzT⟩, c, rfl⟩ := mem_closure_iff.1 m'.property _
            ((hV.preimage continuous_fst).inter hT) ⟨hwV, hm'S, h3⟩
          refine ⟨c, hzV, ?_, ?_⟩
          · simpa [e, D] using hzT.1
          · simpa [e, D] using hzT.2
        have hwX : m'.val.1.val ∈ closure (O \ O₃) :=
          map_mem_closure continuous_subtypeVal hwA fun c hc => hc
        have := hclosed O hO O₃ hO₃ (hO₃sub.trans inter_subset_left) _ (hpne _) hwX
        exact hON (mem_insert_of_mem _ this.1)
    · have hev : f =ᶠ[𝓝 m] g :=
        Filter.eventuallyEq_of_mem (hZc.isOpen_compl.mem_nhds hm) fun m' hm' => by
          simp [f, show m' ∉ Z from hm']
      exact hg.continuousAt.congr hev.symm
  have hcl := hk.out M f g hf hg
  have hEq : {m : M | f m = g m} = Zᶜ := by
    ext m
    by_cases hm : m ∈ Z
    · simp only [mem_ofPred_eq, mem_compl_iff, hm, not_true_eq_false, iff_false]
      rw [show f m = p from by simp [f, hm]]
      exact fun h => hpne m.val.1 h.symm
    · simp only [mem_ofPred_eq, mem_compl_iff, hm, not_false_eq_true, iff_true]
      exact by simp [f, hm]
  rw [hEq, isClosed_compl_iff] at hcl
  have hm0 : (⟨((⟨q, hqC⟩ : C), fun _ => true), hq0⟩ : M) ∈ Z := fun _ => rfl
  obtain ⟨t, ht, htZ⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.1 hcl
  have hm0t : ((⟨q, hqC⟩ : C), fun _ => (true : Bool)) ∈ t := by
    have : (⟨((⟨q, hqC⟩ : C), fun _ => true), hq0⟩ : M) ∈ Subtype.val ⁻¹' t := htZ ▸ hm0
    exact this
  obtain ⟨z, hzt, c, rfl⟩ := mem_closure_iff.1 hq0 t ht hm0t
  have hcZ : (⟨e c, subset_closure ⟨c, rfl⟩⟩ : M) ∈ Z := by
    rw [← htZ]; exact hzt
  exact hgraph c fun O => hcZ O

/-- In a space whose complement of `p` is Hausdorff, a point other than `p` in the closure of a
compact set missing `p` lies in that set. -/
theorem mem_of_mem_closure_of_isCompact {p w : X} [T2Space ↥({p}ᶜ : Set X)] {S : Set X}
    (hS : IsCompact S) (hSp : S ⊆ {p}ᶜ) (hw : w ≠ p) (hwS : w ∈ closure S) : w ∈ S := by
  have hS' : IsCompact (Subtype.val ⁻¹' S : Set ↥({p}ᶜ : Set X)) := by
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hSp]
    exact hS
  have hcl := hS'.isClosed
  have hw' : (⟨w, hw⟩ : ↥({p}ᶜ : Set X)) ∈ closure (Subtype.val ⁻¹' S : Set ↥({p}ᶜ : Set X)) := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
      Subtype.image_preimage_coe, inter_eq_right.2 hSp]
    exact hwS
  rw [hcl.closure_eq] at hw'
  exact hw'

/-- A `k₂`-Hausdorff space with a basis of compact open sets in which the complement of some
point is Hausdorff is Hausdorff. -/
theorem t2_of_kTwoHausdorff_prespectral [CompactTests.KTwoHausdorff X] [PrespectralSpace X]
    (p : X) (hp : T2Space ↥({p}ᶜ : Set X)) : T2Space X := by
  have hT1 : T1Space X := by
    have := CompactTests.k2h_us (X := X)
    exact t1Space_of_uniqueSequentialLimitsSpace
  have hbasis : ∀ {x : X} {W : Set X}, IsOpen W → x ∈ W →
      ∃ V, IsOpen V ∧ IsCompact V ∧ x ∈ V ∧ V ⊆ W := by
    intro x W hW hx
    obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKW⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hW
    exact ⟨K, hKo, hKc, hxK, hKW⟩
  have key : ∀ q : X, q ≠ p → ¬ ∀ N ∈ 𝓝 p, ∀ N' ∈ 𝓝 q, (N ∩ N').Nonempty := by
    intro q hq hinsep
    obtain ⟨U, hUo, hUc, hqU, hUsub⟩ :=
      hbasis isOpen_compl_singleton (show q ∈ ({p}ᶜ : Set X) from hq)
    have : T2Space ↥U := (Topology.IsEmbedding.inclusion hUsub).t2Space
    let 𝒪 : Set (Set X) := {O | ∃ V, IsOpen V ∧ IsCompact V ∧ p ∈ V ∧ O = V \ {p}}
    refine not_kTwoHausdorff_of_depth (p := p) (q := q) (C := U) (𝒪 := 𝒪) hUc
      (hUo.mem_nhds hqU) (fun h => hUsub h rfl) ?_ ?_ ?_ ?_ hinsep inferInstance
    · rintro _ ⟨V, hVo, -, hpV, rfl⟩
      rw [insert_sdiff_singleton, insert_eq_of_mem hpV]
      exact hVo.mem_nhds hpV
    · intro N hN
      obtain ⟨W, hWN, hWo, hpW⟩ := mem_nhds_iff.1 hN
      obtain ⟨V, hVo, hVc, hpV, hVW⟩ := hbasis hWo hpW
      refine ⟨V \ {p}, ⟨V, hVo, hVc, hpV, rfl⟩, ?_⟩
      rw [insert_sdiff_singleton, insert_eq_of_mem hpV]
      exact hVW.trans hWN
    · rintro _ ⟨V₁, hV₁o, -, hpV₁, rfl⟩ _ ⟨V₂, hV₂o, -, hpV₂, rfl⟩
      obtain ⟨V, hVo, hVc, hpV, hV⟩ := hbasis (hV₁o.inter hV₂o) ⟨hpV₁, hpV₂⟩
      exact ⟨V \ {p}, ⟨V, hVo, hVc, hpV, rfl⟩,
        fun x hx => ⟨⟨(hV hx.1).1, hx.2⟩, ⟨(hV hx.1).2, hx.2⟩⟩⟩
    · rintro _ ⟨V, hVo, hVc, hpV, rfl⟩ _ ⟨V', hV'o, -, hpV', rfl⟩ hsub w hwp hw
      have hdiff : (V \ {p}) \ (V' \ {p}) = V \ V' := by
        ext x
        constructor
        · rintro ⟨⟨hxV, hxp⟩, hx'⟩
          exact ⟨hxV, fun h => hx' ⟨h, hxp⟩⟩
        · rintro ⟨hxV, hxV'⟩
          exact ⟨⟨hxV, fun h => hxV' (h ▸ hpV')⟩, fun h => hxV' h.1⟩
      rw [hdiff] at hw ⊢
      exact mem_of_mem_closure_of_isCompact (hVc.diff hV'o)
        (fun x hx h => hx.2 (by rw [mem_singleton_iff.1 h]; exact hpV')) hwp hw
  refine t2Space_iff_disjoint_nhds.2 fun a b hab => ?_
  by_contra hnd
  have hinsep : ∀ N ∈ 𝓝 a, ∀ N' ∈ 𝓝 b, (N ∩ N').Nonempty := by
    intro N hN N' hN'
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hnd (Filter.disjoint_iff.2 ⟨N, hN, N', hN', Set.disjoint_iff_inter_eq_empty.2 h⟩)
  by_cases ha : a = p
  · subst ha
    exact key b hab.symm hinsep
  by_cases hb : b = p
  · subst hb
    exact key a ha fun N hN N' hN' => by rw [inter_comm]; exact hinsep N' hN' N hN
  have hHo : IsOpen ({p}ᶜ : Set X) := isOpen_compl_singleton
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    t2_separation (X := ↥({p}ᶜ : Set X)) (x := ⟨a, ha⟩) (y := ⟨b, hb⟩)
      (fun h => hab (congrArg Subtype.val h))
  obtain ⟨z, hzU, hzV⟩ := hinsep (Subtype.val '' U)
    ((hHo.isOpenMap_subtypeVal U hU).mem_nhds ⟨_, haU, rfl⟩) (Subtype.val '' V)
    ((hHo.isOpenMap_subtypeVal V hV).mem_nhds ⟨_, hbV, rfl⟩)
  obtain ⟨u, huU, rfl⟩ := hzU
  obtain ⟨v, hvV, hv⟩ := hzV
  have := Subtype.ext hv
  subst this
  exact Set.disjoint_left.1 hUV huU hvV

end Depth

end TopologyByExample.SatP

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.WedgeRigid
section _Consolidated_011

/-!
# Marking one point of a uniquely homogeneous space

Wedging a uniquely homogeneous T₁ space with Sierpiński space forces
all homeomorphisms to be trivial. Any nontrivial ultraconnected rigid
summand with a closed point has the same effect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem restrict_embedding {e : X → Y} (he : IsEmbedding e)
    (h : Y ≃ₜ Y) (hs : h '' range e = range e) :
    ∃ f : X ≃ₜ X, ∀ x, e (f x) = h (e x) := by
  let i := he.toHomeomorph
  let f := i.trans ((h.image _).trans ((_root_.Homeomorph.setCongr hs).trans i.symm))
  refine ⟨f, fun x ↦ ?_⟩
  exact congrArg Subtype.val (i.apply_symm_apply
    ((_root_.Homeomorph.setCongr hs) ((h.image _) (i x))))

namespace WedgeAt

variable {x₀ : X} {y₀ : Y} [T1Space X] [UltraconnectedSpace Y]

local notation "W" => WedgeAt X Y x₀ y₀
local notation "L" => (inl : X → W)
local notation "R" => (inr : Y → W)

private theorem glue_closure (hy : IsClosed ({y₀} : Set Y)) (y : Y) :
    (glue : W) ∈ closure {R y} := by
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y₀ y
  rw [hy.closure_eq, mem_singleton_iff] at hz
  subst z
  rw [← image_singleton, closure_image_inr isClosed_singleton]
  exact ⟨y₀, hz', inr_base⟩

private theorem closed_points (hy : IsClosed ({y₀} : Set Y)) (z : W) :
    z ∈ range L ↔ IsClosed {z} := by
  constructor
  · rintro ⟨x, rfl⟩
    rw [← image_singleton]
    exact isClosed_image_inl hy isClosed_singleton
  intro h
  have hz : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
  rcases hz with hz | ⟨y, rfl⟩
  · exact hz
  have he := glue_closure (x₀ := x₀) hy y
  rw [h.closure_eq, mem_singleton_iff] at he
  exact ⟨x₀, inl_base.trans he⟩

private theorem other_closure [Nontrivial Y] (hy : IsClosed ({y₀} : Set Y)) :
    closure (range L)ᶜ = range R := by
  have hr : (range L)ᶜ ⊆ range R := by
    intro z hz
    have h : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
    exact h.resolve_left hz
  refine Subset.antisymm (closure_minimal hr
    (isClosedEmbedding_inr isClosed_singleton).isClosed_range) ?_
  intro z hz
  by_cases he : z ∈ range L
  · have hh : z ∈ range L ∩ range R := ⟨he, hz⟩
    rw [range_inl_inter_range_inr, mem_singleton_iff] at hh
    subst z
    obtain ⟨y, hne⟩ := exists_ne y₀
    refine closure_mono (singleton_subset_iff.mpr ?_) (glue_closure hy y)
    rintro ⟨x, hx⟩
    exact hne (inl_eq_inr_iff.mp hx).2
  exact subset_closure he

/-- In a wedge with a nontrivial rigid ultraconnected summand the T₁ summand
is invariant, and its attaching point is fixed. -/
theorem rigid_of_unique [Nontrivial Y] [RigidSpace Y] [UniquelyHomogeneousSpace X]
    (hy : IsClosed ({y₀} : Set Y)) : RigidSpace W := by
  constructor
  intro h
  have hl : h '' range L = range L := by
    ext z
    obtain ⟨w, rfl⟩ := h.surjective z
    rw [h.injective.mem_set_image, closed_points hy, closed_points hy, ← image_singleton,
      h.isClosed_image]
  have hr : h '' range R = range R := by
    rw [← other_closure hy, h.image_closure, image_compl_eq h.bijective, hl]
  obtain ⟨g, hg⟩ := restrict_embedding (isClosedEmbedding_inr isClosed_singleton).isEmbedding h hr
  rw [RigidSpace.out g] at hg
  obtain ⟨f, hf⟩ := restrict_embedding (isClosedEmbedding_inl hy).isEmbedding h hl
  have he : f x₀ = x₀ := by
    apply inl_injective (y₀ := y₀) (x₀ := x₀)
    rw [hf, inl_base, ← inr_base, ← hg]
    rfl
  have hid : f = _root_.Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out x₀ x₀).unique he rfl
  rw [hid] at hf
  apply Homeomorph.ext
  intro z
  have hz : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
  rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact (hf x).symm
  exact (hg y).symm

end WedgeAt

namespace ClosedPointWedge

/-- A nontrivial ultraconnected rigid space marks the basepoint of a uniquely
homogeneous T₁ space. -/
theorem rigid_of_unique [HasClosedPoint X] [hy : HasClosedPoint Y]
    [T1Space X] [UniquelyHomogeneousSpace X] [UltraconnectedSpace Y] [Nontrivial Y]
    [RigidSpace Y] : RigidSpace (ClosedPointWedge X Y) :=
  (Homeomorph.rigidSpace_iff equivWedgeAt).mpr
    (WedgeAt.rigid_of_unique (isClosed_canonicalBasepoint hy))

end ClosedPointWedge

end TopologyByExample

end
end _Consolidated_011
