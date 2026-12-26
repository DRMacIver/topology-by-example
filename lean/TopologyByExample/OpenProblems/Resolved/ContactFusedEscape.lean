/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactFusedColor
import Mathlib.Basic.Finite.Prod

/-!
# Compatible forward tests for a non-Hausdorff action

Forward tests can repeat a visible colour in a class and can also use wildcard
colours freely. We require the same compatibility after moving the tests.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {G X : Type} [Group G] [MulAction G X] {R : X → X → Prop} {z : X}

private def array (z : X) (A : Finset G) (E F : Finset X) (f : ↥A × ↥E → Fin 3)
    (c : X → Color) : Prop :=
  ∃ g : G, c (g⁻¹ • z) = (2, 2) ∧ ∀ a : A, ∀ x : E, a.val • g • x.val ∉ F ∧
    c (a.val • g • x.val) = (f (a, x), 0)

private def admissible (R : X → X → Prop) (A : Finset G) (E : Finset X)
    (f : ↥A × ↥E → Fin 3) : Prop :=
  ∀ i j : ↥A × ↥E,
    (i.1.val • i.2.val = j.1.val • j.2.val → f i = f j) ∧
    (R (i.1.val • i.2.val) (j.1.val • j.2.val) → f i ≠ 2 → f j ≠ 2 → f i = f j)

private theorem local_array (eqv : Equivalence R) (esc : EscapeRel G R z)
    (A : Finset G) (E F : Finset X) (f : ↥A × ↥E → Fin 3)
    (ok : admissible R A E f) : Fresh R (array z A E F f) := by
  classical
  intro d hd
  obtain ⟨g, hz, ha, hxy⟩ := esc A E _ (hd.union F.finite_toSet)
  let L (i : ↥A × ↥E) := i.1.val • g • i.2.val
  let b (i : ↥A × ↥E) : Color := (f i, 0)
  have hb : b.FactorsThrough L := by
    intro i j e
    have k := hxy _ i.1.property _ j.1.property _ i.2.property _ j.2.property
    simp [b, (ok i j).1 (k.1 e)]
  have hs : (insert (g⁻¹ • z) (range L)).Finite := (finite_range L).insert _
  let w := Function.extend L b (fun _ ↦ (2, 2))
  have hw (i) : w (L i) = b i := hb.extend_apply (fun _ ↦ (2, 2)) i
  have h0 : w (g⁻¹ • z) = (2, 2) := by
    refine Function.extend_apply' b _ _ ?_
    rintro ⟨i, hi⟩
    apply (ha _ i.1.property _ i.2.property).2
    change R (L i) _
    rw [hi]
    exact eqv.refl _
  refine ⟨hs.toFinset, w, ?_, ?_, fun c hc ↦ ⟨g, ?_, ?_⟩⟩
  · intro x hx y hy
    rcases hs.mem_toFinset.mp hx with rfl | ⟨i, rfl⟩
    · exact hz y (.inl hy)
    exact (ha _ i.1.property _ i.2.property).1 y (.inl hy)
  · intro x hx y hy hr hn hm
    rcases hs.mem_toFinset.mp hx with rfl | ⟨i, rfl⟩
    · exact (hn (by rw [h0])).elim
    rcases hs.mem_toFinset.mp hy with rfl | ⟨j, rfl⟩
    · exact (hm (by rw [h0])).elim
    rw [hw i] at hn ⊢
    rw [hw j] at hm ⊢
    exact (ok i j).2 ((hxy _ i.1.property _ j.1.property _ i.2.property _ j.2.property).2 hr) hn hm
  · exact (hc _ (hs.mem_toFinset.mpr (mem_insert _ _))).trans h0
  · intro a x
    refine ⟨fun h ↦ (ha _ a.property _ x.property).1 _ (.inr h) (eqv.refl _), ?_⟩
    exact (hc _ (hs.mem_toFinset.mpr (.inr (mem_range_self (a, x))))).trans (hw (a, x))

/-- A compatible colouring realising the escaping arrays. -/
public theorem fused_color [Countable G] [Countable X]
    {D : Set X} (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite) (esc : EscapeRel G R z) :
    ∃ c : X → Color, Rich G c D ∧ Distinguishes G R c ∧ Respects R c ∧ c z = (2, 0) ∧
      ∀ (A : Finset G) (E F : Finset X),
        ∃ g : G, c (g⁻¹ • z) = (2, 2) ∧ ∀ a ∈ A, ∀ x ∈ E, a • g • x ∉ F ∧
          c (a • g • x) = ((c (a • x)).1, 0) := by
  let I := Σ (A : Finset G) (E : Finset X), Finset X ×
    {f : ↥A × ↥E → Fin 3 // admissible R A E f}
  let P (i : I) := array z i.1 i.2.1 i.2.2.1 i.2.2.2.val
  obtain ⟨c, r, sep, hr, hz, hh⟩ := paint_rel hd trans eqv inv small fin P
    (fun i ↦ local_array eqv esc _ _ _ _ i.2.2.2.property) z
  refine ⟨c, r, sep, hr, hz, fun A E F ↦ ?_⟩
  let f (i : ↥A × ↥E) := (c (i.1.val • i.2.val)).1
  have hf : admissible R A E f :=
    fun i j ↦ ⟨fun h ↦ by simp [f, h], hr _ _⟩
  obtain ⟨g, hg, hk⟩ := hh ⟨A, E, F, f, hf⟩
  exact ⟨g, hg, fun a ha x hx ↦ hk ⟨a, ha⟩ ⟨x, hx⟩⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
