/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Dichotomy
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Convergence in countable spaces with analytic topology

Under α₄, analytic convergence at every point is equivalent to α₁.
Otherwise, if α₄ still holds, there is one point exhibiting complete
coanalytic convergence for every enumeration of the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

open Obstruction

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- One can pass directly from the code for open sets to Polish tests. -/
theorem tests_of_analytic_openCodes (hx : x ∈ range f) (ha : AnalyticSet (openCodes f)) :
    ∃ (P : Type) (_ : TopologicalSpace P) (_ : PolishSpace P) (B : P → Set X),
      (∀ z, IsOpen {p | z ∈ B p}) ∧ TestedBy x (range f) B :=
  Tests.negative_family (testedBy_avoidingFamily x f)
    (analytic_avoidingFamily_of_openCodes hx ha)

/-- On the α₄ side of the hierarchy, the upper tier can be recognized
by the complexity of convergence alone. -/
theorem analytic_openCodes_convergence (hf : Surjective f) (ha : AnalyticSet (openCodes f))
    (h : Space .four X) :
    List.TFAE [Space .one X, Space .two X, ∀ x : X, CountablyTested x univ,
      ∀ x, AnalyticSet (codes (convergingFamily x f)),
      ∀ x, AnalyticSet (convergentSequences x f)] := by
  tfae_have 1 → 2 := fun h ↦ h.weaken (by decide)
  tfae_have 2 → 3 := fun h x ↦
    (show Selects .two x from h.out x).countablyTested_of_analytic_opens hf ha
  tfae_have 3 → 1 := fun h ↦ ⟨fun x ↦ (h x).one⟩
  tfae_have 2 ↔ 4 := by
    have he (x) : Selects .two x ↔ AnalyticSet (TallIdeal.codes (convergingFamily x f)) := by
      obtain ⟨P, u, hp, B, ho, hb⟩ := tests_of_analytic_openCodes (hf x) ha
      have h₄ : Selects .four x := h.out x
      have eq := (hb.dichotomy (fun z _ ↦ ho z) (h₄.on (range f))).out 1 4
      exact ⟨fun h ↦ eq.mp (h.on _), fun hc s hs ↦ eq.mpr hc s hs
        (fun _ _ _ ↦ hf _)⟩
    exact ⟨fun h x ↦ (he x).mp (h.out x), fun h ↦ ⟨fun x ↦ (he x).mpr (h x)⟩⟩
  tfae_have 4 ↔ 5 := forall_congr' fun x ↦ (analytic_sequences_iff x f).symm
  tfae_finish

/-- One point witnesses the third gap and complete coanalytic convergence
in every enumeration of the space. No separation assumption is required. -/
theorem analytic_openCodes_third_gap (hf : Surjective f) (ha : AnalyticSet (openCodes f))
    (h : Space .four X) (hn : ¬ Space .two X) :
    ∃ x : X, Selects .three x ∧ ¬ Selects .two x ∧
      ∀ e : ℕ → X, Surjective e →
        AnalyticSet (codes (convergingFamily x e))ᶜ ∧ AnalyticSet (convergentSequences x e)ᶜ ∧
        ∃ i : Edge → ℕ, Injective (e ∘ i) ∧ ReadsTrees x (e ∘ i) := by
  have : Nonempty X := ⟨f 0⟩
  obtain ⟨x, hx⟩ := exists_profile_point X
  have h₄ : Selects .four x := h.out x
  have h₂ : ¬ Selects .two x := mt (hx .two).mp hn
  have he (e : ℕ → X) (hs : Surjective e) :
      ∃ (P : Type) (_ : TopologicalSpace P) (_ : PolishSpace P) (B : P → Set X),
        (∀ z, IsOpen {p | z ∈ B p}) ∧ TestedBy x (range e) B :=
    tests_of_analytic_openCodes (hs x) (analytic_openCodes_of_subset ha fun z _ ↦ hf z)
  refine ⟨x, ?_, h₂, fun e hs ↦ ?_⟩
  · obtain ⟨P, u, hp, B, ho, hb⟩ := he f hf
    exact fun s ht ↦ (hb.levels (fun z _ ↦ ho z)).2.mpr (h₄.on _) s ht (fun _ _ _ ↦ hf _)
  obtain ⟨P, u, hp, B, ho, hb⟩ := he e hs
  have ho' : ∀ z ∈ range e, IsOpen {p | z ∈ B p} := fun z _ ↦ ho z
  exact ⟨hb.analytic_compl_codes ho', hb.analytic_compl_sequences ho',
    (hb.tree_iff ho' (h₄.on _)).mp fun h ↦ h₂ fun s ht ↦ h s ht fun _ _ _ ↦ hs _⟩

end TopologyByExample.Alpha
