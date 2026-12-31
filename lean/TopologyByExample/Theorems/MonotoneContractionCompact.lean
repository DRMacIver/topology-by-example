/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionFinite
public import TopologyByExample.Theorems.MonotoneContractionThinning

/-!
# Closure of countably compact subspaces under a contraction

First thin the set so each time slice either fixes the entire subset or
moves all its points. The moving slices give a countable open cover in
which each member has closure avoiding the given closure point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [RegularSpace Y] {m : Operator X} {e : Y → X} {p : Y}

/-- A countably compact subset cannot accumulate at an exterior point
admitting a motion. -/
theorem Motion.mem_of_countablyCompact (d : Motion m e p) (he : Continuous e)
    {C : Set Y} (hc : IsCountablyCompact C) (hp : p ∈ closure C) : p ∈ C := by
  by_contra hh
  let F (n) := {x | d.map n x = e x}
  have hf (n) : IsClosed (F n) := isClosed_eq (d.continuous n) he
  obtain ⟨D, hs, hd, hpd, hfix, hmiss⟩ := thin hc hp hf d.closed d.outside
  have step (n) : ∃ V : Set Y, IsOpen V ∧ p ∉ closure V ∧
      ∀ x ∈ D, d.map n x ≠ e x → (∃ U, Mark m e (d.map n) p x U) → x ∈ V := by
    rcases hfix n with h | h
    · exact ⟨∅, isOpen_empty, by simp, fun _ hx hn ↦ (hn (h hx)).elim⟩
    obtain ⟨V, hv, hpv, hsub⟩ := finite_cover m he (d.continuous n) hd h p
    exact ⟨V, hv, hpv, fun x hx _ ↦ hsub x hx⟩
  choose V ho hn hv using step
  have hsub : D ⊆ ⋃ n, V n := by
    intro x hx
    have hne : x ≠ p := by rintro rfl; exact hh (hs hx)
    rcases d.move x hne with ⟨n, h⟩ | ⟨n, hm, h⟩
    · exact (hmiss n x hx h).elim
    · exact mem_iUnion.mpr ⟨n, hv n x hx hm h⟩
  obtain ⟨s, hs⟩ := hd.elim_finite_subcover ho hsub
  have hle : D ⊆ ⋃ n ∈ s, closure (V n) :=
    hs.trans (iUnion₂_mono fun _ _ ↦ subset_closure)
  obtain ⟨n, _, h⟩ := mem_iUnion₂.mp
    (closure_minimal hle (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure) hpd)
  exact hn n h

end TopologyByExample.MonotoneContraction
