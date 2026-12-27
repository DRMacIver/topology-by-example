/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Tree

/-!
# Normalized charts on a core and its edge-path presentation

The universal labels are the generators of the edge-path group,
extended by one on equal vertices. Any normalized chart evaluates
the edge-path presentation by the triangle and tree relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open EdgePath
-- Conversions between labelled vertices unfold the lists of the 338-point diagram.
set_option maxRecDepth 6000

/-- Decide strict comparisons directly on the indices. -/
instance (i : Fin 40) : DecidableLT (Core i) :=
  fun _ _ ↦ decidable_of_iff _ (link_idx i)

variable {G H : Type*} [Group G] [Group H]

/-- Triangle equations and tree normalization in the ambient labelling. -/
structure Normal (i : Fin 40) (L : ℕ → ℕ → G) : Prop where
  refl : ∀ x, L x x = 1
  mul : ∀ {x y z}, link (keep i.val) x y = true → link (keep i.val) y z = true →
    L x y * L y z = L x z
  unit : ∀ {x y}, link (keep i.val) x y = true → treeEdge i.val x y = true → L x y = 1

variable (i : Fin 40)

theorem root_parent : up i.val 308 = 308 := by
  have h : ∀ j : Fin 40, up j.val 308 = 308 := by decide +kernel
  exact h i

theorem parent_idx (x : Core i) : idx ((tree i).parent x) = up i.val (idx x) := by
  refine idx_point i (x := up i.val (idx x)) ?_
  by_cases h : x = root i
  · rw [h, root_idx, root_parent]
    exact node_idx i (root i)
  exact parent_mem i x h

/-- The canonical labels of comparable pairs in the edge-path group. -/
noncomputable def universal (x y : ℕ) : EdgePathGroup (tree i) :=
  eps (gen (tree i)) (point i x) (point i y)

theorem universal_idx {x y : Core i} (h : x < y) :
    universal i (idx x) (idx y) = gen (tree i) ⟨(x, y), h⟩ := by
  rw [universal, point_idx, point_idx, eps_of_lt _ h]

theorem universal_normal : Normal i (universal i) where
  refl x := eps_self _ _
  mul h g := eps_mul (isCocycle_gen (tree i)) (on_points i h).le (on_points i g).le
  unit {x y} he hm := by
    have hxy := on_points i he
    obtain ⟨hx, hy, hlt, _⟩ := link_iff.mp he
    rw [treeEdge, Bool.or_eq_true, Nat.beq_eq, Nat.beq_eq] at hm
    unfold universal
    rw [eps_of_lt _ hxy]
    rcases hm with h | h
    · have hn : point i x ≠ root i := by
        intro ht
        have hr : x = 308 := (idx_point i hx).symm.trans (congrArg idx ht)
        rw [hr, root_parent] at h
        exact hlt.ne (hr.trans h)
      have hp : (tree i).parent (point i x) = point i y :=
        idx_injective i (by rw [parent_idx, idx_point i hx, idx_point i hy, h])
      have hu := gen_edge (tree i) (point i x) hn
      refine (congrArg (gen (tree i)) (Subtype.ext ?_)).trans hu
      rw [RootedTree.edge, dite_eq_right (show ¬ (tree i).parent (point i x) < point i x by
        rw [hp]; exact hxy.not_gt)]
      exact congrArg (point i x, ·) hp.symm
    have hn : point i y ≠ root i := by
      intro ht
      have hr : y = 308 := (idx_point i hy).symm.trans (congrArg idx ht)
      rw [hr, root_parent] at h
      exact hlt.ne (h.symm.trans hr.symm)
    have hp : (tree i).parent (point i y) = point i x :=
      idx_injective i (by rw [parent_idx, idx_point i hx, idx_point i hy, h])
    have hu := gen_edge (tree i) (point i y) hn
    refine (congrArg (gen (tree i)) (Subtype.ext ?_)).trans hu
    rw [RootedTree.edge, dite_eq_left (show (tree i).parent (point i y) < point i y by
      rw [hp]; exact hxy)]
    exact congrArg (·, point i y) hp.symm

namespace Normal

variable {i} {L : ℕ → ℕ → G}

theorem map (h : Normal i L) (f : G →* H) : Normal i (fun x y ↦ f (L x y)) where
  refl x := by rw [h.refl, map_one]
  mul e e' := by rw [← map_mul, h.mul e e']
  unit e hm := by rw [h.unit e hm, map_one]

theorem tree_label (h : Normal i L) (x : Core i) (hx : x ≠ root i) :
    L (idx ((tree i).edge x hx).val.1) (idx ((tree i).edge x hx).val.2) = 1 := by
  apply h.unit ((link_idx i).mpr ((tree i).edge x hx).property)
  unfold RootedTree.edge
  split <;> simp [treeEdge, parent_idx]

/-- The homomorphism induced by normalized labels. -/
noncomputable def eval (h : Normal i L) : EdgePathGroup (tree i) →* G :=
  PresentedGroup.toGroup (f := fun e : Edge (Core i) ↦ L (idx e.val.1) (idx e.val.2)) (by
    rintro _ ⟨(⟨⟨x, y, z⟩, hxy, hyz⟩ | ⟨v, hv⟩), rfl⟩
    · simp only [RootedTree.relator, triangleRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [h.mul ((link_idx i).mpr hxy) ((link_idx i).mpr hyz), mul_inv_cancel]
    · rw [RootedTree.relator, FreeGroup.lift_apply_of]
      exact h.tree_label v hv)

theorem eval_edge (h : Normal i L) (e : Edge (Core i)) :
    h.eval (gen (tree i) e) = L (idx e.val.1) (idx e.val.2) :=
  PresentedGroup.toGroup.of _

theorem eval_universal (h : Normal i L) {x y : ℕ} (hxy : link (keep i.val) x y = true) :
    h.eval (universal i x y) = L x y := by
  rw [universal, eps_of_lt _ (on_points i hxy), h.eval_edge]
  exact congrArg₂ L (idx_point i (link_iff.mp hxy).1) (idx_point i (link_iff.mp hxy).2.1)

end Normal

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
