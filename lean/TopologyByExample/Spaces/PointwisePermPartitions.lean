/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermTree

/-!
# The first satisfactory cells

If every branch has a satisfactory cell, the first such cells form a
disjoint open cover. For a question scheduled in an earlier cell,
its answer in both directions is fixed after its due date.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data) (P : d.Plan)

theorem due (g : d.Space) {m n : ℕ} (h : m ≤ n) {x}
    (hx : x ∈ P (d.cell P g m) n) : x ∈ d.pending P g (d.node P g n) n := by
  classical
  suffices ∀ k, m ≤ k → x ∈ d.pending P g (d.node P g k) n from this n h
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => exact Finset.mem_union_right _ hx
  | succ _ _ ih => exact Finset.mem_union_left _ ih

theorem tested {g f : d.Space} {m n : ℕ} (h : m ≤ n)
    (hf : f ∈ d.cell P g (n + 1)) {x} (hx : x ∈ P (d.cell P g m) n) :
    d.act f x = d.act g x ∧ (d.act f).symm x = (d.act g).symm x :=
  d.split_agree P hf (d.due P g h hx)

theorem partition (Q : Set d.Space → Prop) (h : ∀ g, ∃ n, Q (d.cell P g n)) :
    ∃ V : d.Space → Set d.Space, (∀ g, g ∈ V g ∧ IsOpen (V g) ∧ Q (V g)) ∧
      ∀ g f, f ∈ V g → V f = V g := by
  classical
  let k (g) := Nat.find (h g)
  let V (g) := d.cell P g (k g)
  have hi (g) : Q (V g) := Nat.find_spec (h g)
  refine ⟨V, fun g ↦ ⟨d.cell_mem P g _, (d.cyl_clopen _ _).2, hi g⟩, ?_⟩
  intro g f hf
  have he := d.cell_eq P hf
  have hl : k f ≤ k g := Nat.find_min' (h f) (by rw [he]; exact hi g)
  have hs := d.cell_eq P (d.cell_anti P g hl hf)
  have hr : k g ≤ k f := Nat.find_min' (h g) (by rw [← hs]; exact hi f)
  exact hs.trans (congrArg _ (le_antisymm hl hr))

end Data

end TopologyByExample.PointwisePerm
