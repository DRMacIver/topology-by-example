/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderTriangles.Code
public import TopologyByExample.Theorems.PresentationConsequences.Euler
public import TopologyByExample.Theorems.PresentationConsequences.Single
public import TopologyByExample.Theorems.PresentationModel.Fundamental
public import TopologyByExample.Theorems.PresentationMoves.Sphere
public import TopologyByExample.Theorems.PresentationWeights.Link
public import TopologyByExample.Theorems.SmallCancellation.Test
public import TopologyByExample.Theorems.DiagramComplex.Basis
public import TopologyByExample.Theorems.DiagramComplex.Projection
import Mathlib.Tactic.Linarith

/-!
# Presentation orders and ordinary presentation complexes

The realization of a finite presentation order has the homotopy type
of the ordinary presentation complex. The comparison applies the
weight, small cancellation and one-relator results to the ordinary
complex itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel

/-! ## Generating the free group on all comparable pairs

Keep one graph letter for each generator, and all the indexed
relations except the closing triangles. These elements generate
the entire free group, by first propagating along the cylinders
and then around each crown.
-/

section

open Function

open FinitePoset.EdgePath

namespace Diagram

open Point

variable {I J : Type} [DecidableEq I] [DecidableEq J] (D : Diagram I J)

/-- The span of the proposed free basis. -/
def span := (Basis.basis D.tree.relator D.cut D.positive).range

/-- A comparable pair has its edge letter in the proposed span. -/
def Known {x y : D.Point} (h : x < y) : Prop :=
  FreeGroup.of (⟨(x, y), h⟩ : Edge D.Point) ∈ D.span

theorem relation_mem (l : D.Labels) (hl : l ∉ Set.range D.cut) : D.tree.relator l ∈ D.span :=
  ⟨FreeGroup.of (.inr ⟨l, hl⟩), Basis.basis_right _ _ _ _⟩

theorem tree_mem (v : D.Point) (h : v ≠ D.root) :
    FreeGroup.of (D.tree.edge v h) ∈ D.span :=
  D.relation_mem (.inr ⟨v, h⟩) (by rintro ⟨j, e⟩; cases e)

theorem parent (v : D.Point) (hv : v ≠ D.root) (h : D.tree.parent v < v) : D.Known h := by
  have he := D.tree_mem v hv
  rw [RootedTree.edge, dite_eq_left h] at he
  exact he

theorem child (v : D.Point) (hv : v ≠ D.root) (h : v < D.tree.parent v) : D.Known h := by
  have he := D.tree_mem v hv
  rw [RootedTree.edge, dite_eq_right h.not_gt] at he
  exact he

theorem graph_known (v : Option I) (e : I × Bool) (h : Hits v e) :
    D.Known (x := vertex v) (y := edge e) h := by
  rcases e with ⟨i, _ | _⟩ <;> rcases h with rfl | rfl
  · exact D.parent (edge _) (by intro h; cases h) (.inl rfl)
  · exact D.child (vertex (some i)) (by intro h; cases h) (.inr rfl)
  · exact D.parent (edge _) (by intro h; cases h) (.inl rfl)
  have hx : D.positive i ∈ D.span := ⟨.of (.inl i), Basis.basis_left _ _ _ _⟩
  exact D.span.inv_mem_iff.mp hx

section Triangle

variable {x y z : D.Point} (h : x < y) (g : y < z)
    (ne : ∀ j, x = low (D.start j) → y = high (D.finish j) → z = tip j → False)

include ne in
private theorem triangle_mem :
    FreeGroup.of (⟨(x, y), h⟩ : Edge D.Point) * FreeGroup.of ⟨(y, z), g⟩ *
      (FreeGroup.of ⟨(x, z), h.trans g⟩)⁻¹ ∈ D.span :=
  D.relation_mem (.inl ⟨(x, y, z), h, g⟩) (D.not_cut h g ne)

include ne in
theorem diagonal (a : D.Known h) (b : D.Known g) : D.Known (h.trans g) :=
  D.span.inv_mem_iff.mp ((D.span.mul_mem_cancel_left (D.span.mul_mem a b)).mp
    (D.triangle_mem h g ne))

