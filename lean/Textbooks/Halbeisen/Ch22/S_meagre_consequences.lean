/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch22.S_eventually_constant_c0

/-!
# Halbeisen 22.S.meagre_consequences: meagre sets, F_σ supersets and co-meagre G_δ subsets

The item makes three claims about meagre subsets of the Baire space `ℕ → ℕ`: the set `C₀` of eventually
constant functions is meagre; every meagre set lies in a meagre `F_σ` set; and the complement of a meagre set
contains a `G_δ` set whose own complement is meagre. The last two rest on one observation: the closure of a
nowhere dense set is nowhere dense, so a meagre set is covered by a countable family of closed nowhere dense
sets. That observation is proved here from Mathlib's `IsNowhereDense.closure`, so the proof does not depend on
any other item. The set `C₀` is the named object of item 22.S.eventually_constant_c0
(`eventuallyConstantFunctions`), imported for its definition only. The notions used are the glossary's
`IsBaireMeagre`, `IsFSigma` and Mathlib's `IsGδ`. A co-meagre set is read as a set whose complement is meagre;
the glossary has no separate name for it, so it is written as `IsBaireMeagre Bᶜ`. No glossary notion used here
drops a condition the item relies on, and no convention or degenerate-case hypothesis is added. Each claim is a
separate theorem.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The sets `{f | f i = c for all i ≥ n}` used to cover `C₀`: for each start `n` and value `c`, the functions
that take the value `c` on the tail `{i | n ≤ i}`. Each is closed and nowhere dense. -/
private def tailConstantAt (n c : ℕ) : Set (ℕ → ℕ) :=
  {f | ∀ i, n ≤ i → f i = c}

private lemma isClosed_tailConstantAt (n c : ℕ) : IsClosed (tailConstantAt n c) := by
  have h : tailConstantAt n c = ⋂ i, ⋂ (_ : n ≤ i), {f : ℕ → ℕ | f i = c} := by
    ext f
    simp [tailConstantAt]
  rw [h]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq (continuous_apply i) continuous_const

/-- An open set that is contained in `tailConstantAt n c` is empty. -/
private lemma not_subset_tailConstantAt {V : Set (ℕ → ℕ)} (hV : IsOpen V) (hne : V.Nonempty) (n c : ℕ) :
    ¬ V ⊆ tailConstantAt n c := by
  obtain ⟨f, hf⟩ := hne
  intro hsub
  have hmem : V ∈ nhds f := hV.mem_nhds hf
  rw [nhds_pi, Filter.mem_pi] at hmem
  obtain ⟨I, hI, t, ht, hIt⟩ := hmem
  obtain ⟨K, hK⟩ := hI.bddAbove
  -- The position `n + K + 1` lies beyond every coordinate constrained by the basic neighbourhood.
  let g : ℕ → ℕ := Function.update f (n + K + 1) (c + 1)
  have hgI : g ∈ I.pi t := by
    refine Set.mem_pi.2 fun i hi => ?_
    have hne' : i ≠ n + K + 1 := by
      have := hK hi
      omega
    show Function.update f (n + K + 1) (c + 1) i ∈ t i
    rw [Function.update_of_ne hne']
    exact mem_of_mem_nhds (ht i)
  have hgV : g ∈ V := hIt hgI
  have hgF : ∀ i, n ≤ i → g i = c := hsub hgV
  have h2 := hgF (n + K + 1) (by omega)
  simp only [g, Function.update_self] at h2
  omega

private lemma isNowhereDenseSet_tailConstantAt (n c : ℕ) : IsNowhereDenseSet (tailConstantAt n c) := by
  rw [isNowhereDenseSet_iff]
  unfold IsNowhereDense
  rw [(isClosed_tailConstantAt n c).closure_eq, eq_empty_iff_forall_notMem]
  intro x hx
  exact not_subset_tailConstantAt isOpen_interior ⟨x, hx⟩ n c interior_subset

/-- Halbeisen 22.S.meagre_consequences. The set `C₀` of eventually constant functions is meagre in the Baire
space. -/
theorem eventuallyConstantFunctions_isBaireMeagre : IsBaireMeagre eventuallyConstantFunctions := by
  refine ⟨range fun p : ℕ × ℕ => tailConstantAt p.1 p.2, ?_, countable_range _, ?_⟩
  · rintro _ ⟨⟨n, c⟩, rfl⟩
    exact isNowhereDenseSet_tailConstantAt n c
  · intro f hf
    have hf' : ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j := hf
    obtain ⟨n, hn⟩ := hf'
    refine ⟨tailConstantAt n (f n), ⟨(n, f n), rfl⟩, fun i hi => hn i n hi le_rfl⟩

/-- Every meagre subset of the Baire space is covered by a countable family of closed nowhere dense sets. -/
private lemma exists_closed_nowhere_dense_cover (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ T : Set (Set (ℕ → ℕ)), T.Countable ∧ (∀ t ∈ T, IsBaireClosed t) ∧
      (∀ t ∈ T, IsNowhereDenseSet t) ∧ A ⊆ ⋃₀ T := by
  obtain ⟨S, hN, hC, hAS⟩ := hA
  refine ⟨closure '' S, hC.image closure, ?_, ?_, ?_⟩
  · rintro _ ⟨N, -, rfl⟩
    exact (isBaireClosed_iff_isClosed _).2 isClosed_closure
  · rintro _ ⟨N, hNS, rfl⟩
    exact (isNowhereDenseSet_iff _).2 (((isNowhereDenseSet_iff N).1 (hN N hNS)).closure)
  · intro x hx
    obtain ⟨N, hNS, hxN⟩ := hAS hx
    exact ⟨closure N, ⟨N, hNS, rfl⟩, subset_closure hxN⟩

/-- Halbeisen 22.S.meagre_consequences. Every meagre subset of the Baire space is contained in a meagre `F_σ`
subset of the Baire space. -/
theorem exists_meagre_fSigma_superset (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ B : Set (ℕ → ℕ), A ⊆ B ∧ IsBaireMeagre B ∧ IsFSigma B := by
  obtain ⟨T, hTc, hTclosed, hTnd, hAT⟩ := exists_closed_nowhere_dense_cover A hA
  exact ⟨⋃₀ T, hAT, ⟨T, hTnd, hTc, subset_rfl⟩, ⟨T, hTclosed, hTc, rfl⟩⟩

/-- Halbeisen 22.S.meagre_consequences. The complement of a meagre subset of the Baire space contains a `G_δ`
set whose complement is meagre, that is, a co-meagre `G_δ` set. -/
theorem exists_coMeagre_gDelta_subset_compl (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ B : Set (ℕ → ℕ), B ⊆ Aᶜ ∧ IsGδ B ∧ IsBaireMeagre Bᶜ := by
  obtain ⟨T, hTc, hTclosed, hTnd, hAT⟩ := exists_closed_nowhere_dense_cover A hA
  refine ⟨(⋃₀ T)ᶜ, compl_subset_compl.2 hAT, ?_, ?_⟩
  · exact (isFSigma_iff_isGδ_compl _).1 ⟨T, hTclosed, hTc, rfl⟩
  · rw [compl_compl]
    exact ⟨T, hTnd, hTc, subset_rfl⟩

end Halbeisen
