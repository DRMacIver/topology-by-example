/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Finite
public import TopologyByExample.Theorems.AlphaControl.Neighbourhood
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Exact complexity of positive codes under countable control

A proper positive code is always Fσ-hard. Under countable control there
is a sharp dichotomy for such codes. They are Fσ-complete if a single
test suffices, and Fσδ-complete if convergence on some grid means
finiteness of each horizontal section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

namespace Control

/-- Accepting all codes is equivalent to convergence of the whole range. -/
theorem positive_univ_iff :
    codes (convergingFamily x f) = univ ↔ Converges x (range f) := by
  constructor
  · intro he
    have h : Converges x (f '' decode (fun _ ↦ true)) := he.symm.subset (mem_univ _)
    simpa [decode] using h
  intro hc
  refine eq_univ_of_forall fun z ↦ ?_
  change Converges x (f '' decode z)
  exact fun U hu ↦ (hc U hu).subset (sdiff_subset_sdiff (image_subset_range _ _) Subset.rfl)

/-- A neighbourhood omitting infinitely many points of the support
already provides a reduction from the finite sets. -/
theorem positive_hard (h : ¬Converges x (range f)) :
    FSigmaHard (codes (convergingFamily x f)) := by
  unfold Converges at h
  push Not at h
  obtain ⟨U, hu, hi⟩ := h
  obtain ⟨e, he, hm⟩ := choose_indices (f := f) sdiff_subset hi
  have hr : Reduces finiteBits (TallIdeal.codes (convergingFamily x f)) := by
    refine ⟨bitImage e, continuous_bitImage (Injective.of_comp he), ?_⟩
    ext z
    change (decode z).Finite ↔ Converges x (f '' decode (bitImage e z))
    rw [decode_bitImage, image_image]
    change _ ↔ Converges x ((f ∘ e) '' decode z)
    refine ⟨fun hf _ _ ↦ (hf.image _).sdiff, fun hc ↦ ?_⟩
    apply (finite_image_iff he.injOn).mp
    refine (hc U hu).subset fun y hy ↦ ⟨hy, ?_⟩
    obtain ⟨i, -, rfl⟩ := hy
    exact (hm i).2
  exact fun A ha ↦ (finiteBits_complete.2 A ha).trans hr

/-- The only positive family with an Fσ complement is the whole cube. -/
theorem positive_compl_fSigma_iff :
    FSigma (codes (convergingFamily x f))ᶜ ↔ Converges x (range f) := by
  refine ⟨fun hs ↦ by_contra fun h ↦ (positive_hard h).not_compl hs, fun h ↦ ?_⟩
  rw [positive_univ_iff.mpr h, compl_univ]
  exact FSigma.of_closed isClosed_empty

/-- The criterion by one test is Fσ even with repeated values. -/
theorem OneTest.fSigma (h : OneTest x (range f)) :
    FSigma (codes (convergingFamily x f)) := by
  obtain ⟨E, -, he⟩ := h
  refine ⟨boundedTest f E, boundedTest_closed _ _, ?_⟩
  ext z
  change Converges x (f '' decode z) ↔ _
  rw [he _ (image_subset_range _ _), finite_iff_boundedTest]

/-- The grid gives an explicit reduction of the finite-row family. -/
theorem RowFiniteTrace.hard (h : RowFiniteTrace x (range f)) :
    FSigmaDeltaHard (codes (convergingFamily x f)) := by
  obtain ⟨r, hi, hs, hr⟩ := h
  choose e he using fun a ↦ hs (mem_range_self a)
  have he' : f ∘ e = r := funext he
  have hinj : Injective e := Injective.of_comp (f := f) (he'.symm ▸ hi)
  have hd : Reduces finiteRows (TallIdeal.codes (convergingFamily x f)) := by
    refine ⟨bitImage e, continuous_bitImage hinj, ?_⟩
    ext z
    change z ∈ finiteRows ↔ Converges x (f '' decode (bitImage e z))
    rw [decode_bitImage, image_image]
    change _ ↔ Converges x ((f ∘ e) '' {a | z a = true})
    rw [he', hr]
    rfl
  exact fun A ha ↦ (finiteRows_complete.2 A ha).trans hd

end Control

open Control

/-- A positive code on a countably tested support is Fσ exactly when
one test suffices. -/
theorem CountablyTested.fSigma_iff_oneTest (h : CountablyTested x (range f)) :
    FSigma (codes (convergingFamily x f)) ↔ OneTest x (range f) := by
  refine ⟨fun hs ↦ ?_, OneTest.fSigma⟩
  exact (oneTest_or_rowFiniteTrace h).resolve_right fun hr ↦ hr.hard.not_fSigma hs

/-- Exactly three cases for countably tested convergence of sets. -/
theorem CountablyTested.positive_trichotomy (h : CountablyTested x (range f)) :
    (Converges x (range f) ∧ codes (convergingFamily x f) = univ) ∨
    (OneTest x (range f) ∧ FSigmaComplete (codes (convergingFamily x f))) ∨
    (RowFiniteTrace x (range f) ∧ FSigmaDeltaComplete (codes (convergingFamily x f))) := by
  by_cases hu : Converges x (range f)
  · exact .inl ⟨hu, positive_univ_iff.mpr hu⟩
  right
  rcases oneTest_or_rowFiniteTrace h with ht | hr
  · exact .inl ⟨ht, ht.fSigma, positive_hard hu⟩
  exact .inr ⟨hr, FSigmaDelta.of_closed h.convergingFamily_closed_representation, hr.hard⟩

/-- Under α₄, the Fσ hypothesis itself supplies the missing countable
control. -/
theorem SelectsOn.fSigma_iff_oneTest (h : SelectsOn .four x (range f)) :
    FSigma (codes (convergingFamily x f)) ↔ OneTest x (range f) := by
  refine ⟨fun hs ↦ ?_, OneTest.fSigma⟩
  have : PolishSpace (ℕ → Bool) := {}
  have ha : AnalyticSet (TallIdeal.codes (convergingFamily x f)) := by
    obtain ⟨C, hc, he⟩ := hs
    rw [he]
    exact AnalyticSet.iUnion fun i ↦ (hc i).analyticSet
  exact (h.countablyTested_of_four_analytic_convergence ha).fSigma_iff_oneTest.mp hs

/-- On a Fréchet–Urysohn space with α₄ on the support, Fσ positive
convergence is exactly the existence of a converging neighbourhood trace. -/
theorem SelectsOn.fSigma_iff_neighbourhood [FrechetUrysohnSpace X]
    (h : SelectsOn .four x (range f)) :
    FSigma (codes (convergingFamily x f)) ↔ ∃ U ∈ 𝓝 x, Converges x (range f ∩ U) :=
  h.fSigma_iff_oneTest.trans oneTest_iff_neighbourhood

end TopologyByExample.Alpha
