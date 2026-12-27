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

variable {X B : Type*} [MetricSpace X] [MetricSpace B] {d e : Projection X B}
  {H R : Set (X × X)}

theorem Admits.swap {A C : Set X} (h : Admits A C R) :
    Admits C A (Prod.swap ⁻¹' R) := by
  obtain ⟨u, hu⟩ := h
  refine ⟨u.symm, fun x ↦ ?_⟩
  change ((u.symm x).val, x.val) ∈ R
  simpa only [u.apply_symm_apply] using hu (u.symm x)

variable [CompactSpace X] [ConnectedSpace X] [CompactSpace B]

/-- One admissible refinement with both row and column diameters controlled. -/
theorem two_sided (hH : Prescribed d e H) (hp : H ⊆ R) (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) (e.part b) R) {ε : ℝ} (hε : 0 < ε) :
    ∃ U, Thin H R ε U ∧ Narrow (Prod.swap ⁻¹' U) ε ∧ ∀ b, Admits (d.part b) (e.part b) U := by
  obtain ⟨T, ht, ht'⟩ := narrow_refinement hH hp hf hr ha hε
  obtain ⟨V, hv, hv'⟩ := narrow_refinement hH.swap (preimage_mono ht.keeps) hf
    (ht.opened.preimage continuous_swap) (fun b ↦ (ht' b).swap) hε
  have hs : Prod.swap ⁻¹' V ⊆ T :=
    fun _ h ↦ hv.smaller (subset_closure h)
  refine ⟨Prod.swap ⁻¹' V, ⟨hv.opened.preimage continuous_swap,
    (closure_mono hs).trans ht.smaller, ?_, fun _ h ↦ hv.keeps h⟩, ?_, ?_⟩
  · exact fun x y z hy hz ↦ ht.width x y z (hs hy) (hs hz)
  · exact hv.width
  · exact fun b ↦ (hv' b).swap

/-- Nest the closed neighbourhoods while the widths of open sections tend to zero. -/
theorem shrinking (hH : Prescribed d e H) (hp : H ⊆ R) (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) (e.part b) R) :
    ∃ U : ℕ → Set (X × X), U 0 ⊆ R ∧ (∀ n, closure (U (n + 1)) ⊆ U n) ∧
      (∀ n, Narrow (U n) (1 / (n + 1 : ℝ))) ∧
      (∀ n, Narrow (Prod.swap ⁻¹' U n) (1 / (n + 1 : ℝ))) ∧
      (∀ n b, Admits (d.part b) (e.part b) (U n)) ∧ ∀ n, H ⊆ U n := by
  let I := {V : Set (X × X) // IsOpen V ∧ H ⊆ V ∧ ∀ b, Admits (d.part b) (e.part b) V}
  have step (n : ℕ) (U : I) : ∃ V : I, closure V.val ⊆ U.val ∧
      Narrow V.val (1 / (n + 1 : ℝ)) ∧ Narrow (Prod.swap ⁻¹' V.val) (1 / (n + 1 : ℝ)) := by
    obtain ⟨V, h₁, h₂, h₃⟩ := two_sided hH U.property.2.1 hf U.property.1 U.property.2.2
      (show 0 < 1 / (n + 1 : ℝ) by positivity)
    exact ⟨⟨V, h₁.opened, h₁.keeps, h₃⟩, h₁.smaller, h₁.width, h₂⟩
  choose next hs hv hh using step
  let U : ℕ → I := Nat.rec ⟨R, hr, hp, ha⟩ next
  exact ⟨fun n ↦ (U (n + 1)).val, subset_closure.trans (hs 0 (U 0)),
    fun n ↦ hs (n + 1) (U (n + 1)), fun n ↦ hv n (U n), fun n ↦ hh n (U n),
    fun n ↦ (U (n + 1)).property.2.2, fun n ↦ (U (n + 1)).property.2.1⟩

end TopologyByExample.FibreInterpolation
