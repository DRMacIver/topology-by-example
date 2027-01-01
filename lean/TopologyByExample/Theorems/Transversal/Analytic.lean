/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Positive
public import TopologyByExample.Theorems.Transversal.Product.AllRows
public import TopologyByExample.Theorems.Transversal.Negative
public import TopologyByExample.Theorems.AlphaControl.Descriptive
public import TopologyByExample.Theorems.AlphaOpenCodes
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The full transversal dichotomy from analytic codes

The choice of positive or negative presentation may vary with the matrix.
Analyticity of sequence convergence suffices, as does analyticity of the
topology on countable subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X} {s : ℕ → Set X}

/-- On this one matrix, analytic codes promote one hit on every row of
every thinning to almost all points on every row of the original. -/
theorem Transversal.HasFull.of_analytic (h : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ range f)
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    ∃ A, Converges x A ∧ Captures s A .one := by
  rcases ha with ha | ha
  · obtain ⟨P, t, hp, B, ho, hb, hc⟩ := Tests.positive_family ha
    exact h.of_positive hs hd her (B := B)
      (fun K hk ↦ by
        have : PolishSpace K := hk.polishSpace
        infer_instance) (fun z _ ↦ ho z) hb fun A hA _ hl ↦ hc A hA hl
  obtain ⟨P, t, hp, B, ho, hb⟩ := Tests.negative_family (testedBy_avoidingFamily x f) ha
  exact h.of_negative hs hd her (B := B)
    (fun K hk ↦ by
      have : PolishSpace K := hk.polishSpace
      infer_instance) (fun z _ ↦ ho z) hb

/-- A single enumeration of the space suffices, with repetitions allowed. -/
theorem allRowsAt_of_analytic (hf : Surjective f)
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    AllRowsAt x := by
  apply allRowsAt_iff_disjoint.mpr
  intro s hs hd ht
  obtain ⟨A, hl, hc⟩ := HasFull.of_analytic ht hs hd (fun _ _ _ ↦ hf _) ha
  exact ⟨A, hl, hc⟩

theorem fullAt_of_analytic (hf : Surjective f)
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    FullAt x :=
  (allRowsAt_of_analytic hf ha).unrestricted.fullAt

/-- The choice of code may be made on each countable support separately. -/
theorem allRowsAt_of_analytic_supports
    (ha : ∀ f : ℕ → X, Injective f → x ∈ range f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    AllRowsAt x := by
  apply allRowsAt_iff_disjoint.mpr
  intro s hs hd ht
  let D := insert x (⋃ i, s i)
  have : Countable D := ((countable_iUnion fun i ↦ (hs i).1).insert x).to_subtype
  have : Infinite D := ((hs 0).2.1.mono (show s 0 ⊆ D from
    (subset_iUnion s 0).trans (subset_insert _ _))).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let g : ℕ → X := fun n ↦ e n
  have hin : Injective g := Subtype.val_injective.comp e.injective
  have sub : D ⊆ range g := fun z hz ↦
    ⟨e.symm ⟨z, hz⟩, congrArg Subtype.val (e.apply_symm_apply ⟨z, hz⟩)⟩
  obtain ⟨A, hl, hc⟩ := HasFull.of_analytic ht hs hd
    (fun i ↦ (subset_iUnion s i).trans ((subset_insert _ _).trans sub))
    (ha g hin (sub (mem_insert _ _)))
  exact ⟨A, hl, hc⟩

theorem fullAt_of_analytic_supports
    (ha : ∀ f : ℕ → X, Injective f → x ∈ range f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    FullAt x :=
  (allRowsAt_of_analytic_supports ha).unrestricted.fullAt

/-- Analyticity of sequence convergence on every countable support suffices. -/
theorem fullAt_of_analytic_sequences
    (ha : ∀ f : ℕ → X, Injective f → x ∈ range f → AnalyticSet (convergentSequences x f)) :
    FullAt x :=
  fullAt_of_analytic_supports fun g hi hx ↦
    .inl ((analytic_sequences_iff x g).mp (ha g hi hx))

/-- A countable space with analytic topology has the full transversal dichotomy. -/
theorem full_of_analytic_openCodes (hf : Surjective f) (ha : AnalyticSet (openCodes f)) :
    FullTransversalDichotomy X :=
  ⟨fun x ↦ fullAt_of_analytic hf (.inr (analytic_avoidingFamily_of_openCodes (hf x) ha))⟩

/-- It suffices to have analytic topology on every countable subspace. -/
theorem full_of_analytic_subspaces (ha : ∀ f : ℕ → X, Injective f → AnalyticSet (openCodes f)) :
    FullTransversalDichotomy X :=
  ⟨fun _ ↦ fullAt_of_analytic_supports fun g hi hx ↦
    .inr (analytic_avoidingFamily_of_openCodes hx (ha g hi))⟩

end TopologyByExample.Alpha