include ne in
theorem left_side (b : D.Known g) (c : D.Known (h.trans g)) : D.Known h :=
  (D.span.mul_mem_cancel_right b).mp ((D.span.mul_mem_cancel_right (D.span.inv_mem c)).mp
    (D.triangle_mem h g ne))

include ne in
theorem right_side (a : D.Known h) (c : D.Known (h.trans g)) : D.Known g :=
  (D.span.mul_mem_cancel_left a).mp ((D.span.mul_mem_cancel_right (D.span.inv_mem c)).mp
    (D.triangle_mem h g ne))

end Triangle

theorem low_edge_known (u : D.Arc) (e : I × Bool) (h : Hits (D.source u) e) :
    D.Known (x := low u) (y := edge e) h :=
  D.diagonal (y := vertex (D.source u)) rfl h (by intros; contradiction)
    (D.child (low u) (by intro h; cases h) rfl) (D.graph_known _ _ h)

theorem low_high_known (u w : D.Arc) (h : low u < high w) : D.Known h :=
  D.left_side (z := edge (D.side w)) h rfl (by intros; contradiction)
    (D.child (high w) (by intro h; cases h) rfl)
    (D.low_edge_known u _ (h.trans (show high w < edge (D.side w) from rfl)))

/-- A known spoke at the initial vertex of an arc forces the spoke
at the midpoint. -/
theorem advance (u : D.Arc) (a : D.Known (x := low u) (y := tip u.1) rfl) :
    D.Known (x := high u) (y := tip u.1) rfl := by
  have h : low u < high u := .inl rfl
  refine D.right_side h rfl ?_ (D.low_high_known _ _ h) a
  intro j ha hb _
  have e : D.start j = D.finish j := (low.inj ha).symm.trans (high.inj hb)
  exact Bool.false_ne_true (congrArg (fun v : D.Arc ↦ v.2.2) e)

/-- The initial tip spoke belongs to the spanning tree. -/
theorem initial (j : J) : D.Known (x := low (D.start j)) (y := tip j) rfl :=
  D.parent (tip j) (by intro e; cases e) rfl

/-- Propagate to the next vertex of a crown, using the initial tree
spoke at the wrap. -/
theorem advance_next (u : D.Arc) (a : D.Known (x := low u) (y := tip u.1) rfl) :
    D.Known (x := low (D.next u)) (y := tip (D.next u).1) rfl := by
  by_cases h : D.next u = D.start u.1
  · rw [h]
    exact D.initial _
  have he : low (D.next u) < high u := .inr rfl
  have hd := D.diagonal he (show high u < tip u.1 from rfl)
    (by
      intro j ha _ hj
      have ej : u.1 = j := tip.inj hj
      exact h ((low.inj ha).trans (congrArg D.start ej.symm)))
    (D.low_high_known _ _ he) (D.advance u a)
  rcases u with ⟨j, k, _ | _⟩ <;> exact hd

/-- By induction on the positions, every initial spoke is known. -/
theorem spoke (j : J) (k : D.Pos j) :
    D.Known (x := low ⟨j, k, false⟩) (y := tip j) rfl := by
  rcases k with ⟨k, hk⟩
  induction k with
  | zero => exact D.initial j
  | succ k ih =>
    let p : D.Pos j := ⟨k, Nat.lt_of_succ_lt hk⟩
    have h := D.advance_next ⟨j, p, true⟩
      (D.advance_next ⟨j, p, false⟩ (ih p.isLt))
    rw [next, rotate_succ p hk] at h
    exact h

theorem low_tip_known (u : D.Arc) : D.Known (x := low u) (y := tip u.1) rfl := by
  rcases u with ⟨j, k, _ | _⟩
  · exact D.spoke j k
  exact D.advance_next ⟨j, k, false⟩ (D.spoke j k)

theorem known (x y : D.Point) (h : x < y) : D.Known h := by
  cases x <;> cases y <;> simp only [lt_iff, Below] at h
  · exact D.low_high_known _ _ h
  · subst_vars
    exact D.child _ (by intro e; cases e) rfl
  · exact D.low_edge_known _ _ h
  · subst_vars
    exact D.low_tip_known _
  · subst_vars
    exact D.child _ (by intro e; cases e) rfl
  · subst_vars
    exact D.advance _ (D.low_tip_known _)
  exact D.graph_known _ _ h

