/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCochain
import Mathlib.Tactic

/-!
# Cochains on lists of vertices

A cochain can act in all degrees at once. Recursive deletion computes its
coboundary in characteristic two. Commuting the coboundary with multiplication
at the first vertex represents a cut. The prism between two vertex maps is
also computed by recursion on the list.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

namespace Lists

variable {X Y : Type}

/-- Cochains in all degrees. -/
abbrev Co (X : Type) := List X → Bit

/-- Deletion of one vertex in all possible ways. -/
def d (a : Co X) : Co X
  | [] => 0
  | x :: w => a w + d (fun l ↦ a (x :: l)) w

/-- Pull back by a vertex map. -/
def pre (f : X → Y) (a : Co Y) : Co X := fun l ↦ a (l.map f)

/-- Addition commutes with deletion. -/
theorem d_add (a b : Co X) : d (a + b) = d a + d b := by
  funext l
  induction l generalizing a b with
  | nil => simp [d]
  | cons x l ih =>
    erw [d, ih (fun w ↦ a (x :: w)) (fun w ↦ b (x :: w))]
    simp only [Pi.add_apply, d]
    grind only

/-- Double deletion cancels. -/
theorem dd (a : Co X) : d (d a) = 0 := by
  funext l
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    have e : (fun w ↦ d a (x :: w)) = a + d (fun w ↦ a (x :: w)) := by
      funext w
      rw [d]
      rfl
    rw [d, e, d_add, Pi.add_apply, ih]
    exact (show ∀ t : Bit, t + (t + 0) = 0 by decide) _

/-- Pullback commutes with deletion. -/
theorem d_pre (f : X → Y) (a : Co Y) : d (pre f a) = pre f (d a) := by
  funext l
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    rw [d]
    change a (l.map f) + d (pre f (fun w ↦ a (f x :: w))) l = d a (f x :: l.map f)
    rw [ih, d]
    rfl

/-- Multiplication by the value of q at the first vertex. -/
def times (q : X → Bit) (a : Co X) : Co X
  | [] => 0
  | x :: l => q x * a (x :: l)

/-- Cup product with the coboundary of the bit q. -/
def cut (q : X → Bit) (a : Co X) : Co X := d (times q a) + times q (d a)

/-- A cut commutes with the coboundary. -/
theorem d_cut (q : X → Bit) (a : Co X) : d (cut q a) = cut q (d a) := by
  unfold cut
  rw [d_add, dd, dd, zero_add]
  have e : times q 0 = 0 := by
    funext w
    cases w <;> simp [times]
  rw [e, add_zero]

/-- A cut respects pullback. -/
theorem pre_cut (f : X → Y) (q : Y → Bit) (a : Co Y) :
    pre f (cut q a) = cut (q ∘ f) (pre f a) := by
  have e : ∀ b : Co Y, pre f (times q b) = times (q ∘ f) (pre f b) := by
    intro b
    funext w
    cases w <;> simp [pre, times]
  unfold cut
  change pre f (d (times q a)) + pre f (times q (d a)) = _
  rw [← d_pre, d_pre f a, e, e]

/-- A cut respects addition. -/
theorem cut_add (q : X → Bit) (a b : Co X) : cut q (a + b) = cut q a + cut q b := by
  have e : ∀ u v : Co X, times q (u + v) = times q u + times q v := by
    intro u v
    funext w
    cases w <;> simp [times, mul_add]
  unfold cut
  rw [e, d_add, d_add, e]
  abel

/-- All vertices of a list belong to a patch. -/
def In (U : Set X) (l : List X) : Prop := ∀ x ∈ l, x ∈ U

/-- Sublist condition for the head and tail. -/
theorem in_cons {U : Set X} {x : X} {l : List X} :
    In U (x :: l) ↔ x ∈ U ∧ In U l := by
  simp [In]

/-- A cochain vanishes on a patch. -/
def ZeroOn (a : Co X) (U : Set X) : Prop := ∀ l, In U l → a l = 0

/-- Local vanishing is preserved by coboundaries. -/
theorem ZeroOn.d {a : Co X} {U : Set X} (ha : ZeroOn a U) : ZeroOn (Lists.d a) U := by
  intro l hl
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    obtain ⟨hx, hl⟩ := in_cons.mp hl
    rw [Lists.d, ha l hl, zero_add]
    exact ih (fun w hw ↦ ha _ (in_cons.mpr ⟨hx, hw⟩)) hl

