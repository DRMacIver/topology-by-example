/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomLines
public import TopologyByExample.Theorems.ProjectionBottomTag
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle015
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import all TopologyByExample.Theorems.ProjectionCH
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Sphere attachments to open extensions

Attaching a two-sphere at the focal point changes the H-space and
cozero-complementation answers. The wedge is homotopy equivalent to the
sphere, and the retraction has path-connected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology Set

namespace TopologyByExample.IndependentProjection

namespace Bottom

open CWComplexes CWManifolds OpenExtension WedgeAt

variable {X : Type} [TopologicalSpace X] {t : List ℕ}

omit [TopologicalSpace X] in
private theorem size_tag (s : Tag.S) :
    #(WedgeAt Tag.S (OpenExtension X) s point) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 := by
  let W := WedgeAt Tag.S (OpenExtension X) s point
  refine ⟨fun h ↦ size_iff.mp ((mk_le_of_injective
    (inr_injective (X := Tag.S) (Y := OpenExtension X) (x₀ := s) (y₀ := point))).trans_lt h),
    fun h ↦ ?_⟩
  have surj : Function.Surjective (Sum.elim inl inr : Tag.S ⊕ OpenExtension X → W) := by
    intro z
    rcases Tag.parts z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨Sum.inl a, rfl⟩
    exact ⟨Sum.inr b, rfl⟩
  apply (mk_le_of_surjective surj).trans_lt
  rw [mk_sum, lift_id, lift_id]
  exact add_lt_of_lt (aleph0_le_continuum.trans (cantor 𝔠).le)
    ((mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
      (X := Tag.S)).trans_lt (cantor _)) (size_iff.mpr h)

open ClosedPointWedge in
private theorem equiv_tag (h : HasClosedPoint Tag.S) :
    Nonempty (ClosedPointWedge Tag.S (OpenExtension X) ≃ₜ
      WedgeAt Tag.S (OpenExtension X) (canonicalBasepoint h) point) := by
  have hx := hasClosedPoint_openExtension (X := X)
  have eq : point = canonicalBasepoint hx :=
    point_mem_of_isClosed (isClosed_canonicalBasepoint hx) (singleton_nonempty _)
  rw [eq]
  exact ⟨equivWedgeAt⟩

open CompactHausdorff PolishSpaces

/-- The closed points of the attached sphere suffice to cover the wedge
by any given neighbourhood assignment. -/
theorem sphere_d (s : Tag.S) :
    VanDouwenDSpace (WedgeAt Tag.S (OpenExtension X) s point) := by
  let W := WedgeAt Tag.S (OpenExtension X) s point
  intro N hn
  have ho (a : Tag.S) : IsOpen (N (inl a)) := (hn _).2
  have hu : Set.univ ⊆ ⋃ a : Tag.S, N (inl a) := by
    intro z _
    rcases Tag.parts z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact mem_iUnion.mpr ⟨a, (hn _).1⟩
    have hg : (glue : W) ∈ N (inl s) := inl_base ▸ (hn (inl s)).1
    exact mem_iUnion.mpr ⟨s, SatX2.Wedge.inr_mem_of_glue_mem isClosed_singleton_point
      (ho s) hg b⟩
  have hc : CompactSpace W := WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  obtain ⟨f, hf⟩ := isCompact_univ.elim_finite_subcover _ ho hu
  let D : Set W := inl '' (f : Set Tag.S)
  have hd : D ⊆ closedPoints W := by
    rintro _ ⟨a, _, rfl⟩
    change IsClosed ({inl a} : Set W)
    simpa only [image_singleton] using isClosed_image_inl (x₀ := s)
      (isClosed_singleton_point (X := X)) (isClosed_singleton (x := a))
  refine ⟨D, isClosed_image_inl isClosed_singleton_point f.finite_toSet.isClosed,
    (f.finite_toSet.image _).isDiscrete_of_subset_closedPoints hd, eq_univ_of_forall fun z ↦ ?_⟩
  obtain ⟨a, ha, hz⟩ := mem_iUnion₂.mp (hf (mem_univ z))
  exact mem_iUnion₂.mpr ⟨inl a, mem_image_of_mem _ ha, hz⟩

