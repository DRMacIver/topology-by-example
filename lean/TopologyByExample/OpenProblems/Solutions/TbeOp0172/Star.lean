/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Threads
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Amalgam

/-!
# Adjacency in the projective limit

Subdivide by replacing each vertex with the clique of its incident directed edges,
including its loop. Only the two orientations of an edge connect different cliques.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Graph

variable (A : Graph)

/-- Vertices are directed edges with fixed initial point in each clique. -/
abbrev Incidence := {p : A.V × A.V // A.adj p.1 p.2}

/-- The incidence belonging to the loop at a vertex. -/
def hub (a : A.V) : A.Incidence := ⟨(a, a), A.refl a⟩

/-- Adjacency after separating the different edges incident to each vertex. -/
def refineAdj (a b : A.Incidence) : Prop :=
  a.val.1 = b.val.1 ∨ a.val.1 = b.val.2 ∧ a.val.2 = b.val.1

/-- Refinement of a graph by its incidences. -/
def refineGraph : Graph where
  V := A.Incidence
  finite := inferInstance
  nonempty := ⟨A.hub (Classical.arbitrary _)⟩
  adj := A.refineAdj
  refl _ := Or.inl rfl
  symm := fun h => h.imp Eq.symm fun he => ⟨he.2.symm, he.1.symm⟩
  conn := by
    intro P h a b
    have hc : ∀ i j, A.adj i j → (P (A.hub i) ↔ P (A.hub j)) := by
      intro i j hij
      have h₁ := h (A.hub i) ⟨(i, j), hij⟩ (Or.inl rfl)
      have h₂ := h ⟨(i, j), hij⟩ ⟨(j, i), A.symm hij⟩ (Or.inr ⟨rfl, rfl⟩)
      have h₃ := h ⟨(j, i), A.symm hij⟩ (A.hub j) (Or.inl rfl)
      exact h₁.trans (h₂.trans h₃)
    exact (h a (A.hub _) (Or.inl rfl)).trans ((A.conn _ hc _ _).trans (h _ b (Or.inl rfl)))

/-- Connected epimorphism from the refinement to the original graph. -/
def refineMap : CEpi A.refineGraph A where
  f a := a.val.1
  onto a := ⟨A.hub a, rfl⟩
  hom := by
    intro a b h
    rcases h with h | ⟨_, h⟩
    · rw [show a.val.1 = b.val.1 from h]
      exact A.refl _
    rw [← show a.val.2 = b.val.1 from h]
    exact a.property
  lift x y h := ⟨⟨(x,y), h⟩, ⟨(y,x), A.symm h⟩, rfl, rfl, Or.inr ⟨rfl, rfl⟩⟩
  fibers b P h a c ha hc := h a c ha hc (Or.inl (ha.trans hc.symm))

theorem refine_pair {x y z : A.refineGraph.V}
    (h : A.refineGraph.adj x y) (k : A.refineGraph.adj x z) :
    A.refineMap y = A.refineMap x ∨ A.refineMap z = A.refineMap x ∨
      A.refineMap y = A.refineMap z := by
  rcases h with h | ⟨_, h⟩
  · exact Or.inl h.symm
  rcases k with k | ⟨_, k⟩
  · exact Or.inr (Or.inl k.symm)
  exact Or.inr (Or.inr (h.symm.trans k))

end Graph

namespace Tower

variable {S : Tower} {x y z : S.seq.Point}

/-- Incidence refinements rule out trios of distinct adjacent points. -/
theorem Generic.two (h : S.Generic) (hxy : S.seq.Adj x y) (hxz : S.seq.Adj x z) :
    y = x ∨ z = x ∨ y = z := by
  have hfinite (n : ℕ) : y.val n = x.val n ∨ z.val n = x.val n ∨ y.val n = z.val n := by
    obtain ⟨m, i, g, hg⟩ := h n _ (S.obj n).refineMap
    have he := (S.obj n).refine_pair (g.hom (hxy m)) (g.hom (hxz m))
    change ((S.obj n).refineMap.comp g) (y.val m) = ((S.obj n).refineMap.comp g) (x.val m) ∨
      ((S.obj n).refineMap.comp g) (z.val m) = ((S.obj n).refineMap.comp g) (x.val m) ∨
      ((S.obj n).refineMap.comp g) (y.val m) = ((S.obj n).refineMap.comp g) (z.val m) at he
    rw [hg] at he
    exact he.imp (fun hy => (y.property i).symm.trans (hy.trans (x.property i))) (fun hh =>
      hh.imp (fun hz => (z.property i).symm.trans (hz.trans (x.property i)))
        fun hy => (y.property i).symm.trans (hy.trans (z.property i)))
  have hdiff (p q : S.seq.Point) (hne : p ≠ q) :
      ∃ n, ∀ m ≥ n, p.val m ≠ q.val m := by
    have he : ¬ ∀ n, p.val n = q.val n := fun he => hne (Subtype.ext (funext he))
    obtain ⟨n, hn⟩ := not_forall.mp he
    exact ⟨n, fun m i hm => hn ((p.property i).symm.trans
      ((congrArg (S.seq.π i).f hm).trans (q.property i)))⟩
  by_contra! ha
  obtain ⟨i, hi⟩ := hdiff y x ha.1
  obtain ⟨j, hj⟩ := hdiff z x ha.2.1
  obtain ⟨k, hk⟩ := hdiff y z ha.2.2
  rcases hfinite (i+j+k) with he | he | he
  · exact hi _ (by omega) he
  · exact hj _ (by omega) he
  exact hk _ (by omega) he

theorem Generic.trans (h : S.Generic) (hxy : S.seq.Adj x y) (hyz : S.seq.Adj y z) :
    S.seq.Adj x z := by
  rcases h.two (x := y) (y := x) (fun n => (S.seq.obj n).symm (hxy n)) hyz with rfl | rfl | rfl
  · exact hyz
  · exact hxy
  exact fun n => (S.seq.obj n).refl _

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
