/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Equiv.Fin.Rotate
public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# The upper-set model and its Euler number

A four-point circle per generator and a coned crown per relator form
a path-connected poset of height at most two. Its Euler number is one
plus the number of relators minus the number of generators.

The poset is the one of `FinitePoset.PresentationModel.Pt`, whose vertex group in the
free groupoid is computed in `FinitePoset.PresentationModel.vertexGroupMulEquiv`. Here
it is written with cyclic successor maps on the crowns, a form suited to the Euler
number and to edge-path labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel

/-! ## The upper-set model of a group presentation

Each generator gives a four-point circle. A crown for each relator maps
to a closed route in the bouquet of circles. Its non-Hausdorff mapping
cylinder and a point coning off the crown give the relator attachment.
The resulting poset is path connected and has height at most two.
-/

section

open Set Function

open FinitePoset.EdgePath

/-- A family of nonempty words on a set of generators. -/
structure Diagram (I J : Type) where
  /-- The relator indexed by each face. -/
  word : J → List (I × Bool)
  pos : ∀ j, 0 < (word j).length

namespace Diagram

variable {I J : Type} (D : Diagram I J)

/-- Positions of the letters of a word. -/
abbrev Pos (j : J) := Fin (D.word j).length

/-- The initial position in a word. -/
def first (j : J) : D.Pos j := ⟨0, D.pos j⟩

/-- Each signed generator contributes two arcs from the base vertex
via its own vertex back to the base. -/
abbrev Arc := Σ j : J, D.Pos j × Bool

/-- Next arc in cyclic order. -/
def next : D.Arc → D.Arc
  | ⟨j, k, false⟩ => ⟨j, k, true⟩
  | ⟨j, k, true⟩ => ⟨j, finRotate _ k, false⟩

/-- Previous arc in cyclic order. -/
def prev : D.Arc → D.Arc
  | ⟨j, k, false⟩ => ⟨j, (finRotate _).symm k, true⟩
  | ⟨j, k, true⟩ => ⟨j, k, false⟩

theorem prev_ne (u : D.Arc) : D.prev u ≠ u := by
  rintro h
  have e := congrArg (fun x : D.Arc ↦ x.2.2) h
  rcases u with ⟨j, k, _ | _⟩ <;> cases e

@[simp]
theorem next_prev (u : D.Arc) : D.next (D.prev u) = u := by
  rcases u with ⟨j, k, _ | _⟩ <;> simp only [prev, next, Equiv.apply_symm_apply]

@[simp]
theorem prev_next (u : D.Arc) : D.prev (D.next u) = u := by
  rcases u with ⟨j, k, _ | _⟩ <;> simp only [prev, next, Equiv.symm_apply_apply]

@[simp]
theorem next_fst (u : D.Arc) : (D.next u).1 = u.1 := by
  rcases u with ⟨j, k, _ | _⟩ <;> rfl

/-- Graph vertex at the start of the arc. -/
def source : D.Arc → Option I
  | ⟨_, _, false⟩ => none
  | ⟨j, k, true⟩ => some ((D.word j).get k).1

/-- Edge of the four-point circle crossed by an arc. -/
def side : D.Arc → I × Bool
  | ⟨j, k, false⟩ => (D.word j).get k
  | ⟨j, k, true⟩ => (((D.word j).get k).1, !((D.word j).get k).2)

/-- Incidence in the bouquet. -/
def Hits (v : Option I) (e : I × Bool) := v = none ∨ v = some e.1

instance [DecidableEq I] (v : Option I) (e : I × Bool) : Decidable (Hits v e) := by
  unfold Hits
  infer_instance

theorem hits (u : D.Arc) : Hits (D.source u) (D.side u) := by
  rcases u with ⟨j, k, _ | _⟩
  · exact .inl rfl
  · exact .inr rfl

theorem hits_next (u : D.Arc) : Hits (D.source (D.next u)) (D.side u) := by
  rcases u with ⟨j, k, _ | _⟩
  · exact .inr rfl
  · exact .inl rfl

/-- Vertices of the upper-set model, one crown and tip per relator. -/
inductive Point
  | low (u : D.Arc)
  | high (u : D.Arc)
  | vertex (v : Option I)
  | edge (e : I × Bool)
  | tip (j : J)
  deriving DecidableEq

open Point

variable {D}

/-- Strict inequalities in the model. -/
def Below : D.Point → D.Point → Prop
  | low u, high w => u = w ∨ u = D.next w
  | low u, vertex v => v = D.source u
  | low u, edge e => Hits (D.source u) e
  | low u, tip j => j = u.1
  | high u, tip j => j = u.1
  | high u, edge e => e = D.side u
  | vertex v, edge e => Hits v e
  | _, _ => False

