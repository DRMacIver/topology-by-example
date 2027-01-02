/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Trace
import all TopologyByExample.Theorems.AlphaTests

/-!
# Finite subdivisions given countably many positive families

If a countable union of parameter sets suffices, the support splits into
finitely many parts up to an orthogonal test. On each part all converging
sets can be coded using just one parameter set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Alpha.Control

variable {X P ι : Type*} [TopologicalSpace X] {x : X} {D S : Set X} {B : P → Set X}

/-- Diagonal unions for all ultrafilters that avoid the tests. -/
def Diagonals (x : X) (D : Set X) : Prop :=
  ∀ μ : Ultrafilter X, Avoids x D μ → D ∈ μ →
    ∃ Y : ℕ → Set X, (∀ n, Y n ∈ μ) ∧ Antitone Y ∧
      ∀ A : ℕ → Set X, (∀ n, A n ⊆ Y n) → (∀ n, Converges x (A n)) →
        Converges x (⋃ n, A n)

private theorem test_mono {U V : Set X} (h : U ⊆ V) (hv : V ∈ Tests.testFamily x D) :
    U ∈ Tests.testFamily x D :=
  fun A ha hl ↦ (hv A ha hl).subset (inter_subset_inter Subset.rfl h)

private theorem test_union {U V : Set X} (hu : U ∈ Tests.testFamily x D)
    (hv : V ∈ Tests.testFamily x D) : U ∪ V ∈ Tests.testFamily x D := by
  intro A ha hl
  rw [inter_union_distrib_left]
  exact (hu A ha hl).union (hv A ha hl)

/-- Compactness modulo the tests. If every ultrafilter concentrated on S
and avoiding all tests contains some member of a family, finitely many
members suffice to cover S except for a test. -/
theorem finite_cover {Q : Set ι} (A : ι → Set X)
    (h : ∀ μ, Avoids x D μ → S ∈ μ → ∃ i ∈ Q, A i ∈ μ) :
    ∃ F ⊆ Q, F.Finite ∧ (S \ ⋃ i ∈ F, A i) ∈ Tests.testFamily x D := by
  by_contra hn
  let gap (F : Set ι) := S \ ⋃ i ∈ F, A i
  have small {E : Set X} (he : E ⊆ ∅) : E ∈ Tests.testFamily x D :=
    fun _ _ _ ↦ finite_empty.subset (inter_subset_right.trans he)
  let L : Filter X := {
    sets := {U | ∃ F ⊆ Q, F.Finite ∧ gap F \ U ∈ Tests.testFamily x D}
    univ_sets := ⟨∅, empty_subset _, finite_empty, small fun z hz ↦ (hz.2 (mem_univ z)).elim⟩
    sets_of_superset := by
      rintro U V ⟨F, hf, hfin, he⟩ huv
      exact ⟨F, hf, hfin, test_mono (sdiff_subset_sdiff Subset.rfl huv) he⟩
    inter_sets := by
      rintro U V ⟨F, hf, hfin, he⟩ ⟨G, hg, hgin, he'⟩
      refine ⟨F ∪ G, union_subset hf hg, hfin.union hgin, test_mono ?_ (test_union he he')⟩
      intro z hz
      by_cases hu : z ∈ U
      · exact .inr ⟨⟨hz.1.1, fun h ↦ hz.1.2 (biUnion_mono subset_union_right
          (fun _ _ ↦ Subset.rfl) h)⟩, fun hv ↦ hz.2 ⟨hu, hv⟩⟩
      exact .inl ⟨⟨hz.1.1, fun h ↦ hz.1.2 (biUnion_mono subset_union_left
        (fun _ _ ↦ Subset.rfl) h)⟩, hu⟩ }
  have : NeBot L := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    rintro ⟨F, hf, hfin, he⟩
    have he' : gap F \ ∅ ∈ Tests.testFamily x D := he
    rw [sdiff_empty] at he'
    exact hn ⟨F, hf, hfin, he'⟩
  let μ := Ultrafilter.of L
  have hμ : (μ : Filter X) ≤ L := Ultrafilter.of_le L
  have ha : Avoids x D μ := by
    intro Z hz ht
    apply Ultrafilter.compl_mem_iff_notMem.mp _ hz
    exact hμ ⟨∅, empty_subset _, finite_empty, test_mono
      (fun _ he ↦ not_not.mp he.2) ht⟩
  have hs : S ∈ μ := hμ ⟨∅, empty_subset _, finite_empty,
    small fun _ hz ↦ (hz.2 hz.1.1).elim⟩
  obtain ⟨i, hi, hAi⟩ := h μ ha hs
  apply Ultrafilter.compl_mem_iff_notMem.mp _ hAi
  exact hμ ⟨{i}, singleton_subset_iff.mpr hi, finite_singleton _, small fun z hz ↦
    (hz.1.2 (mem_iUnion₂.mpr ⟨i, rfl, not_not.mp hz.2⟩)).elim⟩

/-- An indexed family of patches cofinal on S has a finite subdivision
of S on which the individual patches suffice. -/
theorem Diagonals.subdivision (h : Diagonals x D) (hs : S ⊆ D)
    {U : Set (Set P)} (hu : U.Countable) (hc : Codes x B S (⋃₀ U)) :
    ∃ F : Set (Set X × Set P), F.Finite ∧
      (∀ t ∈ F, t.1 ⊆ S ∧ t.2 ∈ U ∧ Codes x B t.1 t.2) ∧
      (S \ ⋃ t ∈ F, t.1) ∈ Tests.testFamily x D := by
  let Q := {t : Set X × Set P | t.1 ⊆ S ∧ t.2 ∈ U ∧ Codes x B t.1 t.2}
  suffices hh : ∀ μ, Avoids x D μ → S ∈ μ → ∃ t ∈ Q, t.1 ∈ μ by
    obtain ⟨F, hf, hfin, ht⟩ := finite_cover Prod.fst hh
    exact ⟨F, hfin, fun _ he ↦ hf he, ht⟩
  intro μ ha hμ
  obtain ⟨Y, hy, -, hdiag⟩ := h μ ha (μ.mem_of_superset hμ hs)
  obtain ⟨_, ⟨V, hv, -⟩, -⟩ := hc ∅ (empty_subset _) countable_empty
    fun _ _ ↦ finite_empty.sdiff
  obtain ⟨v, he⟩ := hu.exists_eq_range ⟨V, hv⟩
  subst U
  by_contra hn
  have miss (n : ℕ) : ¬Codes x B (S ∩ Y n) (v n) :=
    fun hcode ↦ hn ⟨(S ∩ Y n, v n), ⟨inter_subset_left, mem_range_self n, hcode⟩,
      inter_mem hμ (hy n)⟩
  unfold Codes at miss
  push Not at miss
  choose A hA hAc hl hbad using miss
  obtain ⟨p, ⟨_, ⟨n, rfl⟩, hp⟩, hsub⟩ := hc (⋃ i, A i)
    (iUnion_subset fun i ↦ (hA i).trans inter_subset_left) (countable_iUnion hAc)
    (hdiag A (fun i ↦ (hA i).trans inter_subset_right) hl)
  exact hbad n p hp ((subset_iUnion A n).trans hsub)

end TopologyByExample.Alpha.Control
