/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinRegion

/-!
# Avoiding countably many tests

In each allowed region we can avoid countable point sets and
specified levels of nonconstant coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Region

variable {r : Region}

theorem many (r : Region) : (carrier r).Nontrivial := by
  let x := proj r 0
  let y := proj r (0, 0, 1)
  exact ⟨x, proj_mem _ _, y, proj_mem _ _, by
    intro h
    have h' := congrArg (fun v : V ↦ v.2.2) h
    cases r <;> exact zero_ne_one h'⟩

theorem fresh (r : Region) {S : Set V} (hS : S.Countable) :
    ∀ᶠ x in generic r, x ∉ S := by
  have h : ∀ᶠ x in generic r, ∀ y ∈ S, x ≠ y := by
    rw [eventually_countable_ball hS]
    intro y _
    obtain ⟨z, hz, hne⟩ := (many r).exists_ne y
    exact generic_ne (f := id) (g := fun _ ↦ y)
      continuous_id continuous_const (fun _ h ↦ h) (fun _ _ ↦ differentiable_const _) hz hne
  exact h.mono fun x hx hs ↦ hx x hs rfl

/-- The first coordinate after applying the motion varies on this region. -/
def Varies (r : Region) (g : Motion) : Prop :=
  ((fun x ↦ (g x).1) '' carrier r).Nontrivial

theorem fresh_level {g : Motion} (hg : Varies r g) {S : Set ℂ} (hS : S.Countable) :
    ∀ᶠ x in generic r, (g x).1 ∉ S := by
  have h : ∀ᶠ x in generic r, ∀ y ∈ S, (g x).1 ≠ y := by
    rw [eventually_countable_ball hS]
    intro y _
    obtain ⟨_, ⟨z, hz, rfl⟩, hne⟩ := hg.exists_ne y
    exact generic_ne (f := fun x ↦ (g x).1) (g := fun _ ↦ y)
      g.continuous.fst continuous_const
      (fun _ h ↦ (g.direct _ h).fst) (fun _ _ ↦ differentiable_const _) hz hne
  exact h.mono fun x hx hs ↦ hx _ hs rfl

theorem fresh_move {g : Motion} (h : ∃ y ∈ carrier r, g y ≠ y) :
    ∀ᶠ x in generic r, g x ≠ x := by
  obtain ⟨y, hy, hne⟩ := h
  exact generic_ne (f := g) (g := id)
    g.continuous continuous_id g.direct (fun _ h ↦ h) hy hne

end Region

end TopologyByExample.VerticalBernstein
