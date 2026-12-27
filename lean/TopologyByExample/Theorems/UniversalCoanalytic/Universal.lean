/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Family
public import TopologyByExample.Theorems.UniversalCoanalytic.Seed

/-!
# Universal sets for proper coanalytic subsets of Polish spaces

Use a continuous surjection from Baire space onto the space of parameters.
Borel isomorphisms carry the construction to any uncountable Polish space,
preserving both coanalyticity and non-Borelness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

theorem not_countable_baire : ¬Countable (ℕ → ℕ) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → ℕ)
  obtain ⟨n, hn⟩ := hf fun i ↦ f i i + 1
  exact Nat.succ_ne_self _ (congrFun hn n).symm

/-- Under determinacy for differences of analytic sets there is a coanalytic
relation whose sections are precisely the coanalytic non-Borel sets. -/
theorem universal (hd : DifferenceDeterminacy) {X : Type} [TopologicalSpace X]
    [PolishSpace X] [MeasurableSpace X] [BorelSpace X] (hx : ¬Countable X) :
    ∃ U : Set (X × X), AnalyticSet Uᶜ ∧
      (∀ p : X, AnalyticSet {y | (p, y) ∈ U}ᶜ ∧ ¬MeasurableSet {y | (p, y) ∈ U}) ∧
      ∀ A : Set X, AnalyticSet Aᶜ → ¬MeasurableSet A → ∃ p, {y | (p, y) ∈ U} = A := by
  have : PolishSpace Cantor := {}
  have := polish_parameter
  have := nonempty_parameter
  let _ : MeasurableSpace Parameter := borel Parameter
  have : BorelSpace Parameter := ⟨rfl⟩
  obtain ⟨W, hW, hn⟩ := exists_proper_coanalytic
  obtain ⟨f, hf, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Parameter
  let t : X ≃ᵐ (ℕ → ℕ) := PolishSpace.measurableEquivOfNotCountable hx not_countable_baire
  let e : X ≃ᵐ Cantor := PolishSpace.measurableEquivNatBoolOfNotCountable hx
  let U : Set (X × X) := (fun w ↦ (f (t w.1), e w.2)) ⁻¹' family W
  have hU : AnalyticSet Uᶜ := coanalytic_preimage_of_measurable
    ((hf.measurable.comp (t.measurable.comp measurable_fst)).prodMk
      (e.measurable.comp measurable_snd)) (coanalytic_family hW)
  refine ⟨U, hU, fun p ↦ ⟨coanalytic_preimage_of_continuous
    (continuous_const.prodMk continuous_id) hU, ?_⟩, fun A hA hm ↦ ?_⟩
  · intro hm
    have he : e.symm ⁻¹' {y | (p, y) ∈ U} = {y | (f (t p), y) ∈ family W} := by
      ext
      simp [U]
    exact family_nonborel hn (f (t p)) (he ▸ e.symm.measurable hm)
  · have hA' := coanalytic_preimage_of_measurable e.symm.measurable hA
    have hn' : ¬MeasurableSet (e.symm ⁻¹' A) := by
      intro h
      have he : e ⁻¹' (e.symm ⁻¹' A) = A := by ext; simp
      exact hm (he ▸ e.measurable h)
    obtain ⟨a, ha⟩ := family_exhaustive hd hW hn hA' hn'
    obtain ⟨p, hp⟩ := hs.comp t.surjective a
    refine ⟨p, ?_⟩
    change e ⁻¹' {y | ((f ∘ t) p, y) ∈ family W} = A
    rw [hp, ha]
    ext
    simp

end TopologyByExample.UniversalCoanalytic
