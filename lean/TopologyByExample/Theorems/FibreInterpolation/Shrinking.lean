/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Gluing

/-!
# Successive refinements with small width in both coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X B : Type*} [MetricSpace X] [MetricSpace B] {d : Projection X B}
  {R : Set (X × X)}

theorem Admits.swap {A : Set X} (h : Admits A R) : Admits A (Prod.swap ⁻¹' R) := by
  obtain ⟨u, hu⟩ := h
  refine ⟨u.symm, fun x ↦ ?_⟩
  change ((u.symm x).val, x.val) ∈ R
  simpa only [u.apply_symm_apply] using hu (u.symm x)

variable [CompactSpace X] [ConnectedSpace X] [CompactSpace B]

/-- One admissible refinement with both row and column diameters controlled. -/
theorem two_sided (hn : HasNestedSubcontinua X) (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) R) {ε : ℝ} (hε : 0 < ε) :
    ∃ U, Thin R ε U ∧ Narrow (Prod.swap ⁻¹' U) ε ∧ ∀ b, Admits (d.part b) U := by
  obtain ⟨T, ht, ht'⟩ := narrow_refinement hn hf hr ha hε
  obtain ⟨V, hv, hv'⟩ := narrow_refinement hn hf
    (ht.opened.preimage continuous_swap) (fun b ↦ (ht' b).swap) hε
  have hs : Prod.swap ⁻¹' V ⊆ T :=
    fun _ h ↦ hv.smaller (subset_closure h)
  refine ⟨Prod.swap ⁻¹' V, ⟨hv.opened.preimage continuous_swap,
    (closure_mono hs).trans ht.smaller, ?_⟩, ?_, ?_⟩
  · exact fun x y z hy hz ↦ ht.width x y z (hs hy) (hs hz)
  · exact hv.width
  · exact fun b ↦ (hv' b).swap

/-- Nest the closed neighbourhoods while the widths of open sections tend to zero. -/
theorem shrinking (hn : HasNestedSubcontinua X) (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) R) :
    ∃ U : ℕ → Set (X × X), U 0 ⊆ R ∧ (∀ n, closure (U (n + 1)) ⊆ U n) ∧
      (∀ n, Narrow (U n) (1 / (n + 1 : ℝ))) ∧
      (∀ n, Narrow (Prod.swap ⁻¹' U n) (1 / (n + 1 : ℝ))) ∧
      ∀ n b, Admits (d.part b) (U n) := by
  let I := {V : Set (X × X) // IsOpen V ∧ ∀ b, Admits (d.part b) V}
  have step (n : ℕ) (U : I) : ∃ V : I, closure V.val ⊆ U.val ∧
      Narrow V.val (1 / (n + 1 : ℝ)) ∧ Narrow (Prod.swap ⁻¹' V.val) (1 / (n + 1 : ℝ)) := by
    obtain ⟨V, h₁, h₂, h₃⟩ := two_sided hn hf U.property.1 U.property.2
      (show 0 < 1 / (n + 1 : ℝ) by positivity)
    exact ⟨⟨V, h₁.opened, h₃⟩, h₁.smaller, h₁.width, h₂⟩
  choose next hs hv hh using step
  let U : ℕ → I := Nat.rec ⟨R, hr, ha⟩ next
  exact ⟨fun n ↦ (U (n + 1)).val, subset_closure.trans (hs 0 (U 0)),
    fun n ↦ hs (n + 1) (U (n + 1)), fun n ↦ hv n (U n), fun n ↦ hh n (U n),
    fun n ↦ (U (n + 1)).property.2⟩

end TopologyByExample.FibreInterpolation
