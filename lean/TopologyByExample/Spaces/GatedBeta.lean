/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Compactification.StoneCech

/-!
# Copies of βℕ from binary colourings

A continuous function realising a binary colouring detects which colour class
belongs to an ultrafilter by its value at the corresponding limit. Thus all
ultrafilters have distinct limits if every colouring can be realised.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.Gated

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Continuous binary colourings force the ultrafilter extension to be an embedding. -/
theorem containsBetaNat_of_colourings (u : ℕ → X)
    (h : ∀ S : Set ℕ, ∃ g : C(X, I), ∀ n, (n ∈ S → g (u n) = 1) ∧
      (n ∉ S → g (u n) = 0)) : ContainsBetaNat X := by
  refine ⟨⟨Ultrafilter.extend u,
    ((continuous_ultrafilter_extend u).isClosedEmbedding ?_).isEmbedding⟩⟩
  intro p q he
  apply Ultrafilter.ext
  intro S
  obtain ⟨g, hg⟩ := h S
  have iff_mem (r : Ultrafilter ℕ) : S ∈ r ↔ g (Ultrafilter.extend u r) = 1 := by
    have hu : Tendsto u (r : Filter ℕ) (𝓝 (Ultrafilter.extend u r)) :=
      ultrafilter_extend_eq_iff.mp rfl
    have ht := (g.continuous.tendsto _).comp hu
    constructor
    · intro hr
      exact tendsto_nhds_unique ht (tendsto_const_nhds.congr'
        (show (fun _ ↦ (1 : I)) =ᶠ[r] g ∘ u from
          eventually_of_mem hr fun n hn ↦ ((hg n).1 hn).symm))
    · intro hr
      by_contra hn
      have hz : g (Ultrafilter.extend u r) = 0 :=
        tendsto_nhds_unique ht (tendsto_const_nhds.congr'
          (show (fun _ ↦ (0 : I)) =ᶠ[r] g ∘ u from
            eventually_of_mem (Ultrafilter.compl_mem_iff_notMem.mpr hn)
              fun n hns ↦ ((hg n).2 hns).symm))
      exact zero_ne_one (hz.symm.trans hr)
  rw [iff_mem p, iff_mem q, he]

/-- If every injective sequence admits a continuously colourable subsequence,
each infinite closed set contains a copy of βℕ. -/
theorem closed_containsBetaNat_of_colourings
    (h : ∀ u : ℕ → X, Function.Injective u → ∃ φ : ℕ → ℕ, Function.Injective φ ∧
      ∀ S : Set ℕ, ∃ g : C(X, I), ∀ n, (n ∈ S → g (u (φ n)) = 1) ∧
        (n ∉ S → g (u (φ n)) = 0))
    (K : Set X) (hc : IsClosed K) (hi : K.Infinite) : ContainsBetaNat K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc.isCompact
  let u := hi.natEmbedding
  obtain ⟨φ, _, hg⟩ := h (fun n ↦ (u n).val)
    (fun _ _ he ↦ u.injective (Subtype.ext he))
  apply containsBetaNat_of_colourings (fun n ↦ u (φ n))
  intro S
  obtain ⟨g, hg⟩ := hg S
  exact ⟨⟨_, g.continuous.comp continuous_subtypeVal⟩, hg⟩

end TopologyByExample.Gated
