/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinian
public import Mathlib.Topology.MetricSpace.Isometry

/-!
# Indexed families in finitely Suslinian sets

An arbitrary index set is finite if it parametrises disjoint
subcontinua of uniformly positive diameter. Isometric embeddings
transfer finite Suslinianity to subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S : Set X}

/-- Indexed version of the defining finiteness property. -/
theorem IsFinitelySuslinian.finite_of_pairwiseDisjoint (h : IsFinitelySuslinian S)
    {ι : Type*} {s : Set ι} {A : ι → Set X} {r : ℝ} (hr : 0 < r)
    (hd : s.PairwiseDisjoint A)
    (ha : ∀ i ∈ s, A i ⊆ S ∧ IsCompact (A i) ∧ IsConnected (A i) ∧ r ≤ diam (A i)) :
    s.Finite := by
  have hi : InjOn A s := by
    intro i h₁ j h₂ he
    by_contra hn
    obtain ⟨x, hx⟩ := (ha i h₁).2.2.1.nonempty
    exact disjoint_left.mp (hd h₁ h₂ hn) hx (he ▸ hx)
  apply Finite.of_finite_image _ hi
  apply h r hr
  · exact hi.pairwiseDisjoint_image.mpr hd
  rintro _ ⟨i, h₁, rfl⟩
  exact ha i h₁

/-- An isometrically embedded subset inherits finite Suslinianity. -/
theorem IsFinitelySuslinian.of_isometry (h : IsFinitelySuslinian S)
    {Y : Type*} [MetricSpace Y] {T : Set Y} {e : Y → X} (he : Isometry e)
    (hm : MapsTo e T S) : IsFinitelySuslinian T := by
  intro r hr 𝒜 hd ha
  apply h.finite_of_pairwiseDisjoint (A := fun A ↦ e '' A) hr
  · intro U hu V hv hn
    exact disjoint_image_of_injective he.injective (hd hu hv hn)
  intro U hu
  obtain ⟨hs, hk, hc, hr⟩ := ha U hu
  exact ⟨(image_mono hs).trans hm.image_subset, hk.image he.continuous,
    hc.image _ he.continuous.continuousOn, hr.trans (he.diam_image U).ge⟩

/-- The same condition viewed in the induced metric on the subtype. -/
theorem IsFinitelySuslinian.univ (h : IsFinitelySuslinian S) :
    IsFinitelySuslinian (Set.univ : Set S) :=
  h.of_isometry isometry_subtypeVal (fun x _ ↦ x.property)

end TopologyByExample
