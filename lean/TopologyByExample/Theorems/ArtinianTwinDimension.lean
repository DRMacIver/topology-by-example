/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranchDimension
public import TopologyByExample.Theorems.ArtinianBranchSeparation
import all TopologyByExample.Theorems.ArtinianBranchDimension
import all TopologyByExample.Theorems.ArtinianBranchSeparation

/-!
# Many branches meeting the same closed point

For the dimension bound, assign just one member of an old refinement at the
attachment point and just one label to each entire branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

variable {X ι T : Type u} [TopologicalSpace X] [TopologicalSpace T]
  {a : ι → X} {x : X}

/-- Multiple ultraconnected branches attached at one closed point preserve every
positive upper bound for the covering dimension. -/
theorem one_mark_dimension [Nonempty T] [UltraconnectedSpace T]
    (ha : ∀ i, a i = x) (hx : IsClosed ({x} : Set X)) {d : ℕ} (hdim : 1 ≤ d) :
    CoveringDimLe (Branches a T) d ↔ CoveringDimLe X d := by
  classical
  refine ⟨dimension_restrict, fun h k U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs, hu, hb⟩ := h k (fun l ↦ old ⁻¹' U l)
    (fun l ↦ (ho l).preimage old_closed.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨c, hxc⟩ := mem_iUnion.mp (show x ∈ ⋃ l, V l by rw [hu]; trivial)
  let W (l : Fin k) := if l = c then V l else V l \ {x}
  have hw (l) : IsOpen (W l) := by
    unfold W
    split
    · exact hv _
    exact (hv _).sdiff hx
  have hsub (l) : W l ⊆ V l := by
    unfold W
    split
    · exact subset_rfl
    exact sdiff_subset
  have hmark (i l) (h : a i ∈ W l) : l = c := by
    by_contra hn
    simp [W, hn, ha] at h
  have aux (i : ι) : ∃ l, ∀ t, tip i t ∈ U l := UltraconnectedProduct.one_member
    (fun l ↦ tip i ⁻¹' U l) (fun l ↦ (ho l).2.1 _)
    (fun t ↦ mem_iUnion.mp (hc.symm ▸ mem_univ (tip i t)) : ∀ t, ∃ l, tip i t ∈ U l)
  choose b he using aux
  refine ⟨fun l ↦ extend (W l) (fun i ↦ b i = l), fun l ↦ open_extend (hw l) _, ?_, ?_, ?_⟩
  · rintro l (y | i | ⟨i, t⟩) hy
    · exact hs l (hsub l hy)
    · rcases hy with hy | rfl
      · exact (to_mark _).mem_open (ho l) (hs l (hsub l hy))
      exact (to_tip _ _).mem_open (ho _) (he i (Classical.arbitrary T))
    exact (show b i = l from hy) ▸ he i t
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    cases z with
    | old y =>
      change ∃ l, y ∈ W l
      by_cases h : y = x
      · exact ⟨c, by simp [W, h, hxc]⟩
      obtain ⟨l, hl⟩ := mem_iUnion.mp (show y ∈ ⋃ l, V l by rw [hu]; trivial)
      refine ⟨l, ?_⟩
      unfold W
      split
      · exact hl
      exact ⟨hl, h⟩
    | joint i => exact ⟨b i, Or.inr rfl⟩
    | tip i t => exact ⟨b i, rfl⟩
  rintro (y | i | ⟨i, t⟩)
  · exact (ncard_le_ncard (fun l hl ↦ hsub l (show y ∈ W l from hl))).trans (hb y)
  · refine (ncard_le_ncard (t := ({b i, c} : Set (Fin k))) ?_).trans ?_
    · rintro l (hy | he)
      · exact Or.inr (hmark _ _ hy)
      exact Or.inl he.symm
    exact (ncard_insert_le _ _).trans (by rw [ncard_singleton]; exact Nat.add_le_add_right hdim 1)
  refine (ncard_le_ncard (t := ({b i} : Set (Fin k))) ?_).trans ?_
  · intro l hl
    exact (show b i = l from hl).symm
  rw [ncard_singleton]
  exact Nat.le.step hdim

/-- An old closed attachment point and its branch are disjoint closed sets
with no disjoint neighbourhoods. -/
theorem not_pseudo_closed [Nonempty T] (i : ι) (hx : IsClosed ({a i} : Set X)) :
    ¬PseudonormalSpace (Branches a T) := by
  intro h
  obtain ⟨U, V, hu, hv, hf, hg, hd⟩ := h.out ((countable_singleton _).image old)
    (old_closed.isClosedMap _ hx) (tip_closed i).isClosed_range
    ((disjoint i).mono_left (image_subset_range _ _))
  exact disjoint_left.mp hd
    ((to_mark i).mem_open hu (hf (mem_image_of_mem _ (mem_singleton _))))
    ((to_tip i (Classical.arbitrary T)).mem_open hv (hg (mem_range_self _)))

/-- Distinct joints with the same attachment point obstruct extremal disconnectedness. -/
theorem not_extremal_repeated {i j : ι} (hi : i ≠ j) (he : a i = a j) :
    ¬ExtremallyDisconnected (Branches a T) := by
  intro h
  have hl := h.open_closure _ (open_joint i)
  have hs : (joint i : Branches a T) ⤳ old (a j) := he ▸ to_mark i
  have hj : (joint i : Branches a T) ⤳ joint j := specializes_iff_mem_closure.mpr
    ((to_mark j).mem_open hl (specializes_iff_mem_closure.mp hs))
  exact hi (joint.inj (hj.mem_open (open_joint j) (mem_singleton _)))

end TopologyByExample.Branches
