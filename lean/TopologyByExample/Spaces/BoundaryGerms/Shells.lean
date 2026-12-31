/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Marks

/-!
# A prescribed colour on a whole first-difference shell

Follow a limit point through the successive child
cylinders. At each level the corresponding mark is the
only mark in its shell around the limit point. Hence any
rule choosing one predecessor per shell must choose it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open PiNat

namespace Colours.Node

variable {C : Colours} (p : C.Node) {x y z : Bits}

theorem near (hx : x ∈ p.body) (hy : y ∈ p.body) (hne : y ≠ x) :
    p.width ≤ firstDiff y x := by
  apply (mem_cylinder_iff_le_firstDiff hne _).mp
  rwa [mem_cylinder_iff_eq.mp hx]

theorem same_shell (hx : x ∈ p.body) (hy : y ∈ p.body) (hne : y ≠ x)
    (he : firstDiff z x = firstDiff y x) : z ∈ p.body := by
  have hn := p.near hx hy hne
  rw [← he] at hn
  exact p.nested hx hn (mem_cylinder_firstDiff z x)

theorem follow {m : ℕ} (hx : x ∈ closure (p.marks m) \ p.marks m) :
    ∃ b, x ∈ closure ((p.child b).marks (m + 1)) \ (p.child b).marks (m + 1) := by
  have hc := hx.1
  rw [p.subdivision, closure_union, closure_union, isClosed_singleton.closure_eq] at hc
  rcases hc with h | h | h
  · exact (hx.2 ((show x = p.mark m from h).symm ▸ p.marked m)).elim
  · exact ⟨false, h, fun hm ↦ hx.2 (p.descend m _ hm)⟩
  exact ⟨true, h, fun hm ↦ hx.2 (p.descend m _ hm)⟩

theorem inward {m : ℕ} {b : Bool} (hz : z ∈ p.marks m) (hb : z ∈ (p.child b).body) :
    z ∈ (p.child b).marks (m + 1) := by
  have hn : z ∉ (p.fork true).body :=
    disjoint_left.mp p.apart ((p.fork false).part b hb)
  rw [p.subdivision] at hz
  rcases hz with h | h | h
  · exact (hn ((show z = p.mark m from h).symm ▸ p.reserved m)).elim
  · cases b
    · exact h
    exact (disjoint_left.mp p.disjoint ((p.child false).bound _ h) hb).elim
  cases b
  · exact (disjoint_left.mp p.disjoint hb ((p.child true).bound _ h)).elim
  exact h

theorem unique_mark {m : ℕ} (hx : x ∈ closure (p.marks m) \ p.marks m)
    {z : Bits} (hz : z ∈ p.marks m) (he : firstDiff z x = firstDiff (p.mark m) x) :
    z = p.mark m := by
  obtain ⟨b, hb⟩ := p.follow hx
  have h : x ∈ (p.fork false).body :=
    (p.fork false).part _ ((p.child b).bounded _ hb.1)
  have hn : z ≠ x := fun e ↦ hx.2 (e ▸ hz)
  have hq : z ∉ (p.fork false).body := fun hh ↦
    disjoint_left.mp p.apart ((p.fork false).same_shell h hh hn he.symm) (p.reserved m)
  rw [p.subdivision] at hz
  rcases hz with e | hz | hz
  · exact e
  · exact (hq ((p.fork false).part false ((p.child false).bound _ hz))).elim
  exact (hq ((p.fork false).part true ((p.child true).bound _ hz))).elim

theorem at_level {m : ℕ} (hx : x ∈ closure (p.marks m) \ p.marks m) (k : ℕ) :
    ∃ y ∈ p.marks m, y ∈ C.sets (m + k) ∧ p.width + k ≤ firstDiff y x ∧
    ∀ z ∈ p.marks m, firstDiff z x = firstDiff y x → z = y := by
  induction k generalizing p m with
  | zero =>
    exact ⟨p.mark m, p.marked m, p.colour m,
      p.near (p.bounded _ hx.1) (p.bound _ (p.marked m)) (fun h ↦ hx.2 (h ▸ p.marked m)),
      fun _ hz ↦ p.unique_mark hx hz⟩
  | succ k ih =>
    obtain ⟨b, hb⟩ := p.follow hx
    obtain ⟨y, hy, hc, hd, he⟩ := ih _ hb
    have hq := p.longer b
    refine ⟨y, p.descend m b hy, ?_, by omega, fun z hz hn ↦ he z (p.inward hz ?_) hn⟩
    · rwa [show m + (k + 1) = m + 1 + k by omega]
    exact (p.child b).same_shell ((p.child b).bounded _ hb.1)
      ((p.child b).bound _ hy) (fun e ↦ hb.2 (e ▸ hy)) hn

end Colours.Node

end TopologyByExample.BoundaryGerms
