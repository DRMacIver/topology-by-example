/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Alpha
public import TopologyByExample.Forcing.Internal.Bridge.Topology
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Interpreting amalgamation in the full universe

Both translations allow repeated sets in the input family. The
disjointness condition for α₁․₅ is vacuous for α₁ and α₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Filter Topology Internal

variable {α : Type} [TopologicalSpace α] {X : ZFSet.{0}} (c : UniverseCode α X)

/-- The open-set test is equivalent to cofinite convergence. -/
theorem convergingSet_iff {x : α} {D : Set α} :
    ConvergingSet univ c.opens (c.enc x) (c.subsetCode D) ↔
      D.Countable ∧ D.Infinite ∧ Alpha.Converges x D := by
  simp only [ConvergingSet, c.isCountable_iff, c.isFinite_iff, c.all_opens,
    c.enc_mem, ← c.subsetCode_sdiff, Set.Infinite]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro h U hu
    obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hu
    exact (h V hvo hx).subset (sdiff_subset_sdiff_right hv)
  · exact fun h U hu hx ↦ h _ (hu.mem_nhds hx)

omit [TopologicalSpace α] in
private theorem in_union {s : ℕ → Set α} {D : Set α} :
    (∀ y ∈ D, ∃ n, y ∈ s n) ↔ D ⊆ ⋃ n, s n := by
  simp only [Set.subset_def, Set.mem_iUnion]

/-- The α₁ statement on codes is the original one. -/
theorem alphaOne_iff : AlphaOne univ X c.opens ↔ Alpha.Space .one α := by
  simp only [AlphaOne, Amalgamates, c.all_iff, nat.all_maps c.pow, nat.all_iff,
    nat.apply_graph, c.pow_enc, c.convergingSet_iff, c.ex_pow, c.all_subset_iff,
    nat.ex_iff, c.enc_mem, in_union, ← c.subsetCode_sdiff, c.isFinite_iff, and_assoc]
  constructor
  · exact fun h ↦ ⟨fun x s hs _ ↦ h x s hs⟩
  · exact fun h x s hs ↦ h.out x s hs (by simp)

/-- The α₂ statement on codes is the original one. -/
theorem alphaTwo_iff : AlphaTwo univ X c.opens ↔ Alpha.Space .two α := by
  simp only [AlphaTwo, Amalgamates, c.all_iff, nat.all_maps c.pow, nat.all_iff,
    nat.apply_graph, c.pow_enc, c.convergingSet_iff, c.ex_pow, c.all_subset_iff,
    nat.ex_iff, c.enc_mem, in_union, ← c.subsetCode_inter, c.isFinite_iff, and_assoc]
  constructor
  · exact fun h ↦ ⟨fun x s hs _ ↦ h x s hs⟩
  · exact fun h x s hs ↦ h.out x s hs (by simp)

end TopologyByExample.Forcing.UniverseCode
