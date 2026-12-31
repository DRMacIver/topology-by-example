/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.ChoquetGlue
public import TopologyByExample.Theorems.CompletelyBaire
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Closed covers by strongly Choquet subspaces

In a completely Baire space, a neighbourhood covered by countably
many closed sets meets each closed subspace through its centre
in a set with a nonempty relatively open part in one member.
This allows strong Choquet strategies on the pieces to be glued.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Choquet

variable {X : Type*} [TopologicalSpace X]

/-- A completely Baire space with local countable covers by closed strongly Choquet
subspaces is strongly Choquet. -/
theorem closed_cover (hb : CompletelyBaire X) {ι : Type*} [Countable ι]
    (h : ∀ x : X, ∃ S : ι → Set X, (⋃ i, S i) ∈ 𝓝 x ∧
      ∀ i, IsClosed (S i) ∧ StronglyChoquetSpace (S i)) : StronglyChoquetSpace X := by
  apply glue
  intro A ha hn
  have := hb A ha
  obtain ⟨a, hm⟩ := hn
  obtain ⟨S, hu, hs⟩ := h a
  let T (i) := (Subtype.val : A → X) ⁻¹' S i
  have ht (i) : IsClosed (T i) := (hs i).1.preimage continuous_subtypeVal
  have he : (⟨a, hm⟩ : A) ∈ interior (⋃ i, T i) := by
    apply mem_interior_iff_mem_nhds.mpr
    unfold T
    rw [← preimage_iUnion]
    exact continuous_subtypeVal.continuousAt.preimage_mem_nhds hu
  have hi : ∃ i, (interior (T i)).Nonempty := by
    by_contra! hn
    have hm' : interior (⋃ i, T i) = ∅ := by
      apply interior_iUnion_of_isClosed ht
      intro i
      rw [IsNowhereDense, (ht i).closure_eq]
      exact hn i
    exact hm'.subset he
  obtain ⟨i, x, hx⟩ := hi
  obtain ⟨W, hw, hw'⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val : A → X) ⁻¹' S i))
  rw [← hw'] at hx
  refine ⟨W, hw, ⟨x.val, hx, x.property⟩, _, (hs i).2, fun y hy ↦ ?_⟩
  change (⟨y, hy.2⟩ : A) ∈ Subtype.val ⁻¹' S i
  exact interior_subset (hw'.subset (show (⟨y, hy.2⟩ : A) ∈ _ from hy.1))

end Choquet

end TopologyByExample.BranchHedgehog
