/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikeRepresentation
public import TopologyByExample.Theorems.InverseLimitConjugacy
public import TopologyByExample.Theorems.MonotoneInverseLimits
public import TopologyByExample.Theorems.ContinuumArcs

/-!
# Arc-like continua as inverse limits of arcs with onto bonds

Uniformly small construction errors keep every actual coordinate image
nondegenerate. Restricting the system to those images makes the bonding maps
onto. Each image is a compact connected subset of the real interval and hence
an arc; coordinate conjugacies give an inverse sequence of unit intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Small uniform construction errors force every actual coordinate image to be nondegenerate. -/
theorem nontrivial_projection_range (D : ApproximateSystem X)
    (hsmall : ∀ i, D.radius i ≤ 1 / 8) (i : ℕ) :
    Nontrivial (range (projection (X := fun _ ↦ I) D.bonding i)) := by
  obtain ⟨x, hx⟩ := D.onto i 0
  obtain ⟨y, hy⟩ := D.onto i 1
  let a : range (projection (X := fun _ ↦ I) D.bonding i) :=
    ⟨D.limitCoordinate i x, ⟨D.limitMap x, rfl⟩⟩
  let b : range (projection (X := fun _ ↦ I) D.bonding i) :=
    ⟨D.limitCoordinate i y, ⟨D.limitMap y, rfl⟩⟩
  refine ⟨⟨a, b, ?_⟩⟩
  intro he
  have he' : D.limitCoordinate i x = D.limitCoordinate i y := congrArg Subtype.val he
  have htri := dist_triangle (D.coordinate i x) (D.limitCoordinate i x) (D.coordinate i y)
  have herrx := D.dist_coordinate_limit_le i x
  have herry := D.dist_coordinate_limit_le i y
  rw [he'] at htri herrx
  rw [dist_comm (D.limitCoordinate i y)] at htri
  have hdist : dist (D.coordinate i x) (D.coordinate i y) = 1 := by
    rw [hx, hy]
    norm_num [Subtype.dist_eq, Real.dist_eq]
  rw [hdist] at htri
  linarith [hsmall i]

/-- An arc-like compact metric space is homeomorphic to an inverse limit of unit intervals
with surjective bonding maps. -/
theorem HasIntervalMaps.exists_onto_inverse_limit_homeomorph (hX : HasIntervalMaps X) :
    ∃ f : ℕ → C(I, I), (∀ n, Function.Surjective (f n)) ∧
      Nonempty (X ≃ₜ Limit (X := fun _ ↦ I) f) := by
  classical
  obtain ⟨D, hsmall, _⟩ := hX.exists_smallRadiusSystem
  let S : ℕ → Set I := fun n ↦ range (projection (X := fun _ ↦ I) D.bonding n)
  let : ∀ n, CompactSpace (S n) := fun n ↦ isCompact_iff_compactSpace.mp
    (isCompact_range (projection (X := fun _ ↦ I) D.bonding n).continuous)
  let : ∀ n, ConnectedSpace (S n) := fun n ↦ isConnected_iff_connectedSpace.mp
    (isConnected_projection_range (X := fun _ ↦ I) D.bonding n)
  let : ∀ n, Nontrivial (S n) := nontrivial_projection_range D hsmall
  have he (n : ℕ) : Nonempty (S n ≃ₜ I) :=
    exists_homeomorph_unitInterval_of_injective_real
      (continuous_subtypeVal.comp continuous_subtypeVal)
      (Subtype.val_injective.comp Subtype.val_injective)
  let e : ∀ n, S n ≃ₜ I := fun n ↦ (he n).some
  let g := restrictBonding (X := fun _ ↦ I) D.bonding S
    (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding)
  have hg : ∀ n, Function.Surjective (g n) :=
    surjective_restrict_projection_ranges (X := fun _ ↦ I) D.bonding
  let j := restrictInclusion (X := fun _ ↦ I) D.bonding S
    (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding)
  have hj : Function.Bijective j :=
    ⟨injective_restrictInclusion (X := fun _ ↦ I) D.bonding S
      (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding),
      surjective_restrictInclusion_projection_ranges (X := fun _ ↦ I) D.bonding⟩
  let J : Limit (X := fun n ↦ S n) g ≃ₜ Limit (X := fun _ ↦ I) D.bonding :=
    j.continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective j hj)
  let f := conjugateBonding (X := fun n ↦ S n) (Y := fun _ ↦ I) g e
  let E : Limit (X := fun n ↦ S n) g ≃ₜ Limit (X := fun _ ↦ I) f :=
    homeomorphOfConjugacy g f e (conjugateBonding_apply g e)
  exact ⟨f, surjective_conjugateBonding g e hg, ⟨D.homeomorph.trans (J.symm.trans E)⟩⟩

end TopologyByExample.ArcLike
