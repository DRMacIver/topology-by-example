/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Recursion
public import TopologyByExample.Forcing.ContinuumPartition.WeakCompact

/-!
# Weak compactness of a supercompact cardinal

The range of the increasing sequence is a cofinal homogeneous set. Apply
this construction with the measure supplied by supercompactness at κ itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U C f g h c s : ZFSet.{u}}

namespace TriplePartition.Sequence

theorem cofinal (v : Sequence κ f g h c s) : StrictlyCofinalIn κ (ran s) := by
  have hf := isFunction_of_isFunc v.func
  have hd := dom_eq_of_isFunc v.func
  refine ⟨fun y hy ↦ ?_, fun x hx ↦ ⟨apply s x, (mem_ran_iff hf).mpr
    ⟨x, hd.symm ▸ hx, rfl⟩, v.above x hx⟩⟩
  obtain ⟨i, hi, rfl⟩ := (mem_ran_iff hf).mp hy
  exact apply_mem_codomain v.func (hd ▸ hi)

theorem reflect (v : Sequence κ f g h c s) (ho : IsOrdinal κ) {i j : ZFSet.{u}}
    (hi : i ∈ κ) (hj : j ∈ κ) (hlt : apply s i ∈ apply s j) : i ∈ j := by
  rcases IsOrdinal.mem_trichotomous (ho.mem hi) (ho.mem hj) with h | rfl | h
  · exact h
  · exact ((rank_lt_of_mem hlt).ne rfl).elim
  exact ((rank_lt_of_mem hlt).not_ge (rank_lt_of_mem (v.mono _ hi _ h)).le).elim

theorem homogeneous (v : Sequence κ f g h c s) (ho : IsOrdinal κ) :
    ∀ x ∈ ran s, ∀ y ∈ ran s, ∀ z ∈ ran s, x ∈ y → y ∈ z →
      apply f (pair x (pair y z)) = c := by
  have he {x} (hx : x ∈ ran s) : ∃ i ∈ κ, x = apply s i := by
    rwa [mem_ran_iff (isFunction_of_isFunc v.func), dom_eq_of_isFunc v.func] at hx
  intro x hx y hy z hz
  obtain ⟨i, hi, rfl⟩ := he hx
  obtain ⟨j, hj, rfl⟩ := he hy
  obtain ⟨k, hk, rfl⟩ := he hz
  intro h₁ h₂
  have hij := v.reflect ho hi hj h₁
  have hjk := v.reflect ho hj hk h₂
  exact (v.triple k hk i ((ho.mem hk).isTransitive _ hjk hij) j hjk).trans
    ((v.double j hj i hij).trans (v.single i hi))

end TriplePartition.Sequence

/-- A supercompact cardinal satisfies the weak compactness partition
property for triples and fewer than κ colours. -/
theorem isWeaklyCompactIn_of_isSupercompactIn (h : IsSupercompactIn M κ) :
    IsWeaklyCompactIn M κ := by
  have hi := isStronglyInaccessibleIn_of_isSupercompactIn h
  obtain ⟨U, -, hu⟩ := h.2.2.2 κ h.1 hi.1.1.1 subset_rfl
  have m : TriplePartition.Measure M κ U := ⟨h.1, h.2.1, hi.1, hu⟩
  refine ⟨h.1, hi.1, h.2.1, hi.2.1, fun C hc hs f hf hff ↦ ?_⟩
  obtain ⟨g, h, c, t⟩ := m.tables hc hs hf hff
  obtain ⟨s, hs, v⟩ := m.sequence hc hf t
  exact ⟨ran s, ran_mem hs, v.cofinal, c, t.colour, v.homogeneous m.regular.1.1⟩

end TopologyByExample.Forcing
