/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# A development from closed discrete layers

At each point restrict a local basis by deleting all other points of
one closed discrete layer at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every first-countable σ-closed-discrete space has a development. -/
theorem SigmaClosedDiscreteSpace.developable {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [SigmaClosedDiscreteSpace X] : Develop.Developable X := by
  obtain ⟨E, he, hd⟩ := SigmaClosedDiscreteSpace.out (X := X)
  choose B hx hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  refine ⟨fun i x ↦ B x (Nat.unpair i).2 \ (E (Nat.unpair i).1 \ {x}), ?_, ?_⟩
  · intro i x
    have hc : IsClosed (E (Nat.unpair i).1 \ {x}) :=
      isClosed_of_subset_discrete_closed sdiff_subset (hd _).2 (hd _).1
    exact ⟨(hx _ _).2.sdiff hc, (hx _ _).1, fun h ↦ h.2 rfl⟩
  · intro x U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    obtain ⟨k, hk⟩ := (hb x).mem_iff.mp hu
    refine ⟨Nat.pair n k, ?_⟩
    simp only [Nat.unpair_pair]
    intro y hy
    have hxy : x = y := by
      by_contra hne
      exact hy.2 ⟨hn, hne⟩
    subst y
    exact sdiff_subset.trans hk

end TopologyByExample
