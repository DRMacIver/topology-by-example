/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Overlap

/-!
# Edges under contraction

The quotient of the first wing is order preserving and surjective
on strict comparisons, allowing some comparisons upstairs to collapse.
For an edge out of the new minimum, at least one old endpoint suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch

variable (i : Fin 40)

theorem image_old (x : base.Space) :
    image i.val (old x).val = idx (gate i x) := by
  rw [image, MapSearch.bit_eq, gate]
  split <;> rfl

theorem image_of_mem {x : ℕ} (h : node (keep i.val) x = true) : image i.val x = x := by
  rw [image, MapSearch.bit_eq, ite_eq_left (node_iff.mp h).2]

theorem label_old {x : ℕ} (h : node left.nodes x = true) : ∃ a, (old a).val = x := by
  obtain ⟨h', hx⟩ := left_iff.mp h
  obtain ⟨a, ha⟩ := exists_old ⟨x, (node_iff.mp h').1⟩ hx
  exact ⟨a, congrArg Code.Space.val ha⟩

theorem link_image {x y : ℕ} (h : link left.nodes x y = true) :
    image i.val x = image i.val y ∨ link (keep i.val) (image i.val x) (image i.val y) = true := by
  obtain ⟨a, rfl⟩ := label_old (link_iff.mp h).1
  obtain ⟨b, rfl⟩ := label_old (link_iff.mp h).2.1
  have e : old a < old b := lt_of_link h
  rw [image_old, image_old, link_idx]
  rcases (gate_mono i (old_le_old.mp e.le)).eq_or_lt with h' | h'
  · exact Or.inl (congrArg idx h')
  exact Or.inr h'

private def liftNew (j y : ℕ) : Bool :=
  !link (keep j) j y ||
    ((Nat.beq (image j (j + 40)) j && link left.nodes (j + 40) y) ||
    (Nat.beq (image j (next j + 40)) j && link left.nodes (next j + 40) y))

set_option maxRecDepth 5000 in
-- For each new minimum check both endpoints against each retained upper vertex.
private theorem lifts : natAll (fun j ↦ natAll (liftNew j) ambient.n) 40 = true := by
  decide +kernel

theorem lift_first {x y : ℕ} (he : link (keep i.val) x y = true)
    (hx : node first.piece x = true) :
    ∃ a, link left.nodes a y = true ∧ image i.val a = x := by
  obtain ⟨hx', hy, hxy, _⟩ := link_iff.mp he
  by_cases hold : 40 ≤ x
  · have h := first_link he hx
    exact ⟨x, relink h (left_iff.mpr ⟨hx, hold⟩)
      (left_iff.mpr ⟨(link_iff.mp h).2.1, hold.trans hxy.le⟩), image_of_mem i hx'⟩
  have hid : x = i.val := by
    have hm := old_or_merged i (point i x)
    change 40 ≤ idx (point i x) ∨ _ at hm
    rw [idx_point i hx'] at hm
    exact (idx_point i hx').symm.trans (congrArg Code.Space.val (hm.resolve_left hold))
  subst x
  have t := natAll_sound (natAll_sound lifts i.val i.isLt) y (node_iff.mp hy).1
  simp only [liftNew, he, Bool.not_true, Bool.false_or, Bool.or_eq_true, Bool.and_eq_true,
    Nat.beq_eq] at t
  rcases t with ⟨e, h⟩ | ⟨e, h⟩
  · exact ⟨_, h, e⟩
  exact ⟨_, h, e⟩

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
