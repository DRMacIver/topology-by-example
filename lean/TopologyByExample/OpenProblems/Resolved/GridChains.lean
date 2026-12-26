/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ChainIndex
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Chains on fourfold products of a graph

We consider mod 2 chains on the fourfold product of a finite graph, whose cells are the quadruples
of cells of the graph, with the involution which interchanges the first two factors with the last
two.
Dividing each edge of the graph into two edges induces a map of chains which commutes with the
boundary, with the involution and with the number of points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GraphProduct

/-- A finite graph, in which the edges have a first and a last vertex. -/
structure Gr where
  /-- The vertices. -/
  V : Type
  /-- The edges. -/
  E : Type
  /-- There are finitely many vertices. -/
  [finV : Fintype V]
  /-- There are finitely many edges. -/
  [finE : Fintype E]
  /-- Equality of vertices is decidable. -/
  [decV : DecidableEq V]
  /-- Equality of edges is decidable. -/
  [decE : DecidableEq E]
  /-- The first vertex of an edge. -/
  s : E → V
  /-- The last vertex of an edge. -/
  t : E → V

attribute [instance] Gr.finV Gr.finE Gr.decV Gr.decE

/-- The cells of a graph. -/
abbrev Gr.Cell (G : Gr) : Type := G.V ⊕ G.E

/-- The cells of the fourfold product. -/
abbrev Gr.Quad (G : Gr) : Type := G.Cell × G.Cell × G.Cell × G.Cell

/-- The boundary of a chain on a graph. -/
def Gr.b (G : Gr) (g : G.Cell → ZMod 2) : G.Cell → ZMod 2
  | .inl v => ∑ e, ((if G.s e = v then g (.inr e) else 0) + if G.t e = v then g (.inr e) else 0)
  | .inr _ => 0

variable {G : Gr}

theorem Gr.b_add (g h : G.Cell → ZMod 2) (x : G.Cell) :
    G.b (fun z ↦ g z + h z) x = G.b g x + G.b h x := by
  rcases x with v | e
  · change ∑ e, _ = ∑ e, _ + ∑ e, _
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun e _ ↦ ?_
    split_ifs <;> ring
  · exact (add_zero 0).symm

theorem Gr.b_zero (x : G.Cell) : G.b (fun _ ↦ 0) x = 0 := by
  rcases x with v | e
  · refine Finset.sum_eq_zero fun e _ ↦ ?_
    split_ifs <;> rfl
  · rfl

theorem Gr.b_b (g : G.Cell → ZMod 2) (x : G.Cell) : G.b (G.b g) x = 0 := by
  rcases x with v | e
  · refine Finset.sum_eq_zero fun e _ ↦ ?_
    change (if G.s e = v then 0 else 0) + (if G.t e = v then 0 else 0) = (0 : ZMod 2)
    split_ifs <;> rfl
  · rfl

