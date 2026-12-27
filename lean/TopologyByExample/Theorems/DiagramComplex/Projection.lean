/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationModel.Labels

/-!
# The free-group projection of a presentation order

Open each relator crown by removing one closing triangle. Prefix
products give labels on its spokes so that all remaining relations
evaluate to the identity. The closing triangle reads the inverse of
the full original word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel

/-! ## The closing triangles of the relator crowns

For every relator select the triangle on the final incidence of its
crown. We will leave its boundary as the only relator after changing
basis and eliminating the other triangle and tree letters.
-/

section

open Function

open FinitePoset.EdgePath

namespace Diagram

open Point

variable {I J : Type} (D : Diagram I J)

/-- The first arc of a crown. -/
def start (j : J) : D.Arc := ⟨j, D.first j, false⟩

/-- Last letter of the nonempty word. -/
def finalPos (j : J) : D.Pos j :=
  ⟨(D.word j).length - 1, Nat.sub_lt (D.pos j) one_pos⟩

/-- The final arc of a crown. -/
def finish (j : J) : D.Arc := ⟨j, D.finalPos j, true⟩

theorem rotate_succ {n : ℕ} (k : Fin n) (h : k.val + 1 < n) :
    finRotate _ k = ⟨k.val + 1, h⟩ := by
  cases n with
  | zero => exact k.elim0
  | succ n => exact finRotate_of_lt (Nat.lt_of_succ_lt_succ h)

theorem rotate_end {n : ℕ} (k : Fin n) (h : k.val + 1 = n) :
    finRotate _ k = ⟨0, Nat.zero_le _ |>.trans_lt k.isLt⟩ := by
  rcases k with ⟨k, hk⟩
  change k + 1 = n at h
  subst n
  exact finRotate_last'

theorem final_succ (j : J) : (D.finalPos j).val + 1 = (D.word j).length :=
  Nat.sub_add_cancel (D.pos j)

@[simp] theorem next_finish (j : J) : D.next (D.finish j) = D.start j := by
  rw [finish, next, rotate_end _ (D.final_succ j)]
  rfl

theorem next_ne (u : D.Arc) : D.next u ≠ u := by
  intro h
  have hh := congrArg (fun v : D.Arc ↦ v.2.2) h
  rcases u with ⟨j, k, _ | _⟩ <;> cases hh

