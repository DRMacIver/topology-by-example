/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.PSpaces

/-!
# Compact P-spaces are sequentially compact (TBE-OP-10735)

Let `u` be a sequence in a P-space and `x` a point. If only finitely many terms of `u` lie in
every neighbourhood of `x`, then the countably many remaining terms can each be excluded by an
open neighbourhood of `x`; the intersection of these neighbourhoods is open, so `x` has an open
neighbourhood containing only finitely many terms. If on the other hand infinitely many terms lie
in every neighbourhood of `x`, the subsequence formed by them converges to `x`.

Consequently a compact P-space is sequentially compact, and `TBE-OP-10735` has a negative
answer. No separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10735

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space, if only finitely many terms of a sequence lie in every neighbourhood of `x`,
then `x` has an open neighbourhood containing only finitely many terms. -/
theorem exists_isOpen_finite_of_pSpace [PSpace X] (u : ℕ → X) (x : X)
    (h : {n | ∀ U ∈ 𝓝 x, u n ∈ U}.Finite) :
    ∃ W, IsOpen W ∧ x ∈ W ∧ {n | u n ∈ W}.Finite := by
  have hex : ∀ n : {n // n ∉ {n | ∀ U ∈ 𝓝 x, u n ∈ U}},
      ∃ W, IsOpen W ∧ x ∈ W ∧ u n ∉ W := by
    intro ⟨n, hn⟩
    simp only [mem_ofPred_eq, not_forall] at hn
    obtain ⟨U, hU, hnU⟩ := hn
    obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.1 hU
    exact ⟨W, hW, hxW, fun h ↦ hnU (hWU h)⟩
  choose W hWo hxW hnW using hex
  refine ⟨⋂ n, W n, PSpace.isOpen_iInter W hWo, mem_iInter.2 hxW, h.subset ?_⟩
  intro n hn
  by_contra hn'
  exact hnW ⟨n, hn'⟩ (mem_iInter.1 hn ⟨n, hn'⟩)

/-- If every point of a compact set has an open neighbourhood containing only finitely many terms
of a sequence in that set, we have a contradiction. -/
theorem false_of_isCompact {K : Set X} (hK : IsCompact K) (u : ℕ → X) (hu : ∀ n, u n ∈ K)
    (h : ∀ x ∈ K, ∃ W, IsOpen W ∧ x ∈ W ∧ {n | u n ∈ W}.Finite) : False := by
  choose! W hWo hxW hWf using h
  obtain ⟨t, htK, hcover⟩ := hK.elim_nhds_subcover W fun x hx ↦ (hWo x hx).mem_nhds (hxW x hx)
  have : (univ : Set ℕ) ⊆ ⋃ x ∈ t, {n | u n ∈ W x} := by
    intro n _
    simpa using hcover (hu n)
  exact infinite_univ ((t.finite_toSet.biUnion fun x hx ↦ hWf x (htK x hx)).subset this)

/-- If infinitely many terms of a sequence lie in every neighbourhood of `x`, some subsequence
converges to `x`. -/
theorem exists_subseq_tendsto (u : ℕ → X) (x : X) (h : {n | ∀ U ∈ 𝓝 x, u n ∈ U}.Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  obtain ⟨φ, hφ, hφx⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 h)
  refine ⟨φ, hφ, ?_⟩
  rw [tendsto_nhds]
  intro U hU hxU
  exact mem_of_superset univ_mem fun n _ ↦ hφx n U (hU.mem_nhds hxU)

/-- A compact P-space is sequentially compact. -/
theorem seqCompactSpace [PSpace X] [CompactSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  by_contra hcon
  refine false_of_isCompact isCompact_univ u (fun _ ↦ mem_univ _) fun x _ ↦ ?_
  refine exists_isOpen_finite_of_pSpace u x (not_infinite.1 fun hinf ↦ hcon ?_)
  obtain ⟨φ, hφ, hφx⟩ := exists_subseq_tendsto u x hinf
  exact ⟨x, mem_univ _, φ, hφ, hφx⟩

/-- `TBE-OP-10735` has a negative answer: every compact P-space is sequentially compact. -/
theorem not_curated100Frontier10735 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10735 := by
  rintro ⟨X, _, hc, hp, hs⟩
  exact hs seqCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10735
