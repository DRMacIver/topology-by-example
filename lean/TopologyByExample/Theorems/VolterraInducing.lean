/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# The almost P and Volterra properties under inducing surjections

For a surjection inducing the topology on its source, inverse images give
a bijection of Gδ sets preserving intersections, nonemptiness and density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem from_target (hf : IsInducing f) {A : Set X} (ha : IsGδ A) :
    ∃ B : Set Y, IsGδ B ∧ f ⁻¹' B = A := by
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  choose V hv he using fun n ↦ hf.isOpen_iff.mp (hu n)
  exact ⟨_, IsGδ.iInter_of_isOpen hv, by simp only [preimage_iInter, he]⟩

private theorem dense_target (hf : IsInducing f) (hs : Function.Surjective f)
    {A : Set Y} (ha : Dense (f ⁻¹' A)) : Dense A :=
  hs.denseRange.dense_of_mapsTo hf.continuous ha fun _ hx ↦ hx

/-- Inducing surjections preserve and reflect the almost P property. -/
theorem AlmostPSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    AlmostPSpace X ↔ AlmostPSpace Y := by
  have ho := hf.isOpenMap (hs.range_eq.symm ▸ isOpen_univ)
  refine ⟨map hf.continuous ho hs, fun h A ga ha ↦ ?_⟩
  obtain ⟨B, gb, rfl⟩ := from_target hf ga
  obtain ⟨x, hx⟩ := ha
  obtain ⟨y, hy⟩ := h B gb ⟨f x, hx⟩
  obtain ⟨z, rfl⟩ := hs y
  rw [← ho.preimage_interior_eq_interior_preimage hf.continuous]
  exact ⟨z, hy⟩

/-- Inducing surjections preserve and reflect the Volterra property. -/
theorem VolterraSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    VolterraSpace X ↔ VolterraSpace Y := by
  have ho := hf.isOpenMap (hs.range_eq.symm ▸ isOpen_univ)
  refine ⟨map hf.continuous ho hs.denseRange, fun h A B da ga db gb ↦ ?_⟩
  obtain ⟨U, gu, rfl⟩ := from_target hf ga
  obtain ⟨V, gv, rfl⟩ := from_target hf gb
  exact (h U V (dense_target hf hs da) gu (dense_target hf hs db) gv).preimage ho

/-- Inducing surjections preserve and reflect the weak Volterra property. -/
theorem WeaklyVolterraSpace.induced_iff (hf : IsInducing f) (hs : Function.Surjective f) :
    WeaklyVolterraSpace X ↔ WeaklyVolterraSpace Y := by
  refine ⟨map hf.continuous (hf.isOpenMap (hs.range_eq.symm ▸ isOpen_univ)),
    fun h A B da ga db gb ↦ ?_⟩
  obtain ⟨U, gu, rfl⟩ := from_target hf ga
  obtain ⟨V, gv, rfl⟩ := from_target hf gb
  obtain ⟨y, hy⟩ := h U V (dense_target hf hs da) gu (dense_target hf hs db) gv
  obtain ⟨x, rfl⟩ := hs y
  exact ⟨x, hy⟩

namespace KolmogorovQuotient

/-- The Kolmogorov quotient detects the almost P property. -/
theorem almostP_iff : AlmostPSpace (SeparationQuotient X) ↔ AlmostPSpace X :=
  (AlmostPSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient detects the Volterra property. -/
theorem volterra_iff : VolterraSpace (SeparationQuotient X) ↔ VolterraSpace X :=
  (VolterraSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- The Kolmogorov quotient detects the weak Volterra property. -/
theorem weaklyVolterra_iff :
    WeaklyVolterraSpace (SeparationQuotient X) ↔ WeaklyVolterraSpace X :=
  (WeaklyVolterraSpace.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

end KolmogorovQuotient

end TopologyByExample
