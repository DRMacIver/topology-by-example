/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Parity
public import Mathlib.Data.Set.NAry

/-!
# Exactness on the diagonal

A symmetric idempotent map turns exactness on each rectangular image
into a potential on the whole graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MeanChainable

variable {V : Type*}

/-- An edge function is exact on a set when the sum of the two endpoint
labels gives its value on each pair in the set. -/
def ExactOn (E : V → V → Bit) (S : Set V) : Prop :=
  ∃ g : V → Bit, ∀ x ∈ S, ∀ y ∈ S, E x y = g x + g y

theorem ExactOn.rectangle {E : V → V → Bit} {S : Set V} (h : ExactOn E S) {a b c d : V}
    (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S) :
    E a b + E c d = E a c + E b d := by
  obtain ⟨g, hg⟩ := h
  rw [hg a ha b hb, hg c hc d hd, hg a ha c hc, hg b hb d hd, add_add_add_comm]

theorem ExactOn.triangle {E : V → V → Bit} {S : Set V} (h : ExactOn E S) {a b c : V}
    (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) : E a c = E a b + E b c := by
  obtain ⟨g, hg⟩ := h
  rw [hg a ha c hc, hg a ha b hb, hg b hb c hc, add_assoc, ← add_assoc (g b), twice_zero,
    zero_add]

/-- The diagonal of a symmetric map cannot detect a nonzero parity around a loop. -/
theorem diagonal_potential {R : V → V → Prop} {E : V → V → Bit} {M : V → V → V}
    (hs : ∀ x y, M x y = M y x) (hd : ∀ x, M x x = x)
    (h : ∀ x y s t, R x y → R s t → ExactOn E (image2 M {x, y} {s, t})) :
    ∃ φ : V → Bit, ∀ x y, R x y → E x y = φ x + φ y := by
  let T (x y z : V) := E (M x z) (M y z)
  have hr : Rectangle R T := by
    intro x y s t hxy hst
    have he := h x y s t hxy hst
    unfold T
    rw [hs s x, hs t x, hs s y, hs t y]
    exact he.rectangle (mem_image2_of_mem (by simp) (by simp))
      (mem_image2_of_mem (by simp) (by simp)) (mem_image2_of_mem (by simp) (by simp))
      (mem_image2_of_mem (by simp) (by simp))
  obtain ⟨φ, hφ⟩ := hr.potential
  refine ⟨φ, fun x y hxy ↦ ?_⟩
  have he := h x y x y hxy hxy
  have ht := he.triangle
    (show M x x ∈ _ from mem_image2_of_mem (by simp) (by simp))
    (show M x y ∈ _ from mem_image2_of_mem (by simp) (by simp))
    (show M y y ∈ _ from mem_image2_of_mem (by simp) (by simp))
  rw [hφ x y hxy]
  unfold T
  rw [hs y x, hd, hd]
  rwa [hd, hd] at ht

/-- A crossing count modulo two for two cuts on a point set. -/
def crossing (e f : V → Bit) (x y : V) := (e x + e y) * f x

theorem exactOn_crossing {e f : V → Bit} {S : Set V}
    (h : (∀ x ∈ S, ∀ y ∈ S, e x = e y) ∨ (∀ x ∈ S, ∀ y ∈ S, f x = f y)) :
    ExactOn (crossing e f) S := by
  rcases h with h | h
  · exact ⟨fun _ ↦ 0, fun x hx y hy ↦ by simp [crossing, h x hx y hy, twice_zero]⟩
  · refine ⟨fun x ↦ e x * f x, fun x hx y hy ↦ ?_⟩
    simp only [crossing, h x hx y hy, add_mul]

end TopologyByExample.MeanChainable
