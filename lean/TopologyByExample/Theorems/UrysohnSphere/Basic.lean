/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Algebra.Group.Pointwise.Set.Basic

/-!
# Actions of isometries of the Urysohn sphere

We use finite configurations to describe the pointwise topology. This makes it possible to
distinguish continuity for this topology from continuity for the uniform metric on isometries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Function TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.Urysohn

/-- The complete separable, ultrahomogeneous metric space universal for finite metric spaces
of diameter at most one, itself of diameter at most one. -/
def Sphere (U : Type) [MetricSpace U] : Prop :=
  CompleteSpace U ∧ SeparableSpace U ∧ (∀ x y : U, dist x y ≤ 1) ∧
  (∀ (F : Finset U) (f : F → U),
    (∀ a b : F, dist (f a) (f b) = dist a.val b.val) →
    ∃ φ : U → U, Bijective φ ∧ Isometry φ ∧ ∀ a : F, φ a.val = f a) ∧
  ∀ (M : Type) [MetricSpace M], Finite M → (∀ x y : M, dist x y ≤ 1) → ∃ e : M → U, Isometry e

variable {U I : Type} [MetricSpace U]

/-- Finite tuples with the same distance matrix, including tuples with repetitions,
lie in the same orbit of the isometry group. -/
theorem Sphere.match_tuple (h : Sphere U) [Finite I] {a b : I → U}
    (he : ∀ i j, dist (a i) (a j) = dist (b i) (b j)) :
    ∃ g : U ≃ᵢ U, ∀ i, g (a i) = b i := by
  let A := (Set.finite_range a).toFinset
  have hm (x : U) : x ∈ A ↔ x ∈ Set.range a := Set.Finite.mem_toFinset _
  choose idx hidx using fun z : A ↦ (hm z).mp z.property
  have hd (x y : A) : dist (b (idx x)) (b (idx y)) = dist x.val y.val := by
    rw [← he, hidx, hidx]
  obtain ⟨f, hf, hi, hsub⟩ := h.2.2.2.1 A (fun z ↦ b (idx z)) hd
  refine ⟨⟨Equiv.ofBijective f hf, hi⟩, fun i ↦ ?_⟩
  let z : A := ⟨a i, (hm _).mpr ⟨i, rfl⟩⟩
  refine (hsub z).trans (dist_eq_zero.mp ?_)
  rw [← he, hidx]
  exact dist_self _

/-- Every finite set is contained in a finite set on which all partial isometries of
the original set extend to permutations. Homogeneity lets us use global isometries
to specify the partial maps and their extensions. -/
def HasEPPA (U : Type) [MetricSpace U] : Prop :=
  ∀ A : Finset U, ∃ B : Finset U, A ⊆ B ∧
    ∀ g : U ≃ᵢ U, ∃ f : U ≃ᵢ U, (∀ x ∈ A, g x ∈ A → f x = g x) ∧ (∀ x ∈ B, f x ∈ B)

/-- A fixed power of every symmetric countably left syndetic set containing the identity
contains a pointwise neighbourhood of the identity. -/
def Steinhaus (U : Type) [MetricSpace U] : Prop :=
  ∃ n : ℕ, ∀ W : Set (U ≃ᵢ U), 1 ∈ W → (∀ g ∈ W, g⁻¹ ∈ W) →
    (∃ f : ℕ → (U ≃ᵢ U), ∀ g, ∃ i, (f i)⁻¹ * g ∈ W) →
    ∃ F : Finset U, ∃ δ : ℝ, 0 < δ ∧
      ∀ g : U ≃ᵢ U, (∀ u ∈ F, dist (g u) u < δ) → g ∈ W ^ n

/-- Pointwise small isometries act uniformly close to the identity. -/
def SmallAction {U X : Type} [MetricSpace U] [MetricSpace X] (a : (U ≃ᵢ U) → X → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ F : Finset U, ∃ δ : ℝ, 0 < δ ∧
    ∀ g : U ≃ᵢ U, (∀ u ∈ F, dist (g u) u < δ) → ∀ x : X, dist (a g x) x < ε

end TopologyByExample.Urysohn