/-- The three levels of the model. -/
def level : D.Point → ℕ
  | low _ => 0
  | high _ | vertex _ => 1
  | edge _ | tip _ => 2

theorem level_le (x : D.Point) : level x ≤ 2 := by cases x <;> simp only [level] <;> decide

theorem level_lt {x y : D.Point} (h : Below x y) : level x < level y := by
  cases x <;> cases y <;> simp_all only [Below, level] <;> decide

theorem transitive {x y z : D.Point} (h : Below x y) (g : Below y z) : Below x z := by
  cases y <;> cases x <;> simp only [Below] at h <;> try contradiction
  · rcases h with rfl | rfl
    · cases z <;> simp only [Below] at g ⊢ <;> first | exact g |
        exact g.symm ▸ D.hits _
    · cases z <;> simp only [Below] at g ⊢ <;> first | rw [next_fst]; exact g |
        exact g.symm ▸ D.hits_next _
  · subst_vars
    cases z <;> simp only [Below] at g
    exact g

instance : PartialOrder D.Point where
  lt := Below
  le x y := x = y ∨ Below x y
  le_refl x := .inl rfl
  le_trans x y z h g := by
    rcases h with rfl | h
    · exact g
    rcases g with rfl | g
    · exact .inr h
    exact .inr (transitive h g)
  le_antisymm x y h g := by
    rcases h with h | h
    · exact h
    rcases g with g | g
    · exact g.symm
    exact (lt_asymm (level_lt h) (level_lt g)).elim
  lt_iff_le_not_ge x y := by
    constructor
    · refine fun h ↦ ⟨.inr h, ?_⟩
      rintro (rfl | g)
      · exact lt_irrefl _ (level_lt h)
      · exact lt_asymm (level_lt h) (level_lt g)
    · rintro ⟨rfl | h, g⟩
      · exact (g (.inl rfl)).elim
      · exact h

theorem lt_iff (x y : D.Point) : x < y ↔ Below x y := Iff.rfl

theorem height (x y z t : D.Point) (h : x < y) (g : y < z) (k : z < t) : False := by
  have := level_le t
  have := level_lt h
  have := level_lt g
  have := level_lt k
  omega

instance [DecidableEq I] [DecidableEq J] (x y : D.Point) : Decidable (Below x y) := by
  cases x <;> cases y <;> unfold Below <;> infer_instance

instance [DecidableEq I] [DecidableEq J] : DecidableLT D.Point :=
  fun x y ↦ inferInstanceAs (Decidable (Below x y))

instance [DecidableEq I] [DecidableEq J] : DecidableLE D.Point :=
  fun x y ↦ inferInstanceAs (Decidable (x = y ∨ x < y))

instance : TopologicalSpace D.Point := Topology.upperSet _
instance : Topology.IsUpperSet D.Point := ⟨rfl⟩

variable (D)

/-- The wedge point at which paths start. -/
abbrev root : D.Point := vertex none

/-- Spanning tree using one side of each circle, the vertical edges of
each mapping cylinder and one edge from each crown to its cone point. -/
def tree : RootedTree D.root where
  parent
    | low u => vertex (D.source u)
    | high u => edge (D.side u)
    | vertex (some i) => edge (i, false)
    | tip j => low ⟨j, D.first j, false⟩
    | _ => D.root
  depth
    | vertex none => 0
    | edge _ => 1
    | vertex (some _) => 2
    | low _ | high _ => 3
    | tip _ => 4
  comparable := by
    rintro (u | u | (_ | i) | e | j) h
    · exact .inr rfl
    · exact .inr rfl
    · exact (h rfl).elim
    · exact .inr (.inr rfl)
    · exact .inl (.inl rfl)
    · exact .inl rfl
  depth_lt := by
    rintro (u | u | (_ | i) | e | j) h
    · dsimp only
      cases D.source u <;> dsimp only <;> decide
    · exact Nat.lt_succ_of_le (Nat.le_succ 1)
    · exact (h rfl).elim
    · exact Nat.lt_succ_self 1
    · exact Nat.lt_succ_self 0
    · exact Nat.lt_succ_self 3

instance : PathConnectedSpace D.Point := by
  have hj (v : D.Point) : Joined D.root v := by
    have r : Path.Homotopic.Quotient D.root v := D.tree.route v
    induction r using Quotient.inductionOn with
    | h p => exact ⟨p⟩
  exact ⟨⟨D.root⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩

