/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Partial
public import TopologyByExample.Theorems.BorelGaps.Topology
public import TopologyByExample.Theorems.BorelGaps.Single.Networks
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaOpenCodes

/-!
# Finite deletions on countable supports

One countable subspace contains the rows and the limit. Its
convergence relation controls all the hits on this array, including
those by converging sets in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Function Control

variable {X : Type} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Analyticity of both codes gives a countable k-network. -/
theorem countableKNetwork_of_analytic_convergence [FrechetUrysohnSpace X]
    (hf : Surjective f) (ho : AnalyticSet (openCodes f))
    (hs : ∀ x : X, AnalyticSet (convergentSequences x f)) :
    CountableKNetwork X := by
  have := hf.countable
  exact countableCsStar_iff_countableKNetwork.mp (countableCsStar_of_limitIdeals
    ((generated_iff_analytic_convergence hf).mpr ⟨ho, hs⟩))

/-- The full transversal hypothesis yields simultaneous cofinite capture
on every row if each countable subspace has analytic topology. -/
theorem allRowsAt_of_analytic_subspaces
    (h : ∀ D : Set X, D.Countable → D.Nonempty →
      ∃ e : ℕ → D, Surjective e ∧ AnalyticSet (openCodes e)) : AllRowsAt x := by
  apply allRowsAt_of_analytic_supports
  intro g _ hx
  obtain ⟨e, he, ha⟩ := h (range g) (countable_range g) ⟨x, hx⟩
  have heq : openCodes g = openCodes (rangeFactorization g) := by
    ext z
    constructor
    · rintro ⟨U, hu, hz⟩
      exact ⟨_, hu.preimage continuous_subtypeVal, hz⟩
    rintro ⟨V, hv, hz⟩
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    exact ⟨U, hu, hz⟩
  refine Or.inr (analytic_avoidingFamily_of_openCodes hx ?_)
  rw [heq]
  exact analytic_openCodes_of_subset ha (by rw [he.range_eq]; exact subset_univ _)

/-- A single choice of finite deletions in the rows defeats every
converging set if infinite capture fails. The rows can overlap. -/
theorem cofinite_thinning_of_analytic_subspaces
    (h : ∀ D : Set X, D.Countable → D.Nonempty →
      FrechetUrysohnSpace D ∧ ∃ e : ℕ → D, Surjective e ∧ AnalyticSet (openCodes e))
    (s : ℕ → Set X) (hs : ∀ n, (s n).Countable ∧ Converges x (s n))
    (hn : ¬ ∃ A, Converges x A ∧ Captures s A .three) :
    ∃ t : ℕ → Set X, (∀ n, t n ⊆ s n ∧ (s n \ t n).Finite) ∧
      ∀ A, Converges x A → ¬ Captures t A .four := by
  let D := insert x (⋃ n, s n)
  let y : D := ⟨x, mem_insert _ _⟩
  obtain ⟨hf, e, he, ha⟩ := h D ((countable_iUnion fun n ↦ (hs n).1).insert x) ⟨x, y.property⟩
  let i : D → X := Subtype.val
  let r (n) := i ⁻¹' s n
  have hi : Injective i := Subtype.val_injective
  have hc : ∀ A, Converges x (i '' A) ↔ Converges y A :=
    converges_image_iff IsEmbedding.subtypeVal rfl
  have hr (n) : i '' r n = s n := image_preimage_eq_of_subset fun a h ↦
    ⟨⟨a, Or.inr (mem_iUnion.mpr ⟨n, h⟩)⟩, rfl⟩
  have hrn : ¬ ∃ A, Converges y A ∧ Captures r A .three := by
    rintro ⟨A, hA, hC⟩
    apply hn
    refine ⟨i '' A, (hc _).mpr hA, ?_⟩
    simpa only [Captures, ← hr, ← image_inter hi, infinite_image_iff hi.injOn] using hC
  obtain ⟨t, ht, ht'⟩ := cofinite_thinning he (analytic_avoidingFamily_of_openCodes (he y) ha)
    r (fun n ↦ (hc _).mp (by rw [hr]; exact (hs n).2)) hrn
  refine ⟨fun n ↦ i '' t n, fun n ↦ ?_, fun A hA hC ↦ ?_⟩
  · rw [← hr n, ← image_sdiff hi]
    exact ⟨image_mono (ht n).1, (ht n).2.image i⟩
  apply ht' (i ⁻¹' A) ((hc _).mp (hA.subset (image_preimage_subset _ _)))
  simp only [Captures] at hC ⊢
  apply hC.mono
  rintro n ⟨z, ⟨a, ha, rfl⟩, hza⟩
  exact ⟨a, ha, hza⟩

end TopologyByExample.Alpha.Transversal.Separation
