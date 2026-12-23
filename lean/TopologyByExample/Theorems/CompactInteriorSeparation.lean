/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Theorems.GridProperties

/-!
# Continuous functions from compact sets with interior points

Let `X` be a Hausdorff space with at least two points. If some compact set has an interior point,
then `X` has a nonconstant continuous real function: Urysohn's lemma on the compact set gives a
function that vanishes on its boundary, and this function is extended by zero. By the definition of
the second category, this applies to every `σ`-compact Hausdorff space of second category.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A Hausdorff space with at least two points in which some compact set has an interior point has
a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace_of_mem_interior [T2Space X] [Nontrivial X] {K : Set X}
    (hK : IsCompact K) {x : X} (hx : x ∈ interior K) : ¬StronglyConnectedSpace X := by
  classical
  intro h
  obtain ⟨y, hy⟩ := exists_ne x
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  -- the function on `K` vanishes outside `U`
  let U : Set X := interior K \ {y}
  have hU : IsOpen U := isOpen_interior.sdiff isClosed_singleton
  have hUK : U ⊆ K := sdiff_subset.trans interior_subset
  let A : Set K := (↑) ⁻¹' Uᶜ
  have hA : IsClosed A := hU.isClosed_compl.preimage continuous_subtypeVal
  let p : K := ⟨x, interior_subset hx⟩
  have hp : Disjoint A {p} := by
    rw [disjoint_singleton_right]
    exact fun h ↦ h ⟨hx, hy.symm⟩
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hA isClosed_singleton hp
  let g : X → ℝ := fun z ↦ if hz : z ∈ K then f ⟨z, hz⟩ else 0
  have hg : ∀ z ∉ U, g z = 0 := by
    intro z hz
    by_cases hzK : z ∈ K
    · simpa [g, hzK] using hf0 (show (⟨z, hzK⟩ : K) ∈ A from hz)
    · simp [g, hzK]
  have hgK : ContinuousOn g K := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert f.continuous using 1
    ext z
    simp [g]
  have hc : Continuous g := by
    have hcov : K ∪ Uᶜ = univ := by
      rw [eq_univ_iff_forall]
      exact fun z ↦ (em (z ∈ U)).imp (fun h ↦ hUK h) id
    rw [← continuousOn_univ, ← hcov]
    exact hgK.union_of_isClosed (continuousOn_const.congr hg) hK.isClosed hU.isClosed_compl
  have h1 : g x = 1 := by
    simpa [g, interior_subset hx] using hf1 (mem_singleton p)
  have h0 : g y = 0 := hg y fun h ↦ h.2 rfl
  have := h.apply_eq_apply ⟨g, hc⟩ x y
  simp [h1, h0] at this

/-- A `σ`-compact Hausdorff space of second category with at least two points has a nonconstant
continuous real function. -/
theorem not_stronglyConnectedSpace_of_sigmaCompactSpace [T2Space X] [Nontrivial X]
    [SigmaCompactSpace X] (h : ¬IsMeagre (univ : Set X)) : ¬StronglyConnectedSpace X := by
  by_contra hs
  refine h ?_
  rw [← iUnion_compactCovering X]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [(isCompact_compactCovering X n).isClosed.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  exact fun x hx ↦
    not_stronglyConnectedSpace_of_mem_interior (isCompact_compactCovering X n) hx hs

end TopologyByExample
