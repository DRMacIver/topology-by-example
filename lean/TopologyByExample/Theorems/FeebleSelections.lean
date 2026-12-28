/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Tactic.TypeStar

/-!
# Feeble compactness and selections

With dense isolated points one can test feeble compactness on open singletons.
Strong Fréchet selection
applied to the unions of tails of open sets gives converging selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The isolated points give a dense subset all of whose sequences cluster. -/
theorem FeeblyCompactSpace.countablyPracompact (h : FeeblyCompactSpace X)
    (hd : DenseIsolatedPoints X) : CountablyPracompactSpace X := by
  refine ⟨_, hd, fun u hu ↦ ?_⟩
  obtain ⟨x, hx⟩ := h (fun n ↦ {u n}) hu (fun _ ↦ singleton_nonempty _)
  refine ⟨x, mapClusterPt_iff_frequently.mpr fun V hv ↦ ?_⟩
  exact (hx _ hv).mono fun _ ⟨y, hy, he⟩ ↦ (mem_singleton_iff.mp he) ▸ hy

/-- Choose isolated points and apply the sequential condition to their singletons. -/
theorem SequentiallyPseudocompactSpace.selectivelySequentially
    (h : SequentiallyPseudocompactSpace X) (hd : DenseIsolatedPoints X) :
    SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  choose u hu hm using fun n ↦ DenseIsolatedPoints.iff.mp hd _ (ho n) (hn n)
  obtain ⟨x, φ, hφ, hx⟩ := h (fun n ↦ {u n}) hm (fun _ ↦ singleton_nonempty _)
  refine ⟨u, hu, x, φ, hφ, tendsto_def.mpr fun V hv ↦ ?_⟩
  exact (hx V hv).mono fun n ⟨y, hy, he⟩ ↦ ((mem_singleton_iff.mp he) ▸ hy : u (φ n) ∈ V)

/-- Strong Fréchet selection is enough to make the open-set selections converge along
a subsequence. -/
theorem FeeblyCompactSpace.selectivelySequentially (h : FeeblyCompactSpace X)
    (hf : StronglyFrechetUrysohn X) : SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨x, hx⟩ := h U ho hn
  let A (n : ℕ) := ⋃ k ≥ n, U k
  have ha : Antitone A := fun i j hij _ hz ↦ by
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨k, hij.trans hk, hm⟩
  have hc (n : ℕ) : x ∈ closure (A n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨k, hk, y, hy, hm⟩ := frequently_atTop.mp (hx V hv) n
    exact ⟨y, hy, mem_iUnion₂.mpr ⟨k, hk, hm⟩⟩
  obtain ⟨v, hv, ht⟩ := hf A x ha hc
  choose k hk hm using fun n ↦ mem_iUnion₂.mp (hv n)
  obtain ⟨φ, hφ, hφ'⟩ := strictMono_subseq_of_id_le hk
  obtain ⟨u, hu, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice
    (v := v ∘ φ) hn hφ' (fun n ↦ hm (φ n))
  exact ⟨u, hu, x, k ∘ φ, hφ', he.symm ▸ ht.comp hφ.tendsto_atTop⟩

end TopologyByExample
