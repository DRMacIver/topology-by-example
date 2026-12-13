/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Seq

/-!
# Contracting one edge in a finite graph

A marked pair of adjacent vertices may be identified. Any connected epimorphism
that already identifies the pair factors through this contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {A B C : Graph} {x y : A.V}

namespace Graph

/-- Vertices retained after identifying the second vertex with the first. -/
abbrev Remaining (x y : A.V) := {a : A.V // a = y → a = x}

open Classical in
/-- Send the second endpoint to the first and retain the other vertices. -/
def code (x y a : A.V) : Remaining x y :=
  if h : a = y then ⟨x, fun _ => rfl⟩ else ⟨a, fun ha => (h ha).elim⟩

theorem code_onto (x y : A.V) : Surjective (code x y) := by
  intro a
  obtain ⟨a, h⟩ := a
  refine ⟨a, ?_⟩
  classical
  by_cases ha : a = y
  · rw [code, dite_eq_left ha]
    exact Subtype.ext (h ha).symm
  · rw [code, dite_eq_right ha]

theorem code_eq (x y a b : A.V) : code x y a = code x y b ↔
    a = b ∨ (a = x ∨ a = y) ∧ (b = x ∨ b = y) := by
  classical
  unfold code
  split_ifs <;> simp_all
  grind

/-- Adjacency induced by the contraction. -/
def edge (x y : A.V) (a b : Remaining x y) : Prop :=
  ∃ i j, code x y i = a ∧ code x y j = b ∧ A.adj i j

/-- Identify two adjacent vertices and use adjacency of representatives. -/
def contract (_h : A.adj x y) : Graph where
  V := Remaining x y
  finite := inferInstanceAs (Finite {a : A.V // a = y → a = x})
  nonempty := ⟨code x y x⟩
  adj := edge x y
  refl a := by
    obtain ⟨u, rfl⟩ := code_onto x y a
    exact ⟨u, u, rfl, rfl, A.refl _⟩
  symm h := by
    obtain ⟨i, j, hi, hj, h⟩ := h
    exact ⟨j, i, hj, hi, A.symm h⟩
  conn := by
    intro P h a b
    obtain ⟨i, rfl⟩ := code_onto x y a
    obtain ⟨j, rfl⟩ := code_onto x y b
    exact A.conn (fun u => P (code x y u))
      (fun u v huv => h _ _ ⟨u, v, rfl, rfl, huv⟩) i j

/-- The quotient map of an edge contraction. -/
def collapse (h : A.adj x y) : CEpi A (contract h) where
  f := code x y
  onto := code_onto x y
  hom h := ⟨_, _, rfl, rfl, h⟩
  lift _ _ h := h
  fibers := by
    intro a P hp i j hi hj
    apply hp i j hi hj
    rcases (code_eq x y i j).mp (hi.trans hj.symm) with rfl | ⟨hi', hj'⟩
    · exact A.refl _
    rcases hi' with rfl | rfl <;> rcases hj' with rfl | rfl
    all_goals first | assumption | apply A.refl | exact A.symm h

theorem collapse_eq (h : A.adj x y) (a b : A.V) :
    collapse h a = collapse h b ↔ a = b ∨ (a = x ∨ a = y) ∧ (b = x ∨ b = y) :=
  code_eq _ _ _ _

theorem collapse_pair (h : A.adj x y) : collapse h x = collapse h y :=
  (collapse_eq h _ _).mpr (Or.inr ⟨Or.inl rfl, Or.inr rfl⟩)

theorem collapse_eq_left (h : A.adj x y) (a : A.V) :
    collapse h a = collapse h x ↔ a = x ∨ a = y := by
  rw [collapse_eq]
  tauto

theorem adj_of_collapse_eq (h : A.adj x y) {a b : A.V}
    (he : collapse h a = collapse h b) : A.adj a b := by
  rcases (collapse_eq h a b).mp he with rfl | ⟨ha, hb⟩
  · exact A.refl _
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  all_goals first | assumption | apply A.refl | exact A.symm h

end Graph

namespace CEpi

/-- Factor through an epimorphism on whose fibers the map is constant. -/
def factor (g : CEpi A C) (f : CEpi A B)
    (h : ∀ a b, f a = f b → g a = g b) : CEpi B C := by
  let p (x : B.V) := g (f.sectionMap x)
  have he (x) : p (f x) = g x := h _ _ (f.apply_sectionMap _)
  refine ⟨p, ?_, ?_, ?_, ?_⟩
  · intro z
    obtain ⟨x, rfl⟩ := g.onto z
    exact ⟨_, he x⟩
  · intro a b hab
    obtain ⟨x, y, rfl, rfl, hxy⟩ := f.lift _ _ hab
    rw [he, he]
    exact g.hom hxy
  · intro a b hab
    obtain ⟨x, y, rfl, rfl, hxy⟩ := g.lift _ _ hab
    exact ⟨_, _, he x, he y, f.hom hxy⟩
  intro c P hp a b ha hb
  obtain ⟨x, rfl⟩ := f.onto a
  obtain ⟨y, rfl⟩ := f.onto b
  rw [he] at ha hb
  exact g.fibers c (fun u => P (f u))
    (fun i j hi hj hij => hp _ _ ((he i).trans hi) ((he j).trans hj) (f.hom hij)) x y ha hb

@[simp] theorem factor_apply (g : CEpi A C) (f : CEpi A B)
    (h : ∀ a b, f a = f b → g a = g b) (x : A.V) :
    g.factor f h (f x) = g x := h _ _ (f.apply_sectionMap _)

/-- Descent along the contraction of a marked pair. -/
def desc (f : CEpi A B) (h : A.adj x y) (hf : f x = f y) : CEpi (Graph.contract h) B :=
  f.factor (Graph.collapse h) (by
    intro a b he
    rw [Graph.collapse_eq] at he
    grind)

@[simp] theorem desc_apply (f : CEpi A B) (h : A.adj x y) (hf : f x = f y) (a : A.V) :
    f.desc h hf (Graph.collapse h a) = f a :=
  factor_apply _ _ _ _

end CEpi

namespace Tower

variable {S : Tower} {x y : S.seq.Point} (h : S.seq.Adj x y)

/-- The bonding map between contracted stages. -/
def contractMap {m n : ℕ} (i : m ≤ n) :
    CEpi (Graph.contract (h n)) (Graph.contract (h m)) :=
  ((Graph.collapse (h m)).comp (S.π i)).desc (h n) (by
    change Graph.collapse (h m) (S.seq.π i (x.val n)) =
      Graph.collapse (h m) (S.seq.π i (y.val n))
    rw [x.property i, y.property i, Graph.collapse_pair])

@[simp] theorem contractMap_apply {m n : ℕ} (i : m ≤ n) (a : (S.obj n).V) :
    contractMap h i (Graph.collapse (h n) a) = Graph.collapse (h m) (S.π i a) :=
  CEpi.desc_apply _ _ _ _

/-- Contract the marked edge throughout a tower. -/
def contract : Tower where
  obj n := Graph.contract (h n)
  π := contractMap h
  self m := by
    ext a
    obtain ⟨b, rfl⟩ := (Graph.collapse (h m)).onto a
    erw [contractMap_apply, S.self, CEpi.id_apply, CEpi.id_apply]
  comp := by
    intro m n k i j
    ext a
    obtain ⟨b, rfl⟩ := (Graph.collapse (h k)).onto a
    refine (contractMap_apply h (i.trans j) b).trans ?_
    rw [S.comp i j, CEpi.comp_apply]
    exact (contractMap_apply h i (S.π j b)).symm.trans
      (congrArg (contractMap h i) (contractMap_apply h j b).symm)

/-- The thread obtained by identifying two adjacent threads. -/
def marked : (contract h).seq.Point :=
  ⟨fun n => Graph.collapse (h n) (x.val n), fun {m n} i => by
    change contractMap h i (Graph.collapse (h n) (x.val n)) = Graph.collapse (h m) (x.val m)
    erw [contractMap_apply]
    exact congrArg _ (x.property i)⟩

theorem marked_eq (n : ℕ) :
    (marked h).val n = Graph.collapse (h n) (x.val n) := rfl

/-- The pointed extension property for a tower. -/
def PointedGeneric (T : Tower) (z : T.seq.Point) : Prop :=
  ∀ n (B : Graph) (f : CEpi B (T.obj n)) (b : B.V), f b = z.val n →
    ∃ m, ∃ i : n ≤ m, ∃ g : CEpi (T.obj m) B, f.comp g = T.π i ∧ g (z.val m) = b

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
