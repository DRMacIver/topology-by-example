/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Pullback

/-!
# Labelling finite graph maps by bounded tables

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Graph

/-- A finite labelling for a graph mapping to a fixed graph. -/
abbrev Table (A : Graph) (k : ℕ) :=
  Σ n : Fin (k+1), (Fin n.val → Fin n.val → Prop) × (Fin n.val → A.V)

variable {A B C : Graph} {k : ℕ}

/-- The table of a map, after enumerating the vertices of its domain. -/
def table (f : B.V → A.V) (h : Nat.card B.V ≤ k) : A.Table k :=
  let i := (Finite.equivFin B.V).symm
  ⟨⟨_,Nat.lt_succ_of_le h⟩, (fun x y => B.adj (i x) (i y)), f ∘ i⟩

/-- The vertices of the domain can be recovered up to isomorphism from the table. -/
theorem table_iso {f : B.V → A.V} {g : C.V → A.V}
    {hb : Nat.card B.V ≤ k} {hc : Nat.card C.V ≤ k} (he : table f hb = table g hc) :
    ∃ e : B.V ≃ C.V, (∀ x y, B.adj x y ↔ C.adj (e x) (e y)) ∧ ∀ x, g (e x) = f x := by
  suffices ∀ (b c : Fin (k+1)) (i : Fin b.val ≃ B.V) (j : Fin c.val ≃ C.V),
      (⟨b, (fun x y => B.adj (i x) (i y)), f ∘ i⟩ : A.Table k) =
        ⟨c, (fun x y => C.adj (j x) (j y)), g ∘ j⟩ →
      ∃ e : B.V ≃ C.V, (∀ x y, B.adj x y ↔ C.adj (e x) (e y)) ∧
        ∀ x, g (e x) = f x from
    this ⟨_,Nat.lt_succ_of_le hb⟩ ⟨_,Nat.lt_succ_of_le hc⟩
      (Finite.equivFin B.V).symm (Finite.equivFin C.V).symm he
  intro b c i j eq
  obtain ⟨rfl, h⟩ := Sigma.mk.inj_iff.mp eq
  obtain ⟨ha, hf⟩ := Prod.mk.inj (eq_of_heq h)
  refine ⟨i.symm.trans j, ?_, ?_⟩
  · intro x y
    simpa using iff_of_eq (congrFun (congrFun ha (i.symm x)) (i.symm y))
  · intro x
    simpa using (congrFun hf (i.symm x)).symm

/-- Relabelling the vertices is a connected epimorphism. -/
def relabel (e : B.V ≃ C.V) (he : ∀ x y, B.adj x y ↔ C.adj (e x) (e y)) : CEpi B C where
  f := e
  onto := e.surjective
  hom := (he _ _).mp
  lift a b h := by
    exact ⟨_,_,e.apply_symm_apply a, e.apply_symm_apply b, (he _ _).mpr (by simpa)⟩
  fibers := by
    intro b P _ x y hx hy
    rw [e.injective (hx.trans hy.symm)]

end Graph

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
