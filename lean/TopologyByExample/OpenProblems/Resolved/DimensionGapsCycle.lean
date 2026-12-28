/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsFlat
import Mathlib.Tactic

/-!
# A localized flat double covering

Replace a vertex by a four-cycle. The remaining fibers have redundant
copies of their vertices. Only one edge of the four-cycle switches the
sheets. No triangle of distinct colours uses this edge, so triangles lift.
The localization argument follows TBE-OP-0172 with square lifting retained.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

namespace Cycle

/-- Reflexive adjacency on the four-cycle. -/
def E (i j : Fin 4) := i = j ∨ i + 1 = j ∨ j + 1 = i

/-- Change sheets along the edge joining colours one and two. -/
def go (i j : Fin 4) (s : Bool) : Bool :=
  if i = 1 ∧ j = 2 ∨ i = 2 ∧ j = 1 then !s else s

/-- Transport is reversible. -/
theorem back : ∀ i j s, go j i (go i j s) = s := by unfold go; decide

/-- Triangles do not change the sheet. -/
theorem triangle : ∀ i j k s, E i j → E j k → E i k →
    go j k (go i j s) = go i k s := by
  unfold go E
  decide

/-- An edge which does not change the sheet. -/
def Plain (i j : Fin 4) := E i j ∧ ∀ s, go i j s = s

/-- Travel to zero in at most two steps without changing sheets. -/
theorem return_path : ∀ i, ∃ j, Plain i j ∧ Plain j 0 := by unfold Plain E go; decide

variable {A : Graph} (a : A.V)

/-- The colour is visible only over the designated vertex. -/
def tag (x : A.V × Fin 4) : Fin 4 := by
  classical
  exact if x.1 = a then x.2 else 0

/-- Move within one fiber by edges with no sheet change. -/
theorem travel (P : A.V × Fin 4 → Prop) (b : A.V)
    (h : ∀ i j, Plain (tag a (b, i)) (tag a (b, j)) → (P (b, i) ↔ P (b, j))) (i : Fin 4) :
    P (b, i) ↔ P (b, 0) := by
  by_cases e : b = a
  · obtain ⟨j, h₁, h₂⟩ := return_path i
    exact (h i j (by simpa [tag, e] using h₁)).trans (h j 0 (by simpa [tag, e] using h₂))
  exact h i 0 (by simp [tag, e, Plain, E, go])

/-- Each sheet is connected even with the switching edge removed. -/
theorem one_sheet (P : A.V × Fin 4 → Prop)
    (h : ∀ x y, A.adj x.1 y.1 → Plain (tag a x) (tag a y) → (P x ↔ P y)) :
    ∀ x y, P x ↔ P y := by
  have eq (x : A.V × Fin 4) : P x ↔ P (x.1, 0) :=
    travel a P x.1 (fun _ _ ↦ h _ _ (A.refl _)) x.2
  intro x y
  refine (eq x).trans (Iff.trans ?_ (eq y).symm)
  exact A.conn (fun b ↦ P (b, 0)) (fun _ _ e ↦ h _ _ e
    (by simp [tag, Plain, E, go])) _ _

/-- The intermediate graph with a cycle above the designated vertex. -/
def graph : Graph where
  V := A.V × Fin 4
  finite := inferInstance
  nonempty := inferInstance
  adj x y := A.adj x.1 y.1 ∧ E (tag a x) (tag a y)
  refl _ := ⟨A.refl _, .inl rfl⟩
  symm := fun h ↦ ⟨A.symm h.1, by have := h.2; unfold E at *; tauto⟩
  conn P h := one_sheet a P (fun x y e p ↦ h x y ⟨e, p.1⟩)

/-- Collapse the cycle and the redundant copies. -/
def drop : CEpi (graph a) A where
  f x := x.1
  onto x := ⟨(x, 0), rfl⟩
  hom e := e.1
  lift x y e := ⟨(x, 0), (y, 0), rfl, rfl, e, by simp [tag, E]⟩
  fibers := by
    rintro b P h ⟨x, i⟩ ⟨y, j⟩ (ex : x = b) (ey : y = b)
    subst y b
    have k (l : Fin 4) := travel a P x
      (fun u v e ↦ h (x, u) (x, v) rfl rfl ⟨A.refl _, e.1⟩) l
    exact (k i).trans (k j).symm

/-- The zero colour gives a section preserving adjacency. -/
theorem core : Core (drop a) :=
  core_section (fun x ↦ (x, 0)) (fun _ ↦ rfl) (fun _ _ h ↦ ⟨h, by simp [tag, E]⟩)

/-- Lifted edges over the colour graph. -/
def edge (x y : (graph a).V × Bool) :=
  (graph a).adj x.1 y.1 ∧ go (tag a x.1) (tag a y.1) x.2 = y.2

/-- Both sheets are joined by the switching edge. -/
theorem connected (P : (graph a).V × Bool → Prop)
    (h : ∀ x y, edge a x y → (P x ↔ P y)) : ∀ x y, P x ↔ P y := by
  have eq (s) := one_sheet a (fun x ↦ P (x, s))
    (fun x y e k ↦ h (x, s) (y, s) ⟨⟨e, k.1⟩, k.2 s⟩)
  have switch (s) : P ((a, 1), s) ↔ P ((a, 2), !s) := by
    apply h
    exact ⟨⟨A.refl _, by simp only [tag, ↓reduceIte]; unfold E; decide⟩, by simp [tag, go]⟩
  rintro ⟨x, s⟩ ⟨y, t⟩
  rcases eq_or_ne s t with rfl | hn
  · exact eq _ _ _
  have ht : t = !s := by cases s <;> cases t <;> simp_all
  subst t
  exact (eq s x (a, 1)).trans ((switch s).trans (eq _ _ y))

/-- The two-sheeted cover. -/
def cover : Cover (graph a) where
  E := {
    V := (graph a).V × Bool
    finite := inferInstance
    nonempty := inferInstance
    adj := edge a
    refl x := ⟨(graph _).refl _, by
      have h : ∀ i s, go i i s = s := by unfold go; decide
      exact h _ _⟩
    symm := by
      rintro ⟨x, s⟩ ⟨y, t⟩ ⟨e, ht⟩
      change go (tag a x) (tag a y) s = t at ht
      subst t
      exact ⟨(graph a).symm e, back _ _ _⟩
    conn := connected a }
  f x := x.1
  onto x := ⟨(x, false), rfl⟩
  hom h := h.1
  lift x y h := by
    refine ⟨(y, go (tag a x.1) (tag a y) x.2), ⟨⟨h, rfl⟩, rfl⟩, ?_⟩
    rintro ⟨z, t⟩ ⟨⟨-, ht⟩, (rfl : z = y)⟩
    exact Prod.ext rfl ht.symm

/-- The triangle identity gives flatness. -/
theorem flat : Flat (cover a) := by
  intro x y z h k e
  refine ⟨e, ?_⟩
  have hx := h.2
  have hy := k.2
  have H := triangle _ _ _ x.2 h.1.2 k.1.2 e.2
  rw [hx, hy] at H
  exact H.symm

end Cycle

end TopologyByExample.OpenProblems.Resolved.SquareTower
