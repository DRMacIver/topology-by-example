/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphReflection
public import TopologyByExample.Theorems.CompactHausdorffCore
public import Mathlib.Topology.Sequences

/-!
# Regularity and sequences from countable subspaces

A failure of regularity in a first countable space is already seen on
countably many convergent sequences. A closure in a countably tight
space can be witnessed by one sequence if all countable subspaces
are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace Cardinal Filter

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- A first countable space is regular as soon as all its countable subspaces are. -/
theorem regular_of_countable [FirstCountableTopology X]
    (h : ∀ Y : Set X, Y.Countable → RegularSpace Y) : RegularSpace X := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hw
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  by_contra! hn
  have help (n : ℕ) : ∃ p ∈ closure (U n), p ∉ W := by
    have h' := hn (closure (U n)) (Filter.mem_of_superset
      ((hu n).2.mem_nhds (hu n).1) subset_closure) isClosed_closure
    exact not_subset.mp h'
  choose p hp hq using help
  choose u hu' ht using fun n ↦ mem_closure_iff_seq_limit.mp (hp n)
  let Y := insert x (range p ∪ ⋃ n, range (u n))
  have : RegularSpace Y :=
    h _ (((countable_range p).union (countable_iUnion fun n ↦ countable_range (u n))).insert x)
  let a : Y := ⟨x, mem_insert _ _⟩
  let b (n : ℕ) : Y := ⟨p n, .inr (.inl (mem_range_self _))⟩
  let v (n k : ℕ) : Y := ⟨u n k, .inr (.inr (mem_iUnion.mpr ⟨n, mem_range_self k⟩))⟩
  have hW : (Subtype.val : Y → X) ⁻¹' W ∈ 𝓝 a :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds hw
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset hW
  obtain ⟨P, hP, hF⟩ := (mem_nhds_subtype _ a _).mp hf
  obtain ⟨n, _, hU⟩ := hb.toHasBasis.mem_iff.mp hP
  have ht' : Tendsto (v n) atTop (𝓝 (b n)) := tendsto_subtype_rng.mpr (ht n)
  have hm : b n ∈ F :=
    hc.mem_of_tendsto ht' (Eventually.of_forall fun k ↦ hF (hU (hu' n k)))
  exact hq n (hs hm)

theorem MetricUpTo.regular [FirstCountableTopology X] (h : MetricUpTo κ X)
    (hk : ℵ₀ ≤ κ) : RegularSpace X := by
  refine regular_of_countable fun Y hy ↦ ?_
  have := h Y (hy.le_aleph0.trans hk)
  infer_instance

/-- In the countably tight case all closures can be tested by convergent sequences. -/
theorem MetricUpTo.sequence [CountablyTightSpace X] (h : MetricUpTo κ X)
    (hk : ℵ₀ ≤ κ) {A : Set X} {x : X} (hx : x ∈ closure A) :
    ∃ u : ℕ → X, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 x) := by
  obtain ⟨S, hs, hc, hp⟩ := CountablyTightSpace.out _ _ hx
  let Y := insert x S
  have := h Y ((hc.insert x).le_aleph0.trans hk)
  let a : Y := ⟨x, mem_insert _ _⟩
  have ha : a ∈ closure ((Subtype.val : Y → X) ⁻¹' S) := by
    rw [closure_subtype]
    refine closure_mono ?_ hp
    exact fun z hz ↦ ⟨⟨z, .inr hz⟩, hz, rfl⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
  exact ⟨fun n ↦ (u n).val, fun n ↦ hs (hu n), tendsto_subtype_rng.mp ht⟩

end TopologyByExample.MooreGraphs
