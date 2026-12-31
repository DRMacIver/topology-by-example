/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Space

/-!
# Lindelöfness and its failure in subsets

Representatives on the countable square yield a countable subcover. For an
uncountable bounded family the one-bits in a sufficiently late column cover the
family but every countable collection of those bits misses a member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Triangle

open ZFSet

open CoverRows (Points label label_mem label_surj label_inj line EqOn prm)

open scoped Cardinal

variable {L W m : ZFSet.{0}}

/-- Finite neighborhood assignments can be read on a countable square. -/
def Captures (L m : ZFSet.{0}) : Prop :=
  ∀ U : ZFSet.{0}, (∀ s ∈ rows L, ∃ u ∈ rows (bits L), pair s u ∈ U) →
    ∃ A, A ⊆ L ∧ IsCountableIn V₀ A ∧
      (∀ t ∈ rows A, ∃ u ∈ rows (bits A), pair t u ∈ U) ∧
      ∀ s ∈ rows L, ∃ t ∈ rows A, EqOn (bits A) (line m s) (line m t)

theorem Captures.lindelof (h : Captures L m) : @LindelofSpace _ (cube L m) := by
  let _ := cube L m
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} V ho hc ↦ ?_⟩
  let U := ZFSet.pairSep (fun s u ↦ ∃ i : ι,
    ∀ x : Points (rows L), EqOn u (line m (label x)) (line m s) → x ∈ V i)
      (rows L) (rows (bits L))
  obtain ⟨A, _, ha, ht, hs⟩ := h U (by
    intro s hs
    obtain ⟨x, rfl⟩ := label_surj hs
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hc (Set.mem_univ x))
    obtain ⟨u, hu, he⟩ := ho i _ hi
    exact ⟨_, hu, pair_mem_pairSep.mpr ⟨hs, hu, i, he⟩⟩)
  have key (t : Points (rows A)) : ∃ i : ι,
      ∀ x, EqOn (bits A) (line m (label x)) (line m (label t)) → x ∈ V i := by
    obtain ⟨u, hu, he⟩ := ht _ (label_mem t)
    obtain ⟨_, _, i, hi⟩ := pair_mem_pairSep.mp he
    exact ⟨i, fun _ e ↦ hi _ (e.mono (subset_of_mem_finSubsetsIn (Set.mem_univ _) hu))⟩
  choose f hf using key
  have := countable_rows ha
  refine ⟨Set.range f, Set.countable_range f, fun x _ ↦ ?_⟩
  obtain ⟨t, ht', he⟩ := hs _ (label_mem x)
  obtain ⟨y, rfl⟩ := label_surj ht'
  exact Set.mem_biUnion (show f y ∈ Set.range f from ⟨y, rfl⟩) (hf _ _ he)

/-- Uncountable families see unbounded first hits in arbitrarily late columns. -/
def Escapes (L W m : ZFSet.{0}) : Prop :=
  ∀ Y : ZFSet.{0}, Y ⊆ rows L → ¬ IsCountableIn V₀ Y → ∀ a ∈ L,
    ∃ d ∈ L, a ∈ d ∧ ∀ i ∈ W, ∃ s ∈ Y, ∀ j ∈ i, pair d j ∉ line m s

theorem Escapes.no_subspace (h : Escapes (aleph2In V₀) (aleph1In V₀) m)
    (hd : Detects (aleph2In V₀) (aleph1In V₀) m)
    (S : Set (Points (rows (aleph2In V₀)))) (hs : #S = Cardinal.aleph 1) :
    let _ := cube (aleph2In V₀) m
    ¬ LindelofSpace S := by
  intro inst hl
  have he : read S ⊆ rows (aleph2In V₀) := ZFSet.sep_subset
  have hy := (card_read S).trans hs
  have hn : ¬ IsCountableIn V₀ (read S) := by
    intro hc
    have hv := isCountableIn_univ_iff.mp hc
    rw [hy] at hv
    exact Cardinal.aleph0_lt_aleph_one.not_ge hv
  obtain ⟨a, ha, hb⟩ := bound_labels he hy.le
  obtain ⟨d, hd', had, hu⟩ := h _ he hn _ ha
  let U (i : Points (aleph1In V₀)) : Set S :=
    Subtype.val ⁻¹' basic (aleph2In V₀) m (pair d (label i))
  have ho (i) : IsOpen (U i) := (basic_open m (pair_mem_prod.mpr ⟨hd',
    (prm V₀).ord.subset_of_mem (prm V₀).wk (label_mem i)⟩)).preimage continuous_subtypeVal
  have hc : Set.univ ⊆ ⋃ i, U i := by
    intro x _
    have hx : d ∉ label x.val := by
      intro h'
      have h₁ := hb _ (mem_read.mpr ⟨x.val, x.property, rfl⟩) h'
      exact mem_irrefl _ (((prm V₀).ord.mem hd').subset_of_mem had h₁)
    obtain ⟨i, hi, he⟩ := (hd _ (label_mem x.val) d hd').mpr hx
    obtain ⟨j, rfl⟩ := label_surj hi
    exact Set.mem_iUnion.mpr ⟨j, he⟩
  obtain ⟨T, ht, hcov⟩ := isLindelof_iff_countable_subcover.mp hl.isLindelof_univ U ho hc
  obtain ⟨i, hi, hT⟩ := bound_indices T ht
  obtain ⟨s, hS, he'⟩ := hu _ hi
  obtain ⟨x, hx, rfl⟩ := mem_read.mp hS
  obtain ⟨j, hj, hv⟩ := Set.mem_iUnion₂.mp (hcov (Set.mem_univ (⟨x, hx⟩ : S)))
  exact he' _ (hT _ hj) hv

end TopologyByExample.Forcing.Triangle
