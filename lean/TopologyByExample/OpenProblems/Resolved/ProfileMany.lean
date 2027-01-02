/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.TorsionLocalOrbits

/-!
# Uncountable periodic homeomorphism groups from commuting involutions

Two almost disjoint motion spaces whose homeomorphisms include the infinite products of commuting
involutions, and the sum of one of them with two isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion MotionSpace

namespace Many

open HomeomorphismProfiles HomeoGroups

/-- **TBE-OP-6329.** Infinite subproducts give an uncountable periodic group.
The initial transposition has no fixed points. -/
public theorem op6329 : HomeomorphismProfile00001111101101001001000 :=
  ⟨MotionSpace true true .all, inferInstance, inferInstance, inferInstance,
    not_compactSpace ReserveFilter.noConfusion, not_t2Space, inferInstance,
    not_countableHomeomorphismGroup rfl, compactOpenHomeoGroup ReserveFilter.noConfusion,
    not_homeomorphismFixedPointProperty rfl, inferInstance, not_countableDenseHomogeneousSpace⟩

assert_standard_axioms op6329

/-- **TBE-OP-6349.** Restriction to the first kernel gives the fixed point property. -/
public theorem op6349 : HomeomorphismProfile00001111101111001001000 :=
  ⟨MotionSpace false true .all, inferInstance, inferInstance, inferInstance,
    not_compactSpace ReserveFilter.noConfusion, not_t2Space, inferInstance,
    not_countableHomeomorphismGroup rfl, compactOpenHomeoGroup ReserveFilter.noConfusion,
    homeomorphismFixedPointProperty rfl, inferInstance, not_countableDenseHomogeneousSpace⟩

assert_standard_axioms op6349

/-- **TBE-OP-6611.** Adjoin two isolated points to the example without HFPP. -/
public theorem op6611 : HomeomorphismProfile00001100001101001000000 := by
  obtain ⟨X, t, h2, htor, hk, ht, h1, hh, hc, hf, hl, hcd⟩ := op6329
  have : SeparableSpace X := by
    by_contra hn
    exact hcd ⟨fun A _ h d _ _ ↦ (hn ⟨⟨A, h, d⟩⟩).elim⟩
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hk inferInstance
  have hi : ¬ HasIsolatedPoint X := by
    rintro ⟨x, hx⟩
    have hd : DiscreteTopology X := by
      apply discreteTopology_iff_isOpen_singleton.2
      intro y
      obtain ⟨f, he, -⟩ := (stronglyTwoHomogeneous_bihomogeneous (X := X)).out x y
      simpa [he] using f.isOpenMap _ hx
    exact ht inferInstance
  let D := Unit ⊕ Unit
  have hD : ¬ HomeomorphismFixedPointProperty D := by
    intro h
    obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm Unit Unit)
    cases x <;> cases hx
  have : FiniteHomeomorphismGroup D := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup D := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup D := discrete_compactOpenHomeoGroup
  have : StronglyLocallyHomogeneousSpace D := discrete_slh
  have : StronglyLocallyHomogeneousSpace (X ⊕ D) :=
    sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := D) hi
  have htor := sum_torsion_of_inv hinv
  have hn : ¬ T2Space (X ⊕ D) := fun _ ↦ ht (IsEmbedding.inl (Y := D)).t2Space
  refine ⟨X ⊕ D, inferInstance, inferInstance, hn, fun _ ↦
    hk (IsClosedEmbedding.inl (Y := D)).compactSpace, fun _ ↦ hn inferInstance,
    fun _ ↦ hh (sum_countableHomeo_reflects (X := X) (Y := D)).1,
    ?_, htor, sum_compactOpenHomeoGroup_of_inv hinv, sum_not_homogeneous_of_inv hinv,
    finitelyManyOrbits_of_slh_torsion, slh_openOrbits, sum_not_hfpp_of_both hf hD,
    inferInstance, ?_⟩
  · intro h
    have := slh_abelian_t0_discrete (X := X ⊕ D)
    exact hn inferInstance
  · intro h
    have := separable_t1_cdh_torsion_discrete (X := X ⊕ D)
    exact hn inferInstance

assert_standard_axioms op6611

end Many

end TopologyByExample.OpenProblems.Resolved.Motion
