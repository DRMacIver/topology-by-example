/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphMinimal

/-!
# Closing a horizontal route cyclically

The last old connector reaches the endpoint. When its first
coordinate is the initial one, composing with the first connector
closes the horizontal traversal equations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

variable {G : Set Skew} {d : Draft} {x y : Plane} {b : Step} {l : List Step}

namespace Route

theorem links (h : Route G d x (b :: l) y) :
    Old G (Step.finish d ((b :: l).get (Fin.last l.length))) y ∧
    ∀ i : Fin l.length, Old G (Step.finish d ((b :: l).get i.castSucc))
      (Step.start d ((b :: l).get i.succ)) := by
  rw [Route] at h
  induction l generalizing x b with
  | nil =>
    rw [Route] at h
    exact ⟨h.2, fun i ↦ Fin.elim0 i⟩
  | cons c l ih =>
    rw [Route] at h
    obtain ⟨h₁, h₂⟩ := ih (x := b.finish d) (b := c) h.2
    refine ⟨h₁, ?_⟩
    intro i
    cases i using Fin.cases with
    | zero => exact h.2.1
    | succ i => exact h₂ i

theorem close (hc : ClosedGroup G) (h : Route G d x (b :: l) y) (he : x.1 = y.1) :
    ∀ i : Edge l.length, ∃ g : G,
      g.val.base (Step.finish d ((b :: l).get (prev l.length i))).1 =
        (Step.start d ((b :: l).get i)).1 := by
  obtain ⟨h₁, h₂⟩ := h.links
  intro i
  cases i using Fin.cases with
  | zero =>
    rw [prev_zero]
    rw [Route] at h
    obtain ⟨g, hg, hq⟩ := h₁
    obtain ⟨k, hk, hz⟩ := h.1
    refine ⟨⟨_, hc.trans hg hk⟩, ?_⟩
    change k.base (g _).1 = (b.start d).1
    rw [hq, ← he]
    exact congrArg Prod.fst hz
  | succ i =>
    rw [prev_succ]
    obtain ⟨g, hg, hq⟩ := h₂ i
    exact ⟨⟨g, hg⟩, congrArg Prod.fst hq⟩

theorem pattern (hc : ClosedGroup G) (h : Route G d x (b :: l) y) (he : x.1 = y.1) :
    ∃ p : Pattern G l.length, p.Solves d (fun i ↦ ((b :: l).get i).point.1) := by
  choose g hg using h.close hc he
  let t : Edge l.length → Step := (b :: l).get
  let p : Pattern G l.length := ⟨fun i ↦ (t i).sign, g⟩
  refine ⟨p, ?_⟩
  intro i
  have hex (j) : (p.horiz d).exits (fun j ↦ (t j).point.1) j = ((t j).finish d).1 := by
    change exit (t j).sign _ _ = (exit (t j).sign (t j).point (d.skew (t j).point)).1
    cases (t j).sign <;> rfl
  rw [Loop.incoming, hex]
  refine (hg i).trans ?_
  change (entry (t i).sign (t i).point (d.skew (t i).point)).1 = entry (t i).sign _ _
  cases (t i).sign <;> rfl

end Route

end TopologyByExample.JonesGraph
