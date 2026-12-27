/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Spaces.MooreTraceClosure

/-!
# Lifting a smaller base

A subfamily which still forms a base suffices for the lift. This gives
second countability and a criterion for zero-dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] {M : Data X} {D : Set (Set X)}

/-- Lifts of a subfamily with all integer cutoffs, and the isolated singletons. -/
def liftBase (hs : D ⊆ M.base) : Set (Set M.Space) :=
  range (fun p : D × ℕ ↦ M.patch ⟨p.1.val, hs p.1.property⟩ p.2) ∪
    range (fun n ↦ {added n})

theorem liftBasis (hs : D ⊆ M.base) (hb : IsTopologicalBasis D) :
    IsTopologicalBasis (liftBase hs) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ (⟨a, rfl⟩ | ⟨n, rfl⟩)
    · exact M.patch_open _ _
    exact M.singleton_open n
  rintro (x | n) U hp hu
  · obtain ⟨j, k, hx, ht⟩ := patch_of_open hu hp
    obtain ⟨V, hv, hx', hj⟩ := hb.exists_subset_of_mem_open hx (M.basis.isOpen j.property)
    let i : M.base := ⟨V, hs hv⟩
    obtain ⟨l, hl⟩ := patch_inside (i := i) (j := j) hj k
    exact ⟨M.patch i l, Or.inl ⟨(⟨V, hv⟩, l), rfl⟩, old_patch.mpr hx', hl.trans ht⟩
  exact ⟨{added n}, Or.inr ⟨n, rfl⟩, rfl, singleton_subset_iff.mpr hp⟩

instance [SecondCountableTopology X] : SecondCountableTopology M.Space := by
  obtain ⟨F, hs, hc, hb⟩ := M.basis.exists_countable
  have : Countable F := hc
  exact (liftBasis hs hb).secondCountableTopology
    ((countable_range _).union (countable_range _))

variable (M)

theorem second_iff : SecondCountableTopology M.Space ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ M.embedding.isEmbedding.secondCountableTopology, fun _ ↦ inferInstance⟩

theorem zero_dimensional (hb : IsTopologicalBasis {V ∈ M.base | IsClosed V}) :
    ZeroDimensionalSpace M.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (liftBasis (M := M) (D := {V ∈ M.base | IsClosed V}) (fun _ hv ↦ hv.1) hb)
  rintro _ (⟨p, rfl⟩ | ⟨n, rfl⟩)
  · exact M.patch_clopen (i := ⟨p.1.val, p.1.property.1⟩) p.1.property.2 p.2
  exact ⟨M.singleton_closed n, M.singleton_open n⟩

end TopologyByExample.MooreTraces.Data
