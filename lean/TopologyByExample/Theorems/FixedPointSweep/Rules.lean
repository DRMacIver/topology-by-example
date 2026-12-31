/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
public import Mathlib.LinearAlgebra.Prod
public import Mathlib.Data.Fintype.Pi

/-!
# Maps given by finitely many affine formulas

A map can choose between a fixed finite list of affine formulas,
with no restriction on the sets where each formula is used. Such
choices are stable under composition and taking products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Sweep

variable {X Y Z : Type*} [AddCommGroup X] [Module ℝ X]
  [AddCommGroup Y] [Module ℝ Y] [AddCommGroup Z] [Module ℝ Z]
  {S U : Set X} {T : Set Y} {f : X → Y} {g : X → Z}

/-- On the specified set the values come from a finite family of affine maps. -/
def Rules (S : Set X) (f : X → Y) : Prop :=
  ∃ F : Set ((X →ₗ[ℝ] Y) × Y), F.Finite ∧
    ∀ x ∈ S, ∃ a ∈ F, f x = a.1 x + a.2

namespace Rules

theorem mono (hf : Rules S f) (hs : U ⊆ S) : Rules U f := by
  obtain ⟨F, h, hr⟩ := hf
  exact ⟨F, h, fun x hx ↦ hr x (hs hx)⟩

theorem restrict (hf : Rules univ f) (S : Set X) : Rules S f := hf.mono (subset_univ _)

theorem congr (hf : Rules S f) {g : X → Y} (h : EqOn g f S) : Rules S g := by
  obtain ⟨F, hF, hr⟩ := hf
  refine ⟨F, hF, fun x hx ↦ ?_⟩
  rw [h hx]
  exact hr x hx

theorem affine (S : Set X) (A : X →ₗ[ℝ] Y) (b : Y) : Rules S (fun x ↦ A x + b) :=
  ⟨_, finite_singleton (A, b), fun _ _ ↦ ⟨_, mem_singleton _, rfl⟩⟩

theorem linear (S : Set X) (A : X →ₗ[ℝ] Y) : Rules S A := by
  simpa using affine S A 0

theorem const (S : Set X) (b : Y) : Rules S (fun _ ↦ b) := by
  simpa using affine S (0 : X →ₗ[ℝ] Y) b

theorem identity (S : Set X) : Rules S (fun x ↦ x) := linear S LinearMap.id

theorem comp {h : Y → Z} (hh : Rules T h) (hf : Rules S f) (hs : MapsTo f S T) :
    Rules S (fun x ↦ h (f x)) := by
  obtain ⟨F, hF, hr⟩ := hf
  obtain ⟨G, hG, ht⟩ := hh
  let c (a : (X →ₗ[ℝ] Y) × Y) (b : (Y →ₗ[ℝ] Z) × Z) :=
    (b.1.comp a.1, b.1 a.2 + b.2)
  refine ⟨_, hF.biUnion (fun a _ ↦ hG.image (c a)), ?_⟩
  intro x hx
  obtain ⟨a, ha, e⟩ := hr x hx
  obtain ⟨b, hb, e'⟩ := ht _ (hs hx)
  refine ⟨c a b, mem_iUnion₂.mpr ⟨a, ha, mem_image_of_mem _ hb⟩, ?_⟩
  dsimp only [c, LinearMap.comp_apply]
  rw [e', e, map_add, add_assoc]

theorem after {h : Y → Z} (hh : Rules univ h) (hf : Rules S f) :
    Rules S (fun x ↦ h (f x)) := hh.comp hf (mapsTo_univ _ _)

theorem pair (hf : Rules S f) (hg : Rules S g) : Rules S (fun x ↦ (f x, g x)) := by
  obtain ⟨F, hF, hr⟩ := hf
  obtain ⟨G, hG, ht⟩ := hg
  let c (a : (X →ₗ[ℝ] Y) × Y) (b : (X →ₗ[ℝ] Z) × Z) :=
    (a.1.prod b.1, (a.2, b.2))
  refine ⟨_, hF.biUnion (fun a _ ↦ hG.image (c a)), ?_⟩
  intro x hx
  obtain ⟨a, ha, e⟩ := hr x hx
  obtain ⟨b, hb, e'⟩ := ht x hx
  exact ⟨_, mem_iUnion₂.mpr ⟨a, ha, mem_image_of_mem _ hb⟩, Prod.ext e e'⟩

theorem either {g h : X → Y} (hf : Rules S f) (hg : Rules S g)
    (hh : ∀ x ∈ S, h x = f x ∨ h x = g x) : Rules S h := by
  obtain ⟨F, hF, hr⟩ := hf
  obtain ⟨G, hG, ht⟩ := hg
  refine ⟨_, hF.union hG, ?_⟩
  intro x hx
  rcases hh x hx with e | e
  · obtain ⟨a, ha, h⟩ := hr x hx
    exact ⟨a, Or.inl ha, e.trans h⟩
  · obtain ⟨a, ha, h⟩ := ht x hx
    exact ⟨a, Or.inr ha, e.trans h⟩

end Rules

end TopologyByExample.FixedPointIndex.Sweep