/-- The selected graph letters and non-closing relations generate
the free group on all the comparable pairs. -/
theorem generates : Surjective (Basis.basis D.tree.relator D.cut D.positive) := by
  rw [← MonoidHom.range_eq_top, eq_top_iff, ← FreeGroup.closure_range_of, Subgroup.closure_le]
  rintro _ ⟨⟨⟨x, y⟩, h⟩, rfl⟩
  exact D.known x y h

end Diagram

end

/-! ## Counting the new free basis

Compute the number of comparable pairs from the Euler number
of the order. This matches the size of the spanning family.
-/

section

open Function

open FinitePoset.EdgePath PresentationHomology

namespace Diagram

variable {I J : Type} [Finite I] [Finite J] (D : Diagram I J)

/-- The proposed free basis has the required size. -/
theorem size : Nat.card (I ⊕ Basis.Other D.cut) = Nat.card (Edge D.Point) := by
  classical
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  have hs := Nat.card_congr (Basis.split D.cut D.cut_injective)
  unfold Labels at hs
  rw [Nat.card_sum, Nat.card_sum,
    Nat.card_eq_fintype_card (α := {v : D.Point // v ≠ D.root}),
    Fintype.card_subtype_compl (fun v ↦ v = D.root), Fintype.card_subtype_eq,
    ← Nat.card_eq_fintype_card] at hs
  have ht : HeightTwo D.Point := height
  have he := ht.euler.symm.trans D.euler
  rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card] at he
  rw [Nat.card_sum]
  have hp : 0 < Nat.card D.Point := Nat.card_pos_iff.mpr ⟨⟨D.root⟩, inferInstance⟩
  omega

end Diagram

end

/-! ## Ordinary presentation complexes and finite models

Compare the geometric realization of a finite presentation order
to the ordinary complex of the specified list of relators. The
independent boundary test therefore proves asphericity of the
ordinary presentation complex itself.
-/

section

open Function

open PresentationMoves PresentationHomology
open scoped ContinuousMap

namespace Diagram

variable {I J : Type} (D : Diagram I J)

/-- The relators read from the given lists. -/
abbrev words (j : J) := FreeGroup.mk (D.word j)

theorem residue [DecidableEq I] [DecidableEq J] :
    D.readEdges FreeGroup.of ∘ D.tree.relator ∘ D.cut = fun j ↦ (D.words j)⁻¹ := by
  funext j
  rw [comp_apply, comp_apply, read_cut, FreeGroup.lift_of_apply]

/-- The full edge presentation is related to the specified relators
by a basis change, elimination of single-letter relators and inversions. -/
theorem simplify [DecidableEq I] [DecidableEq J] [Finite I] [Finite J] :
    Nonempty (Complex D.tree.relator ≃ₕ Complex D.words) := by
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  obtain ⟨e⟩ := Basis.reduce D.tree.relator D.cut D.cut_injective D.positive D.size
    D.generates (D.readEdges FreeGroup.of) (D.read_positive _) (D.read_other _)
  rw [D.residue] at e
  obtain ⟨u⟩ := reorient Bouquet.generator (fun j ↦ (D.words j)⁻¹) (s := D.words)
    (fun j ↦ ⟨1, true, by simp⟩)
  exact ⟨e.trans u⟩

/-- Homotopy equivalence between the order realization of the finite
model and the ordinary presentation complex. -/
theorem realization [Fintype I] [Fintype J] :
    Nonempty (McCord.Realization D.Point ≃ₕ Complex D.words) := by
  classical
  obtain ⟨e⟩ := EdgeGraph.Realization.presentation D.tree height
  obtain ⟨d⟩ := D.simplify
  exact ⟨e.trans d⟩

/-- Asphericity agrees for the finite order and the ordinary complex. -/
theorem aspherical_iff [Finite I] [Finite J] :
    AsphericalSpace D.Point ↔ AsphericalSpace (Complex D.words) := by
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  obtain ⟨e⟩ := D.realization
  exact EdgeGraph.Realization.aspherical_iff e

end Diagram

variable {I J G : Type} [Finite I] [Finite J] [Group G] {a : I → G} {r : J → FreeGroup I}

omit [Finite I] [Finite J] in
/-- No relator represents the identity in the free group when the
integer boundary is injective. -/
theorem nontrivial_word (h : Injective (boundary ℤ a r)) (j : J) : r j ≠ 1 := by
  intro he
  have hz : Finsupp.single j (1 : MonoidAlgebra ℤ G) = 0 := by
    apply h
    rw [boundary_single, he, PresentationHomology.deriv_one, smul_zero, map_zero]
  exact one_ne_zero (Finsupp.single_eq_zero.mp hz)

include a in
/-- An independent integral boundary in a finite presentation
implies asphericity of its ordinary presentation complex. -/
theorem complex_aspherical (p : Presents a r) (h : Injective (boundary ℤ a r)) :
    AsphericalSpace (Complex r) := by
  classical
  have hp (j : J) : 0 < (r j).toWord.length := by
    by_contra! he
    have hem := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero he)
    apply nontrivial_word h j
    exact FreeGroup.mk_toWord.symm.trans (congrArg FreeGroup.mk hem)
  let D : Diagram I J := ⟨fun j ↦ (r j).toWord, hp⟩
  have he : r = D.words := funext fun _ ↦ FreeGroup.mk_toWord.symm
  have has := D.aspherical p (congrFun he) h
  exact he.symm ▸ D.aspherical_iff.mp has

