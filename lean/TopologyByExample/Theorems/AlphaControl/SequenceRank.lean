/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.SequenceBound
public import TopologyByExample.Theorems.AlphaControl.Descriptive
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Exact complexity of convergent sequences of indices

The Fσ case is characterized without selection or definability
hypotheses. If the support contains no infinite converging set outside
the neighbourhood kernel, convergence of sequences reduces to eventual
membership in the kernel. Otherwise the sequence code is Fσδ-hard.
Under α₄ and analyticity it is then Fσδ-complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory

namespace TopologyByExample.Alpha

open Control

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- If there is no infinite converging set outside the kernel,
convergence means eventually taking values in the kernel. -/
theorem sequences_eq_tails (h : ¬HasConvergentOffKernel x (range f)) :
    convergentSequences x f = tails (f ⁻¹' (𝓝 x).ker) := by
  ext u
  change Tendsto (f ∘ u) atTop (𝓝 x) ↔ ∀ᶠ n in atTop, f (u n) ∈ (𝓝 x).ker
  constructor
  · intro hu
    have hs : range (f ∘ u) ⊆ range f := range_subset_iff.mpr fun _ ↦ mem_range_self _
    have hf : (range (f ∘ u) \ (𝓝 x).ker).Finite := by
      refine not_infinite.mp fun hi ↦ h ⟨_, sdiff_subset_sdiff hs Subset.rfl, hi, ?_⟩
      exact fun U hv ↦ (converges_range_of_tendsto hu U hv).subset
        (sdiff_subset_sdiff sdiff_subset Subset.rfl)
    exact (eventually_avoids hu hf fun _ hy ↦ hy.2).mono fun n hn ↦
      by_contra fun hm ↦ hn ⟨mem_range_self n, hm⟩
  intro hu
  exact tendsto_def.mpr fun U hv ↦ hu.mono fun _ hn ↦ mem_ker.mp hn U hv

/-- The sharp Fσ criterion for sequences holds in every space. -/
theorem sequences_fSigma_iff :
    FSigma (convergentSequences x f) ↔ ¬HasConvergentOffKernel x (range f) := by
  refine ⟨fun hs h ↦ h.hard.not_fSigma hs, fun h ↦ ?_⟩
  rw [sequences_eq_tails h]
  exact tails_fSigma _

/-- In the Fréchet–Urysohn case a neighbourhood can be used instead
of the quantifier over convergent sets. -/
theorem sequences_fSigma_iff_neighbourhood [FrechetUrysohnSpace X] :
    FSigma (convergentSequences x f) ↔ ∃ U ∈ 𝓝 x, range f ∩ U ⊆ (𝓝 x).ker := by
  rw [sequences_fSigma_iff, hasConvergentOffKernel_iff_closure, mem_closure_iff_nhds]
  push Not
  refine ⟨fun ⟨U, hu, he⟩ ↦ ⟨U, hu, fun y hy ↦
    by_contra fun hn ↦ (show (U ∩ (range f \ (𝓝 x).ker)).Nonempty from
      ⟨y, hy.2, hy.1, hn⟩).ne_empty he⟩, ?_⟩
  rintro ⟨U, hu, hs⟩
  exact ⟨U, hu, eq_empty_of_forall_notMem fun _ hy ↦ hy.2.2 (hs ⟨hy.2.1, hy.1⟩)⟩

/-- In particular on a countable T₁ Fréchet–Urysohn space, sequences
converging to a point form an Fσ set exactly when the point is isolated. -/
theorem sequences_fSigma_iff_isolated [FrechetUrysohnSpace X] [T1Space X]
    (hf : Surjective f) :
    FSigma (convergentSequences x f) ↔ IsOpen ({x} : Set X) := by
  rw [sequences_fSigma_iff_neighbourhood, hf.range_eq, ker_nhds]
  simp only [univ_inter]
  refine ⟨fun ⟨U, hu, hs⟩ ↦ isOpen_iff_mem_nhds.mpr ?_,
    fun ho ↦ ⟨_, ho.mem_nhds rfl, Subset.rfl⟩⟩
  rintro _ rfl
  exact mem_of_superset hu hs

/-- All possibilities in the Fσ case, including the two constant codes. -/
theorem sequences_low_cases (h : ¬HasConvergentOffKernel x (range f)) :
    (range f ⊆ (𝓝 x).ker ∧ convergentSequences x f = univ) ∨
    (Disjoint (range f) (𝓝 x).ker ∧ convergentSequences x f = ∅) ∨
    (¬range f ⊆ (𝓝 x).ker ∧ ¬Disjoint (range f) (𝓝 x).ker ∧
      FSigmaComplete (convergentSequences x f)) := by
  rw [sequences_eq_tails h]
  by_cases ha : range f ⊆ (𝓝 x).ker
  · exact .inl ⟨ha, eq_univ_of_forall fun u ↦
      Eventually.of_forall fun i ↦ ha (mem_range_self (u i))⟩
  by_cases hb : Disjoint (range f) (𝓝 x).ker
  · refine .inr (.inl ⟨hb, eq_empty_of_forall_notMem fun u hu ↦ ?_⟩)
    obtain ⟨n, hn⟩ := (show ∀ᶠ n in atTop, f (u n) ∈ (𝓝 x).ker from hu).exists
    exact disjoint_left.mp hb (mem_range_self _) hn
  refine .inr (.inr ⟨ha, hb, ?_⟩)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := not_disjoint_iff.mp hb
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := not_subset.mp ha
  exact tails_complete ⟨i, hi⟩ ⟨j, hj⟩

/-- The sequence code on any countably tested support is empty, universal,
Fσ-complete or Fσδ-complete. -/
theorem CountablyTested.sequence_cases (h : CountablyTested x (range f)) :
    (HasConvergentOffKernel x (range f) ∧ FSigmaDeltaComplete (convergentSequences x f)) ∨
    (¬HasConvergentOffKernel x (range f) ∧
      ((range f ⊆ (𝓝 x).ker ∧ convergentSequences x f = univ) ∨
      (Disjoint (range f) (𝓝 x).ker ∧ convergentSequences x f = ∅) ∨
      (¬range f ⊆ (𝓝 x).ker ∧ ¬Disjoint (range f) (𝓝 x).ker ∧
        FSigmaComplete (convergentSequences x f)))) := by
  by_cases ht : HasConvergentOffKernel x (range f)
  · exact .inl ⟨ht, h.sequences_fSigmaDelta, ht.hard⟩
  exact .inr ⟨ht, sequences_low_cases ht⟩

/-- Analytic sequences and α₄ suffice for the complete classification. -/
theorem SelectsOn.sequences_complete_iff (h : SelectsOn .four x (range f))
    (ha : AnalyticSet (convergentSequences x f)) :
    FSigmaDeltaComplete (convergentSequences x f) ↔ HasConvergentOffKernel x (range f) := by
  have ht := h.countablyTested_of_four_analytic_convergence ((analytic_sequences_iff _ _).mp ha)
  exact ⟨fun hc ↦ by_contra fun hn ↦ hc.2.not_fSigma (sequences_fSigma_iff.mpr hn),
    fun hm ↦ ⟨ht.sequences_fSigmaDelta, hm.hard⟩⟩

end TopologyByExample.Alpha