/-- Local vanishing is preserved by cuts. -/
theorem ZeroOn.cut {a : Co X} {U : Set X} (ha : ZeroOn a U) (q : X → Bit) :
    ZeroOn (Lists.cut q a) U := by
  have h : ZeroOn (times q a) U := by
    rintro (_ | ⟨x, l⟩) hl
    · rfl
    · rw [times, ha _ hl, mul_zero]
  intro l hl
  rw [Lists.cut, Pi.add_apply, h.d _ hl, zero_add]
  cases l with
  | nil => rfl
  | cons x l => rw [times, ha.d _ hl, mul_zero]

private theorem d_scale (r : Bit) (a : Co X) (w : List X) :
    d (fun l ↦ r * a l) w = r * d a w := by
  induction w generalizing a with
  | nil => simp [d]
  | cons x w ih => rw [d, d, mul_add, ih (fun l ↦ a (x :: l))]

/-- A cut is supported where its bit changes. -/
theorem cut_const {q : X → Bit} {a : Co X} (ha : a [] = 0) {U : Set X} {r : Bit}
    (hq : ∀ x ∈ U, q x = r) : ZeroOn (cut q a) U := by
  intro l hl
  cases l with
  | nil => simp [cut, d, times]
  | cons x l =>
    have hx := hq _ (in_cons.mp hl).1
    have ht : times q a l = r * a l := by
      cases l with
      | nil => simp [times, ha]
      | cons y l => rw [times, hq _ (in_cons.mp (in_cons.mp hl).2).1]
    rw [cut, Pi.add_apply, d, ht, times, d]
    simp only [times]
    rw [d_scale (q x) (fun l ↦ a (x :: l)), hx]
    grind only

/-- Evaluate a cochain on the prism between two vertex maps. -/
def prism (f g : X → Y) (a : Co Y) : Co X
  | [] => 0
  | x :: l => a (f x :: g x :: l.map g) + prism f g (fun w ↦ a (f x :: w)) l

/-- Prisms are additive. -/
theorem prism_add (f g : X → Y) (a b : Co Y) : prism f g (a + b) = prism f g a + prism f g b := by
  funext l
  induction l generalizing a b with
  | nil => simp [prism]
  | cons x l ih =>
    erw [prism, ih (fun w ↦ a (f x :: w)) (fun w ↦ b (f x :: w))]
    simp only [Pi.add_apply, prism]
    grind only

/-- The prism identity. -/
theorem prism_identity (f g : X → Y) (a : Co Y) (l : List X) :
    d (prism f g a) l + prism f g (d a) l = pre f a l + pre g a l := by
  induction l generalizing a with
  | nil => simp only [d, prism, pre, List.map_nil]; grind only
  | cons x l ih =>
    let b : Co Y := fun w ↦ a (f x :: w)
    let c : Co Y := fun w ↦ a (f x :: g x :: w)
    have e : (fun w ↦ prism f g a (x :: w)) = pre g c + prism f g b := by
      funext w
      rw [prism]
      rfl
    have he : (fun w ↦ d a (f x :: w)) = a + d b := by
      funext w
      rw [d]
      rfl
    rw [d, e, d_add, d_pre, prism, he, prism_add, d, d]
    have h := ih b
    simp only [Pi.add_apply, pre, List.map_cons, b, c] at h ⊢
    grind only

/-- Prisms only use the vertices of the two images. -/
theorem prism_zero {f g : X → Y} {a : Co Y} {V : Set Y} (ha : ZeroOn a V) (l : List X)
    (hf : ∀ x ∈ l, f x ∈ V) (hg : ∀ x ∈ l, g x ∈ V) : prism f g a l = 0 := by
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    have h₁ := hf x List.mem_cons_self
    have h₂ := hg x List.mem_cons_self
    rw [prism, ha _ (in_cons.mpr ⟨h₁, in_cons.mpr ⟨h₂, ?_⟩⟩), zero_add]
    · exact ih (fun w hw ↦ ha _ (in_cons.mpr ⟨h₁, hw⟩))
        (fun y hy ↦ hf _ (List.mem_cons_of_mem _ hy)) (fun y hy ↦ hg _ (List.mem_cons_of_mem _ hy))
    · intro y hy
      obtain ⟨z, hz, rfl⟩ := List.mem_map.mp hy
      exact hg _ (List.mem_cons_of_mem _ hz)

end Lists
end TopologyByExample.OpenProblems.Resolved.Gap
