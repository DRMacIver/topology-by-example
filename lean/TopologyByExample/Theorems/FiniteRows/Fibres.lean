/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore

/-!
# Local tests when a point is replaced by a fibre

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Develop

/-- The fibre condition for a surjection. Openness is checked inside
each fibre and by requiring all fibres over a punctured neighbourhood
of the label of each included point. -/
structure Fibres {X I : Type*} [TopologicalSpace X] [TopologicalSpace I] (p : X → I) : Prop where
  /-- All labels are occupied. -/
  onto : Surjective p
  /-- A set is open precisely when both kinds of local tests hold. -/
  test : ∀ U : Set X, IsOpen U ↔
    (∀ i, IsOpen ((Subtype.val : (p ⁻¹' {i}) → X) ⁻¹' U)) ∧
    ∀ x ∈ U, IsOpen (insert (p x) (p '' Uᶜ)ᶜ)

namespace Fibres

variable {X I : Type*} {p : X → I}

/-- A decreasing system of sets, each containing its centre. -/
structure Balls {Z : Type*} (B : ℕ → Z → Set Z) : Prop where
  /-- Reflexivity. -/
  self : ∀ n z, z ∈ B n z
  /-- Later sets are smaller. -/
  anti : ∀ z, Antitone fun n ↦ B n z

/-- The local tests of a system of balls. -/
def Pass {Z : Type*} (B : ℕ → Z → Set Z) (U : Set Z) :=
  ∀ z ∈ U, ∃ n, B n z ⊆ U

/-- Lift the ball at the label, omitting the other points of the
central fibre. -/
def across (p : X → I) (B : ℕ → I → Set I) (n : ℕ) (x : X) : Set X :=
  insert x (p ⁻¹' (B n (p x) \ {p x}))

/-- Use the ball within the central fibre. -/
def inside (p : X → I) (C : ∀ i, ℕ → (p ⁻¹' {i}) → Set (p ⁻¹' {i}))
    (n : ℕ) (x : X) : Set X :=
  Subtype.val '' C (p x) n ⟨x, rfl⟩

variable {B : ℕ → I → Set I} {C : ∀ i, ℕ → (p ⁻¹' {i}) → Set (p ⁻¹' {i})}

theorem across_balls (p : X → I) (h : Balls B) : Balls (across p B) :=
  ⟨fun _ _ ↦ .inl rfl, fun _ _ _ he ↦ insert_subset_insert
    (preimage_mono (sdiff_subset_sdiff_left (h.anti _ he)))⟩

theorem inside_balls (h : ∀ i, Balls (C i)) : Balls (inside p C) :=
  ⟨fun n x ↦ ⟨⟨x, rfl⟩, (h _).self n _, rfl⟩,
    fun _ _ _ he ↦ image_mono ((h _).anti _ he)⟩

theorem inside_label {x y : X} {n : ℕ} (hy : y ∈ inside p C n x) : p y = p x := by
  obtain ⟨z, _, rfl⟩ := hy
  exact z.property

theorem inside_mem (C : ∀ i, ℕ → (p ⁻¹' {i}) → Set (p ⁻¹' {i})) (n : ℕ) {i : I}
    (x y : p ⁻¹' {i}) : y.val ∈ inside p C n x.val ↔ y ∈ C i n x := by
  rcases x with ⟨x, hx⟩
  obtain rfl : p x = i := hx
  exact Subtype.val_injective.mem_set_image

/-- Combining two decreasing systems by pointwise union imposes
both tests simultaneously. -/
theorem pass_union {A D : ℕ → X → Set X} (ha : Balls A) (hd : Balls D) (U : Set X) :
    Pass (fun n x ↦ A n x ∪ D n x) U ↔ Pass A U ∧ Pass D U := by
  constructor
  · intro h
    exact ⟨fun x hx ↦ (h x hx).imp fun _ hs ↦ subset_union_left.trans hs,
      fun x hx ↦ (h x hx).imp fun _ hs ↦ subset_union_right.trans hs⟩
  rintro ⟨h, k⟩ x hx
  obtain ⟨m, hm⟩ := h x hx
  obtain ⟨n, hn⟩ := k x hx
  exact ⟨max m n, union_subset ((ha.anti x (le_max_left _ _)).trans hm)
    ((hd.anti x (le_max_right _ _)).trans hn)⟩

variable [TopologicalSpace X] [TopologicalSpace I]

omit [TopologicalSpace X] in
/-- The horizontal tests lift because a full fibre has a point at
which to apply the given condition. -/
theorem pass_across (hp : Surjective p) (hb : ∀ U, IsOpen U ↔ Pass B U) (U : Set X) :
    Pass (across p B) U ↔ ∀ x ∈ U, IsOpen (insert (p x) (p '' Uᶜ)ᶜ) := by
  constructor
  · intro h x hx
    apply (hb _).mpr
    intro i hi
    obtain ⟨z, hz, he⟩ : ∃ z ∈ U, p z = i := by
      rcases hi with he | hm
      · exact ⟨x, hx, he.symm⟩
      obtain ⟨z, hz⟩ := hp i
      exact ⟨z, by_contra fun hn ↦ hm ⟨z, hn, hz⟩, hz⟩
    obtain ⟨n, hn⟩ := h z hz
    refine ⟨n, fun j hj ↦ ?_⟩
    by_cases he' : j = i
    · exact he'.symm ▸ hi
    right
    rintro ⟨w, hw, rfl⟩
    exact hw (hn (.inr ⟨he.symm ▸ hj, fun h ↦ he' ((show p w = p z from h).trans he)⟩))
  intro h x hx
  obtain ⟨n, hn⟩ := (hb _).mp (h x hx) (p x) (.inl rfl)
  refine ⟨n, ?_⟩
  rintro y (rfl | ⟨hy, he⟩)
  · exact hx
  exact by_contra fun hh ↦ (hn hy).resolve_left he (mem_image_of_mem _ hh)

omit [TopologicalSpace I] in
/-- The vertical tests exactly test relative openness. -/
theorem pass_inside (hc : ∀ i U, IsOpen U ↔ Pass (C i) U) (U : Set X) :
    Pass (inside p C) U ↔ ∀ i, IsOpen ((Subtype.val : (p ⁻¹' {i}) → X) ⁻¹' U) := by
  constructor
  · intro h i
    apply (hc i _).mpr
    intro z hz
    obtain ⟨n, hn⟩ := h z.val hz
    exact ⟨n, fun w hw ↦ hn ((inside_mem C n z w).mpr hw)⟩
  intro h x hx
  obtain ⟨n, hn⟩ := (hc (p x) _).mp (h _) ⟨x, rfl⟩ hx
  exact ⟨n, image_subset_iff.mpr hn⟩

end Fibres

end TopologyByExample.FiniteRows
