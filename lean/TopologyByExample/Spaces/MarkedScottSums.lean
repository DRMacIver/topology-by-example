/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottCompact
public import TopologyByExample.Spaces.MarkedScottCountable
public import TopologyByExample.Spaces.MarkedScottDiagonal
public import TopologyByExample.Spaces.MarkedScottLindelof
public import TopologyByExample.Spaces.MarkedScottProfiles
public import TopologyByExample.Spaces.MarkedScottCovers
public import TopologyByExample.Spaces.MarkedScottSeparation
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Theorems.BranchMarking
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Scott sums with marked branches

Use a simultaneous marking of aleph one branches to obtain a Lindelöf
Scott space with a k-cover having no countable ω-subcover. Other
parameters illustrate the roles of the size and density of the marks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.MarkedScottSum

open ScottTower (C)

variable {A : Set C}

/-- Every marked sum is Scott, since the marked subspace of Cantor space is metrizable. -/
theorem scott : ScottTopologySpace (Space A) := by
  have : ScottTopologySpace (SmythPowerdomain A) :=
    SmythPowerdomain.scottTopologySpace inferInstance
  exact scottTopologySpace_sum_iff.mpr ⟨inferInstance, this⟩

/-- Singleton supports give points even without any marks. -/
theorem nonempty_sum : Nonempty (Space A) := ⟨Sum.inl (atom A ScottTower.blank)⟩

/-- The underlying space is nontrivial for all parameters. -/
theorem nontrivial_sum : Nontrivial (Space A) := by
  by_contra h
  have : Subsingleton (Space A) := not_nontrivial_iff_subsingleton.mp h
  exact not_countable (A := A) inferInstance

/-- At least one mark exists if the set is uncountable. -/
theorem nonempty_of_uncountable (hA : ¬ A.Countable) : A.Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty.mp h] at hA
  exact hA countable_empty

/-- The good limit of valid parameters yields an allowed support, and each open
neighbourhood of that support catches one of the given parameters. -/
theorem limit_support {n : ℕ} {K : Set Parameters} {p : K} (hg : Good A n p)
    {u : ℕ → K} (hu : Tendsto u atTop (𝓝 p)) (hv : ∀ m, Valid A n (u m).val) :
    ∃ s : Tower A, s.val = support n p.val.1 ∧
      ∀ U : Set (Tower A), IsOpen U → s ∈ U → ∃ m, point (hv m) ∈ U := by
  let s : Tower A := ⟨_, ⟨n, p.val.1, rfl⟩, hg.isolates hu hv⟩
  exact ⟨s, rfl, fun _ ho hs ↦ hg.meets hu hv rfl ho hs⟩

/-- A countable dense set of branches. -/
def denseMarks : Set C := (exists_countable_dense C).choose

/-- Countability of the dense example. -/
theorem denseMarks_countable : denseMarks.Countable := (exists_countable_dense C).choose_spec.1

/-- Density of the countable example. -/
theorem denseMarks_dense : Dense denseMarks := (exists_countable_dense C).choose_spec.2

/-- The set of marked branches supplied by the simultaneous marking theorem. -/
def marks : Set C := range BranchMarking.label

/-- The chosen marking meets the local constancy condition. -/
theorem marks_admissible : IsMarking marks := by
  intro X _ _ _ v hv
  exact BranchMarking.exists_good v hv

/-- The marking has one distinct branch per element of a set of cardinality aleph one. -/
theorem marks_uncountable : ¬ marks.Countable := by
  intro h
  have hc : Countable (ℵ₁ : Cardinal.{0}).out := countable_univ_iff.mp
    (countable_of_injective_of_countable_image BranchMarking.label.injective.injOn
      (by rw [image_univ]; exact h))
  have hu : Uncountable (ℵ₁ : Cardinal.{0}).out := by
    rw [← aleph0_lt_mk_iff, mk_out]
    exact aleph0_lt_aleph_one
  exact hu.not_countable hc

end TopologyByExample.MarkedScottSum
