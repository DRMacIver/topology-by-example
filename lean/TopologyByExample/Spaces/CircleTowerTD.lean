/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTower
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Locally closed points in the two-sided tower of circles

Each initial segment ending at a given level stays open after deleting
a single point of that level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.CircleTower

/-- Every singleton of the circle tower is locally closed. -/
public theorem tdSpace : TDSpace Space := by
  constructor
  intro p
  let U : Set Space := {z | z.index ≤ p.index}
  have hu : IsOpen U := by
    refine ⟨fun i ↦ isOpen_const (p := i ≤ p.index), fun i x h ↦ ?_⟩
    exact le_trans (show i ≤ i + 1 by omega) h
  have hv : IsOpen (U \ {p}) := by
    refine ⟨fun i ↦ ?_, fun i x h ↦ ⟨hu.2 i x h.1, ?_⟩⟩
    · have hs : (Space.mk i ⁻¹' {p}).Subsingleton := by
        intro x hx y hy
        exact congrArg Space.point ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)
      exact (hu.1 i).sdiff hs.isClosed
    · intro he
      have hi : i + 1 ≤ p.index := h.1
      have he' : i = p.index := congrArg Space.index (mem_singleton_iff.mp he)
      omega
  refine ⟨U, (U \ {p})ᶜ, hu, hv.isClosed_compl, ?_⟩
  ext x
  constructor
  · intro he
    rw [mem_singleton_iff] at he
    subst x
    exact ⟨le_refl p.index, fun h ↦ h.2 rfl⟩
  · exact fun h ↦ by_contra fun hn ↦ h.2 ⟨h.1, hn⟩

end TopologyByExample.CircleTower
