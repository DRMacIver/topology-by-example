/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeedDiagonal.History
public import TopologyByExample.Theorems.SeedDiagonal.Codes

/-!
# Monotone admissibility and small reservations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open BernsteinRecursion Cardinal

variable {G : Type} [AddCommGroup G]

/-- Every point in a new coset must respect all the admissibility
conditions so far and avoid every previous reservation. -/
def Allowed (A : Index → Set G) (a : Index) (B : AddSubgroup G) (V : Set G) (x : G) : Prop :=
  x ∉ B ∧ ∀ b ∈ B, x + b ∉ V ∧ ∀ j ≤ a, x + b ∈ A j

/-- Other tasks can still choose a generator after fewer than continuum
many values have been reserved. -/
def Tolerant (A : Index → Set G) (R : Index → AddSubgroup G → Set G) : Prop :=
  ∀ a r (B : AddSubgroup G) (V : Set G), #B < 𝔠 → #V < 𝔠 → ∃ x ∈ R r B, Allowed A a B V x

/-- A generator and a possible reservation meet the requirements of a stage. -/
structure Step (A : Index → Set G) (R : Index → AddSubgroup G → Set G)
    (a : Index) (t : Job) (B : AddSubgroup G) (V : Set G) (f : G → G) (z : Entry G) :
    Prop where
  /-- A new generator is admissible. -/
  move : z.1 = 0 ∨ Allowed A a B V z.1
  /-- A reservation is outside both the old group and the new coset. -/
  avoid : ∀ y, z.2 = some y → y ∉ B ∧ y + z.1 ∉ B
  /-- External tasks receive a fresh generator. -/
  serve : ∀ r, t = Sum.inl r → z.1 ∉ B ∧ z.1 ∈ R r B
  /-- The diagonal step either achieves the small-set alternative or
  prevents the tested code from giving a self-map. -/
  test : ∀ j k, t = Sum.inr (j, k) →
    (∀ x, Allowed A a B V x → f x ∈ B ∨ f x + x ∈ B) ∨ z.2 = some (f z.1)

variable {A : Index → Set G} {R : Index → AddSubgroup G → Set G}

theorem step_exists (h : Tolerant A R) (a : Index) (t : Job) (B : AddSubgroup G)
    (V : Set G) (f : G → G) (hb : #B < 𝔠) (hv : #V < 𝔠) :
    ∃ z, Step A R a t B V f z := by
  rcases t with r | ⟨j, k⟩
  · obtain ⟨x, hx, hx'⟩ := h a r B V hb hv
    refine ⟨(x, none), .inr hx', ?_, ?_, ?_⟩
    · intro _ he
      cases he
    · rintro _ ⟨⟩
      exact ⟨hx'.1, hx⟩
    · intro _ _ he
      cases he
  · by_cases he : ∀ x, Allowed A a B V x → f x ∈ B ∨ f x + x ∈ B
    · refine ⟨(0, none), .inl rfl, ?_, ?_, fun _ _ _ ↦ .inl he⟩ <;> intro _ hy <;> cases hy
    · push Not at he
      obtain ⟨x, hx, hn, hg⟩ := he
      refine ⟨(x, some (f x)), .inr hx, ?_, (by intro _ hy; cases hy), fun _ _ _ ↦ .inr rfl⟩
      rintro y hy
      have : f x = y := Option.some.inj hy
      subst y
      exact ⟨hn, hg⟩

end TopologyByExample.SeedDiagonal
