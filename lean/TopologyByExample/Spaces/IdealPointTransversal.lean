/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointPanel

/-!
# Transversals of countably many rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Panel

variable (P : Panel)

/-- Two different rows in different columns have disjoint supports. -/
theorem disjoint_cells {a b n m} (hr : a ≠ b) (hc : n ≠ m) :
    Disjoint (supp (P.x a n).val) (supp (P.x b m).val) := by
  rw [P.children, P.children]
  refine disjoint_left.mpr fun d ha hb ↦ ?_
  rcases ha with ⟨i, _, rfl⟩ | ha
  · obtain ⟨j, _, hj⟩ := hb.resolve_right (P.T.outside P.G _ _ _)
    exact hr (congrArg Prod.fst (P.T.inj (Subtype.ext hj.symm)))
  rcases hb with ⟨i, _, rfl⟩ | hb
  · exact P.T.outside P.G _ _ _ ha
  obtain ⟨f, k, _, hf⟩ := ha
  obtain ⟨g, l, _, hg⟩ := hb
  exact hc (P.G.node_columns (Subtype.ext (hf.symm.trans hg)))

/-- In distinct rows take entries in distinct columns. Each coordinate
occurs at most once, so the codes converge to the empty code. -/
theorem transversal {A : Set OmegaOne} (ha : A.Countable) :
    ∃ S : Set Index, family.Orthogonal S ∧ ∀ a ∈ A, ∃ n, P.x a n ∈ S := by
  have := ha.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat A
  let g (a : A) := P.x a.val (f a)
  let z : Index := ⟨leaf, leaf_valid RankedIdeal.rich⟩
  refine ⟨range g, orthogonal_limit z (fun d _ ↦ bot_le) ?_, fun a h ↦
    ⟨f ⟨a, h⟩, mem_range_self (f := g) ⟨a, h⟩⟩⟩
  have hmem {d : Index} {j : Label} (h : code d.val j ≠ code z.val j) : j ∈ supp d.val := by
    by_contra hn
    exact h (by simp [RankedSupports.code, z, hn, supp_leaf])
  intro j
  apply Set.Subsingleton.finite
  rintro _ ⟨⟨a, rfl⟩, h⟩ _ ⟨⟨b, rfl⟩, h'⟩
  by_cases he : a = b
  · exact congrArg g he
  exact (disjoint_left.mp (P.disjoint_cells (Subtype.val_injective.ne he) (hf.ne he))
    (hmem h) (hmem h')).elim

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
