/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTip
public import TopologyByExample.Theorems.PathPieces
import TopologyByExample.Theorems.OrderIntervals
import Mathlib.Topology.Sequences

/-!
# Paths and homotopy groups after adjoining a cocountable point

A sequence tending to the new point would eventually avoid every closed
countable subset of the old space. A convergent subsequence or the whole
sequence provides a contradiction. Paths therefore cannot cross between
the original space and the new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableTip

variable {X : Type} [TopologicalSpace X] [T2Space X] [SequentialSpace X]

private theorem limit_old {u : ℕ → X} {z : Space X}
    (h : Tendsto (old ∘ u) atTop (𝓝 z)) : z ∈ range old := by
  by_contra hz
  have escape (K : Set X) (hk : IsClosed K) (hc : K.Countable) :
      ∀ᶠ n in atTop, u n ∉ K := by
    have ho : IsOpen (old '' K)ᶜ := by
      rw [isOpen_iff, preimage_compl, preimage_image_eq _ old_injective, compl_compl]
      exact ⟨hk.isOpen_compl, fun _ ↦ hc⟩
    have hn : z ∈ (old '' K)ᶜ := fun hm ↦ hz (image_subset_range _ _ hm)
    exact (h.eventually (ho.eventually_mem hn)).mono fun _ hm ht ↦ hm (mem_image_of_mem _ ht)
  have hc : IsClosed (range u) := by
    apply isClosed_range_of_not_tendsto
    intro x φ hφ ht
    obtain ⟨n, hn⟩ := (hφ.tendsto_atTop.eventually
      (escape _ ht.isCompact_insert_range.isClosed ((countable_range _).insert x))).exists
    exact hn (Or.inr (mem_range_self n))
  obtain ⟨n, hn⟩ := (escape _ hc (countable_range u)).exists
  exact hn (mem_range_self n)

/-- No sequence of original points converges to the new point. -/
theorem not_tendsto_old_tip (u : ℕ → X) : ¬ Tendsto (old ∘ u) atTop (𝓝 tip) := by
  intro h
  obtain ⟨x, hx⟩ := limit_old h
  exact old_ne_tip x hx

/-- The old copy is sequentially closed in the extension. -/
theorem isSeqClosed_range_old : IsSeqClosed (range (old (X := X))) := by
  intro v z hv ht
  choose u hu using hv
  exact limit_old (u := u) (ht.congr fun n ↦ (hu n).symm)

/-- No path joins an original point to the new point. -/
theorem path_mem {a b : Space X} (h : Joined a b) : a ∈ range old ↔ b ∈ range old :=
  ⟨Joined.mem_of_isOpen_of_isSeqClosed old_embedding.isOpen_range isSeqClosed_range_old h,
    Joined.mem_of_isOpen_of_isSeqClosed old_embedding.isOpen_range isSeqClosed_range_old h.symm⟩

/-- The additional singleton path component preserves asphericity. -/
theorem aspherical [AsphericalSpace X] : AsphericalSpace (Space X) := by
  have : ContractibleSpace ((range old)ᶜ : Set (Space X)) := contractible
  exact PathPieces.aspherical old_embedding.isEmbedding (fun _ _ ↦ path_mem)

/-- Torsion-freeness of fundamental groups passes back to the original space. -/
theorem torsionFree [TorsionFreeFundamentalGroupSpace (Space X)] :
    TorsionFreeFundamentalGroupSpace X :=
  PathPieces.torsionFree old_embedding.isEmbedding (fun _ _ ↦ path_mem)

end TopologyByExample.CountableTip
