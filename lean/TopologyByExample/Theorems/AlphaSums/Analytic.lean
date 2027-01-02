/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Obstruction
public import TopologyByExample.Theorems.AlphaControl.Positive
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Two timing tests for the two levels of analytic spaces

For a point with positive or negative analytic data on every countable
support, all well-founded sums of P⁺ timing ideals detect α₄. Density
on one cone of the Baire tree detects α₂. These are the two possible
nontrivial tests supplied by the five α-properties in this setting.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal TopologicalSpace MeasureTheory

namespace TopologyByExample.Alpha.Timing

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X} {J : Set (Set ℕ)}
  {k : Kind}

/-- Transfer a support-by-support equivalence to arbitrary offers. -/
theorem static_iff_of_on (hj : Law J)
    (h : ∀ f : ℕ → X, x ∈ range f → (On x (range f) J ↔ SelectsOn k x (range f))) :
    Static x (· ∉ J) ↔ Selects k x := by
  rw [static_iff_on hj]
  constructor
  · intro ht s hs he
    have hc := countable_iUnion fun i ↦ (hs i).1
    obtain ⟨f, hf⟩ := (hc.insert x).exists_eq_range (insert_nonempty _ _)
    exact (h f (hf.subset (mem_insert _ _))).mp (ht _ (countable_range f)) s hs
      (fun i ↦ (subset_iUnion s i).trans ((subset_insert _ _).trans hf.subset)) he
  intro ht D hc
  obtain ⟨f, hf⟩ := (hc.insert x).exists_eq_range (insert_nonempty _ _)
  exact ((h f (hf.subset (mem_insert _ _))).mpr (ht.on _)).mono
    ((subset_insert _ _).trans hf.subset)

/-- The two tests on just one countable support. -/
theorem analytic_tests
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f)))
    (e : ℕ ≃ List ℕ) :
    (On x (range f) (nwd e) ↔ SelectsOn .two x (range f)) ∧
      ∀ I, Law I → Iterated I → (On x (range f) I ↔ SelectsOn .four x (range f)) := by
  rcases ha with hp | hn
  · have he : SelectsOn .four x (range f) → SelectsOn .two x (range f) :=
      fun h ↦ (h.countablyTested_of_four_analytic_convergence hp).selectsOn.weaken (by decide)
    exact ⟨⟨fun h ↦ he (h.four (law_nwd e)), on_of_two (law_nwd e)⟩,
      fun _ hj _ ↦ ⟨fun h ↦ h.four hj, fun h ↦ on_of_two hj (he h)⟩⟩
  obtain ⟨P, t, hP, B, ho, hb⟩ := Tests.negative_family (testedBy_avoidingFamily x f) hn
  refine ⟨hb.nwd_iff_two e (fun z _ ↦ ho z), fun _ ↦ on_iff_four hb (fun z _ ↦ ho z) ?_⟩
  intro K hk
  have : PolishSpace K := hk.polishSpace
  infer_instance

/-- One Fσδ rule detects α₂, while all well-founded sums of P⁺ rules
detect α₄. The polarity of the analytic hypothesis may vary. -/
theorem analytic_timing
    (ha : ∀ g : ℕ → X, x ∈ range g →
      AnalyticSet (codes (convergingFamily x g)) ∨ AnalyticSet (codes (avoidingFamily x g)))
    (e : ℕ ≃ List ℕ) :
    (Static x (· ∉ nwd e) ↔ Selects .two x) ∧
      ∀ I, Law I → Iterated I → (Static x (· ∉ I) ↔ Selects .four x) :=
  ⟨static_iff_of_on (law_nwd e) fun g hg ↦ (analytic_tests (ha g hg) e).1,
    fun I hI h ↦ static_iff_of_on hI fun g hg ↦ (analytic_tests (ha g hg) e).2 I hI h⟩

/-- Analyticity of the topology alone suffices on a countable space. -/
theorem openCodes_timing (hf : Surjective f) (ha : AnalyticSet (openCodes f))
    (x : X) (e : ℕ ≃ List ℕ) :
    (Static x (· ∉ nwd e) ↔ Selects .two x) ∧
      ∀ I, Law I → Iterated I → (Static x (· ∉ I) ↔ Selects .four x) :=
  analytic_timing (fun g hg ↦ .inr (analytic_avoidingFamily_of_openCodes hg
    (analytic_openCodes_of_subset ha (by rw [hf.range_eq]; exact subset_univ _)))) e

/-- In particular no Fσ timing ideal can distinguish α₄ from α₂ at
the third gap by requiring more than α₄. -/
theorem static_iff_four_of_sigmaCompact (hf : Surjective f) (ha : AnalyticSet (openCodes f))
    (hj : Law J) (hc : IsSigmaCompact (codes J)) : Static x (· ∉ J) ↔ Selects .four x := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ List ℕ) := nonempty_equiv_of_countable
  exact (openCodes_timing hf ha x e).2 J hj (iterated_of_pPlus hj (pPlus_of_sigmaCompact hj hc))

end TopologyByExample.Alpha.Timing
