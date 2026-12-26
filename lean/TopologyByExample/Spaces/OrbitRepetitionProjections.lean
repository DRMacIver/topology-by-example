/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetition
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Open projections and copies of the factor

Every basic neighbourhood has an unused coordinate. Varying it alone
exhibits a copy of the whole factor inside that neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- Read one coordinate. -/
def project (i : ℕ) (x : Space X) := x.val i

/-- Replace one coordinate, keeping the others fixed. -/
def line (x : Space X) (i : ℕ) (p : X) : Space X :=
  ⟨Function.update x.val i p, x.property.modify (finite_singleton i) fun _ hn ↦
    Function.update_of_ne hn _ _⟩

theorem continuous_project (i : ℕ) : Continuous (project (X := X) i) :=
  (continuous_apply i).comp continuous_subtypeVal

theorem continuous_line (x : Space X) (i : ℕ) : Continuous (line x i) :=
  ((continuous_update (A := fun _ ↦ X) i).comp
    ((continuous_const (y := x.val)).prodMk continuous_id)).subtype_mk _

theorem project_line (x : Space X) (i : ℕ) (p : X) : project i (line x i p) = p :=
  Function.update_self ..

theorem line_project (x : Space X) (i : ℕ) : line x i (project i x) = x :=
  Subtype.ext (Function.update_eq_self ..)

/-- The coordinate copy is an embedding with a continuous left inverse. -/
theorem embedding_line (x : Space X) (i : ℕ) : IsEmbedding (line x i) :=
  Function.LeftInverse.isEmbedding (project_line x i) (continuous_project i) (continuous_line x i)

/-- Each coordinate projection is open. -/
theorem open_project (i : ℕ) : IsOpenMap (project (X := X) i) := by
  intro U hu
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  refine mem_of_superset ((hu.preimage (continuous_line x i)).mem_nhds ?_) ?_
  · simpa only [mem_preimage, line_project] using hx
  exact fun z hz ↦ ⟨_, hz, project_line x i z⟩

/-- Inside any neighbourhood one can still vary some full coordinate. -/
theorem exists_line (x : Space X) {V : Set (Space X)} (hv : V ∈ 𝓝 x) :
    ∃ i, ∀ z, line x i z ∈ V := by
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨U, hu, rfl⟩ := (isOpen_induced_iff (f := (Subtype.val : Space X → ℕ → X))).mp ho
  obtain ⟨F, u, hf, hs⟩ := isOpen_pi_iff.mp hu x.val hx
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  refine ⟨i, fun z ↦ hw (hs (fun j hj ↦ ?_))⟩
  change Function.update x.val i z j ∈ u j
  rw [Function.update_of_ne (show j ≠ i from fun he ↦ hi (he ▸ hj))]
  exact (hf j hj).2

variable [Nonempty (Space X)]

/-- Every factor value occurs at a given coordinate. -/
theorem surjective_project (i : ℕ) : Function.Surjective (project (X := X) i) := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact fun p ↦ ⟨_, project_line x i p⟩

theorem quotient_project (i : ℕ) : IsQuotientMap (project (X := X) i) :=
  (open_project i).isQuotientMap (continuous_project i) (surjective_project i)

/-- Local connectedness descends to the original space. -/
theorem locallyConnected_of (h : LocallyConnectedSpace (Space X)) : LocallyConnectedSpace X :=
  (quotient_project 0).isCoinducing.locallyConnectedSpace

/-- Local path connectedness descends to the original space. -/
theorem locallyPathConnected_of (h : LocallyPathConnectedSpace (Space X)) :
    LocallyPathConnectedSpace X :=
  (quotient_project 0).locallyPathConnectedSpace

end TopologyByExample.OrbitRepetition
