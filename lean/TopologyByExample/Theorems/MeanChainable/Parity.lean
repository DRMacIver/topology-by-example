/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Logic.Relation

/-!
# A parity obstruction for symmetric maps

An edge labelling on a graph is exact if it is the difference of a
vertex labelling. Work modulo two, so the orientation of an edge is
irrelevant. For a symmetric labelling of a product graph, exactness
around each small rectangle forces exactness on the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Relation

namespace TopologyByExample.MeanChainable

/-- Parities, with addition modulo two. -/
abbrev Bit := ZMod 2

theorem twice_zero (a : Bit) : a + a = 0 := by revert a; decide

theorem add_eq_zero_iff (a b : Bit) : a + b = 0 ↔ a = b := by revert a b; decide

variable {V : Type*} {R : V → V → Prop} {T : V → V → V → Bit}

/-- The sum along one pair of opposite sides equals that along the other pair. -/
def Rectangle (R : V → V → Prop) (T : V → V → V → Bit) : Prop :=
  ∀ x y a b, R x y → R a b → T x y a + T x y b = T a b x + T a b y

private theorem splice (a b c d : Bit) : a + b + (c + d) = a + c + (b + d) := by
  revert a b c d
  decide

private theorem transport {x y : V} (hr : Rectangle R T) (h : EqvGen R x y) :
    ∃ g : V → Bit, ∀ u v, R u v → g u + g v = T u v x + T u v y := by
  induction h with
  | rel a b hab => exact ⟨T a b, fun u v huv ↦ hr a b u v hab huv⟩
  | refl a => exact ⟨fun _ ↦ 0, fun _ _ _ ↦ by rw [twice_zero, twice_zero]⟩
  | symm a b _ ih =>
    obtain ⟨g, hg⟩ := ih
    exact ⟨g, fun u v huv ↦ (hg u v huv).trans (add_comm _ _)⟩
  | trans a b c _ _ ih ij =>
    obtain ⟨f, hf⟩ := ih
    obtain ⟨g, hg⟩ := ij
    refine ⟨fun u ↦ f u + g u, fun u v huv ↦ ?_⟩
    rw [splice, hf u v huv, hg u v huv, add_assoc, ← add_assoc (T u v b), twice_zero, zero_add]

private theorem along {x y : V} (h : EqvGen R x y) {f : V → Bit}
    (hf : ∀ u v, R u v → f u = f v) : f x = f y := by
  induction h with
  | rel a b hab => exact hf a b hab
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ij => exact ih.trans ij

private theorem basepoints (R : V → V → Prop) :
    ∃ b : V → V, (∀ x, EqvGen R (b x) x) ∧ ∀ x y, R x y → b x = b y := by
  let C (x : V) := {a | EqvGen R a x}
  have hC (x : V) : (C x).Nonempty := ⟨x, EqvGen.refl x⟩
  refine ⟨fun x ↦ (hC x).some, fun x ↦ (hC x).some_mem, fun x y h ↦ ?_⟩
  have he : C x = C y :=
    Set.ext fun a ↦ ⟨fun h' ↦ EqvGen.trans _ _ _ h' (.rel x y h),
      fun h' ↦ EqvGen.trans _ _ _ h' (.symm x y (.rel x y h))⟩
  have hc : ∀ s t : Set V, s = t → ∀ hs : s.Nonempty, ∀ ht : t.Nonempty, hs.some = ht.some := by
    rintro s _ rfl _ _
    rfl
  exact hc _ _ he (hC x) (hC y)

private theorem parity_aux (a b c d e f g h : Bit) (h₁ : a + b + c = d + e + f)
    (h₂ : e + g = c + h) : a + d + (b + g) = f + h := by
  revert a b c d e f g h
  decide

/-- Integrate the differences between a fixed row and a variable row in
each graph component. The resulting potential records the diagonal edges. -/
theorem Rectangle.potential (hr : Rectangle R T) :
    ∃ φ : V → Bit, ∀ x y, R x y → φ x + φ y = T x y x + T x y y := by
  obtain ⟨b, hb, hconst⟩ := basepoints R
  choose g hg using fun x ↦ transport hr (hb x)
  refine ⟨fun x ↦ g x (b x) + g x x, fun x y h ↦ ?_⟩
  have he := hconst x y h
  have hd : ∀ u v, R u v → g x u + g y u + T x y u = g x v + g y v + T x y v := by
    intro u v huv
    rw [← add_eq_zero_iff, splice, splice (g x u), hg x u v huv, hg y u v huv,
      hr x y u v h huv, he, splice (T u v (b y)), twice_zero, zero_add, twice_zero]
  have ha := along (hb x) (f := fun u ↦ g x u + g y u + T x y u) hd
  change g x (b x) + g x x + (g y (b y) + g y y) = _
  rw [he] at ha ⊢
  exact parity_aux _ _ _ _ _ _ _ _ ha (hg y x y h)

end TopologyByExample.MeanChainable
