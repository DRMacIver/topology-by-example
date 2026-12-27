/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanStandard
public import TopologyByExample.Spaces.TransversalFanObstruction

/-!
# The fan of all countable partial transversals

Countable incidence yields a point-countable base. Single isolated points
test every countable pattern on a diagonal family of tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Space CompactTraceTests

variable (K : Type)

/-- Select all countable partial transversals on each level. -/
def allCountable : Data K where
  level n := {B | Transversal n B ∧ B.Countable}
  valid _ _ h := h.1

theorem allCountable_full : (allCountable K).Full :=
  full_of_pairs fun _ x y h ↦ ⟨h.pair, (countable_singleton y).insert x⟩

theorem allCountable_thin : (allCountable K).Thin :=
  fun u _ _ ↦ u.mem_level.2.mono inter_subset_left

theorem allCountable_pc : (allCountable K).PointCountable := by
  apply (allCountable K).pointCountable_iff.mpr
  exact ⟨fun _ ↦ 0, fun u ↦ u.mem_level.2.mono fun _ hx ↦ hx.2⟩

variable {K}

/-- Every countable partial transversal is present at its level. -/
def IncludesCountable (M : Data K) : Prop :=
  ∀ n B, Transversal n B → B.Countable → B ∈ M.level n

variable (K)

theorem allCountable_includes : (allCountable K).IncludesCountable :=
  fun _ _ ht hc ↦ ⟨ht, hc⟩

theorem countableFan_includes : (countableFan K).IncludesCountable := by
  intro n B ht hc
  exact (saturated_exists Set.Countable n).choose_spec.closed _ ht
    fun _ _ ↦ hc.mono inter_subset_left

variable {K} {M : Data K}

theorem IncludesCountable.captures (h : M.IncludesCountable) : M.CapturesInfinite := by
  intro n B ht hi
  obtain ⟨A, hs, hc, ha⟩ := hi.exists_subset_countable_infinite
  exact ⟨A, h n A (Set.Pairwise.mono hs ht) hc, ha.mono (subset_inter hs Subset.rfl)⟩

open Cardinal in
theorem IncludesCountable.tests (h : M.IncludesCountable) (hk : 𝔠 ≤ #K) :
    CompactTests M.Space := by
  obtain ⟨a⟩ : Nonempty (ℝ ↪ K) := mk_real.trans_le hk
  have : Nonempty K := ⟨a 0⟩
  refine ⟨ℕ → K, tip, fun x ↦ M.basic x 0, fun x ↦ ⟨M.isOpen_basic _ _, rfl⟩,
    fun R hr ↦ ?_⟩
  choose f hf using fun x ↦ basic_of_open (hr x).1 (hr x).2
  obtain ⟨n, g, hg, ht, hl⟩ := low_transversal f
  let b := g ∘ a
  have hb : Function.Injective b := hg.comp a.injective
  refine ⟨b, fun T hc ↦ ?_⟩
  have hs : b '' T ⊆ range g := fun _ ⟨_, _, he⟩ ↦ ⟨_, he⟩
  let u : M.Node := ⟨n, b '' T, h n _ (Set.Pairwise.mono hs ht) (hc.image _)⟩
  refine ⟨{node u}, countable_singleton _, isCompact_singleton,
    fun i hi ↦ ⟨node u, rfl, hf _ ?_⟩, fun i hi ↦ ?_⟩
  · exact node_mem_basic.mpr ⟨hl _ (mem_range_self (a i)), mem_image_of_mem _ hi⟩
  rw [disjoint_singleton_left]
  intro hm
  obtain ⟨j, hj, he⟩ := (node_mem_basic.mp hm).2
  exact hi ((hb he) ▸ hj)

theorem allCountable_tests : CompactTests (allCountable ℝ).Space :=
  (allCountable_includes ℝ).tests Cardinal.mk_real.ge

end TopologyByExample.TransversalFans.Data
