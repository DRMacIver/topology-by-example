/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# Orbit spaces of continuous involutions

Represent each orbit as a compact subset of the original space. Its quotient topology
agrees with the induced Vietoris topology, and saturation by the involution preserves
open sets.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

/-- A nonidentity continuous involution on a compact Hausdorff space gives a finite-to-one
open continuous surjection onto a Hausdorff space which identifies at least two points. -/
theorem exists_open_orbit_map {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (r : X → X) (hr : Continuous r) (hi : Function.Involutive r) (hn : ∃ x, r x ≠ x) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), T2Space Y ∧ Continuous f ∧
      IsOpenMap f ∧ Function.Surjective f ∧ (∀ y, (f ⁻¹' {y}).Finite) ∧ ¬ Function.Injective f := by
  let O (x : X) : NonemptyCompacts X := {x} ⊔ {r x}
  have ho : Continuous O := NonemptyCompacts.continuous_singleton.sup
    (NonemptyCompacts.continuous_singleton.comp hr)
  have hmem (x y : X) : x ∈ O y ↔ x = y ∨ x = r y := Iff.rfl
  have hor (x : X) : O (r x) = O x := by simp [O, hi x, sup_comm]
  let f := rangeFactorization O
  have hf : Continuous f := ho.subtype_mk _
  have hs : Function.Surjective f := rangeFactorization_surjective
  have hid {x y : X} (h : f x = f y) : x = y ∨ x = r y :=
    (hmem x y).mp (by
      rw [← show O x = O y from congrArg Subtype.val h]
      exact (hmem x x).mpr (Or.inl rfl))
  refine ⟨range O, inferInstance, f, inferInstance, hf, ?_, hs, ?_, ?_⟩
  · intro U hU
    apply (IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.isOpen_preimage.mp
    have he : f ⁻¹' (f '' U) = U ∪ r ⁻¹' U := by
      ext x
      constructor
      · rintro ⟨y, hy, h⟩
        rcases hid h with rfl | he
        · exact Or.inl hy
        · exact Or.inr (show r x ∈ U from he ▸ hy)
      · rintro (hx | hx)
        · exact mem_image_of_mem f hx
        · exact ⟨r x, hx, Subtype.ext (hor x)⟩
    exact he ▸ hU.union (hU.preimage hr)
  · rintro ⟨_, ⟨x, rfl⟩⟩
    apply (finite_singleton x |>.insert (r x)).subset
    intro y hy
    rcases hid (show f y = f x from hy) with rfl | rfl <;> simp
  · obtain ⟨x, hx⟩ := hn
    exact fun h ↦ hx (h (Subtype.ext (hor x) : f (r x) = f x))

end TopologyByExample.OpenProblems.Solutions.TbeOp4484
