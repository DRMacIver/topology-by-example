/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.ProductTransfers

/-!
# Functional countability and indistinguishable points

A map into a T₀ space factors through every inducing surjection, since a
continuous section may change a point only to one with the same neighbourhoods.
This applies in particular to every real-valued continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A continuous map into a T₀ space descends along an inducing surjection. -/
theorem factor_through_inducing [T0Space Z] {p : X → Y} (hp : IsInducing p)
    (hs : Surjective p) {f : X → Z} (hf : Continuous f) :
    ∃ g : Y → Z, Continuous g ∧ g ∘ p = f := by
  obtain ⟨s, hr⟩ := hs.hasRightInverse
  have hc : Continuous s := hp.continuous_iff.mpr (continuous_id.congr fun x ↦ (hr x).symm)
  refine ⟨f ∘ s, hf.comp hc, funext fun x ↦ ?_⟩
  have hi : Inseparable (s (p x)) x := hp.inseparable_iff.mp (.of_eq (hr (p x)))
  exact inseparable_iff_eq.mp (hi.map hf)

namespace FunctionallyCountable

/-- Inducing surjections preserve and reflect functional countability. -/
theorem induced_iff {p : X → Y} (hp : IsInducing p) (hs : Surjective p) :
    FunctionallyCountable X ↔ FunctionallyCountable Y := by
  refine ⟨fun h ↦ h.image hp.continuous hs, fun h f hf ↦ ?_⟩
  obtain ⟨g, hg, rfl⟩ := factor_through_inducing hp hs hf
  exact (h g hg).mono (range_comp_subset_range p g)

/-- The Kolmogorov quotient does not affect functional countability. -/
theorem quotient_iff : FunctionallyCountable (SeparationQuotient X) ↔ FunctionallyCountable X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- Any nonempty indiscrete second factor is immaterial. -/
theorem prod_indiscrete_iff [IndiscreteTopology Y] [Nonempty Y] :
    FunctionallyCountable (X × Y) ↔ FunctionallyCountable X :=
  induced_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- The property on a sum is equivalent to the property on both summands. -/
theorem sum_iff : FunctionallyCountable (X ⊕ Y) ↔
    FunctionallyCountable X ∧ FunctionallyCountable Y := by
  constructor
  · intro h
    constructor
    · intro f hf
      refine (h (Sum.elim f (fun _ ↦ 0)) (hf.sumElim continuous_const)).mono ?_
      rintro _ ⟨x, rfl⟩
      exact ⟨Sum.inl x, rfl⟩
    · intro f hf
      refine (h (Sum.elim (fun _ ↦ 0) f) (continuous_const.sumElim hf)).mono ?_
      rintro _ ⟨y, rfl⟩
      exact ⟨Sum.inr y, rfl⟩
  rintro ⟨hx, hy⟩ f hf
  refine ((hx _ (hf.comp continuous_inl)).union (hy _ (hf.comp continuous_inr))).mono ?_
  rintro _ ⟨x | y, rfl⟩
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨y, rfl⟩

/-- Evaluation transfers functional countability to the codomain. -/
theorem target [Nonempty X] (h : FunctionallyCountable (PointwiseFunctionSpace X Y)) :
    FunctionallyCountable Y :=
  h.image ((continuous_apply (Classical.arbitrary X)).comp
    PointwiseFunctionSpace.isEmbedding_toFun.continuous)
    fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩

end FunctionallyCountable

end TopologyByExample
