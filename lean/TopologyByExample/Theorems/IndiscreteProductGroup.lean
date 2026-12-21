/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Operators.ProductTransfers

/-!
# Compact-open homeomorphism groups and indiscrete factors

For a surjective inducing map onto a T₀ space, the fibres are precisely the
classes of indistinguishable points. Homeomorphisms descend along the map,
and continuity in the compact-open topology can be tested after descent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  [T0Space X] [CompactOpenHomeoGroup X]

/-- Compact-open continuity of the group operations lifts along a surjective
inducing map onto a T₀ space. -/
theorem compactOpenHomeoGroup_of_inducing_surjection {p : Y → X}
    (hp : IsInducing p) (hsurj : Surjective p) : CompactOpenHomeoGroup Y := by
  obtain ⟨s, hs⟩ := hsurj.hasRightInverse
  have hc : Continuous s := hp.continuous_iff.mpr (continuous_id.congr fun x ↦ (hs x).symm)
  have commute (f : Y ≃ₜ Y) (y : Y) : p (f (s (p y))) = p (f y) := by
    have h : Inseparable (s (p y)) y :=
      hp.inseparable_iff.mp (inseparable_iff_eq.mpr (hs (p y)))
    exact inseparable_iff_eq.mp ((h.map f.continuous).map hp.continuous)
  have cancel (f : Y ≃ₜ Y) (x : X) : p (f.symm (s (p (f (s x))))) = x := by
    rw [commute, f.symm_apply_apply, hs]
  let down (f : Y ≃ₜ Y) : X ≃ₜ X :=
    { toFun := p ∘ f ∘ s
      invFun := p ∘ f.symm ∘ s
      left_inv := cancel f
      right_inv := cancel f.symm
      continuous_toFun := hp.continuous.comp (f.continuous.comp hc)
      continuous_invFun := hp.continuous.comp (f.symm.continuous.comp hc) }
  let π : C(Y, X) := ⟨p, hp.continuous⟩
  let σ : C(X, Y) := ⟨s, hc⟩
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  have hd : Continuous down := by
    rw [continuous_induced_rng]
    have hy : Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) :=
      continuous_induced_dom
    exact (ContinuousMap.continuous_postcomp π).comp
      ((ContinuousMap.continuous_precomp σ).comp hy)
  have test {T : Type v} [TopologicalSpace T] (g : T → (Y ≃ₜ Y))
      (h : Continuous (down ∘ g)) : Continuous g := by
    rw [continuous_induced_rng]
    apply (ContinuousMap.isInducing_postcomp (X := Y) π hp).continuous_iff.mpr
    have hg : Continuous (fun t ↦ (down (g t)).toContinuousMap) := continuous_induced_dom.comp h
    apply ((ContinuousMap.continuous_precomp π).comp hg).congr
    exact fun t ↦ ContinuousMap.ext fun y ↦ commute (g t) y
  constructor
  · apply test
    apply (CompactOpenHomeoGroup.continuous_comp.comp (hd.prodMap hd)).congr
    intro fg
    exact Homeomorph.ext fun x ↦ commute fg.2 (fg.1 (s x))
  · exact test _ (CompactOpenHomeoGroup.continuous_symm.comp hd)

/-- Taking the product of a T₀ space with an indiscrete factor preserves the
compact-open topological group property. -/
theorem compactOpenHomeoGroup_prod_of_indiscreteTopology [IndiscreteTopology Y] :
    CompactOpenHomeoGroup (X × Y) := by
  rcases isEmpty_or_nonempty Y with _ | _
  · exact HomeoGroups.subsingleton_compactOpenHomeoGroup
  exact compactOpenHomeoGroup_of_inducing_surjection
    isInducing_fst_of_indiscreteTopology Prod.fst_surjective

end TopologyByExample
