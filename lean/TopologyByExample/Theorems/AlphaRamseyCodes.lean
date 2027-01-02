/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaAnalyticSequences
public import TopologyByExample.Theorems.AlphaFourthGap
public import TopologyByExample.Theorems.AlphaIteratedLimits
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Data.Nat.Pairing

/-!
# Analytic codes rule out the fourth gap

One may use either the convergent or the divergent sequences of indices
on each support. A continuous map reads off the paired diagonal selected
by an infinite set. In the Fréchet–Urysohn case we obtain the full
iterated-limit Ramsey property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X} {f : ℕ → X}

/-- A single support containing the matrix suffices. -/
theorem baireMeasurableSet_pairColor
    (ha : AnalyticSet (convergentSequences x f) ∨ AnalyticSet (convergentSequences x f)ᶜ)
    (hs : ∀ i j, s i j ∈ range f) : BaireMeasurableSet (pairColor x s) := by
  choose g hg using hs
  let r (A : Ellentuck) (n : ℕ) := g (enumeration A (2 * n)) (enumeration A (2 * n + 1))
  have hr : Continuous r := by
    refine continuous_pi fun n ↦ ?_
    exact (continuous_of_discreteTopology (f := uncurry g)).comp
      (((continuous_apply (2 * n)).comp continuous_enumeration).prodMk
        ((continuous_apply (2 * n + 1)).comp continuous_enumeration))
  have he : pairColor x s = r ⁻¹' (convergentSequences x f) := by
    ext A
    have hf : f ∘ r A = paired s (enumeration A) := funext fun n ↦ hg _ _
    change Tendsto _ _ _ ↔ Tendsto (f ∘ r A) _ _
    rw [hf]
  rw [he]
  rcases ha with h | h
  · exact baireMeasurableSet_preimage_analytic hr h
  simpa only [preimage_compl, compl_compl] using
    (baireMeasurableSet_preimage_analytic hr h).compl

/-- One can test regularity using only injective enumerations. -/
theorem baire_pairColor_of_analytic_sequences
    (ha : ∀ f : ℕ → X, Injective f →
      AnalyticSet (convergentSequences x f) ∨ AnalyticSet (convergentSequences x f)ᶜ)
    (s : ℕ → ℕ → X) : BaireMeasurableSet (pairColor x s) := by
  let g := uncurry s ∘ Nat.unpair
  have hg (i j) : s i j ∈ range g :=
    ⟨Nat.pair i j, by simp only [g, comp_apply, Nat.unpair_pair, uncurry_apply_pair]⟩
  rcases (range g).finite_or_infinite with hf | hi
  · refine baireMeasurableSet_pairColor (Or.inl (analytic_sequences_of_range ?_)) hg
    have he : {u : ℕ → ℕ | Converges x (range (g ∘ u))} = univ :=
      eq_univ_of_forall fun u _ _ ↦ (hf.subset (range_comp_subset_range u g)).sdiff
    rw [he]
    exact isClosed_univ.analyticSet
  have : Infinite (range g) := hi.to_subtype
  have : Countable (range g) := (countable_range g).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ range g) := nonempty_equiv_of_countable
  let f : ℕ → X := fun n ↦ e n
  have hf : Injective f := Subtype.val_injective.comp e.injective
  exact baireMeasurableSet_pairColor (ha f hf) fun i j ↦
    ⟨e.symm ⟨_, hg i j⟩, congrArg Subtype.val (e.apply_symm_apply ⟨_, hg i j⟩)⟩

/-- At an α₄ point with analytic or coanalytic convergence on each
injectively enumerated support, α₃ holds. -/
theorem Selects.three_of_analytic_sequences (h : Selects .four x)
    (ha : ∀ f : ℕ → X, Injective f →
      AnalyticSet (convergentSequences x f) ∨ AnalyticSet (convergentSequences x f)ᶜ) :
    Selects .three x :=
  h.three_of_pairColor fun s _ _ ↦ baire_pairColor_of_analytic_sequences ha s

/-- Analyticity can vary in polarity from support to support. -/
theorem Selects.three_of_analytic (h : Selects .four x)
    (ha : ∀ f : ℕ → X, Injective f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    Selects .three x :=
  h.three_of_analytic_sequences fun f hf ↦ analytic_sequences_or_compl (ha f hf)

/-- Ramsey selection amounts to α₄ and idempotence of sequential closure. -/
theorem ramsey_iff_of_analytic_sequences
    (ha : ∀ (x : X) (f : ℕ → X), Injective f →
      AnalyticSet (convergentSequences x f) ∨ AnalyticSet (convergentSequences x f)ᶜ) :
    Ramsey X ↔ Space .four X ∧ ∀ A : Set X, IsSeqClosed (seqClosure A) :=
  ramsey_iff_of_pairColor fun x ↦ baire_pairColor_of_analytic_sequences (ha x)

/-- Strong selection gives full Ramsey selection if the sequence codes
on all countable supports are analytic or coanalytic. -/
theorem ramsey_of_analytic_sequences (h : StronglyFrechetUrysohn X)
    (ha : ∀ (x : X) (f : ℕ → X), Injective f →
      AnalyticSet (convergentSequences x f) ∨ AnalyticSet (convergentSequences x f)ᶜ) :
    Ramsey X :=
  h.ramsey_of_pairColor fun x ↦ baire_pairColor_of_analytic_sequences (ha x)

/-- In a Fréchet–Urysohn space the same condition turns α₄ into the
iterated-limit Ramsey property. -/
theorem ramsey_of_analytic [FrechetUrysohnSpace X] [Space .four X]
    (ha : ∀ (x : X) (f : ℕ → X), Injective f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    Ramsey X :=
  ramsey_of_analytic_sequences StronglyFrechetUrysohn.of_alphaFour fun x f hf ↦
    analytic_sequences_or_compl (ha x f hf)

end TopologyByExample.Alpha
