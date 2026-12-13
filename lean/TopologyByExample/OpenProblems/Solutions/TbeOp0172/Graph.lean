/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Set.Card
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Basic.Finite.Prod

/-!
# Finite connected graphs and connected epimorphisms

These are finite reflexive symmetric graphs, with connectivity expressed by constancy
of predicates that agree across every edge. The projective approach follows
A. Panagiotopoulos and S. Solecki, *A combinatorial model for the Menger curve*,
arXiv:1803.02516, §§3–4.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- A nonempty finite connected reflexive undirected graph. -/
structure Graph where
  /-- Vertex set. -/
  V : Type
  finite : Finite V
  nonempty : Nonempty V
  /-- Reflexive symmetric adjacency relation. -/
  adj : V → V → Prop
  refl : ∀ x, adj x x
  symm : ∀ {x y}, adj x y → adj y x
  conn : ∀ P : V → Prop, (∀ x y, adj x y → (P x ↔ P y)) → ∀ x y, P x ↔ P y

attribute [instance] Graph.finite Graph.nonempty

/-- A map onto vertices and edges, with connected fibers. -/
structure CEpi (A B : Graph) where
  /-- The function on vertices. -/
  f : A.V → B.V
  onto : Surjective f
  hom : ∀ {x y}, A.adj x y → B.adj (f x) (f y)
  lift : ∀ a b, B.adj a b → ∃ x y, f x = a ∧ f y = b ∧ A.adj x y
  fibers : ∀ b (P : A.V → Prop),
    (∀ x y, f x = b → f y = b → A.adj x y → (P x ↔ P y)) →
      ∀ x y, f x = b → f y = b → (P x ↔ P y)

namespace CEpi

variable {A B C D : Graph}

instance : CoeFun (CEpi A B) (fun _ => A.V → B.V) := ⟨CEpi.f⟩

@[ext] theorem ext {f g : CEpi A B} (h : ∀ x, f x = g x) : f = g := by
  cases f
  cases g
  congr
  exact funext h

/-- The identity map is a connected epimorphism. -/
def id (A : Graph) : CEpi A A where
  f x := x
  onto := surjective_id
  hom h := h
  lift a b h := ⟨a, b, rfl, rfl, h⟩
  fibers := by
    intro b P _ x y hx hy
    change x = b at hx
    change y = b at hy
    rw [hx, hy]

@[simp] theorem id_apply (x : A.V) : id A x = x := rfl

/-- Vertex choices on the fibers of an epimorphism. -/
def sectionMap (f : CEpi A B) (b : B.V) : A.V := (f.onto b).choose

@[simp] theorem apply_sectionMap (f : CEpi A B) (b : B.V) : f (f.sectionMap b) = b :=
  (f.onto b).choose_spec

/-- Connected epimorphisms compose. -/
def comp (g : CEpi B C) (f : CEpi A B) : CEpi A C where
  f x := g (f x)
  onto := g.onto.comp f.onto
  hom h := g.hom (f.hom h)
  lift a b h := by
    obtain ⟨x, y, rfl, rfl, hxy⟩ := g.lift a b h
    obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift x y hxy
    exact ⟨u, v, rfl, rfl, huv⟩
  fibers := by
    intro c P hp x y hx hy
    let Q := fun b => P (f.sectionMap b)
    have hq : ∀ u, g (f u) = c → (P u ↔ Q (f u)) := by
      intro u hu
      exact f.fibers (f u) P (fun i j hi hj => hp i j (hi ▸ hu) (hj ▸ hu))
        _ _ rfl (f.apply_sectionMap (f u))
    refine (hq x hx).trans (Iff.trans ?_ (hq y hy).symm)
    apply g.fibers c Q _ _ _ hx hy
    intro a b ha hb hab
    obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift a b hab
    exact (hq u ha).symm.trans ((hp u v ha hb huv).trans (hq v hb))

@[simp] theorem comp_apply (g : CEpi B C) (f : CEpi A B) (x : A.V) :
    (g.comp f) x = g (f x) := rfl

@[simp] theorem id_comp (f : CEpi A B) : (id B).comp f = f := by ext; rfl

@[simp] theorem comp_id (f : CEpi A B) : f.comp (id A) = f := by ext; rfl

theorem comp_assoc (h : CEpi C D) (g : CEpi B C) (f : CEpi A B) :
    (h.comp g).comp f = h.comp (g.comp f) := by ext; rfl

end CEpi

/-- An inverse sequence of finite graphs and connected epimorphisms. -/
structure Tower where
  /-- The successive finite graphs. -/
  obj : ℕ → Graph
  /-- Bonding maps from later to earlier stages. -/
  π : ∀ {m n : ℕ}, m ≤ n → CEpi (obj n) (obj m)
  self : ∀ m, π (le_refl m) = CEpi.id _
  comp : ∀ {m n k : ℕ} (h : m ≤ n) (i : n ≤ k), π (h.trans i) = (π h).comp (π i)

/-- Every finite extension problem factors through a later stage. -/
def Tower.Generic (S : Tower) : Prop :=
  ∀ n (B : Graph) (f : CEpi B (S.obj n)), ∃ m, ∃ h : n ≤ m,
    ∃ g : CEpi (S.obj m) B, f.comp g = S.π h

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
