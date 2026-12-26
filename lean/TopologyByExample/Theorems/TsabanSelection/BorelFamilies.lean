/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCoversSize
public import TopologyByExample.Theorems.MillerConsequencesBorel

/-!
# Countable Borel covers and auxiliary second countable topologies

Any sequence of countable Borel covers can be made open in a second countable topology
whose open sets are Borel. Conversely, in any such topology every open cover has a countable
Borel subcover. Both arguments preserve the ω- and γ-cover conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

/-- The three cover conditions used in the Scheepers diagram. -/
inductive CoverKind where
  | ordinary
  | omega
  | gamma

namespace CoverKind

variable {X : Type}

/-- The set-theoretic part of a cover condition. -/
def accepts (i : CoverKind) : Set (Set X) → Prop :=
  match i with
  | ordinary => IsCover
  | omega => IsOmegaCover
  | gamma => IsGammaCover

/-- Open covers of a prescribed kind. -/
def opens [TopologicalSpace X] (i : CoverKind) : Set (Set (Set X)) :=
  match i with
  | ordinary => openCovers X
  | omega => omegaCovers X
  | gamma => gammaCovers X

/-- Countable Borel covers of a prescribed kind. -/
def borels [TopologicalSpace X] (i : CoverKind) : Set (Set (Set X)) :=
  countableCoversWith i.accepts (@MeasurableSet X (borel X))

theorem mem_opens_iff [TopologicalSpace X] {i : CoverKind} {U : Set (Set X)} :
    U ∈ i.opens ↔ i.accepts U ∧ ∀ u ∈ U, IsOpen u := by
  cases i with
  | ordinary => exact ⟨fun h ↦ ⟨h.toIsCover, h.isOpen⟩, fun h ↦ ⟨h.1, h.2⟩⟩
  | omega => exact ⟨fun h ↦ ⟨h.2, h.1.isOpen⟩, fun h ↦ ⟨⟨h.1.toIsCover, h.2⟩, h.1⟩⟩
  | gamma => exact ⟨fun h ↦ ⟨h.2, h.1.isOpen⟩, fun h ↦ ⟨⟨h.1.toIsCover, h.2⟩, h.1⟩⟩

theorem isOpenCover [TopologicalSpace X] {i : CoverKind} {U : Set (Set X)}
    (h : U ∈ i.opens) : IsOpenCover U := by
  cases i
  · exact h
  · exact h.1
  · exact h.1

private theorem exists_countable [TopologicalSpace X] [SecondCountableTopology X]
    {i : CoverKind} {U : Set (Set X)} (h : U ∈ i.opens) :
    ∃ V ⊆ U, i.accepts V ∧ V.Countable := by
  have ho := isOpenCover h
  have ht {f : ℕ → Set X} (hf : ∀ n, f n ∈ U) : univ ∉ range f := by
    rintro ⟨n, hn⟩
    exact ho.not_univ (hn ▸ hf n)
  cases i with
  | ordinary =>
    obtain ⟨f, hf, hc⟩ := ho.exists_enumeration
    refine ⟨range f, range_subset_iff.mpr hf, ⟨range_nonempty _, ?_, ht hf⟩, countable_range _⟩
    intro x
    obtain ⟨n, hn⟩ := hc x
    exact ⟨_, mem_range_self n, hn⟩
  | omega =>
    obtain ⟨f, hf, hc⟩ := exists_omegaCover_enumeration ho h.2
    have hfin (F : Finset X) : ∃ V ∈ range f, (F : Set X) ⊆ V := by
      obtain ⟨n, hn⟩ := hc F
      exact ⟨_, mem_range_self n, hn⟩
    refine ⟨range f, range_subset_iff.mpr hf,
      ⟨⟨range_nonempty _, ?_, ht hf⟩, hfin⟩, countable_range _⟩
    intro x
    obtain ⟨V, hV, hx⟩ := hfin {x}
    exact ⟨V, hV, hx (Finset.mem_singleton_self x)⟩
  | gamma =>
    obtain ⟨f, hf, hi⟩ := h.2.exists_injective_sequence
    refine ⟨range f, range_subset_iff.mpr hf, isGammaCover_range_of_eventually f ?_
      (h.2.eventually_mem_of_injective hf hi), countable_range _⟩
    exact fun n hn ↦ ht hf ⟨n, hn⟩

variable [t : TopologicalSpace X]

/-- In a second countable topology with Borel opens, an open cover can be thinned to
a countable Borel cover of the same kind. -/
theorem thin {s : TopologicalSpace X} [@SecondCountableTopology X s]
    (hs : @borel X s ≤ @borel X t) {i : CoverKind} {U : Set (Set X)} (h : U ∈ @opens X s i) :
    ∃ V ⊆ U, V ∈ @borels X t i := by
  obtain ⟨V, hV, hc, hcount⟩ := exists_countable h
  exact ⟨V, hV, hc, hcount, fun u hu ↦
    hs _ (MeasurableSpace.measurableSet_generateFrom ((isOpenCover h).isOpen u (hV hu)))⟩

/-- Open covers with countably many members pass to the Borel classes when every
open set in the auxiliary topology was originally Borel. -/
theorem to_borels {s : TopologicalSpace X} (hs : @borel X s ≤ @borel X t)
    {i : CoverKind} {U : Set (Set X)} (h : U ∈ @opens X s i) (hc : U.Countable) :
    U ∈ @borels X t i :=
  ⟨(mem_opens_iff.mp h).1, hc, fun u hu ↦
    hs _ (MeasurableSpace.measurableSet_generateFrom ((isOpenCover h).isOpen u hu))⟩

/-- Make a sequence of countable Borel covers open without introducing any non-Borel opens. -/
theorem auxiliary {i : CoverKind} {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ @borels X t i) :
    ∃ s : TopologicalSpace X, @SecondCountableTopology X s ∧ @borel X s ≤ @borel X t ∧
      ∀ n, U n ∈ @opens X s i := by
  let s := generateFrom (⋃ n, U n)
  have hsc : @SecondCountableTopology X s :=
    SecondCountableTopology.mk' (countable_iUnion fun n ↦ (hu n).2.1)
  refine ⟨s, hsc, ?_, fun n ↦ mem_opens_iff.mpr ⟨(hu n).1, fun _ h ↦
    isOpen_generateFrom_of_mem (mem_iUnion.mpr ⟨n, h⟩)⟩⟩
  rw [borel_eq_generateFrom_of_subbasis (t := s) (s := ⋃ n, U n) rfl]
  apply MeasurableSpace.generateFrom_le
  intro u h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact (hu n).2.2 u hn

end CoverKind

/-- Countable nontrivial Borel covers. -/
abbrev borelCovers (X : Type) [TopologicalSpace X] : Set (Set (Set X)) :=
  CoverKind.ordinary.borels

/-- Countable nontrivial Borel γ-covers. -/
abbrev borelGammaCovers (X : Type) [TopologicalSpace X] : Set (Set (Set X)) :=
  CoverKind.gamma.borels

end TopologyByExample.SelectionPrinciples
