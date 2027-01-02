/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Path
public import TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Analytic positive codes collapse the α-hierarchy

Under a Polish parametrisation cofinal for converging sets, α₄ suffices
to obtain countable control. On a countable support this includes
analyticity of the codes of the converging sets themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X} {f : ℕ → X}

/-- The weakest of the five selection conditions already implies countable
control if countable converging subsets are contained in members of a
Polish family of converging sets with open membership. Neither the support
nor the individual members of the family need be countable. -/
theorem SelectsOn.countablyTested_of_four_positive
    {P : Type*} [TopologicalSpace P] [PolishSpace P] {B : P → Set X}
    (h : SelectsOn .four x D) (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p})
    (hf : ∀ p, Converges x (B p))
    (hc : ∀ A ⊆ D, A.Countable → Converges x A → ∃ p, A ⊆ B p) :
    CountablyTested x D := by
  obtain ⟨p, -⟩ := hc ∅ (empty_subset _) countable_empty fun _ _ ↦ finite_empty.sdiff
  have : Nonempty P := ⟨p⟩
  have hc' : Control.Codes x B D univ := by
    intro A ha hA hl
    obtain ⟨q, hq⟩ := hc A ha hA hl
    exact ⟨q, mem_univ _, hq⟩
  have hd : Control.Diagonals x D := fun _ ha hm ↦ Control.diagonal_unions h
    (fun K hk ↦ by
      have : PolishSpace K := hk.polishSpace
      infer_instance) ho hf hc' ha hm
  obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  refine hd.countablyTested (B := fun t ↦ B (g t))
    (fun z hz ↦ (ho z hz).preimage hg) (fun t ↦ hf (g t)) ?_
  intro A ha hA hl
  obtain ⟨q, hq⟩ := hc A ha hA hl
  obtain ⟨t, rfl⟩ := hgs q
  exact ⟨t, mem_univ _, hq⟩

/-- Analyticity of the family of positive convergence codes turns α₄
into countable control on the range. Repeated entries in the enumeration
are allowed. -/
theorem SelectsOn.countablyTested_of_four_analytic_convergence
    (h : SelectsOn .four x (range f))
    (ha : AnalyticSet (codes (convergingFamily x f))) : CountablyTested x (range f) := by
  obtain ⟨P, t, hp, B, ho, hb, hc⟩ := Tests.positive_family ha
  exact h.countablyTested_of_four_positive (B := B) (fun z _ ↦ ho z) hb
    (fun A hA _ hl ↦ hc A hA hl)

end TopologyByExample.Alpha
