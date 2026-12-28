/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactColor
import Mathlib.Basic.Finite.Prod

/-!
# Finite tests for discontinuity of inversion

The escape condition says that a finite array of forward translates can
be moved off a prescribed finite set with no new coincidences, while an
inverse translate of one distinguished point escapes independently.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {X : Type}

/-- The inverse image of z can be kept apart from a finite array of forward
tests without introducing new coincidences among the tests. -/
@[expose] public def Escape (G : Type) [Group G] [MulAction G X] (z : X) : Prop :=
  ∀ (A : Finset G) (E : Finset X) (F : Set X), F.Finite →
    ∃ g : G, g⁻¹ • z ∉ F ∧ (∀ a ∈ A, ∀ x ∈ E, a • g • x ∉ F ∧ a • g • x ≠ g⁻¹ • z) ∧
      ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E, a • g • x = b • g • y → a • x = b • y

variable {G : Type} [Group G] [MulAction G X] {z : X}

private def need (z : X) (A : Finset G) (E F : Finset X) (f : ↥A × ↥E → Fin 3)
    (c : X → Color) : Prop :=
  ∃ g : G, c (g⁻¹ • z) = (2, 2) ∧ ∀ a : A, ∀ x : E, a.val • g • x.val ∉ F ∧
    c (a.val • g • x.val) = (f (a, x), 0)

private theorem local_need (esc : Escape G z) (A : Finset G) (E F : Finset X)
    (f : ↥A × ↥E → Fin 3)
    (ok : ∀ i j : ↥A × ↥E, i.1.val • i.2.val = j.1.val • j.2.val → f i = f j) :
    LocalRequest (need z A E F f) := by
  classical
  intro d hd
  obtain ⟨g, hz, ha, hxy⟩ := esc A E _ (hd.union F.finite_toSet)
  let L (i : ↥A × ↥E) := i.1.val • g • i.2.val
  let b (i : ↥A × ↥E) : Color := (f i, 0)
  have hb : b.FactorsThrough L := by
    intro i j e
    have hi := ok i j (hxy _ i.1.property _ j.1.property _ i.2.property _ j.2.property e)
    simp [b, hi]
  have hs : (insert (g⁻¹ • z) (range L)).Finite := (finite_range L).insert _
  let w := Function.extend L b (fun _ ↦ (2, 2))
  refine ⟨hs.toFinset, w, ?_, fun c hc ↦ ⟨g, ?_, ?_⟩⟩
  · intro x hx
    rcases hs.mem_toFinset.mp hx with rfl | ⟨i, rfl⟩
    · exact fun h ↦ hz (.inl h)
    exact fun h ↦ (ha _ i.1.property _ i.2.property).1 (.inl h)
  · rw [hc _ (hs.mem_toFinset.mpr (mem_insert _ _))]
    exact Function.extend_apply' b _ _ fun ⟨i, h⟩ ↦ (ha _ i.1.property _ i.2.property).2 h
  · intro a x
    refine ⟨fun h ↦ (ha _ a.property _ x.property).1 (.inr h), ?_⟩
    exact (hc _ (hs.mem_toFinset.mpr (.inr (mem_range_self (a, x))))).trans
      (hb.extend_apply (fun _ ↦ (2, 2)) (a, x))

/-- All finite arrays of first colours reappear, with second colour zero
on the forward tests and two at the backward test. -/
public theorem escape_color [Countable G] [Countable X] [Infinite X]
    {D : Set X} (hd : D.Infinite)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) (esc : Escape G z) :
    ∃ c : X → Color, Rich G c D ∧ Separates G c ∧ c z = (0, 0) ∧
      ∀ (A : Finset G) (E F : Finset X),
        ∃ g : G, c (g⁻¹ • z) = (2, 2) ∧ ∀ a ∈ A, ∀ x ∈ E, a • g • x ∉ F ∧
          c (a • g • x) = ((c (a • x)).1, 0) := by
  let I := Σ (A : Finset G) (E : Finset X), Finset X ×
    {f : ↥A × ↥E → Fin 3 //
      ∀ i j : ↥A × ↥E, i.1.val • i.2.val = j.1.val • j.2.val → f i = f j}
  let R (i : I) := need z i.1 i.2.1 i.2.2.1 i.2.2.2.val
  obtain ⟨c, r, sep, hz, hh⟩ := rich_extra G X hd trans fin R
    (fun i ↦ local_need esc _ _ _ _ i.2.2.2.property) z
  refine ⟨c, r, sep, hz, fun A E F ↦ ?_⟩
  let f (i : ↥A × ↥E) := (c (i.1.val • i.2.val)).1
  have hf (i j : ↥A × ↥E) (h : i.1.val • i.2.val = j.1.val • j.2.val) : f i = f j := by
    simp [f, h]
  obtain ⟨g, hg, hk⟩ := hh ⟨A, E, F, f, hf⟩
  exact ⟨g, hg, fun a ha x hx ↦ hk ⟨a, ha⟩ ⟨x, hx⟩⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
