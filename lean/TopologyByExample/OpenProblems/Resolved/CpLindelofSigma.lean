/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import Mathlib.Topology.Bases

/-!
# Countable families in Lindelöf `Σ`-spaces

A Lindelöf `Σ`-space `Z`, defined as a continuous image of a closed subspace of a product of a
compact space and a separable metrizable space, has a countable family `N` of subsets with the
following property. Each point `z` lies in a compact set `C` and in the members of a decreasing
sequence from `N` such that every sequence `g` whose terms are eventually, along an ultrafilter, in
each of these members converges along the ultrafilter to a point of `C`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function

public section

namespace TopologyByExample.OpenProblems.Resolved.LindelofSigma

/-- The countable family of subsets of a Lindelöf `Σ`-space, with limits of sequences along
ultrafilters. -/
theorem exists_family {Z : Type} [TopologicalSpace Z] (h : IsLindelofSigmaSpace Z) :
    ∃ N : Finset ℕ → Set Z, ∀ z, ∃ (C : Set Z) (u : ℕ → Finset ℕ), IsCompact C ∧
      Antitone (fun n ↦ N (u n)) ∧ (∀ n, z ∈ N (u n)) ∧
      ∀ (V : Ultrafilter ℕ) (g : ℕ → Z), (∀ n, ∀ᶠ j in V, g j ∈ N (u n)) →
        ∃ l ∈ C, Tendsto g V (𝓝 l) := by
  classical
  obtain ⟨-, K, M, _, _, F, f, _, _, _, _, hF, hf, hfs⟩ := h
  let _ : MetricSpace M := metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  obtain ⟨b, hbo, hb⟩ : ∃ b : ℕ → Set M, (∀ i, IsOpen (b i)) ∧
      ∀ (m : M) (W : Set M), IsOpen W → m ∈ W → ∃ i, m ∈ b i ∧ b i ⊆ W := by
    obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis M
    obtain ⟨b, hb⟩ := (hBc.insert ∅).exists_eq_range (insert_nonempty _ _)
    refine ⟨b, fun i ↦ ?_, fun m W hW hm ↦ ?_⟩
    · rcases (hb ▸ mem_range_self i : b i ∈ insert ∅ B) with h | h
      · exact h ▸ isOpen_empty
      · exact hB.isOpen h
    · obtain ⟨V, hV, hmV, hVW⟩ := hB.exists_subset_of_mem_open hm hW
      obtain ⟨i, rfl⟩ := (hb ▸ mem_insert_of_mem ∅ hV : V ∈ range b)
      exact ⟨i, hmV, hVW⟩
  refine ⟨fun σ ↦ f '' {q | ∀ i ∈ σ, q.val.2 ∈ b i}, fun z ↦ ?_⟩
  obtain ⟨p, rfl⟩ := hfs z
  let m := p.val.2
  have hC : IsCompact {q : F | q.val.2 = m} := by
    rw [IsInducing.subtypeVal.isCompact_iff]
    have h : Subtype.val '' {q : F | q.val.2 = m} = F ∩ (univ ×ˢ {m}) := by
      ext q
      exact ⟨by rintro ⟨q, h, rfl⟩; exact ⟨q.property, mem_univ _, h⟩,
        fun h ↦ ⟨⟨q, h.1⟩, h.2.2, rfl⟩⟩
    rw [h]
    exact (isCompact_univ.prod isCompact_singleton).inter_left hF
  refine ⟨f '' {q | q.val.2 = m}, fun n ↦ (Finset.range n).filter fun i ↦ m ∈ b i, hC.image hf,
    fun n k hnk ↦ image_mono fun q hq i hi ↦ hq i ?_,
    fun n ↦ mem_image_of_mem f fun i hi ↦ (Finset.mem_filter.mp hi).2, fun V g hg ↦ ?_⟩
  · rw [Finset.mem_filter, Finset.mem_range] at hi ⊢
    exact ⟨hi.1.trans_le hnk, hi.2⟩
  by_contra! hn
  have hcov : ∀ l ∈ f '' {q : F | q.val.2 = m}, ∃ W, IsOpen W ∧ l ∈ W ∧ ∀ᶠ j in V, g j ∉ W := by
    intro l hl
    have h := hn l hl
    rw [tendsto_nhds] at h
    push Not at h
    obtain ⟨W, hW, hlW, h⟩ := h
    exact ⟨W, hW, hlW, Ultrafilter.eventually_not.mpr h⟩
  choose! W hW hlW hgW using hcov
  obtain ⟨t, ht, htc⟩ := (hC.image hf).elim_nhds_subcover W fun l hl ↦ (hW l hl).mem_nhds (hlW l hl)
  let U := ⋃ l ∈ t, W l
  have hU : IsOpen U := isOpen_biUnion fun l hl ↦ hW l (ht l hl)
  have hgU : ∀ᶠ j in V, g j ∉ U := by
    have h : ∀ᶠ j in V, ∀ l ∈ t, g j ∉ W l :=
      (Finset.eventually_all t).mpr fun l hl ↦ hgW l (ht l hl)
    filter_upwards [h] with j hj
    simpa [U] using hj
  let D : Set (K × M) := Subtype.val '' (f ⁻¹' U)ᶜ
  have hD : IsClosed (Prod.snd '' D) := isClosedMap_snd_of_compactSpace _
    (hF.isClosedEmbedding_subtypeVal.isClosedMap _ (hU.preimage hf).isClosed_compl)
  have hmD : m ∉ Prod.snd '' D := by
    rintro ⟨_, ⟨q, hq, rfl⟩, hqm⟩
    exact hq (htc (mem_image_of_mem f hqm))
  obtain ⟨i, hmi, hi⟩ := hb m _ hD.isOpen_compl hmD
  obtain ⟨j, hj, hjU⟩ := ((hg (i + 1)).and hgU).exists
  obtain ⟨q, hq, hqj⟩ := hj
  refine hi (hq i (by simp [hmi])) ⟨q.val, ⟨q, fun h ↦ hjU ?_, rfl⟩, rfl⟩
  exact hqj ▸ h

end TopologyByExample.OpenProblems.Resolved.LindelofSigma
