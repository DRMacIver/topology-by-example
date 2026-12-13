/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Graph

/-!
# Amalgamation for connected graph epimorphisms

The ordinary pullback gives amalgamation for connected epimorphisms.
The pointed construction in `Reserve` uses a variant of this pullback.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {A B C D : Graph}

/-- A connected set of vertices, possibly empty. -/
def Joined (A : Graph) (P : A.V → Prop) : Prop :=
  ∀ Q : A.V → Prop, (∀ x y, P x → P y → A.adj x y → (Q x ↔ Q y)) →
    ∀ x y, P x → P y → (Q x ↔ Q y)

namespace CEpi

/-- A connected epimorphism pulls back connected vertex sets to connected sets. -/
theorem joined_preimage (f : CEpi A B) {P : B.V → Prop} (hP : Joined B P) :
    Joined A (fun x => P (f x)) := by
  intro Q hQ x y hx hy
  let T := fun b => Q (f.sectionMap b)
  have ht : ∀ u, P (f u) → (Q u ↔ T (f u)) := by
    intro u hu
    exact f.fibers (f u) Q (fun i j hi hj =>
      hQ i j (hi.symm ▸ hu : P (f i)) (hj.symm ▸ hu : P (f j)))
      _ _ rfl (f.apply_sectionMap (f u))
  refine (ht x hx).trans (Iff.trans ?_ (ht y hy).symm)
  apply hP T _ _ _ hx hy
  intro a b ha hb hab
  obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift a b hab
  exact (ht u ha).symm.trans ((hQ u v ha hb huv).trans (ht v hb))

/-- A connected epimorphism pulls back an entire edge to a connected subgraph. -/
theorem joined_edge (f : CEpi A B) {a b : B.V} (h : B.adj a b) :
    Joined A (fun x => f x = a ∨ f x = b) := by
  refine f.joined_preimage (P := fun z => z = a ∨ z = b) ?_
  intro Q hQ x y hx hy
  apply hQ x y hx hy
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  all_goals first | assumption | apply B.refl | exact B.symm h

end CEpi

/-- Conditions on a relation that make both projections connected epimorphisms. -/
structure Span (B C : Graph) where
  /-- Pairs of vertices retained in the span. -/
  R : B.V → C.V → Prop
  left : ∀ x y, B.adj x y → ∃ a b, R x a ∧ R y b ∧ C.adj a b
  right : ∀ x y, C.adj x y → ∃ a b, R a x ∧ R b y ∧ B.adj a b
  row : ∀ x, Joined C (R x)
  col : ∀ y, Joined B (fun x => R x y)

namespace Span

variable (S : Span B C)