/-- Attach a sphere instead of leaving the open extension contractible. -/
theorem Base.tagInputs [Nonempty X] (b : Base X t) (h₅ : 5 ∈ t) (h₂₃ : 23 ∈ t)
    (allowed : ∀ k ∈ t, k ∈ [4, 5, 12, 15, 17, 21, 23]) :
    Inputs (Generators.changes t) := by
  have outside (k : ℕ) (hk : k ∉ [4, 5, 12, 15, 17, 21, 23]) : k ∉ t :=
    fun h ↦ hk (allowed k h)
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have : Nontrivial Tag.S := Sphere.nontrivial
  have hs : HasClosedPoint Tag.S := ⟨Classical.arbitrary _, isClosed_singleton⟩
  have := hasClosedPoint_openExtension (X := X)
  let s := ClosedPointWedge.canonicalBasepoint hs
  let W := WedgeAt Tag.S (OpenExtension X) s point
  obtain ⟨e⟩ := equiv_tag (X := X) hs
  let he : ContinuousMap.HomotopyEquiv W Tag.S :=
    (SatX2.Wedge.homotopyEquivLeft isClosed_singleton_point).symm
  have := b.normal
  have := b.group
  have : CompactOpenHomeoGroup Tag.S := HomeoGroups.compact_t2_compactOpenHomeoGroup
  have : CompletelyNormalSpace W :=
    (completelyNormalSpace_iff isClosed_singleton isClosed_singleton_point).mpr
      ⟨inferInstance, inferInstance⟩
  have : SimplyConnectedSpace W := he.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  have : CompactSpace W := WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  have := para_of_lindelof (X := W)
  have := PolishSpaces.dimAtMostOne_of_ultraconnected (X := OpenExtension X)
  have := cw_locallyPathConnected (X := Tag.S)
  have ha : LocallyInjectivelyPathConnectedSpace Tag.S :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  have hw : WeightAtMostContinuum Tag.S :=
    weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  have hr : RadialSpace Tag.S := frechetUrysohn_radial
  have hf : FiniteRationalHomology W := by
    obtain ⟨_, h⟩ := cw_compact_hasEuler_all Tag.S
    obtain ⟨N, hn⟩ := Filter.eventually_atTop.mp (h ℚ).bounded
    refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hn n hN
      exact (homotopyEquivSingularHomologyEquiv ℚ he n).toEquiv.subsingleton
    · have := (h ℚ).finite n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ he n).symm
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ hf, fun i hi ↦ ?_⟩
  fin_cases i
  · exact iff_of_true collectionwise_of_lindelof (outside 1 (by decide))
  · exact iff_of_true ((Homeomorph.finiteDimensionalSpace_iff e).mp
      (wedge_finiteDimensional_iff.mpr ⟨cw_compact_finiteDimensional,
        dimAtMostOne_finiteDimensional⟩)) (outside 2 (by decide))
  · exact iff_of_true LocalHomotopy.weak_of_simple (outside 3 (by decide))
  · exact (locallyInjectivelyPathConnectedSpace_iff isClosed_singleton
      isClosed_singleton_point).trans ((and_iff_right ha).trans b.arcs)
  · exact iff_of_false (fun _ : ClosedRetracts W ↦ OpenExtension.not_t1Space (X := X)
      ((t1Space_iff isClosed_singleton isClosed_singleton_point).mp
        (t1_of_closedRetracts (X := W))).2) (not_not.mpr h₅)
  · exact iff_of_true meta_of_para (outside 6 (by decide))
  · exact iff_of_true (sphere_d s) (outside 7 (by decide))
  · exact iff_of_true ((Homeomorph.radialSpace_iff e).mp
      (wedge_radial_iff.mpr ⟨hr, OpenExtension.radial_iff.mpr b.radial⟩)) (outside 8 (by decide))
  · exact iff_of_true simplyConnected_abelianFundamentalGroup (outside 9 (by decide))
  · exact iff_of_true shrinking_of_normal_paracompact (outside 10 (by decide))
  · exact (hi (by decide)).elim
  · exact tag_alpha.trans b.alpha
  · exact (hi (by decide)).elim
  · exact iff_of_false (Tag.not_hSpace (contraction X)) (outside 14 (by decide))
  · exact (size_tag s).trans b.size
  · exact iff_of_false (fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le
      (X := W) h (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace))
      (outside 16 (by decide))
  · exact (Homeomorph.weightAtMostContinuum_iff e).symm.trans
      (wedge_weightAtMostContinuum_iff.trans ((and_iff_right hw).trans
        (OpenExtension.weight_iff.trans b.weight)))
  · exact (hi (by decide)).elim
  · have := wedge_baireSpace (inferInstance : BaireSpace Tag.S)
      (OpenExtension.baireSpace_iff.mpr b.baire)
    exact iff_of_true e.baireSpace (outside 19 (by decide))
  · exact iff_of_true (semiContractible_of_equiv he
      (LocalHomotopy.semi_of_lc (LocalHomotopy.lc_of_local Local.localContractible)))
      (outside 20 (by decide))
  · exact tag_pi.trans b.piChar
  · exact iff_of_true ((trivialFirstHomologySpace_iff_of_homotopyEquiv he).mpr
      sphere_trivialFirstHomology) (outside 22 (by decide))
  · exact iff_of_false tag_not_cozero (not_not.mpr h₂₃)
  · exact (hi (by decide)).elim
  · exact iff_of_true ((torsionFreeHomologySpace_iff_of_homotopyEquiv he).mpr
      sphere_torsionFreeHomology) (outside 25 (by decide))
  · exact iff_of_true WeaklyLindelofSpace.of_lindelof (outside 26 (by decide))
  · exact iff_of_true (inferInstance : CompletelyNormalSpace W) (outside 27 (by decide))
  · exact (hi (by decide)).elim
  · exact iff_of_true (inferInstance : CompactlyCoherentSpace W) (outside 29 (by decide))
  · exact iff_of_true ((finitelyGeneratedHomologySpace_iff_of_homotopyEquiv he).mpr
      cw_compact_finitelyGeneratedHomology) (outside 30 (by decide))
  · exact iff_of_true ((Homeomorph.countableDimensionalSpace_iff e).mp
      (wedge_countableDimensional_iff.mpr ⟨CWComplexes.countableDimensional,
        OpenExtension.countableDimensional_iff.mpr b.dim⟩)) (outside 31 (by decide))
  · exact iff_of_true tag_group (outside 32 (by decide))

end Bottom

/-- A two-sphere at the bottom of the extended compact ordinal interval. -/
theorem inputs_bottomOrdinalSphere : Inputs (Generators.changes [4, 5, 21, 23]) := by
  have h := (Bottom.ordinal 23 (.inr rfl)).tagInputs (by decide) (by decide) (by simp)
  rw [show Generators.changes [4, 5, 21, 23] = Generators.changes [4, 5, 23, 21] by
    funext i; simp [Generators.changes, or_comm]]
  exact h

/-- A two-sphere at the bottom of the extended large sum of lines. -/
theorem inputs_bottomLinesSphere : Inputs (Generators.changes [5, 15, 17, 23]) := by
  have h := (Bottom.lines 23 (.inr rfl)).tagInputs (by decide) (by decide) (by simp)
  rw [show Generators.changes [5, 15, 17, 23] = Generators.changes [5, 23, 15, 17] by
    funext i; simp [Generators.changes, or_comm, or_assoc]]
  exact h

end TopologyByExample.IndependentProjection
