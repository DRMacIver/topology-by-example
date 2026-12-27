/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Layers

/-!
# Pinning an endpoint or a rectangle in the high-edge construction

A request concerns one prescribed port on either side, or a product
cylinder with unbounded height. Each rectangle request has a color and
a copy number. Endpoint requests may already have been met in earlier
steps, in which case any fresh edge of sufficient height will do.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

/-- Product cylinders of unbounded height. -/
abbrev Box := {p : Prefix × Prefix // High (cyl p.1) (cyl p.2)}

/-- Left and right requests, and the repeated two-color rectangle requests. -/
abbrev Request (D E : Set X) := (↥D ⊕ ↥E) ⊕ (Bool × ℕ × Box)

variable {D E A B : Set X}

/-- The color at an appointment. -/
def color : Request D E → Bool
  | .inl _ => false
  | .inr (c, _, _) => c

/-- The promise made by the choice of an edge, given the used ports on each side. -/
def Fulfils (A B : Set X) (p : X × X) : Request D E → Prop
  | .inl (.inl x) => x.val ∉ A → p.1 = x.val
  | .inl (.inr y) => y.val ∉ B → p.2 = y.val
  | .inr (_, _, b) => p ∈ cyl b.val.1 ×ˢ cyl b.val.2

theorem schedule_exists (hd : Dense D) (E : Set X) [Countable ↥D] [Countable ↥E] :
    ∃ f : ℕ → Request D E, Surjective f := by
  obtain ⟨x, hx⟩ := hd.nonempty
  have : Nonempty (Request D E) := ⟨.inl (.inl ⟨x, hx⟩)⟩
  exact exists_surjective_nat _

theorem free_right (he : Dense E) (x : X) (n : ℕ) : ∃ y ∈ E, n ≤ height (x, y) :=
  he.exists_mem_open
    ((isOpen_discrete (Ici n)).preimage
      (continuous_height.comp (continuous_const.prodMk continuous_id)))
    ⟨fun _ ↦ n, Nat.le_add_left _ _⟩

theorem free_left (hd : Dense D) (y : X) (n : ℕ) : ∃ x ∈ D, n ≤ height (x, y) :=
  hd.exists_mem_open
    ((isOpen_discrete (Ici n)).preimage
      (continuous_height.comp (continuous_id.prodMk continuous_const)))
    ⟨fun _ ↦ n, Nat.le_add_right _ _⟩

theorem exists_edge (hd : Dense D) (he : Dense E) (ha : A.Finite) (hb : B.Finite)
    (n : ℕ) (r : Request D E) :
    ∃ p ∈ (D \ A) ×ˢ (E \ B), n ≤ height p ∧ Fulfils A B p r := by
  have hl := dense_erase hd ha
  have hr := dense_erase he hb
  have hh : ∃ p ∈ (D \ A) ×ˢ (E \ B), n ≤ height p := by
    obtain ⟨x, hx⟩ := hl.nonempty
    obtain ⟨y, hy, hn⟩ := free_right hr x n
    exact ⟨(x, y), ⟨hx, hy⟩, hn⟩
  rcases r with (x | y) | ⟨_, _, b⟩
  · by_cases h : x.val ∈ A
    · obtain ⟨p, hp, hn⟩ := hh
      exact ⟨p, hp, hn, fun h' ↦ (h' h).elim⟩
    obtain ⟨y, hy, hn⟩ := free_right hr x.val n
    exact ⟨(x.val, y), ⟨⟨x.property, h⟩, hy⟩, hn, fun _ ↦ rfl⟩
  · by_cases h : y.val ∈ B
    · obtain ⟨p, hp, hn⟩ := hh
      exact ⟨p, hp, hn, fun h' ↦ (h' h).elim⟩
    obtain ⟨x, hx, hn⟩ := free_left hl y.val n
    exact ⟨(x, y.val), ⟨hx, y.property, h⟩, hn, fun _ ↦ rfl⟩
  · obtain ⟨p, hp, hm, hn⟩ := b.property.hit hl hr (cyl_open _) (cyl_open _) n
    exact ⟨p, hp, hn, hm⟩

end Layers

end TopologyByExample.ConnectedCuts
