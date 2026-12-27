/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.Lemmas

/-!
# Translating countably many points off a closed set

The Baire property lets a single translation avoid a closed set
of empty interior at every point in a countable family. The
translation can be arbitrarily small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- In a Baire topological group, the translations moving a given
countable family off a closed set with empty interior are dense. -/
theorem dense_translations_avoiding {G ι : Type*} [AddGroup G] [TopologicalSpace G]
    [IsTopologicalAddGroup G] [BaireSpace G] [Countable ι] {K : Set G}
    (hk : IsClosed K) (he : interior K = ∅) (p : ι → G) :
    Dense {x | ∀ i, x + p i ∉ K} := by
  have hd : Dense Kᶜ := by rw [dense_iff_closure_eq, closure_compl, he, compl_empty]
  let U (i : ι) := (Homeomorph.addRight (p i)) ⁻¹' Kᶜ
  have h : Dense (⋂ i, U i) := dense_iInter_of_isOpen
    (fun i ↦ hk.isOpen_compl.preimage (Homeomorph.addRight (p i)).continuous)
    (fun i ↦ hd.preimage (Homeomorph.addRight (p i)).isOpenMap)
  exact h.mono fun _ hx i ↦ mem_iInter.mp hx i

end TopologyByExample
