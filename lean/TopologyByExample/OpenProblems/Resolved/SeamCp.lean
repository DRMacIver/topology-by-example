/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.Tactic.Ring

/-!
# Splitting continuous functions on two copies glued along a fibre

In the union of a horizontal copy of the base with the graph of a continuous map,
subtract the horizontal restriction from the graph restriction. This difference
vanishes on the common fibre. When it descends to the target, one extra scalar
recovers an arbitrary continuous function there. The descent only needs a
set-theoretic section to read each value continuously in the pointwise topology.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Seam

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The union of the horizontal copy at level `p` and the graph of `q`. -/
abbrev Double (q : X → Y) (p : Y) := {z : X × Y // z.2 = p ∨ z.2 = q z.1}

private abbrev Fn (Z : Type) [TopologicalSpace Z] := {f : Z → ℝ // Continuous f}

private theorem eval_cont {Z : Type} [TopologicalSpace Z] (z : Z) :
    Continuous (fun f : Fn Z ↦ f.val z) :=
  (continuous_apply z).comp continuous_subtypeVal

/-- A continuous descent of every function vanishing on the seam yields a linear
homeomorphism after adjoining a point for the value on the seam. -/
theorem equivalent (q : X → Y) (p : Y) (cq : Continuous q) (sq : Function.Surjective q)
    (lift : ∀ f : X → ℝ, Continuous f → (∀ x, q x = p → f x = 0) →
      ∃ g : Y → ℝ, Continuous g ∧ ∀ x, g (q x) = f x) :
    AreLEquivalent (Double q p ⊕ Unit) (X ⊕ Y) := by
  choose r hr using fun y ↦ sq y
  let base (x : X) : Double q p := ⟨(x, p), Or.inl rfl⟩
  let top (x : X) : Double q p := ⟨(x, q x), Or.inr rfl⟩
  have cb : Continuous base := (continuous_id.prodMk continuous_const).subtype_mk _
  have ct : Continuous top := (continuous_id.prodMk cq).subtype_mk _
  let D (u : Fn (Double q p ⊕ Unit)) (x : X) :=
    u.val (.inl (top x)) - u.val (.inl (base x))
  have Dz (u : Fn (Double q p ⊕ Unit)) (x : X) (hx : q x = p) : D u x = 0 := by
    have eq : top x = base x := Subtype.ext (Prod.ext rfl hx)
    unfold D
    rw [eq, sub_self]
  have desc (u : Fn (Double q p ⊕ Unit)) :
      Continuous (D u ∘ r) ∧ ∀ x, D u (r (q x)) = D u x := by
    have cd : Continuous (D u) := (u.prop.comp (continuous_inl.comp ct)).sub
      (u.prop.comp (continuous_inl.comp cb))
    obtain ⟨g, cg, hg⟩ := lift (D u) cd (Dz u)
    have eq : D u ∘ r = g := funext fun y ↦ by
      change D u (r y) = g y
      rw [← hg, hr]
    exact ⟨eq.symm ▸ cg, fun x ↦ (congrFun eq (q x)).trans (hg x)⟩
  let F : Fn (Double q p ⊕ Unit) → Fn (X ⊕ Y) := fun u ↦
    ⟨Sum.elim (fun x ↦ u.val (.inl (base x))) (fun y ↦ D u (r y) + u.val (.inr ())),
      (u.prop.comp (continuous_inl.comp cb)).sumElim ((desc u).1.add continuous_const)⟩
  let G : Fn (X ⊕ Y) → Fn (Double q p ⊕ Unit) := fun v ↦
    ⟨Sum.elim (fun z : Double q p ↦ v.val (.inl z.val.1) + v.val (.inr z.val.2) - v.val (.inr p))
      (fun _ ↦ v.val (.inr p)),
      (((v.prop.comp (continuous_inl.comp (continuous_fst.comp continuous_subtypeVal))).add
        (v.prop.comp (continuous_inr.comp (continuous_snd.comp continuous_subtypeVal)))).sub
          continuous_const).sumElim continuous_const⟩
  have left (u : Fn (Double q p ⊕ Unit)) : G (F u) = u := by
    have hp : (F u).val (.inr p) = u.val (.inr ()) := by
      change D u (r p) + u.val (.inr ()) = _
      rw [Dz u _ (hr p), zero_add]
    apply Subtype.ext
    funext z
    rcases z with ⟨⟨x, y⟩, hy⟩ | ⟨⟩
    · change y = p ∨ y = q x at hy
      rcases hy with hy | hy
      · subst y
        change u.val (.inl (base x)) + (F u).val (.inr p) - (F u).val (.inr p) = _
        rw [add_sub_cancel_right]
      · subst y
        change u.val (.inl (base x)) + (D u (r (q x)) + u.val (.inr ())) -
          (F u).val (.inr p) = u.val (.inl (top x))
        rw [hp, (desc u).2 x]
        unfold D
        ring
    · exact hp
  have right (v : Fn (X ⊕ Y)) : F (G v) = v := by
    apply Subtype.ext
    funext z
    rcases z with x | y
    · change v.val (.inl x) + v.val (.inr p) - v.val (.inr p) = _
      exact add_sub_cancel_right _ _
    · change (v.val (.inl (r y)) + v.val (.inr (q (r y))) - v.val (.inr p)) -
        (v.val (.inl (r y)) + v.val (.inr p) - v.val (.inr p)) + v.val (.inr p) = v.val (.inr y)
      rw [hr y]
      ring
  have cf : Continuous F := by
    suffices h : Continuous (fun u ↦ (F u).val) from h.subtype_mk _
    have ev := eval_cont (Z := Double q p ⊕ Unit)
    apply continuous_pi
    rintro (x | y)
    · exact ev (.inl (base x))
    · exact ((ev (.inl (top (r y)))).sub (ev (.inl (base (r y))))).add
        (ev (.inr ()))
  have cg : Continuous G := by
    suffices h : Continuous (fun v ↦ (G v).val) from h.subtype_mk _
    have ev := eval_cont (Z := X ⊕ Y)
    apply continuous_pi
    rintro (z | ⟨⟩)
    · exact ((ev (.inl z.val.1)).add (ev (.inr z.val.2))).sub (ev (.inr p))
    · exact ev (.inr p)
  refine ⟨⟨⟨F, G, left, right⟩, cf, cg⟩, ?_, ?_⟩
  · rintro u v (x | y)
    · rfl
    · change (u.val (.inl (top (r y))) + v.val (.inl (top (r y)))) -
        (u.val (.inl (base (r y))) + v.val (.inl (base (r y)))) +
        (u.val (.inr ()) + v.val (.inr ())) =
        (D u (r y) + u.val (.inr ())) + (D v (r y) + v.val (.inr ()))
      dsimp only [D]
      ring
  · rintro c u (x | y)
    · rfl
    · change c * u.val (.inl (top (r y))) - c * u.val (.inl (base (r y))) +
        c * u.val (.inr ()) = c * (D u (r y) + u.val (.inr ()))
      dsimp only [D]
      ring

end TopologyByExample.OpenProblems.Solutions.Seam
