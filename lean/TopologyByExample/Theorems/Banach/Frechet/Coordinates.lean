/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Measurements
public import TopologyByExample.Theorems.Banach.Frechet.Limit
public import Mathlib.Topology.Algebra.Module.Equiv.Pi
import Mathlib.Basic.Countable.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# Closed linear subspaces of products of lines

Pass to a basis of the given family of linear forms. Independence gives
arbitrary values on each finite set of coordinates, while closedness
recovers a vector from all the coordinates at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {X ι : Type*} [AddCommGroup X] [Module ℝ X]

/-- Independent linear measurements have dense simultaneous image in
the product topology, for any index type. -/
theorem denseRange_pi_of_linearIndependent {f : ι → X →ₗ[ℝ] ℝ}
    (hf : LinearIndependent ℝ f) : DenseRange (LinearMap.pi f) := by
  classical
  intro y
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨s, V, hv, hs⟩ := hu
  have hi := hf.comp (fun i : s ↦ i.val) Subtype.val_injective
  obtain ⟨x, hx⟩ := surjective_pi_of_linearIndependent hi (fun i ↦ y i.val)
  refine ⟨LinearMap.pi f x, hs fun i h ↦ ?_, mem_range_self x⟩
  have he : f i x = y i := congrFun hx ⟨i, h⟩
  change f i x ∈ V i
  rw [he]
  exact mem_of_mem_nhds (hv i)

/-- Currying the coordinates of a product whose factors have different
index sets. -/
def sigmaCoordinates {ι : Type*} (J : ι → Type*) (X : Type*) [TopologicalSpace X] :
    ((Σ i, J i) → X) ≃ₜ ((i : ι) → J i → X) where
  toFun f i j := f ⟨i, j⟩
  invFun g x := g x.1 x.2
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (Sigma.mk i j)
  continuous_invFun := continuous_pi fun x ↦ (continuous_apply x.2).comp (continuous_apply x.1)

namespace Frechet

theorem recover_coordinate (b : Set (X →ₗ[ℝ] ℝ)) {f : X →ₗ[ℝ] ℝ}
    (h : f ∈ Submodule.span ℝ b) : ∃ g : (b → ℝ) → ℝ, Continuous g ∧
      ∀ x, g (fun i : b ↦ i.val x) = f x := by
  induction h using Submodule.span_induction with
  | mem f hf => exact ⟨_, continuous_apply (⟨f, hf⟩ : b), fun _ ↦ rfl⟩
  | zero => exact ⟨_, continuous_const (y := (0 : ℝ)), fun _ ↦ rfl⟩
  | add f g _ _ hf hg =>
    obtain ⟨u, hu, he⟩ := hf
    obtain ⟨v, hv, hv'⟩ := hg
    exact ⟨_, hu.add hv, fun x ↦ congrArg₂ (· + ·) (he x) (hv' x)⟩
  | smul a f _ hf =>
    obtain ⟨u, hu, he⟩ := hf
    exact ⟨_, continuous_const.smul hu, fun x ↦ congrArg (a • ·) (he x)⟩

variable [TopologicalSpace X]

/-- A closed linear subspace of a countable power of the line, if
infinite-dimensional, is linearly homeomorphic to the whole power. -/
theorem equiv_lines_of_closed_coordinates [Countable ι] (hi : ¬ FiniteDimensional ℝ X)
    (f : ι → X →ₗ[ℝ] ℝ) (h : IsClosedEmbedding (LinearMap.pi f)) :
    Nonempty (X ≃L[ℝ] (ℕ → ℝ)) := by
  obtain ⟨b, hb, he, hi'⟩ := exists_linearIndependent ℝ (range f)
  have : Countable b := ((countable_range f).mono hb).to_subtype
  let q : X →ₗ[ℝ] b → ℝ := LinearMap.pi (fun i : b ↦ i.val)
  have hq : Continuous q := by
    refine continuous_pi fun i ↦ ?_
    obtain ⟨j, hj⟩ := hb i.property
    change Continuous (⇑i.val)
    rw [← hj]
    exact (continuous_apply j).comp h.continuous
  have hf (i : ι) : f i ∈ Submodule.span ℝ b := by
    rw [he]
    exact Submodule.subset_span (mem_range_self i)
  choose g hg hgf using fun i ↦ recover_coordinate b (hf i)
  obtain ⟨e, heq⟩ := exists_homeomorph_of_recovery h hq
    (denseRange_pi_of_linearIndependent hi') (continuous_pi hg)
    (fun x ↦ funext fun i ↦ hgf i x)
  let u : X ≃L[ℝ] (b → ℝ) :=
    { e with
      map_add' := by intro x y; change e _ = e x + e y; simp only [heq, map_add]
      map_smul' := by intro a x; change e _ = a • e x; simp only [heq, map_smul] }
  have : Infinite b := by
    refine ⟨fun hf ↦ hi ?_⟩
    let := Fintype.ofFinite b
    exact FiniteDimensional.of_injective u.toLinearMap u.injective
  obtain ⟨r⟩ : Nonempty (b ≃ ℕ) := nonempty_equiv_of_countable
  exact ⟨u.trans (ContinuousLinearEquiv.piCongrLeft ℝ (fun _ ↦ ℝ) r)⟩

end Frechet

end TopologyByExample.Banach
