/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
public import TopologyByExample.Theorems.FixedPointSweep.RuleInverse

/-!
# Changes of coordinates with finitely many affine formulas

The group of ambient changes supported in a region acts on subsets. We
also need the subgroup preserving a designated surface as a set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep Cancellation
open scoped Topology

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  {g f : X ≃ₜ X} {O U S : Set X}

/-- A change with finitely many affine formulas, supported in a compact subset of `O`. -/
structure Adjustment (O : Set X) (g : X ≃ₜ X) : Prop where
  support : Inside g O
  rules : Rules univ g

/-- An ambient change preserving the set `S` in both directions. -/
structure Slide (O S : Set X) (g : X ≃ₜ X) : Prop extends Adjustment O g where
  invariant : ∀ x, g x ∈ S ↔ x ∈ S

namespace Adjustment

theorem refl (O : Set X) : Adjustment O (Homeomorph.refl X) :=
  ⟨.refl _, .identity _⟩

theorem mono (h : Adjustment O g) (ho : O ⊆ U) : Adjustment U g :=
  ⟨h.support.mono ho, h.rules⟩

theorem trans (hf : Adjustment O f) (hg : Adjustment O g) : Adjustment O (f.trans g) :=
  ⟨hf.support.trans hg.support, hg.rules.after hf.rules⟩

theorem fixes (h : Adjustment O g) (hd : Disjoint O S) : EqOn g id S :=
  fun _ hx ↦ h.support.fix (disjoint_left.mp hd · hx)

variable [FiniteDimensional ℝ X]

theorem symm (h : Adjustment O g) : Adjustment O g.symm :=
  ⟨h.support.symm, h.rules.symm⟩

theorem conjugate (hf : Rules univ f) (hg : Adjustment (f ⁻¹' O) g) :
    Adjustment O ((f.symm.trans g).trans f) :=
  ⟨hg.support.conjugate f, hf.after (hg.rules.after hf.symm)⟩

theorem formulas (h : Adjustment O g) :
    ∃ A : Set ((X →L[ℝ] X) × X), A.Finite ∧ ∀ x, ∃ p ∈ A, g x = p.1 x + p.2 := by
  obtain ⟨A, ha, hr⟩ := h.rules
  let a (p : (X →ₗ[ℝ] X) × X) := (p.1.toContinuousLinearMap, p.2)
  refine ⟨a '' A, ha.image _, fun x ↦ ?_⟩
  obtain ⟨p, hp, hx⟩ := hr x (mem_univ _)
  exact ⟨a p, mem_image_of_mem a hp, hx⟩

end Adjustment

namespace Slide

theorem refl (O S : Set X) : Slide O S (Homeomorph.refl X) :=
  ⟨.refl _, fun _ ↦ Iff.rfl⟩

theorem mono (h : Slide O S g) (ho : O ⊆ U) : Slide U S g :=
  ⟨h.toAdjustment.mono ho, h.invariant⟩

theorem trans (hf : Slide O S f) (hg : Slide O S g) : Slide O S (f.trans g) :=
  ⟨hf.toAdjustment.trans hg.toAdjustment, fun x ↦ (hg.invariant _).trans (hf.invariant x)⟩

theorem symm [FiniteDimensional ℝ X] (h : Slide O S g) : Slide O S g.symm :=
  ⟨h.toAdjustment.symm, fun x ↦ by simpa using (h.invariant (g.symm x)).symm⟩

theorem maps (h : Slide O S g) : MapsTo g S S := fun _ hx ↦ (h.invariant _).mpr hx

theorem image_inter (h : Slide O S g) (T : Set X) : g '' (S ∩ T) = S ∩ g '' T := by
  ext x
  simp only [mem_image, mem_inter_iff]
  constructor
  · rintro ⟨y, ⟨hy, ht⟩, rfl⟩
    exact ⟨h.maps hy, _, ht, rfl⟩
  · rintro ⟨hs, y, ht, rfl⟩
    exact ⟨y, ⟨(h.invariant _).mp hs, ht⟩, rfl⟩

end Slide

end TopologyByExample.FixedPointIndex.Cubical