/-- The vertices of the span. -/
def V := {p : B.V × C.V // S.R p.1 p.2}

/-- Projection to the left vertex. -/
def fst (p : S.V) : B.V := (show Subtype _ from p).val.1
/-- Projection to the right vertex. -/
def snd (p : S.V) : C.V := (show Subtype _ from p).val.2

theorem mem (p : S.V) : S.R (S.fst p) (S.snd p) := (show Subtype _ from p).property

/-- Two pairs are adjacent if both coordinates are adjacent. -/
def adj (p q : S.V) := B.adj (S.fst p) (S.fst q) ∧ C.adj (S.snd p) (S.snd q)

theorem const_row (x : B.V) (P : S.V → Prop)
    (h : ∀ a b, S.fst a = x → S.fst b = x → S.adj a b → (P a ↔ P b)) :
    ∀ a b, S.fst a = x → S.fst b = x → (P a ↔ P b) := by
  let Q (y : C.V) := ∃ h : S.R x y, P ⟨(x, y), h⟩
  have hQ : ∀ a b, S.R x a → S.R x b → C.adj a b → (Q a ↔ Q b) := by
    intro a b ha hb hab
    have hm := h ⟨(x, a), ha⟩ ⟨(x, b), hb⟩ rfl rfl ⟨B.refl _, hab⟩
    exact ⟨fun ⟨_, hv⟩ => ⟨hb, hm.mp hv⟩, fun ⟨_, hv⟩ => ⟨ha, hm.mpr hv⟩⟩
  rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨c, d⟩, hcd⟩ (rfl : a = x) (rfl : c = a)
  have hm := S.row _ Q hQ b d hab hcd
  exact ⟨fun hp => (hm.mp ⟨hab, hp⟩).choose_spec, fun hp => (hm.mpr ⟨hcd, hp⟩).choose_spec⟩

theorem const_col (y : C.V) (P : S.V → Prop)
    (h : ∀ a b, S.snd a = y → S.snd b = y → S.adj a b → (P a ↔ P b)) :
    ∀ a b, S.snd a = y → S.snd b = y → (P a ↔ P b) := by
  let Q (x : B.V) := ∃ h : S.R x y, P ⟨(x, y), h⟩
  have hQ : ∀ a b, S.R a y → S.R b y → B.adj a b → (Q a ↔ Q b) := by
    intro a b ha hb hab
    have hm := h ⟨(a, y), ha⟩ ⟨(b, y), hb⟩ rfl rfl ⟨hab, C.refl _⟩
    exact ⟨fun ⟨_, hv⟩ => ⟨hb, hm.mp hv⟩, fun ⟨_, hv⟩ => ⟨ha, hm.mpr hv⟩⟩
  rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨c, d⟩, hcd⟩ (rfl : b = y) (rfl : d = b)
  have hm := S.col _ Q hQ a c hab hcd
  exact ⟨fun hp => (hm.mp ⟨hab, hp⟩).choose_spec, fun hp => (hm.mpr ⟨hcd, hp⟩).choose_spec⟩

/-- Choose a point above a given left vertex. -/
def select (x : B.V) : S.V :=
  let h := S.left x x (B.refl x)
  ⟨(x, h.choose), h.choose_spec.choose_spec.1⟩

theorem conn (P : S.V → Prop) (h : ∀ a b, S.adj a b → (P a ↔ P b)) :
    ∀ a b, P a ↔ P b := by
  have hs (a) : P a ↔ P (S.select (S.fst a)) :=
    S.const_row (S.fst a) P (fun _ _ _ _ => h _ _) _ _ rfl rfl
  intro a b
  refine (hs a).trans (Iff.trans ?_ (hs b).symm)
  apply B.conn (fun x => P (S.select x))
  intro x y hxy
  obtain ⟨i, j, hi, hj, hij⟩ := S.left x y hxy
  exact (hs ⟨(x, i), hi⟩).symm.trans
    ((h ⟨(x, i), hi⟩ ⟨(y, j), hj⟩ ⟨hxy, hij⟩).trans (hs ⟨(y, j), hj⟩))

/-- The graph on the pairs satisfying the relation. -/
def graph : Graph where
  V := S.V
  finite := inferInstanceAs (Finite {p : B.V × C.V // S.R p.1 p.2})
  nonempty := ⟨S.select (Classical.arbitrary _)⟩
  adj := S.adj
  refl _ := ⟨B.refl _, C.refl _⟩
  symm h := ⟨B.symm h.1, C.symm h.2⟩
  conn := S.conn

/-- Left projection as a connected epimorphism. -/
def p : CEpi S.graph B where
  f := S.fst
  onto x := ⟨S.select x, rfl⟩
  hom h := h.1
  lift x y h := by
    obtain ⟨a, b, ha, hb, hab⟩ := S.left x y h
    exact ⟨⟨(x, a), ha⟩, ⟨(y, b), hb⟩, rfl, rfl, h, hab⟩
  fibers := S.const_row

/-- Right projection as a connected epimorphism. -/
def q : CEpi S.graph C where
  f := S.snd
  onto y := by
    obtain ⟨a, _, ha, _⟩ := S.right y y (C.refl y)
    exact ⟨⟨(a, y), ha⟩, rfl⟩
  hom h := h.2
  lift x y h := by
    obtain ⟨a, b, ha, hb, hab⟩ := S.right x y h
    exact ⟨⟨(a, x), ha⟩, ⟨(b, y), hb⟩, rfl, rfl, hab, h⟩
  fibers := S.const_col

end Span

theorem CEpi.amalgamate (f : CEpi B A) (g : CEpi C A) :
    ∃ D : Graph, Nat.card D.V ≤ Nat.card B.V * Nat.card C.V ∧
      ∃ p : CEpi D B, ∃ q : CEpi D C, f.comp p = g.comp q := by
  let S : Span B C := {
    R := fun x y => f x = g y
    left := by
      intro a b h
      obtain ⟨i, j, hi, hj, hij⟩ := g.lift _ _ (f.hom h)
      exact ⟨i, j, hi.symm, hj.symm, hij⟩
    right := fun a b h => f.lift _ _ (g.hom h)
    row := by
      intro x P h a b ha hb
      exact g.fibers (f x) P (fun i j hi hj => h i j hi.symm hj.symm)
        a b ha.symm hb.symm
    col := fun y => f.fibers (g y) }
  refine ⟨S.graph, ?_, S.p, S.q, CEpi.ext (fun x => S.mem x)⟩
  rw [← Nat.card_prod]
  exact Nat.card_le_card_of_injective
    (Subtype.val : {p : B.V × C.V // S.R p.1 p.2} → _) Subtype.val_injective

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
