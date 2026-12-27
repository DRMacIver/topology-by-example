/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionFactors
public import Mathlib.Topology.CompactOpen

/-!
# Joint evaluation on the product

Restriction to a slice is continuous for the compact-open topology, and the factor
evaluations recover each component of the product evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

/-- Joint continuity of evaluation for the compact-open topology on self-homeomorphisms. -/
def Joint (X : Type) [TopologicalSpace X] : Prop :=
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  Continuous fun p : (X ≃ₜ X) × X ↦ p.1 p.2

attribute [local instance] compactOpenHomeoTopology

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]

theorem continuous_assembly (hj : ∀ i, Joint (X i)) :
    Continuous (_root_.Homeomorph.piCongrRight :
      (∀ i, X i ≃ₜ X i) → ((∀ i, X i) ≃ₜ (∀ i, X i))) := by
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous fun p : (∀ i, X i ≃ₜ X i) × (∀ i, X i) ↦ fun i ↦ p.1 i (p.2 i)
  refine continuous_pi fun i ↦ ?_
  have hi : Continuous fun p : (X i ≃ₜ X i) × X i ↦ p.1 p.2 := hj i
  have hpair : Continuous (fun p : (∀ i, X i ≃ₜ X i) × (∀ i, X i) ↦ (p.1 i, p.2 i)) :=
    ((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)
  exact hi.comp hpair

variable [∀ i, Nonempty (X i)] [∀ i, T2Space (X i)]

theorem Cross.continuous_factor (hc : Cross X) : Continuous hc.factor := by
  refine continuous_pi fun i ↦ ?_
  rw [continuous_induced_rng]
  let e : C(X i, ∀ i, X i) := ⟨slice X i, continuous_slice i⟩
  let p : C((∀ i, X i), X i) := ⟨fun x ↦ x i, continuous_apply i⟩
  have hd : Continuous (_root_.Homeomorph.toContinuousMap :
      ((∀ i, X i) ≃ₜ (∀ i, X i)) → C((∀ i, X i), ∀ i, X i)) := continuous_induced_dom
  exact (ContinuousMap.continuous_postcomp p).comp ((ContinuousMap.continuous_precomp e).comp hd)

theorem Cross.joint (hc : Cross X) (hj : ∀ i, Joint (X i)) : Joint (∀ i, X i) := by
  refine continuous_pi fun i ↦ ?_
  have hi : Continuous fun p : (X i ≃ₜ X i) × X i ↦ p.1 p.2 := hj i
  apply (hi.comp (((continuous_apply i).comp
    (hc.continuous_factor.comp continuous_fst)).prodMk
    ((continuous_apply i).comp continuous_snd))).congr
  exact fun p ↦ hc.factor_apply p.1 p.2 i

end TopologyByExample.BernsteinAction