end Diagram

end

/-! ## Euler number of the presentation model

Crown minima and maxima have opposite upper height contributions.
Cone tips each add one. What remains is the bouquet of circles,
of Euler number one minus the number of generators.
-/

section

open Set Function

open FiniteT0

namespace Diagram

variable {I J : Type} (D : Diagram I J)

open Point

/-- The five families of points. -/
def families : D.Arc ⊕ D.Arc ⊕ Option I ⊕ (I × Bool) ⊕ J ≃ D.Point where
  toFun
    | .inl u => low u
    | .inr (.inl u) => high u
    | .inr (.inr (.inl v)) => vertex v
    | .inr (.inr (.inr (.inl e))) => edge e
    | .inr (.inr (.inr (.inr j))) => tip j
  invFun
    | low u => .inl u
    | high u => .inr (.inl u)
    | vertex v => .inr (.inr (.inl v))
    | edge e => .inr (.inr (.inr (.inl e)))
    | tip j => .inr (.inr (.inr (.inr j)))
  left_inv := by rintro (_ | _ | _ | _ | _) <;> rfl
  right_inv := by rintro (_ | _ | _ | _ | _) <;> rfl

variable [Fintype I] [Fintype J]

instance : Fintype D.Point := Fintype.ofEquiv _ D.families

theorem card : Fintype.card D.Point =
    1 + 3 * Fintype.card I + Fintype.card J + 4 * ∑ j, (D.word j).length := by
  rw [← Fintype.card_congr D.families]
  simp only [Arc, Pos, Fintype.card_sum, Fintype.card_sigma, Fintype.card_prod, Fintype.card_bool,
    Fintype.card_option, Fintype.card_fin, ← Finset.sum_mul]
  ring

theorem sum_families (f : D.Point → ℤ) :
    (∑ x, f x) = (∑ u, f (low u)) + ((∑ u, f (high u)) +
      ((∑ v, f (vertex v)) + ((∑ e, f (edge e)) + ∑ j, f (tip j)))) := by
  rw [← D.families.sum_comp f]
  simp only [Fintype.sum_sum_type]
  rfl

variable [DecidableEq I] [DecidableEq J]

private theorem height_sum (x : D.Point) :
    upHeight x = 1 - ∑ y, if Below x y then upHeight y else 0 := by
  rw [upHeight_eq, Finset.sum_filter]
  rfl

theorem height_edge (e : I × Bool) : upHeight (edge e : D.Point) = 1 := by
  rw [height_sum, sum_families]
  simp [Below]

theorem height_tip (j : J) : upHeight (tip j : D.Point) = 1 := by
  rw [height_sum, sum_families]
  simp [Below]

theorem height_high (u : D.Arc) : upHeight (high u) = -1 := by
  rw [height_sum, sum_families]
  simp [Below, height_tip, height_edge]

theorem height_vertex (v : Option I) :
    upHeight (vertex v : D.Point) = 1 - ∑ e, if Hits v e then (1 : ℤ) else 0 := by
  rw [height_sum, sum_families]
  simp [Below, height_edge]

theorem height_low (u : D.Arc) : upHeight (low u) = 1 := by
  have hh (w : D.Arc) : (if u = w ∨ u = D.next w then (-1 : ℤ) else 0) =
      (if u = w then -1 else 0) + (if D.prev u = w then -1 else 0) := by
    have h : u = D.next w ↔ D.prev u = w :=
      ⟨fun hu ↦ by rw [hu, prev_next], fun hu ↦ by rw [← hu, next_prev]⟩
    simp only [h]
    by_cases hu : u = w
    · subst w
      simp [D.prev_ne u]
    simp [hu]
  rw [height_sum, sum_families]
  simp only [Below, height_high, height_edge, height_tip, hh, Finset.sum_add_distrib]
  simp [height_vertex]
  ring

omit [DecidableEq I] [DecidableEq J] in
theorem euler : eulerNumber D.Point = 1 - (Fintype.card I : ℤ) + Fintype.card J := by
  classical
  have hh (i : I) : (∑ e, if Hits (some i) e then (1 : ℤ) else 0) = 2 := by
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    simp only [Hits, Option.some.injEq, reduceCtorEq, false_or]
    simp
  rw [eulerNumber_eq_sum_upHeight, sum_families, Fintype.sum_option]
  simp only [height_high, height_edge, height_tip, height_low, height_vertex, hh]
  simp [Hits]
  ring

end Diagram

end

end TopologyByExample.PresentationModel
