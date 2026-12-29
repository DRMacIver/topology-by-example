/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Cones with a specified base

A conical parametrization records the base as a subspace of the given space.
It also covers the cone on the empty set, a single point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space is a cone on the specified subspace, with the unit section fixed.
The base may be empty. -/
def IsCone (s : Set X) : Prop :=
  ∃ c : X, ∃ h : I × s → X, Continuous h ∧
    (∀ x, h (0, x) = c) ∧ (∀ x, h (1, x) = x.val) ∧
    (∀ t x, t ≠ 0 → h (t, x) ≠ c) ∧
    (∀ t u x y, t ≠ 0 → u ≠ 0 → h (t, x) = h (u, y) → t = u ∧ x = y) ∧
    ∀ z : X, z = c ∨ ∃ t x, h (t, x) = z

/-- Transport a parametrization along a homeomorphism of pairs. -/
theorem IsCone.congr {s : Set X} {t : Set Y} (hs : IsCone s) (e : X ≃ₜ Y)
    (he : ∀ x, e x ∈ t ↔ x ∈ s) : IsCone t := by
  obtain ⟨c, h, hh, h₀, h₁, hc, hi, ho⟩ := hs
  let b : s ≃ₜ t := e.subtype fun x ↦ (he x).symm
  refine ⟨e c, fun p ↦ e (h (p.1, b.symm p.2)),
    e.continuous.comp (hh.comp (continuous_fst.prodMk (b.symm.continuous.comp continuous_snd))),
    fun x ↦ congrArg e (h₀ _), fun x ↦ ?_, fun u x hu ↦ e.injective.ne (hc u _ hu),
    fun u v x y hu hv hxy ↦ ?_, fun z ↦ ?_⟩
  · dsimp only
    rw [h₁]
    exact e.apply_symm_apply _
  · obtain ⟨huv, hxy'⟩ := hi u v _ _ hu hv (e.injective hxy)
    exact ⟨huv, b.symm.injective hxy'⟩
  · rcases ho (e.symm z) with hz | ⟨u, x, hx⟩
    · exact Or.inl (e.symm_apply_eq.mp hz)
    · exact Or.inr ⟨u, b x, by dsimp only; rw [b.symm_apply_apply, hx, e.apply_symm_apply]⟩

/-- A point is the cone on the empty space. -/
theorem isCone_empty [Unique X] : IsCone (∅ : Set X) :=
  ⟨default, fun _ ↦ default, continuous_const, fun _ ↦ rfl, fun x ↦ x.property.elim,
    fun _ x ↦ x.property.elim, fun _ _ x ↦ x.property.elim,
    fun _ ↦ Or.inl (Subsingleton.elim _ _)⟩

end TopologyByExample.PL
