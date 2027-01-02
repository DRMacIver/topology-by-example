/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottAnchors
import all TopologyByExample.Theorems.FirstCountableScottAnchors

/-!
# Strong anchors without first countability

An unrequested strong anchor always exists. More generally one may
impose a countable list of open sets, each meeting every refinement.
The sets need not be nested and their intersection need not be given
in advance as persistent. We use the level-repair lemma of PR 3098.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FirstCountableScott.Piece

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X] {W : Window X}

/-- Each of countably many open requirements can be imposed in turn. -/
theorem strong_of_persistent_opens (p : Piece W) (V : Window X) (D : ℕ → Set X)
    (ho : ∀ n, IsOpen (D n)) (hp : ∀ n, p.Persists (D n)) :
    ∃ x, p.Strong V x ∧ ∀ n, x ∈ D n := by
  let T := {r : Piece W // r.Refines p}
  have step (i : ℕ) (r : T) : ∃ s : T, s.val.Refines r.val ∧ s.val.carrier ⊆ D i ∧
      ∀ x ∈ s.val.carrier, p.Anchor x ∧ p.GoodAt V i x := by
    obtain ⟨q, hq, ha⟩ := r.val.refine_to_anchors
    obtain ⟨a, ha', hD⟩ := hp i q (hq.trans r.property)
    obtain ⟨q', hq', hs⟩ := (ha a ha').2 _ (ho i) hD
    obtain ⟨q'', hq'', hanc⟩ := q'.refine_to_anchors
    have h := hq'.trans r.property
    obtain ⟨s, hs', hg⟩ := refine_level (hq''.trans h) V i
    exact ⟨⟨s, hs'.trans (hq''.trans h)⟩, hs'.trans (hq''.trans hq'),
      (hs'.trans hq'').subset.trans hs, fun x hx ↦
        ⟨(hanc x (hs'.subset hx)).mono h, hg x hx⟩⟩
  choose f hf hsub hg using step
  let r : ℕ → T := Nat.rec ⟨p, Refines.refl p⟩ f
  obtain ⟨x, hx⟩ := Restricts.intersection (fun i ↦ (r i).val.carrier)
    (r 0).val.compact (fun i ↦ (r i).val.nonempty) fun i ↦ (hf i (r i)).closed
  have good (i : ℕ) := hg i (r i) x (hx (i + 1))
  exact ⟨x, ⟨(good 0).1, fun i ↦ (good i).2⟩, fun i ↦ hsub i (r i) (hx (i + 1))⟩

/-- A strong anchor with no extra request needs no countability of local bases. -/
theorem strong_without_tests (p : Piece W) (V : Window X) : ∃ x, p.Strong V x := by
  obtain ⟨x, hx, _⟩ := p.strong_of_persistent_opens V (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ q _ ↦ by simpa using q.nonempty)
  exact ⟨x, hx⟩

/-- A relative G-delta separating the two compatibility requirements suffices. -/
theorem strong_with_buffer {p : Piece W} (V : Window X) {d : X} {K U : Set X}
    (h : p.Persists (compatible K d)) (D : ℕ → Set X) (ho : ∀ i, IsOpen (D i))
    (hi : p.carrier ∩ compatible K d ⊆ ⋂ i, D i)
    (hu : p.carrier ∩ (⋂ i, D i) ⊆ compatible U d) :
    ∃ x ∈ compatible U d, p.Strong V x := by
  have hp (i) : p.Persists (D i) := by
    intro q hq
    obtain ⟨x, hx, hx'⟩ := h q hq
    exact ⟨x, hx, mem_iInter.mp (hi ⟨hq.subset hx, hx'⟩) i⟩
  obtain ⟨x, hx, hd⟩ := p.strong_of_persistent_opens V D ho hp
  exact ⟨x, hu ⟨hx.1.1, mem_iInter.mpr hd⟩, hx⟩

end TopologyByExample.FirstCountableScott.Piece
