/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalDiscrete
public import TopologyByExample.OpenProblems.Resolved.CpOrdinalPrefixes

/-!
# Subparacompactness of Cₚ([0,ω₁])

This answers Tkachuk, *A Cₚ-Theory Problem Book*, vol. 1, Open Problem 4.5.8
(p. 454). Choose a small open neighbourhood of each pattern fibre whenever
possible. Assign each function its earliest eligible prefix whose neighbourhood
contains it. The rational thresholds can be chosen so that all eligible
prefixes have small neighbourhoods. After sorting by a countable colouring
of the jump data these assignments form discrete families.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalCover

private theorem truncate_top {Γ : Finset ℚ} (q : Pattern Γ) : cut q ⊤ = q := by
  funext x
  rcases eq_or_lt_of_le (le_top : x ≤ ⊤) with h | h
  · simp [cut, h]
  · simp only [cut, ite_eq_left h]

private theorem assign {𝒰 : Set (Set Z)} (hu : ⋃₀ 𝒰 = univ)
    (Γ : Finset ℚ) (w : Pattern Γ) :
    ∃ O : Set Z, IsOpen O ∧ (∃ U ∈ 𝒰, closure O ⊆ U) ∧
      ((∃ V : Set Z, IsOpen V ∧ (∃ U ∈ 𝒰, closure V ⊆ U) ∧ {g : Z | code Γ g = w} ⊆ V) →
        {g : Z | code Γ g = w} ⊆ O) := by
  by_cases h : ∃ V : Set Z, IsOpen V ∧ (∃ U ∈ 𝒰, closure V ⊆ U) ∧ {g : Z | code Γ g = w} ⊆ V
  · obtain ⟨V, hv, hs, hsub⟩ := h
    exact ⟨V, hv, hs, fun _ ↦ hsub⟩
  · let f : Z := ⟨fun _ ↦ 0, continuous_const⟩
    obtain ⟨U, hU, _⟩ := mem_sUnion.mp (show f ∈ ⋃₀ 𝒰 by rw [hu]; trivial)
    exact ⟨∅, isOpen_empty, ⟨U, hU, by simp⟩, fun h' ↦ (h h').elim⟩

/-- TBE-OP-1890. Every open cover of the pointwise function space on the
closed ordinal interval has a σ-discrete closed refinement. -/
public theorem op1890 : TkachukCpOpenProblems.CpOmegaOnePlusOneSubparacompact := by
  classical
  intro 𝒰 ho hu
  choose O hO hsub hwide using assign hu
  choose χ hχ using colors
  let I := Finset ℚ × ℕ × ℕ
  let F (i : I) (w : Pattern i.1) := closure (piece (O i.1) (χ i.1) i.2.1 i.2.2 w)
  obtain ⟨d, hd⟩ := exists_surjective_nat I
  refine ⟨fun j ↦ Pattern (d j).1, fun j ↦ F (d j), fun j ↦ ?_, eq_univ_iff_forall.mpr ?_⟩
  · refine ⟨discrete (hO _) (hχ _) _ _, fun w ↦ ⟨isClosed_closure, ?_⟩⟩
    obtain ⟨U, hU, hs⟩ := hsub (d j).1 w
    refine ⟨U, hU, (closure_mono ?_).trans hs⟩
    exact fun _ hg ↦ hg.2.1
  intro f
  obtain ⟨Γ, n, hf, hgood⟩ := suited 𝒰 ho hu f
  let q := code Γ f
  have wide (p : K) (hp : p = ⊥ ∨ q p = q ⊤) :
      {g : Z | code Γ g = cut q p} ⊆ O Γ (cut q p) :=
    hwide Γ _ (hgood p hp)
  let A := {p : K | (p = ⊥ ∨ q p = q ⊤) ∧ f ∈ O Γ (cut q p)}
  have hA : A.Nonempty :=
    ⟨⊤, Or.inr rfl, wide ⊤ (Or.inr rfl) (truncate_top q).symm⟩
  let a := wellFounded_lt.min A hA
  have ha : a ∈ A := wellFounded_lt.min_mem A hA
  have hmem : f ∈ piece (O Γ) (χ Γ) n (χ Γ q a) (cut q a) := by
    refine ⟨hf, ha.2, a, rfl, rfl, fun p hp ↦ ⟨wide p hp, fun h ↦ ?_⟩⟩
    exact le_of_not_gt (wellFounded_lt.not_lt_min A (show p ∈ A from ⟨hp, h⟩))
  obtain ⟨j, hj⟩ := hd (Γ, n, χ Γ q a)
  refine mem_iUnion.mpr ⟨j, ?_⟩
  change f ∈ ⋃ i, F (d j) i
  rw [hj]
  exact mem_iUnion.mpr ⟨cut q a, subset_closure hmem⟩

end TopologyByExample.OpenProblems.Resolved.CpOrdinalCover
