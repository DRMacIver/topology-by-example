/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
import Mathlib.Data.Fintype.Pi

/-!
# Graphs on finite unions of affine flats

A map taking its values pointwise from finitely many affine maps
has graph on finitely many flats of the same dimension as the
ones carrying its domain. The image has the same dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FixedPointIndex

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- A function agrees at each point with one member of a prescribed
finite family of affine maps. No continuity is required. -/
@[expose] def AffineRules (f : E → F) : Prop :=
  ∃ S : Set ((E →ₗ[ℝ] F) × F), S.Finite ∧ ∀ x, ∃ p ∈ S, f x = p.1 x + p.2

theorem AffineRules.const (y : F) : AffineRules (fun _ : E ↦ y) :=
  ⟨{(0, y)}, finite_singleton _, fun x ↦ ⟨(0, y), rfl, by simp⟩⟩

/-- Coordinates with finite families of rules combine into a finite
family of rules for the vector-valued function. -/
theorem AffineRules.pi {ι : Type*} [Finite ι] {f : E → ι → F}
    (h : ∀ i, AffineRules (fun x ↦ f x i)) : AffineRules f := by
  choose S hs hu using h
  let g (p : ι → (E →ₗ[ℝ] F) × F) :=
    (LinearMap.pi fun i ↦ (p i).1, fun i ↦ (p i).2)
  refine ⟨_, (Set.Finite.pi' hs).image g, fun x ↦ ?_⟩
  choose p hp heq using fun i ↦ hu i x
  exact ⟨g p, ⟨p, hp, rfl⟩, funext heq⟩

variable [FiniteDimensional ℝ E] {K : Set E} {k : ℕ} {f : E → F}

/-- The image under a function with finitely many affine rules has
the same upper bound on the dimensions of the carrying flats. -/
theorem OnFlats.image (hk : OnFlats k K) (hf : AffineRules f) : OnFlats k (f '' K) := by
  obtain ⟨S, hs, hu⟩ := hf
  apply (OnFlats.biUnion hs fun p _ ↦ (hk.linear_image p.1).translate p.2).mono
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, hp, h⟩ := hu x
  exact mem_iUnion₂.mpr ⟨p, hp, _, mem_image_of_mem _ hx, h.symm⟩

/-- The graph over finite unions of flats remains on finite unions
of flats of the same dimension bound. -/
theorem OnFlats.graph (hk : OnFlats k K) (hf : AffineRules f) :
    OnFlats k ((fun x ↦ (x, f x)) '' K) := by
  apply hk.image
  obtain ⟨S, hs, hu⟩ := hf
  let g (p : (E →ₗ[ℝ] F) × F) := (LinearMap.id.prod p.1, ((0 : E), p.2))
  refine ⟨g '' S, hs.image g, fun x ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := hu x
  exact ⟨g p, mem_image_of_mem _ hp, Prod.ext (add_zero x).symm h⟩

end TopologyByExample.FixedPointIndex
