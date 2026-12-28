/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Covering off-diagonal pairs in a compact space

A family of off-diagonal pairs in a compact space with a small diagonal
is countable as soon as it is locally countable in the deleted square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.SmallDiagonal

variable {X I : Type*} [TopologicalSpace X] [CompactSpace X]

/-- An open cover of the deleted square testing countability. -/
theorem countable_of_cover (h : SmallDiagonal X) (U : I → Set (X × X))
    (ho : ∀ i, IsOpen (U i)) (hu : ∀ p : X × X, p.1 ≠ p.2 → ∃ i, p ∈ U i)
    {S : Set (X × X)} (hs : ∀ p ∈ S, p.1 ≠ p.2)
    (hc : ∀ i, (S ∩ U i).Countable) : S.Countable := by
  by_contra hS
  obtain ⟨T, ht, hn, hd⟩ := h S hS hs
  obtain ⟨F, hF⟩ := isClosed_closure.isCompact.elim_finite_subcover U ho
    (show closure T ⊆ ⋃ i, U i from fun p hp ↦ mem_iUnion.mpr (hu p (hd p hp)))
  apply hn
  apply (F.countable_toSet.biUnion (fun i _ ↦ hc i)).mono
  intro p hp
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp (hF (subset_closure hp))
  exact mem_iUnion₂.mpr ⟨i, hi, ht hp, hpi⟩

/-- If continuous functions separate points, only countably many pairs can
have pairwise disjoint sets of distinguishing coordinates. -/
theorem countable_disjoint_differences (h : SmallDiagonal X) {Y : Type*}
    [TopologicalSpace Y] [T2Space Y] {f : X → I → Y} (hf : Continuous f)
    (hi : Injective f) {S : Set (X × X)} (hs : ∀ p ∈ S, p.1 ≠ p.2)
    (hd : S.PairwiseDisjoint fun p ↦ {i | f p.1 i ≠ f p.2 i}) : S.Countable := by
  apply h.countable_of_cover (fun i ↦ {p | f p.1 i ≠ f p.2 i}) _ _ hs
  · intro i
    apply Set.Subsingleton.countable
    rintro p ⟨hp, hi⟩ q ⟨hq, hj⟩
    exact of_not_not fun hn ↦ disjoint_left.mp (hd hp hq hn) hi hj
  · intro i
    exact isOpen_ne_fun ((continuous_apply i).comp (hf.comp continuous_fst))
      ((continuous_apply i).comp (hf.comp continuous_snd))
  · intro p hp
    exact not_forall.mp fun he ↦ hp (hi (funext he))

end TopologyByExample.SmallDiagonal