theorem Gr.b_comm (f : G.Cell → G.Cell → ZMod 2) (x y : G.Cell) :
    G.b (fun z ↦ G.b (f z) y) x = G.b (fun w ↦ G.b (fun z ↦ f z w) x) y := by
  rcases x with v | e
  · rcases y with w | e'
    · have h1 : ∀ (e : G.E) (p : Prop) [Decidable p], (if p then G.b (f (.inr e)) (.inl w) else 0) =
          ∑ e', if p then ((if G.s e' = w then f (.inr e) (.inr e') else 0) +
            if G.t e' = w then f (.inr e) (.inr e') else 0) else 0 := by
        intro e p _
        split_ifs
        · rfl
        · exact Finset.sum_const_zero.symm
      have h2 : ∀ (e' : G.E) (p : Prop) [Decidable p],
          (if p then G.b (fun z ↦ f z (.inr e')) (.inl v) else 0) =
          ∑ e, if p then ((if G.s e = v then f (.inr e) (.inr e') else 0) +
            if G.t e = v then f (.inr e) (.inr e') else 0) else 0 := by
        intro e p _
        split_ifs
        · rfl
        · exact Finset.sum_const_zero.symm
      change ∑ e, _ = ∑ e', _
      simp only [h1, h2, ← Finset.sum_add_distrib]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun e' _ ↦ Finset.sum_congr rfl fun e _ ↦ ?_
      split_ifs <;> ring
    · exact Gr.b_zero _
  · rcases y with w | e'
    · exact (Gr.b_zero _).symm
    · rfl

theorem Gr.b_local {g : G.Cell → ZMod 2} {x : G.Cell}
    (h : ∀ v e, x = .inl v → (G.s e = v ∨ G.t e = v) → g (.inr e) = 0) : G.b g x = 0 := by
  rcases x with v | e
  · refine Finset.sum_eq_zero fun e _ ↦ ?_
    by_cases h1 : G.s e = v ∨ G.t e = v
    · rw [h v e rfl h1, ite_self, ite_self, add_zero]
    · rw [ite_eq_right fun h2 ↦ h1 (.inl h2), ite_eq_right fun h2 ↦ h1 (.inr h2), add_zero]
  · rfl

theorem Gr.sum_b (g : G.Cell → ZMod 2) : ∑ v, G.b g (.inl v) = 0 := by
  change ∑ v, ∑ e, _ = _
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun e _ ↦ ?_
  rw [Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq,
    ite_eq_left (Finset.mem_univ _), ite_eq_left (Finset.mem_univ _)]
  exact CharTwo.add_self_eq_zero _

/-! ### The product -/

/-- The boundary in the first factor. -/
def Gr.b1 (G : Gr) (c : G.Quad → ZMod 2) (x : G.Quad) : ZMod 2 :=
  G.b (fun z ↦ c (z, x.2)) x.1

/-- The boundary in the second factor. -/
def Gr.b2 (G : Gr) (c : G.Quad → ZMod 2) (x : G.Quad) : ZMod 2 :=
  G.b (fun z ↦ c (x.1, z, x.2.2)) x.2.1

/-- The boundary in the third factor. -/
def Gr.b3 (G : Gr) (c : G.Quad → ZMod 2) (x : G.Quad) : ZMod 2 :=
  G.b (fun z ↦ c (x.1, x.2.1, z, x.2.2.2)) x.2.2.1

/-- The boundary in the last factor. -/
def Gr.b4 (G : Gr) (c : G.Quad → ZMod 2) (x : G.Quad) : ZMod 2 :=
  G.b (fun z ↦ c (x.1, x.2.1, x.2.2.1, z)) x.2.2.2

/-- The boundary in the product. -/
def Gr.bd (G : Gr) (c : G.Quad → ZMod 2) (x : G.Quad) : ZMod 2 :=
  G.b1 c x + G.b2 c x + G.b3 c x + G.b4 c x

/-- The involution. -/
def Gr.nu (G : Gr) (x : G.Quad) : G.Quad := (x.2.2.1, x.2.2.2, x.1, x.2.1)

/-- A cell of the graph is a proper face of another one. -/
def Gr.Inc1 (G : Gr) (x y : G.Cell) : Prop :=
  ∃ v e, x = .inl v ∧ y = .inr e ∧ (G.s e = v ∨ G.t e = v)

/-- A cell of the product is a face of codimension one. -/
def Gr.Inc (G : Gr) (x y : G.Quad) : Prop :=
  G.Inc1 x.1 y.1 ∧ x.2 = y.2 ∨ (x.1 = y.1 ∧ G.Inc1 x.2.1 y.2.1 ∧ x.2.2 = y.2.2) ∨
  (x.1 = y.1 ∧ x.2.1 = y.2.1 ∧ G.Inc1 x.2.2.1 y.2.2.1 ∧ x.2.2.2 = y.2.2.2) ∨
  (x.1 = y.1 ∧ x.2.1 = y.2.1 ∧ x.2.2.1 = y.2.2.1 ∧ G.Inc1 x.2.2.2 y.2.2.2)

/-- The number of points. -/
def Gr.eps (G : Gr) (c : G.Quad → ZMod 2) : ZMod 2 :=
  ∑ x : G.V, ∑ x' : G.V, ∑ y : G.V, ∑ y' : G.V, c (.inl x, .inl x', .inl y, .inl y')

theorem Gr.bd_add (c d : G.Quad → ZMod 2) : G.bd (c + d) = G.bd c + G.bd d := by
  funext x
  have h1 : G.b1 (c + d) x = G.b1 c x + G.b1 d x := Gr.b_add _ _ _
  have h2 : G.b2 (c + d) x = G.b2 c x + G.b2 d x := Gr.b_add _ _ _
  have h3 : G.b3 (c + d) x = G.b3 c x + G.b3 d x := Gr.b_add _ _ _
  have h4 : G.b4 (c + d) x = G.b4 c x + G.b4 d x := Gr.b_add _ _ _
  change G.b1 _ x + G.b2 _ x + G.b3 _ x + G.b4 _ x = (_ + _ + _ + _) + (_ + _ + _ + _)
  rw [h1, h2, h3, h4]
  ring

theorem Gr.bd_bd (c : G.Quad → ZMod 2) : G.bd (G.bd c) = 0 := by
  funext x
  have e1 : ∀ i j k l : G.Quad → ZMod 2, G.b1 (fun x ↦ i x + j x + k x + l x) x =
      G.b1 i x + G.b1 j x + G.b1 k x + G.b1 l x := fun i j k l ↦ by
    simp only [Gr.b1, Gr.b_add]
  have e2 : ∀ i j k l : G.Quad → ZMod 2, G.b2 (fun x ↦ i x + j x + k x + l x) x =
      G.b2 i x + G.b2 j x + G.b2 k x + G.b2 l x := fun i j k l ↦ by
    simp only [Gr.b2, Gr.b_add]
  have e3 : ∀ i j k l : G.Quad → ZMod 2, G.b3 (fun x ↦ i x + j x + k x + l x) x =
      G.b3 i x + G.b3 j x + G.b3 k x + G.b3 l x := fun i j k l ↦ by
    simp only [Gr.b3, Gr.b_add]
  have e4 : ∀ i j k l : G.Quad → ZMod 2, G.b4 (fun x ↦ i x + j x + k x + l x) x =
      G.b4 i x + G.b4 j x + G.b4 k x + G.b4 l x := fun i j k l ↦ by
    simp only [Gr.b4, Gr.b_add]
  have h11 : G.b1 (G.b1 c) x = 0 := Gr.b_b (fun z ↦ c (z, x.2)) x.1
  have h22 : G.b2 (G.b2 c) x = 0 := Gr.b_b (fun z ↦ c (x.1, z, x.2.2)) x.2.1
  have h33 : G.b3 (G.b3 c) x = 0 := Gr.b_b (fun z ↦ c (x.1, x.2.1, z, x.2.2.2)) x.2.2.1
  have h44 : G.b4 (G.b4 c) x = 0 := Gr.b_b (fun z ↦ c (x.1, x.2.1, x.2.2.1, z)) x.2.2.2
  have h12 : G.b1 (G.b2 c) x = G.b2 (G.b1 c) x :=
    Gr.b_comm (fun z w ↦ c (z, w, x.2.2)) x.1 x.2.1
  have h13 : G.b1 (G.b3 c) x = G.b3 (G.b1 c) x :=
    Gr.b_comm (fun z w ↦ c (z, x.2.1, w, x.2.2.2)) x.1 x.2.2.1
  have h14 : G.b1 (G.b4 c) x = G.b4 (G.b1 c) x :=
    Gr.b_comm (fun z w ↦ c (z, x.2.1, x.2.2.1, w)) x.1 x.2.2.2
  have h23 : G.b2 (G.b3 c) x = G.b3 (G.b2 c) x :=
    Gr.b_comm (fun z w ↦ c (x.1, z, w, x.2.2.2)) x.2.1 x.2.2.1
  have h24 : G.b2 (G.b4 c) x = G.b4 (G.b2 c) x :=
    Gr.b_comm (fun z w ↦ c (x.1, z, x.2.2.1, w)) x.2.1 x.2.2.2
  have h34 : G.b3 (G.b4 c) x = G.b4 (G.b3 c) x :=
    Gr.b_comm (fun z w ↦ c (x.1, x.2.1, z, w)) x.2.2.1 x.2.2.2
  change G.b1 (fun x ↦ G.b1 c x + G.b2 c x + G.b3 c x + G.b4 c x) x +
    G.b2 (fun x ↦ G.b1 c x + G.b2 c x + G.b3 c x + G.b4 c x) x +
    G.b3 (fun x ↦ G.b1 c x + G.b2 c x + G.b3 c x + G.b4 c x) x +
    G.b4 (fun x ↦ G.b1 c x + G.b2 c x + G.b3 c x + G.b4 c x) x = 0
  rw [e1, e2, e3, e4]
  rw [h11, h22, h33, h44, h12, h13, h14, h23, h24, h34]
  have h2 : (2 : ZMod 2) = 0 := by decide
  linear_combination (G.b2 (G.b1 c) x + G.b3 (G.b1 c) x + G.b4 (G.b1 c) x + G.b3 (G.b2 c) x +
    G.b4 (G.b2 c) x + G.b4 (G.b3 c) x) * h2

/-- The number of points of a chain in one factor. -/
theorem Gr.eps_bd (c : G.Quad → ZMod 2) : G.eps (G.bd c) = 0 := by
  have h1 : G.eps (G.b1 c) = 0 := by
    have : G.eps (G.b1 c) = ∑ x', ∑ y, ∑ y', ∑ x, G.b1 c (.inl x, .inl x', .inl y, .inl y') := by
      unfold Gr.eps
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun x' _ ↦ ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun y _ ↦ ?_
      rw [Finset.sum_comm]
    rw [this]
    exact Finset.sum_eq_zero fun x' _ ↦ Finset.sum_eq_zero fun y _ ↦ Finset.sum_eq_zero fun y' _ ↦
      Gr.sum_b fun z ↦ c (z, .inl x', .inl y, .inl y')
  have h2 : G.eps (G.b2 c) = 0 := by
    refine Finset.sum_eq_zero fun x _ ↦ ?_
    have : ∑ x', ∑ y, ∑ y', G.b2 c (.inl x, .inl x', .inl y, .inl y') =
        ∑ y, ∑ y', ∑ x', G.b2 c (.inl x, .inl x', .inl y, .inl y') := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun y _ ↦ ?_
      rw [Finset.sum_comm]
    rw [this]
    exact Finset.sum_eq_zero fun y _ ↦ Finset.sum_eq_zero fun y' _ ↦
      Gr.sum_b fun z ↦ c (.inl x, z, .inl y, .inl y')
  have h3 : G.eps (G.b3 c) = 0 := by
    refine Finset.sum_eq_zero fun x _ ↦ Finset.sum_eq_zero fun x' _ ↦ ?_
    rw [Finset.sum_comm]
    exact Finset.sum_eq_zero fun y' _ ↦ Gr.sum_b fun z ↦ c (.inl x, .inl x', z, .inl y')
  have h4 : G.eps (G.b4 c) = 0 :=
    Finset.sum_eq_zero fun x _ ↦ Finset.sum_eq_zero fun x' _ ↦ Finset.sum_eq_zero fun y _ ↦
      Gr.sum_b fun z ↦ c (.inl x, .inl x', .inl y, z)
  have h5 : G.eps (G.bd c) = G.eps (G.b1 c) + G.eps (G.b2 c) + G.eps (G.b3 c) + G.eps (G.b4 c) := by
    simp only [Gr.eps, Gr.bd, Finset.sum_add_distrib]
  rw [h5, h1, h2, h3, h4]
  rfl

/-- The chains on the fourfold product. -/
def Gr.system (G : Gr) : ChainSystem G.Quad where
  bd := ⟨⟨G.bd, funext fun x ↦ by
    have h : ∀ i, G.b (fun _ ↦ 0) i = 0 := Gr.b_zero
    change G.b (fun _ ↦ 0) _ + G.b (fun _ ↦ 0) _ + G.b (fun _ ↦ 0) _ + G.b (fun _ ↦ 0) _ = 0
    rw [h, h, h, h]
    rfl⟩, Gr.bd_add⟩
  nu := G.nu
  inc := G.Inc
  eps := ⟨⟨G.eps, Finset.sum_eq_zero fun _ _ ↦ Finset.sum_eq_zero fun _ _ ↦
    Finset.sum_eq_zero fun _ _ ↦ Finset.sum_eq_zero fun _ _ ↦ rfl⟩, fun c d ↦ by
    simp only [Gr.eps, Pi.add_apply, Finset.sum_add_distrib]⟩
  nu_nu _ := rfl
  bd_bd := Gr.bd_bd
  bd_nu c := funext fun x ↦ by
    change G.b1 (c ∘ G.nu) x + G.b2 (c ∘ G.nu) x + G.b3 (c ∘ G.nu) x + G.b4 (c ∘ G.nu) x =
      G.b1 c (G.nu x) + G.b2 c (G.nu x) + G.b3 c (G.nu x) + G.b4 c (G.nu x)
    have h1 : G.b1 (c ∘ G.nu) x = G.b3 c (G.nu x) := rfl
    have h2 : G.b2 (c ∘ G.nu) x = G.b4 c (G.nu x) := rfl
    have h3 : G.b3 (c ∘ G.nu) x = G.b1 c (G.nu x) := rfl
    have h4 : G.b4 (c ∘ G.nu) x = G.b2 c (G.nu x) := rfl
    rw [h1, h2, h3, h4]
    ring
  inc_nu := by
    rintro ⟨x, x', y, y'⟩ ⟨z, z', w, w'⟩ h
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
    · cases h2
      exact .inr (.inr (.inl ⟨rfl, rfl, h1, rfl⟩))
    · cases h1
      cases h3
      exact .inr (.inr (.inr ⟨rfl, rfl, rfl, h2⟩))
    · cases h1
      cases h2
      cases h4
      exact .inl ⟨h3, rfl⟩
    · cases h1
      cases h2
      cases h3
      exact .inr (.inl ⟨rfl, h4, rfl⟩)
  bd_local c x h := by
    have h1 : G.b1 c x = 0 := Gr.b_local fun v e hv he ↦ h _ (.inl ⟨⟨v, e, hv, rfl, he⟩, rfl⟩)
    have h2 : G.b2 c x = 0 := Gr.b_local fun v e hv he ↦
      h _ (.inr (.inl ⟨rfl, ⟨v, e, hv, rfl, he⟩, rfl⟩))
    have h3 : G.b3 c x = 0 := Gr.b_local fun v e hv he ↦
      h _ (.inr (.inr (.inl ⟨rfl, rfl, ⟨v, e, hv, rfl, he⟩, rfl⟩)))
    have h4 : G.b4 c x = 0 := Gr.b_local fun v e hv he ↦
      h _ (.inr (.inr (.inr ⟨rfl, rfl, rfl, ⟨v, e, hv, rfl, he⟩⟩)))
    change G.b1 c x + G.b2 c x + G.b3 c x + G.b4 c x = 0
    rw [h1, h2, h3, h4]
    rfl
  eps_bd := Gr.eps_bd
  eps_nu c := by
    change ∑ x : G.V, ∑ x' : G.V, ∑ y : G.V, ∑ y' : G.V, c (.inl y, .inl y', .inl x, .inl x') =
      ∑ x : G.V, ∑ x' : G.V, ∑ y : G.V, ∑ y' : G.V, c (.inl x, .inl x', .inl y, .inl y')
    simp only [← Fintype.sum_prod_type']
    refine Fintype.sum_equiv ⟨fun x : G.V × G.V × G.V × G.V ↦ (x.2.2.1, x.2.2.2, x.1, x.2.1),
      fun x ↦ (x.2.2.1, x.2.2.2, x.1, x.2.1), fun _ ↦ rfl, fun _ ↦ rfl⟩ _ _ fun _ ↦ rfl

/-! ### Dividing the edges -/

/-- Each edge is divided into two edges. -/
def Gr.half (G : Gr) : Gr where
  V := G.V ⊕ G.E
  E := G.E × Bool
  s e := if e.2 then .inr e.1 else .inl (G.s e.1)
  t e := if e.2 then .inl (G.t e.1) else .inr e.1

/-- The cell of the graph which contains a cell of the divided graph of the same dimension. -/
def Gr.car (G : Gr) : G.half.Cell → Option G.Cell
  | .inl (.inl v) => some (.inl v)
  | .inl (.inr _) => none
  | .inr e => some (.inr e.1)

/-- The divided chain in one factor. -/
def Gr.lift (G : Gr) (g : G.Cell → ZMod 2) (x : G.half.Cell) : ZMod 2 := (G.car x).elim 0 g

theorem Gr.b_lift (g : G.Cell → ZMod 2) (x : G.half.Cell) :
    G.half.b (G.lift g) x = G.lift (G.b g) x := by
  rcases x with (v | e) | e
  · change ∑ e : G.E × Bool, ((if (if e.2 then Sum.inr e.1 else Sum.inl (G.s e.1)) = Sum.inl v
      then g (.inr e.1) else 0) + if (if e.2 then Sum.inl (G.t e.1) else Sum.inr e.1) = Sum.inl v
      then g (.inr e.1) else 0) = ∑ e, _
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun e _ ↦ ?_
    rw [Fintype.sum_bool]
    simp [add_comm]
  · change ∑ e' : G.E × Bool, ((if (if e'.2 then Sum.inr e'.1 else Sum.inl (G.s e'.1)) = Sum.inr e
      then g (.inr e'.1) else 0) + if (if e'.2 then Sum.inl (G.t e'.1) else Sum.inr e'.1) =
      Sum.inr e then g (.inr e'.1) else 0) = 0
    rw [Fintype.sum_prod_type]
    refine Finset.sum_eq_zero fun e' _ ↦ ?_
    rw [Fintype.sum_bool]
    simp only [ite_true, Bool.false_eq_true, ite_false, Sum.inr.injEq, reduceCtorEq, add_zero,
      zero_add]
    exact CharTwo.add_self_eq_zero _
  · rfl

theorem Gr.sum_lift (g : G.Cell → ZMod 2) :
    ∑ v : G.half.V, G.lift g (.inl v) = ∑ v : G.V, g (.inl v) := by
  change ∑ v : G.V ⊕ G.E, _ = _
  rw [Fintype.sum_sum_type]
  change ∑ v : G.V, g (.inl v) + ∑ e : G.E, 0 = _
  rw [Finset.sum_const_zero, add_zero]

/-- The divided chain in the product. -/
def Gr.sd (G : Gr) (c : G.Quad → ZMod 2) (x : G.half.Quad) : ZMod 2 :=
  G.lift (fun a ↦ G.lift (fun a' ↦ G.lift (fun b ↦ G.lift (fun b' ↦ c (a, a', b, b')) x.2.2.2)
    x.2.2.1) x.2.1) x.1

theorem Gr.lift_add (g h : G.Cell → ZMod 2) (x : G.half.Cell) :
    G.lift (fun z ↦ g z + h z) x = G.lift g x + G.lift h x := by
  unfold Gr.lift
  cases G.car x with
  | none => exact (add_zero 0).symm
  | some a => rfl

theorem Gr.b_elim {α : Type} (o : Option α) (f : G.Cell → α → ZMod 2) (x : G.Cell) :
    G.b (fun z ↦ o.elim 0 (f z)) x = o.elim 0 fun a ↦ G.b (fun z ↦ f z a) x := by
  cases o with
  | none => exact Gr.b_zero x
  | some a => rfl

theorem Gr.elim_congr {α : Type} (o : Option α) {f g : α → ZMod 2} (h : ∀ a, f a = g a) :
    o.elim 0 f = o.elim 0 g := by rw [funext h]

theorem Gr.sd_eq (c : G.Quad → ZMod 2) (x x' y y' : G.half.Cell) :
    G.sd c (x, x', y, y') = (G.car x).elim 0 fun a ↦ (G.car x').elim 0 fun a' ↦
      (G.car y).elim 0 fun b ↦ (G.car y').elim 0 fun b' ↦ c (a, a', b, b') := rfl

theorem Gr.b_lift' (g : G.Cell → ZMod 2) (x : G.half.Cell) :
    G.half.b (fun z ↦ (G.car z).elim 0 g) x = (G.car x).elim 0 (G.b g) := Gr.b_lift g x

theorem Gr.bd_sd (c : G.Quad → ZMod 2) : G.half.bd (G.sd c) = G.sd (G.bd c) := by
  funext ⟨x, x', y, y'⟩
  have h1 : G.half.b1 (G.sd c) (x, x', y, y') = G.sd (G.b1 c) (x, x', y, y') := by
    change G.half.b (fun z ↦ G.sd c (z, x', y, y')) x = _
    simp only [Gr.sd_eq]
    rw [Gr.b_lift']
    refine Gr.elim_congr _ fun a ↦ ?_
    simp only [Gr.b_elim]
    rfl
  have h2 : G.half.b2 (G.sd c) (x, x', y, y') = G.sd (G.b2 c) (x, x', y, y') := by
    change G.half.b (fun z ↦ G.sd c (x, z, y, y')) x' = _
    simp only [Gr.sd_eq]
    rw [Gr.b_elim]
    refine Gr.elim_congr _ fun a ↦ ?_
    rw [Gr.b_lift']
    refine Gr.elim_congr _ fun a' ↦ ?_
    simp only [Gr.b_elim]
    rfl
  have h3 : G.half.b3 (G.sd c) (x, x', y, y') = G.sd (G.b3 c) (x, x', y, y') := by
    change G.half.b (fun z ↦ G.sd c (x, x', z, y')) y = _
    simp only [Gr.sd_eq]
    rw [Gr.b_elim]
    refine Gr.elim_congr _ fun a ↦ ?_
    rw [Gr.b_elim]
    refine Gr.elim_congr _ fun a' ↦ ?_
    rw [Gr.b_lift']
    refine Gr.elim_congr _ fun b ↦ ?_
    simp only [Gr.b_elim]
    rfl
  have h4 : G.half.b4 (G.sd c) (x, x', y, y') = G.sd (G.b4 c) (x, x', y, y') := by
    change G.half.b (fun z ↦ G.sd c (x, x', y, z)) y' = _
    simp only [Gr.sd_eq]
    rw [Gr.b_elim]
    refine Gr.elim_congr _ fun a ↦ ?_
    rw [Gr.b_elim]
    refine Gr.elim_congr _ fun a' ↦ ?_
    rw [Gr.b_elim]
    refine Gr.elim_congr _ fun b ↦ ?_
    exact Gr.b_lift' _ _
  change G.half.b1 (G.sd c) (x, x', y, y') + G.half.b2 (G.sd c) (x, x', y, y') +
    G.half.b3 (G.sd c) (x, x', y, y') + G.half.b4 (G.sd c) (x, x', y, y') = _
  rw [h1, h2, h3, h4]
  simp only [Gr.sd, Gr.bd, Gr.lift_add]

theorem Gr.eps_sd (c : G.Quad → ZMod 2) : G.half.eps (G.sd c) = G.eps c := by
  have key : ∀ (f : G.half.V → G.Cell → ZMod 2) (x : G.half.Cell),
      ∑ v, G.lift (f v) x = G.lift (fun a ↦ ∑ v, f v a) x := by
    intro f x
    unfold Gr.lift
    cases G.car x with
    | none => exact Finset.sum_const_zero
    | some a => rfl
  unfold Gr.eps Gr.sd
  simp only [key, Gr.sum_lift]

theorem Gr.sd_add (c d : G.Quad → ZMod 2) : G.sd (c + d) = G.sd c + G.sd d := by
  funext x
  change G.sd (fun x ↦ c x + d x) x = G.sd c x + G.sd d x
  simp only [Gr.sd, Gr.lift_add]

theorem Gr.sd_nu (c : G.Quad → ZMod 2) : G.sd (c ∘ G.nu) = G.sd c ∘ G.half.nu := by
  funext x
  change G.sd (c ∘ G.nu) x = G.sd c (G.half.nu x)
  unfold Gr.sd Gr.lift
  change _ = (G.car x.2.2.1).elim 0 fun a ↦ (G.car x.2.2.2).elim 0 fun a' ↦
    (G.car x.1).elim 0 fun b ↦ (G.car x.2.1).elim 0 fun b' ↦ c (a, a', b, b')
  cases G.car x.1 <;> cases G.car x.2.1 <;> cases G.car x.2.2.1 <;> cases G.car x.2.2.2 <;> rfl

theorem Gr.sd_ne_zero {c : G.Quad → ZMod 2} {x : G.half.Quad} (h : G.sd c x ≠ 0) :
    ∃ y : G.Quad, c y ≠ 0 ∧ G.car x.1 = some y.1 ∧ G.car x.2.1 = some y.2.1 ∧
      G.car x.2.2.1 = some y.2.2.1 ∧ G.car x.2.2.2 = some y.2.2.2 := by
  unfold Gr.sd Gr.lift at h
  cases h1 : G.car x.1 with
  | none => exact (h (by rw [h1]; rfl)).elim
  | some a =>
    cases h2 : G.car x.2.1 with
    | none => exact (h (by rw [h1, h2]; rfl)).elim
    | some a' =>
      cases h3 : G.car x.2.2.1 with
      | none => exact (h (by rw [h1, h2, h3]; rfl)).elim
      | some b =>
        cases h4 : G.car x.2.2.2 with
        | none => exact (h (by rw [h1, h2, h3, h4]; rfl)).elim
        | some b' =>
          rw [h1, h2, h3, h4] at h
          exact ⟨(a, a', b, b'), h, rfl, rfl, rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.GraphProduct
