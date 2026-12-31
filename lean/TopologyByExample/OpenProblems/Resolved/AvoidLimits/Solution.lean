/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AvoidLimits.Terms
import TopologyByExample.OpenProblems.Resolved.TowerCH
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic

/-!
# Omitting a function from the closure under ultrafilter limits

A nonmeasurable function differs somewhere from the measurable value
selected for each term. Hence ruling out that term is dense among
infinite sets of indices. There are at most continuum many terms, so
under CH a single free ultrafilter meets all the requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.AvoidLimits

open Set Filter Topology
open Cardinal hiding univ

open PLimitClosure TopologicalSpace

variable {X L : Type} [MeasurableSpace X]

theorem size_terms (h : #L ≤ 𝔠) : #(Term L) ≤ 𝔠 := by
  have h1 : (1 : Cardinal.{0}) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
  refine (mk_le_of_injective Term.code_injective).trans ?_
  rw [← power_def, mk_list_eq_aleph0, mk_option, mk_option]
  exact (power_le_power_right (add_le_of_le aleph0_le_continuum
    (add_le_of_le aleph0_le_continuum h h1) h1)).trans_eq continuum_power_aleph0

/-- One ultrafilter suffices for all terms over the prescribed measurable functions. -/
theorem avoid_family [Nonempty L] (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (y : X → Circle)
    (hy : ¬ Measurable y) (f : L → X → Circle) (hL : #L ≤ 𝔠) (hf : ∀ i, Measurable (f i)) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧
      ∃ S : Set (X → Circle), y ∉ S ∧ (∀ i, f i ∈ S) ∧
        ∀ F : ℕ → X → Circle, (∀ n, F n ∈ S) →
          (fun x ↦ limUnder (p : Filter ℕ) (fun n ↦ F n x)) ∈ S := by
  have : Nonempty (Term L) := ⟨.base (Classical.arbitrary L)⟩
  let D (t : Term L) := {B : Set ℕ | ∀ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite →
    B ∈ p → value f t p ≠ y}
  have hd (t : Term L) (A : Set ℕ) (hA : A.Infinite) :
      ∃ B ⊆ A, B.Infinite ∧ B ∈ D t := by
    obtain ⟨B, u, hu, hb, he⟩ := decides hf t (Stream.fixed X hA)
    obtain ⟨x, hx⟩ : ∃ x, u x ≠ y x := by
      by_contra! h
      exact hy (funext h ▸ hu)
    refine ⟨B.carrier x, (hb x).trans (Stream.fixed_subset hA x), B.infinite x,
      fun p hp hm e ↦ hx ?_⟩
    exact (he x p hp hm).symm.trans (congrFun e x)
  obtain ⟨p, hp, hD⟩ := TowerRecursion.exists_generic_ultrafilter hCH (size_terms hL) D hd
  refine ⟨p, hp, range fun t ↦ value f t p, ?_, fun i ↦ ⟨.base i, rfl⟩, fun F hF ↦ ?_⟩
  · rintro ⟨t, e⟩
    obtain ⟨B, hm, hh⟩ := hD t
    exact hh p hp hm e
  choose t ht using hF
  refine ⟨.lim t, ?_⟩
  rw [← funext ht]
  rfl

/-- On a separable space, under CH there is a free ultrafilter for which closing the
continuous circle-valued functions under pointwise limits omits the given non-Borel function. -/
theorem avoid [TopologicalSpace X] [SeparableSpace X] [BorelSpace X]
    (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (y : X → Circle) (hy : ¬ Measurable y) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧
      ∃ S : Set (X → Circle), y ∉ S ∧ (∀ f : X → Circle, Continuous f → f ∈ S) ∧
        ∀ F : ℕ → X → Circle, (∀ n, F n ∈ S) →
          (fun x ↦ limUnder (p : Filter ℕ) (fun n ↦ F n x)) ∈ S := by
  obtain ⟨s, hs, hd⟩ := exists_countable_dense X
  have := hs.to_subtype
  have h : #C(X, Circle) ≤ 𝔠 := by
    let r (f : C(X, Circle)) (x : s) := Complex.arg (f x)
    have hi : Function.Injective r := by
      intro f g e
      apply ContinuousMap.coe_injective
      refine Continuous.ext_on hd f.continuous g.continuous fun x hx ↦ ?_
      exact Circle.leftInverse_exp_arg.injective (congrFun e ⟨x, hx⟩)
    refine (mk_le_of_injective hi).trans ?_
    rw [← power_def, mk_real]
    exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0
  obtain ⟨p, hp, S, hs, hc, hl⟩ := avoid_family hCH y hy (fun f : C(X, Circle) ↦ ⇑f) h
    fun f ↦ f.continuous.measurable
  exact ⟨p, hp, S, hs, fun f hf ↦ hc ⟨f, hf⟩, hl⟩

end TopologyByExample.OpenProblems.Resolved.AvoidLimits
