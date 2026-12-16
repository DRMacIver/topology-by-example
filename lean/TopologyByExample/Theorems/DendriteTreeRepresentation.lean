/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteFiniteTrees
public import TopologyByExample.Theorems.IndecomposableInverseLimits

/-!
# Actual inverse sequences of finite arc hulls

Successively accumulating finite nets gives nested finite arc hulls. Their
first-point retractions are onto and commute, and their uniform error tends
to zero. The compatible retractions therefore give an actual homeomorphism
from the dendrite to the inverse limit of its finite hulls.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X)

/-- A chosen finite set giving error less than the prescribed reciprocal scale. -/
def approximationNet (n : ℕ) : Finset X :=
  (exists_finiteTreeRetraction_close hX a (ε := 1 / ((n : ℝ) + 1)) (by positivity)).choose

/-- Accumulate all earlier finite nets so that the finite hulls are nested. -/
def approximationVertices (n : ℕ) : Finset X := by
  classical
  exact (Finset.range (n + 1)).biUnion (approximationNet hX a)

/-- The accumulated endpoint sets are increasing. -/
theorem monotone_approximationVertices : Monotone (approximationVertices hX a) := by
  classical
  intro m n hmn
  exact Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.range_mono (by omega))

/-- The current net is included in the accumulated endpoint set. -/
theorem approximationNet_subset (n : ℕ) :
    approximationNet hX a n ⊆ approximationVertices hX a n := by
  classical
  exact Finset.subset_biUnion_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_self n))

/-- The finite arc hull at a stage of the approximation. -/
def treeCarrier (n : ℕ) : Set X := finiteArcHull a (approximationVertices hX a n)

/-- The actual stage space of the finite-tree approximation. -/
abbrev TreeStage (n : ℕ) := treeCarrier hX a n

instance (n : ℕ) : CompactSpace (TreeStage hX a n) :=
  isCompact_iff_compactSpace.mp (isCompact_finiteArcHull hX a _)

instance (n : ℕ) : Nonempty (TreeStage hX a n) :=
  ⟨⟨a, root_mem_finiteArcHull a _⟩⟩

instance (n : ℕ) : ConnectedSpace (TreeStage hX a n) :=
  isConnected_iff_connectedSpace.mp
    ⟨⟨a, root_mem_finiteArcHull a _⟩, isPreconnected_finiteArcHull hX a _⟩

/-- The stage sets are increasing. -/
theorem monotone_treeCarrier : Monotone (treeCarrier hX a) := fun _ _ hmn ↦
  finiteArcHull_mono a (monotone_approximationVertices hX a hmn)

/-- The continuous retraction from the original space onto a finite stage. -/
def treeCoordinate (n : ℕ) : C(X, TreeStage hX a n) :=
  finiteTreeRetraction hX a (approximationVertices hX a n)

/-- The stage retractions approximate the identity with an explicit error bound. -/
theorem treeCoordinate_close (n : ℕ) (x : X) :
    dist (treeCoordinate hX a n x).val x < 1 / ((n : ℝ) + 1) :=
  (exists_finiteTreeRetraction_close hX a (ε := 1 / ((n : ℝ) + 1))
    (by positivity)).choose_spec _ (approximationNet_subset hX a n) x

/-- The stage retraction fixes the stage pointwise. -/
theorem treeCoordinate_apply (n : ℕ) (x : TreeStage hX a n) :
    treeCoordinate hX a n x.val = x := finiteTreeRetraction_apply hX a _ x

/-- Each coordinate retraction is surjective. -/
theorem surjective_treeCoordinate (n : ℕ) : Function.Surjective (treeCoordinate hX a n) :=
  surjective_finiteTreeRetraction hX a _

/-- The bonding map is the restriction of the earlier first-point retraction. -/
def treeBonding (n : ℕ) : C(TreeStage hX a (n + 1), TreeStage hX a n) :=
  (treeCoordinate hX a n).comp ⟨Subtype.val, continuous_subtypeVal⟩

/-- The stage retractions satisfy the bonding equations exactly. -/
theorem treeBonding_coordinate (n : ℕ) (x : X) :
    treeBonding hX a n (treeCoordinate hX a (n + 1) x) = treeCoordinate hX a n x :=
  finiteTreeRetraction_comp hX a (monotone_approximationVertices hX a (Nat.le_succ n)) x

/-- Every finite-tree bonding retraction is onto. -/
theorem surjective_treeBonding (n : ℕ) : Function.Surjective (treeBonding hX a n) := by
  intro x
  refine ⟨⟨x.val, monotone_treeCarrier hX a (Nat.le_succ n) x.property⟩, ?_⟩
  exact treeCoordinate_apply hX a n x

/-- The continuous map into the actual finite-tree inverse limit. -/
def treeLimitMap : C(X,
    SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n) (treeBonding hX a)) :=
  SequentialInverseLimit.lift (X := fun n ↦ TreeStage hX a n) _
    (treeCoordinate hX a) (treeBonding_coordinate hX a)

/-- Uniform approximation makes the compatible coordinate map injective. -/
theorem injective_treeLimitMap : Function.Injective (treeLimitMap hX a) := by
  intro x y he
  by_contra hxy
  have hdist : 0 < dist x y := dist_pos.mpr hxy
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < dist x y / 3 by positivity)
  have hnxy : treeCoordinate hX a n x = treeCoordinate hX a n y :=
    congrArg (fun z : SequentialInverseLimit.Limit
      (X := fun n ↦ TreeStage hX a n) (treeBonding hX a) ↦ z.val n) he
  have hx := treeCoordinate_close hX a n x
  have hy := treeCoordinate_close hX a n y
  have htri := dist_triangle x (treeCoordinate hX a n x).val y
  rw [dist_comm x (treeCoordinate hX a n x).val] at htri
  rw [hnxy] at hx htri
  linarith

/-- Surjective coordinates and compactness make the inverse-limit map surjective. -/
theorem surjective_treeLimitMap : Function.Surjective (treeLimitMap hX a) := by
  intro z
  apply (SequentialInverseLimit.mem_compact_iff_projections (X := fun n ↦ TreeStage hX a n)
    (treeBonding hX a)
    (isCompact_range (treeLimitMap hX a).continuous) z).mpr
  intro n
  obtain ⟨x, hx⟩ := surjective_treeCoordinate hX a n (z.val n)
  exact ⟨treeLimitMap hX a x, mem_range_self x, hx⟩

/-- A dendrite is homeomorphic to the actual inverse limit of its nested finite arc hulls. -/
def treeLimitHomeomorph : X ≃ₜ
    SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n) (treeBonding hX a) :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective (treeLimitMap hX a)
    ⟨injective_treeLimitMap hX a, surjective_treeLimitMap hX a⟩)
      (treeLimitMap hX a).continuous

end TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteTheory

/-- The finite-hull construction supplies an actual inverse-limit homeomorphism. -/
theorem exists_finiteTree_inverseLimit_homeomorph {X : Type*} [MetricSpace X] [CompactSpace X]
    [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)
        (a : X) :
    Nonempty (X ≃ₜ SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n)
      (treeBonding hX a)) := ⟨treeLimitHomeomorph hX a⟩

end TopologyByExample.DendriteTheory