/-- The indexed labels for the full edge-path presentation. -/
abbrev Labels := Triangle D.Point ⊕ {x : D.Point // x ≠ D.root}

/-- The first minimum, final maximum and tip of this crown. -/
def cut (j : J) : D.Labels :=
  .inl ⟨(low (D.start j), high (D.finish j), tip j),
    .inr (D.next_finish j).symm, rfl⟩

theorem cut_injective : Injective D.cut := by
  intro a b h
  have eq := congrArg (fun s : Triangle D.Point ↦ s.val.2.2) (Sum.inl.inj h)
  exact Point.tip.inj eq

/-- A triangle is available whenever its ordered vertices are not
the three corners of the selected triangle on a crown. -/
theorem not_cut {x y z : D.Point} (h : x < y) (g : y < z)
    (ne : ∀ j, x = low (D.start j) → y = high (D.finish j) → z = tip j → False) :
    Sum.inl (⟨(x, y, z), h, g⟩ : Triangle D.Point) ∉ Set.range D.cut := by
  rintro ⟨j, e⟩
  have he := congrArg Subtype.val (Sum.inl.inj e)
  obtain ⟨hx, hyz⟩ := Prod.mk.inj he
  obtain ⟨hy, hz⟩ := Prod.mk.inj hyz
  exact ne j hx.symm hy.symm hz.symm

/-- A label on the edge from the non-base vertex to the positive side,
taken in reverse. -/
def positive (i : I) : FreeGroup (Edge D.Point) :=
  (FreeGroup.of ⟨(vertex (some i), edge (i, true)), .inr rfl⟩)⁻¹

end Diagram

end

/-! ## Open prefixes and the final word

At every letter of a crown assign to its initial minimum the inverse
of the preceding prefix product. The triangle equations then force the
other labels, leaving only the closing triangle word.
-/

section

open Function

open FinitePoset.EdgePath

namespace Diagram

open Point

variable {I J : Type} {G : Type*} [Group G] (D : Diagram I J) (a : I → G)

/-- Labels of the upward spokes in the disk with the closing triangle
omitted. -/
def spokeValue : D.Arc → G
  | ⟨j, k, false⟩ => walk a (D.word j) k
  | ⟨j, k, true⟩ => (D.step a ⟨j, k, false⟩)⁻¹ * walk a (D.word j) k

@[simp] theorem spokeValue_start (j : J) : D.spokeValue a (D.start j) = 1 := by
  simp [spokeValue, start, first, walk, FreeGroup.lift_mk]

/-- Residual boundary label at the terminal incidence of an arc. -/
def residual (u : D.Arc) :=
  (D.step a u)⁻¹ * D.spokeValue a u * (D.spokeValue a (D.next u))⁻¹

theorem residual_first (j : J) (k : D.Pos j) :
    D.residual a ⟨j, k, false⟩ = 1 := by
  simp only [residual, next, spokeValue, mul_inv_cancel]

theorem walk_next (w : List (I × Bool)) (k : Fin w.length) :
    walk a w (k.val + 1) = (signed a (w.get k))⁻¹ * walk a w k := by
  unfold walk
  rw [List.take_succ_eq_append_getElem k.isLt, FreeGroup.lift_mk, FreeGroup.lift_mk,
    List.map_append, List.prod_append, mul_inv_rev]
  simp [signed]

theorem residual_second (j : J) (k : D.Pos j) :
    D.residual a ⟨j, k, true⟩ =
      walk a (D.word j) (k.val + 1) * (walk a (D.word j) (finRotate _ k).val)⁻¹ := by
  rw [residual, next, spokeValue, spokeValue, ← mul_assoc, ← mul_inv_rev,
    D.two_steps, walk_next]

theorem residual_other (u : D.Arc) (h : u ≠ D.finish u.1) : D.residual a u = 1 := by
  rcases u with ⟨j, k, _ | _⟩
  · exact D.residual_first a _ _
  have hlt : k.val + 1 < (D.word j).length := by
    rcases lt_or_eq_of_le (Nat.succ_le_of_lt k.isLt) with hk | hk
    · exact hk
    have he : k = D.finalPos j :=
      Fin.ext (Nat.succ.inj (hk.trans (D.final_succ j).symm))
    exact (h (by rw [he]; rfl)).elim
  rw [residual_second, rotate_succ _ hlt]
  exact mul_inv_cancel _

theorem residual_finish (j : J) :
    D.residual a (D.finish j) = (FreeGroup.lift a (FreeGroup.mk (D.word j)))⁻¹ := by
  rw [finish, residual_second, rotate_end _ (D.final_succ j), final_succ]
  simp [walk, FreeGroup.lift_mk]

end Diagram

end

/-! ## Projection from the new basis

Read the original generators on all the edges of the finite order.
Tree relations and the non-closing triangles then disappear. Each
remaining triangle reads the inverse of its indexed word.
-/

section

open Function

open FinitePoset.EdgePath

namespace Diagram

open Point

variable {I J : Type} {G : Type*} [Group G] (D : Diagram I J) (a : I → G)

/-- The edge assignment with open crowns. Only values on strict
comparable pairs matter. -/
def openLabel : D.Point → D.Point → G
  | low u, high w => graph a (D.source u) (D.side w)
  | low u, edge e => graph a (D.source u) e
  | low u, tip _ => D.spokeValue a u
  | high u, tip _ => (graph a (D.source u) (D.side u))⁻¹ * D.spokeValue a u
  | vertex v, edge e => graph a v e
  | _, _ => 1

/-- Project the free group on all comparable pairs to the original
alphabet, then evaluate by the given choice of images. -/
def readEdges : FreeGroup (Edge D.Point) →* G :=
  FreeGroup.lift fun e ↦ D.openLabel a e.val.1 e.val.2

@[simp] theorem read_letter (e : Edge D.Point) :
    D.readEdges a (FreeGroup.of e) = D.openLabel a e.val.1 e.val.2 :=
  FreeGroup.lift_apply_of

@[simp] theorem read_positive (i : I) : D.readEdges a (D.positive i) = a i := by
  simp [positive, openLabel, graph]

/-- Product around an oriented triangle. -/
def flag (x y z : D.Point) : G :=
  D.openLabel a x y * D.openLabel a y z * (D.openLabel a x z)⁻¹

theorem flag_next (u : D.Arc) (j : J) :
    D.flag a (low (D.next u)) (high u) (tip j) = D.residual a u := by
  simp only [flag, openLabel, residual, step, mul_inv_rev, inv_inv, mul_assoc]

theorem read_triangle {x y z : D.Point} (h : x < y) (g : y < z) :
    D.readEdges a (triangleRelator ⟨(x, y, z), h, g⟩) = D.flag a x y z := by
  simp only [triangleRelator, map_mul, map_inv, read_letter, flag]

variable [DecidableEq I] [DecidableEq J]

theorem read_cut (j : J) :
    D.readEdges a (D.tree.relator (D.cut j)) =
      (FreeGroup.lift a (FreeGroup.mk (D.word j)))⁻¹ := by
  rw [cut, RootedTree.relator, read_triangle _ _ (x := low (D.start j))
    (y := high (D.finish j)) (z := tip j) (.inr (D.next_finish j).symm) rfl, ← next_finish,
    flag_next, residual_finish]

theorem read_tree (v : D.Point) (hv : v ≠ D.root) :
    D.readEdges a (D.tree.relator (.inr ⟨v, hv⟩)) = 1 := by
  rw [RootedTree.relator, read_letter]
  rcases v with u | u | (_ | i) | e | j
  · simp only [RootedTree.edge, tree, lt_iff, Below, ↓reduceDIte, openLabel]
  · simp only [RootedTree.edge, tree, lt_iff, Below, ↓reduceDIte, openLabel]
  · exact (hv rfl).elim
  · simp only [RootedTree.edge, tree, lt_iff, Below, ↓reduceDIte, openLabel, graph]
  · have he : D.tree.parent (edge e) < edge e := .inl rfl
    rw [RootedTree.edge, dite_eq_left he]
    rcases e with ⟨i, _ | _⟩ <;> rfl
  have he : D.tree.parent (tip j) < tip j := rfl
  rw [RootedTree.edge, dite_eq_left he]
  exact D.spokeValue_start _ _

omit [DecidableEq I] [DecidableEq J] in
private theorem residual_open (u : D.Arc)
    (h : Sum.inl (⟨(low (D.next u), high u, tip u.1), .inr rfl, rfl⟩ : Triangle D.Point)
      ∉ Set.range D.cut) : D.residual a u = 1 := by
  apply D.residual_other
  intro he
  apply h
  refine ⟨u.1, ?_⟩
  apply congrArg Sum.inl
  apply Subtype.ext
  exact Prod.ext (congrArg low ((D.next_finish _).symm.trans (congrArg D.next he.symm)))
    (Prod.ext (congrArg high he.symm) rfl)

theorem read_other (l : D.Labels) (hl : l ∉ Set.range D.cut) :
    D.readEdges a (D.tree.relator l) = 1 := by
  rcases l with ⟨⟨x, y, z⟩, hxy, hyz⟩ | ⟨v, hv⟩
  · rw [RootedTree.relator, read_triangle _ _ hxy hyz]
    cases y <;> cases x <;> simp only [lt_iff, Below] at hxy <;> try contradiction
    · cases z <;> simp only [lt_iff, Below] at hyz
      · subst_vars
        simp [flag, openLabel]
      rename_i u w j
      subst j
      rcases hxy with rfl | rfl
      · simp [flag, openLabel]
      rw [flag_next]
      exact D.residual_open a _ hl
    subst_vars
    cases z <;> simp only [lt_iff, Below] at hyz
    simp [flag, openLabel]
  exact D.read_tree _ v hv

end Diagram

end

end TopologyByExample.PresentationModel
