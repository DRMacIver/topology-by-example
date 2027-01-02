/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Read
public import TopologyByExample.Theorems.AlphaLabels.Outer
public import TopologyByExample.Theorems.AlphaQuotients.Sequential
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Realizing selection tests on a compact space of labels

Keep the embedding of the label space and add only countably many
isolated points. A label actually used is nonisolated in the result.
The rules for an entire family of compact subspaces are prescribed
at once by a single system of five ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Labels

open RowSpectrum CardinalCharacteristics

/-- A simultaneous realization of the rules on a space of labels. -/
structure Model {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] (e : K → X)
    (g : ℕ → K) (W : Kind → Set (Set ℕ)) : Prop where
  /-- The labels form a closed subspace. -/
  embedding : IsClosedEmbedding e
  /-- Only countably many points are added. -/
  countable : (range e)ᶜ.Countable
  /-- All new points are isolated. -/
  isolated : ∀ a ∉ range e, IsOpen ({a} : Set X)
  /-- All labels used at least once become nonisolated. -/
  active : ∀ i, ¬IsOpen ({e (g i)} : Set X)
  /-- The rule for tests on compacta of countable character. -/
  read : ∀ {F : Set K} {t : K} {k : Kind}, IsCompact F → (𝓝ˢ F).IsCountablyGenerated → t ∈ F →
    (Selects k (Collapse.mk (e '' F) (e t)) ↔ g ⁻¹' F ∈ W k)

variable {Y K : Type} [TopologicalSpace Y] [TopologicalSpace K] {y : Y} {s : ℕ → Set Y}
  {r : Y → K} {g : ℕ → K}

theorem active (hs : Rows y s) (hr : ∀ i, ∀ a ∈ s i, r a = g i) (i : ℕ) :
    ¬IsOpen ({edge y r (g i)} : Set (Source y r)) := by
  intro h
  obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp h
  have hm : (y, g i) ∈ O := show edge y r (g i) ∈ Subtype.val ⁻¹' O from he.symm.subset rfl
  have hh : ({y} : Set Y) ×ˢ ({g i} : Set K) ⊆ O := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain rfl : a = y := ha
    obtain rfl : b = g i := hb
    exact hm
  obtain ⟨U, V, hu, _, hy, hi, hs'⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_singleton ho hh
  have hym : y ∈ U := hy rfl
  have hf := (hs i).2.2 _ (hu.mem_nhds hym)
  apply (hs i).2.1
  apply (hf.union (finite_singleton y)).subset
  intro b hb
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have hV : g i ∈ V := hi rfl
  have he' : node y r b = edge y r (g i) :=
    he.subset (hs' ⟨by_contra fun e ↦ hn ⟨hb, e⟩, show r b ∈ V from (hr i b hb).symm ▸ hV⟩)
  exact congrArg (project y r) he'

variable [T2Space K] [CompactSpace K] [FirstCountableTopology K]

/-- Any permitted system of ideals can be read on any compact
first countable Hausdorff space of labels. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) (g : ℕ → K) {W : Kind → Set (Set ℕ)}
    (hw : Laws W) :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : K → X), T2Space X ∧ SequentialSpace X ∧
      Model e g W ∧ (univ ∈ W .four → StronglyFrechetUrysohn (ℕ → X)) := by
  obtain ⟨Y, _, y, s, hg, hs, hd, hu, hb, hm, rfl⟩ := (spectrum h _).mp hw
  obtain ⟨d, he⟩ := SequenceGraph.partition hd hu
  let r := g ∘ d
  have hr (i) (b) (h : b ∈ s i) : r b = g i := congrArg g (show d b = i from (he i).symm.subset h)
  have := hg.countable
  have := hg.hausdorff
  have := hg.frechet
  have hp := first r hg.isolated
  refine ⟨_, _, edge y r, inferInstance, hp.sequential_iff.mpr inferInstance,
    ⟨(continuous_edge y r).isClosedEmbedding (edge_injective _ _), ?_, ?_,
      active hs hr, fun hf hc ht ↦ read hg.isolated hu hr hb hf hc ht⟩, fun h ↦ ?_⟩
  · rw [← fibre]
    apply (countable_range (node y r)).mono
    intro a ha
    exact mem_range.mpr ⟨project y r a, off_edge y r ha⟩
  · rw [← fibre]
    exact fun _ ha ↦ isolated r hg.isolated ha
  have hi := FirstFibres.pi (g := fun _ : ℕ ↦ project y r) fun _ ↦ hp
  exact (stronglyFrechetUrysohn_proper_iff hi.proper hi.onto hi.first).mpr (hm h).power

end TopologyByExample.Alpha.Labels