open PresentationHomology.Examples GroupCert

/-- The integer-coded formulation, with no separate hypothesis on
the number of generators or lengths of the words. -/
theorem numeric_aspherical (P : Pres) (hinj : Injective (boundary ℤ (gen P) (rel P))) :
    AsphericalSpace (EdgeGraph.Realization.complex P) :=
  complex_aspherical (presents P) hinj

end

/-! ## Asphericity criteria for ordinary complexes

Apply the geometric comparison to the weight test, small cancellation
and single-relator curvature and torsion criteria.
-/

section

open Function

open PresentationMoves PresentationHomology PresentationHomology.Identities

variable {I J : Type} [Finite I] [Finite J] {W : J → List (I × Bool)}

/-- The weight test for the ordinary presentation complex itself. -/
theorem weight_aspherical {w : Flag W → ℚ} (h : Valid W w) :
    AsphericalSpace (Complex (FreeGroup.mk ∘ W)) :=
  complex_aspherical (presents_of _) (h.injective (presents_of _) fun _ ↦ rfl)

/-- The ordinary presentation complex is aspherical under the
small cancellation hypotheses. -/
theorem cancellation_aspherical {p q : ℕ} (h : Cancellation.Test W p q) :
    AsphericalSpace (Complex (FreeGroup.mk ∘ W)) :=
  complex_aspherical (presents_of _) (h.injective (presents_of _) fun _ ↦ rfl)

/-- A one-relator presentation complex on finitely many generators
is aspherical exactly for a nonpower. -/
theorem single_aspherical_iff (v : FreeGroup I) :
    AsphericalSpace (Complex (fun _ : Unit ↦ v)) ↔ OneRelator.NotPower v := by
  classical
  by_cases h : v = 1
  · exact iff_of_false
      (complex_not_aspherical _ (trivial_redundant _ (j := ()) h))
      (fun hn ↦ hn.ne_one h)
  let := Fintype.ofFinite I
  have hp : 0 < v.toWord.length := by
    by_contra! he
    have hem := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero he)
    exact h (FreeGroup.mk_toWord.symm.trans (congrArg FreeGroup.mk hem))
  let D : Diagram I Unit := ⟨fun _ ↦ v.toWord, fun _ ↦ hp⟩
  have he : (fun _ : Unit ↦ v) = D.words := funext fun _ ↦ FreeGroup.mk_toWord.symm
  rw [he, ← D.aspherical_iff]
  apply aspherical_single_of_euler (D.fundamentalGroup (OneRelator.presents v) (congrFun he))
    Diagram.height
  rw [D.euler, ← Nat.card_eq_fintype_card, Fintype.card_unit, Nat.cast_one]
  linarith

end

end TopologyByExample.PresentationModel
