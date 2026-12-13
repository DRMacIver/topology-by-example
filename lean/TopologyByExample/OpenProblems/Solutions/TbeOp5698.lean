/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# TBE-OP-5698: the pseudo-arc is not strongly 2-homogeneous

We disprove `FrontierMined.PartialMatchPseudoArcHasStrongly2Homogeneous`. Because the pseudo-arc
is a nondegenerate indecomposable continuum, every composant is dense and proper. Picking two
distinct points `x₁, x₂` in the same composant and two points `y₁, y₂` in distinct composants,
no autohomeomorphism can carry `(x₁, x₂)` to `(y₁, y₂)` since homeomorphisms preserve membership
in composants.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5698

open Set TopologyByExample TopologyByExample.OpenProblems

/-- Homeomorphisms preserve membership in composants. -/
private theorem mem_composant_of_homeomorph {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) {x y : X} (hy : y ∈ composant x) : h y ∈ composant (h x) := by
  obtain ⟨K, hKc, hKconn, hKp, hxK, hyK⟩ := hy
  refine ⟨h '' K, hKc.image h.continuous, hKconn.image h h.continuous.continuousOn, ?_,
    ⟨x, hxK, rfl⟩, ⟨y, hyK, rfl⟩⟩
  intro huniv
  apply hKp
  ext z
  simp only [mem_univ, iff_true]
  have hz : h z ∈ h '' K := huniv ▸ mem_univ (h z)
  obtain ⟨w, hwK, hwz⟩ := hz
  exact h.injective hwz ▸ hwK

/-- TBE-OP-5698 fails: the pseudo-arc is not strongly 2-homogeneous because homeomorphisms
preserve composants, yet the pseudo-arc has distinct points both in the same composant and in
distinct composants. -/
theorem disproved : ¬FrontierMined.PartialMatchPseudoArcHasStrongly2Homogeneous := by
  intro hS2H
  let P := PseudoArcConstruction.Space
  obtain ⟨x₁⟩ := (inferInstance : Nonempty P)
  obtain ⟨w, hwx₁⟩ := exists_ne x₁
  obtain ⟨x₂, hx₂ne, hx₂comp⟩ :=
    (dense_composant x₁).inter_open_nonempty ({x₁}ᶜ : Set P) isClosed_singleton.isOpen_compl
      ⟨w, hwx₁⟩
  have hcomp_ne : composant x₁ ≠ univ :=
    PolishSpaces.pseudoArc_indecomposable.composant_ne_univ x₁
  obtain ⟨y₂, hy₂⟩ := (ne_univ_iff_exists_notMem _).mp hcomp_ne
  have hy₂ne : x₁ ≠ y₂ := fun heq ↦ hy₂ (heq ▸ mem_composant_self x₁)
  obtain ⟨h, hx₁y₁, hx₂y₂⟩ := hS2H.out x₁ x₂ x₁ y₂ (Ne.symm hx₂ne) hy₂ne
  have hmem : h x₂ ∈ composant (h x₁) := mem_composant_of_homeomorph h hx₂comp
  rw [hx₁y₁, hx₂y₂] at hmem
  exact hy₂ hmem

end TopologyByExample.OpenProblems.Solutions.TbeOp5698
