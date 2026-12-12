/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Graph

/-!
# Sequences of graph epimorphisms

In these sequences the bonding maps need only be surjective on vertices and edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

instance (G : Graph) : TopologicalSpace G.V := ⊥
instance (G : Graph) : DiscreteTopology G.V := ⟨rfl⟩

/-- A graph homomorphism onto vertices and edges. -/
structure GraphEpi (A B : Graph) where
  /-- The underlying vertex map. -/
  f : A.V → B.V
  onto : Surjective f
  hom : ∀ {x y}, A.adj x y → B.adj (f x) (f y)
  lift : ∀ a b, B.adj a b → ∃ x y, f x = a ∧ f y = b ∧ A.adj x y

variable {A B C D : Graph}

namespace GraphEpi

instance : CoeFun (GraphEpi A B) (fun _ => A.V → B.V) := ⟨GraphEpi.f⟩

@[ext] theorem ext {f g : GraphEpi A B} (h : ∀ x, f x = g x) : f = g := by
  cases f
  cases g
  congr
  exact funext h

/-- The identity graph epimorphism. -/
def id (A : Graph) : GraphEpi A A where
  f x := x
  onto := surjective_id
  hom h := h
  lift a b h := ⟨a, b, rfl, rfl, h⟩

@[simp] theorem id_apply (x : A.V) : id A x = x := rfl

/-- Composition of graph epimorphisms. -/
def comp (g : GraphEpi B C) (f : GraphEpi A B) : GraphEpi A C where
  f x := g (f x)
  onto := g.onto.comp f.onto
  hom h := g.hom (f.hom h)
  lift a b h := by
    obtain ⟨x, y, rfl, rfl, hxy⟩ := g.lift a b h
    obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift x y hxy
    exact ⟨u, v, rfl, rfl, huv⟩

@[simp] theorem comp_apply (g : GraphEpi B C) (f : GraphEpi A B) (x : A.V) :
    (g.comp f) x = g (f x) := rfl

@[simp] theorem id_comp (f : GraphEpi A B) : (id B).comp f = f := by ext; rfl

@[simp] theorem comp_id (f : GraphEpi A B) : f.comp (id A) = f := by ext; rfl

theorem comp_assoc (h : GraphEpi C D) (g : GraphEpi B C) (f : GraphEpi A B) :
    (h.comp g).comp f = h.comp (g.comp f) := by ext; rfl

end GraphEpi

/-- Forget connectedness of the fibers. -/
def CEpi.toGraphEpi (f : CEpi A B) : GraphEpi A B := ⟨f.f, f.onto, f.hom, f.lift⟩

@[simp] theorem CEpi.toGraphEpi_apply (f : CEpi A B) (x : A.V) : f.toGraphEpi x = f x := rfl

/-- An inverse sequence of finite connected graphs with surjections on vertices and edges. -/
structure GraphSeq where
  /-- The graph at each stage. -/
  obj : ℕ → Graph
  /-- Projection from a later stage to an earlier one. -/
  π : ∀ {m n : ℕ}, m ≤ n → GraphEpi (obj n) (obj m)
  self : ∀ m, π (le_refl m) = GraphEpi.id _
  comp : ∀ {m n k : ℕ} (h : m ≤ n) (i : n ≤ k), π (h.trans i) = (π h).comp (π i)

/-- Compatible sequences of vertices, called threads. -/
abbrev GraphSeq.Point (S : GraphSeq) :=
  {x : ∀ n, (S.obj n).V // ∀ {m n : ℕ} (h : m ≤ n), S.π h (x n) = x m}

/-- Two threads are adjacent when they are adjacent at every coordinate. -/
def GraphSeq.Adj (S : GraphSeq) (x y : S.Point) :=
  ∀ n, (S.obj n).adj (x.val n) (y.val n)

/-- The inverse sequence underlying a tower of connected epimorphisms. -/
def Tower.seq (S : Tower) : GraphSeq where
  obj := S.obj
  π h := (S.π h).toGraphEpi
  self m := by rw [S.self]; rfl
  comp h i := by rw [S.comp]; rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
