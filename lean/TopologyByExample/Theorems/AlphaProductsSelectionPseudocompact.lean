/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionEllis
public import TopologyByExample.Theorems.AlphaProductsSelectionOrbits
import Mathlib.Topology.Algebra.Group.Neighborhood

/-!
# Automatic continuity in pseudocompact semitopological groups

For a small neighbourhood of one, apply the product oscillation theorem to
the translates of a separating function. This controls the quotient of
two elements in a single open set. Right translation moves the open set
to the identity while preserving quotients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.SemitopologicalGroups

variable {G : Type*} [TopologicalSpace G] [CompletelyRegularSpace G] [PseudocompactSpace G]

section Group

variable [Group G] [SeparatelyContinuousMul G]

private theorem small_division (ht : TraceHypothesis G) {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b⁻¹ ∈ U := by
  obtain ⟨W, hw, ho, h1⟩ := mem_nhds_iff.mp hU
  obtain ⟨g, hg, h0, hf⟩ := CompletelyRegularSpace.completely_regular_isOpen 1 W ho h1
  let f (z : G) : ℝ := g z
  have hcont : Continuous f := continuous_subtypeVal.comp hg
  obtain ⟨A, hA, ⟨c, hc⟩, hsmall⟩ := small_product (fun a b : G ↦ f (a * b))
    (fun b ↦ hcont.comp (continuous_mul_const b))
    (fun a ↦ hcont.comp (continuous_const_mul a)) ht
  refine ⟨(· * c) ⁻¹' A, (hA.preimage (continuous_mul_const c)).mem_nhds (by simpa), ?_⟩
  intro a ha b hb
  apply hw
  by_contra hn
  have h := hsmall (a * c) ha (b * c) hb (b * c)⁻¹
  have hf' : f (a * b⁻¹) = 1 := congrArg Subtype.val (hf hn)
  have h0' : f 1 = 0 := congrArg Subtype.val h0
  simp only [mul_inv_cancel] at h
  rw [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right, hf', h0'] at h
  norm_num at h

omit [CompletelyRegularSpace G] [PseudocompactSpace G] in
/-- It suffices to control quotients near the identity. -/
theorem topological_of_small
    (hsmall : ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b⁻¹ ∈ U) :
    IsTopologicalGroup G := by
  have hinv : Tendsto (fun a : G ↦ a⁻¹) (𝓝 1) (𝓝 1) := by
    intro U hU
    obtain ⟨V, hv, h⟩ := hsmall U hU
    rw [mem_map]
    exact mem_of_superset hv fun a ha ↦ show a⁻¹ ∈ U by
      simpa using h 1 (mem_of_mem_nhds hv) a ha
  refine IsTopologicalGroup.of_nhds_one' ?_ hinv
    (fun x ↦ by simpa using ((Homeomorph.mulLeft x).map_nhds_eq 1).symm)
    (fun x ↦ by simpa using ((Homeomorph.mulRight x).map_nhds_eq 1).symm)
  intro U hU
  obtain ⟨V, hv, h⟩ := hsmall U hU
  rw [mem_map]
  have hv' : (fun a : G ↦ a⁻¹) ⁻¹' V ∈ 𝓝 1 := hinv hv
  refine mem_of_superset (prod_mem_prod hv hv') ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  change a * b ∈ U
  simpa using h a ha b⁻¹ hb

/-- Separate continuity suffices for a completely regular pseudocompact group
under any of the five countable trace tests. -/
theorem topological_of_pseudocompact (ht : TraceHypothesis G) : IsTopologicalGroup G :=
  topological_of_small fun _ hu ↦ small_division ht hu

end Group

/-- A nonempty homogeneous space of this type with abelian homeomorphism
group admits a compatible topological group structure. -/
theorem admits_of_pseudocompact [Nonempty G] [HomogeneousSpace G]
    [AbelianHomeomorphismGroup G] (ht : TraceHypothesis G) :
    AdmitsTopologicalGroupStructure G := by
  obtain ⟨g, _⟩ := has_separate_mul (X := G)
  exact ⟨g, topological_of_pseudocompact ht⟩

end TopologyByExample.Alpha.SemitopologicalGroups
