/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarSpace
public import TopologyByExample.Theorems.DenseSets

/-!
# Regular open neighbourhoods at the two ends

Each end can omit an infinite set which every neighbourhood of the
opposite end meets. Its closure therefore has no interior at that
opposite end. The isolated points belong to every dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

open FiniteEnds

variable (G : Data)

private theorem point_mem {n : ℕ} {U : Set (Carrier G)}
    (h : point (ends G) n ∈ closure U) : point (ends G) n ∈ U := by
  obtain ⟨x,hx,hu⟩ := mem_closure_iff.mp h _ (isOpen_point _ n) (mem_singleton _)
  exact mem_singleton_iff.mp hx ▸ hu

theorem submaximal : SubmaximalSpace (Carrier G) := by
  intro U hu
  apply (FiniteEnds.isOpen_iff _ _).mpr
  intro i _
  exact (ends G i).mono (fun _ hn ↦ (hn (point_mem G (hu _))).elim) (ends G i).empty

private theorem bool_cases {i j : Bool} (h : j ≠ i) (k : Bool) : k = i ∨ k = j := by
  cases k <;> cases i <;> cases j <;> simp_all

private theorem omitted (i : Bool) :
    ∃ D, (ends G i).Small D ∧ ∀ j, j ≠ i → ¬(ends G j).Small D := by
  obtain ⟨a,ha⟩ := exists_gt (⊥ : OmegaOne)
  have hi : (G.layer i a).Infinite := (G.strict i ha).mono sdiff_subset
  have hs : (ends G i).Small (G.layer i a) := by
    cases i
    · exact first G _
    · exact second G _
  refine ⟨_,hs,fun j hji hj ↦ hi (both_finite G _ ?_)⟩
  intro k
  rcases bool_cases hji k with h | h
  · exact h.symm ▸ hs
  · exact h.symm ▸ hj

theorem semiregular : SemiregularSpace (Carrier G) := by
  suffices h : ∀ x (W : Set (Carrier G)), IsOpen W → x ∈ W →
      ∃ U, IsOpen U ∧ x ∈ U ∧ interior (closure U) ⊆ W by
    refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
      (fun s hs ↦ ?_) fun x W hx hw ↦ ?_⟩
    · rw [← show interior (closure s) = s from hs]
      exact isOpen_interior
    · obtain ⟨U,hu,hxU,h⟩ := h x W hw hx
      exact ⟨_,isRegularOpen_interior_closure U,interior_maximal subset_closure hu hxU,h⟩
  intro x W hw hx
  cases x with
  | inl n =>
    refine ⟨_,isOpen_point (ends G) n,mem_singleton _,?_⟩
    rw [isClosed_singleton.closure_eq]
    exact interior_subset.trans (singleton_subset_iff.mpr hx)
  | inr i =>
    obtain ⟨D,hd,ho⟩ := omitted G i
    let V := insert (tip (ends G) i) (point (ends G) '' Dᶜ)
    let U := W ∩ V
    refine ⟨U,hw.inter (basic _ _ hd),⟨hx,mem_insert _ _⟩,?_⟩
    intro y hy
    cases y with
    | inl n => exact (point_mem G (interior_subset hy)).1
    | inr j =>
      by_cases he : j = i
      · exact he.symm ▸ hx
      apply (ho j he _).elim
      refine (ends G j).mono ?_ ((FiniteEnds.isOpen_iff _ _).mp isOpen_interior j hy)
      intro n hn hc
      rcases (point_mem G (interior_subset hc)).2 with h | ⟨m,hm,he⟩
      · exact point_ne_tip _ n i h
      · exact hm ((point_injective _ he).symm ▸ hn)

end TopologyByExample.Alpha.PolarGap
