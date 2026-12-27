/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import MLC.Tuning
public import TopologyByExample.Theorems.NestedDiameters
import MLC.Frontier
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Order.Filter.Finite

/-!
# Shrinking nests of tuned copies

These results use only the abstract prime tuning maps and compactness.
Adding any fixed prefix preserves shrinking by uniform continuity on the
compact parameter locus. When all nests shrink we obtain an injective
continuous parametrisation by infinite words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric MLC

namespace TopologyByExample.Tuning

variable {T : TuningData} {l : ℕ → T.P}

/-- The level sets of an infinite word, inside the parameter space. -/
def levels (T : TuningData) (l : ℕ → T.P) (n : ℕ) : Set M :=
  T.copy (T.pre l n)

/-- Every additional letter restricts the set of possible parameters. -/
theorem antitone_levels (T : TuningData) (l : ℕ → T.P) : Antitone (levels T l) := by
  apply antitone_nat_of_succ_le
  intro n
  unfold levels
  rw [T.pre_add]
  exact T.copy_append_subset _ _

/-- Each finite level is a compact continuous image of the whole locus. -/
theorem isCompact_levels (T : TuningData) (l : ℕ → T.P) (n : ℕ) :
    IsCompact (levels T l n) := by
  have : CompactSpace M := isCompact_iff_compactSpace.mp isCompact_M
  exact isCompact_range (T.continuous_comp _)

/-- The set of parameters following a prescribed infinite sequence is nonempty. -/
theorem exists_itinerary (T : TuningData) (l : ℕ → T.P) : ∃ c, T.Itin c l := by
  have : Nonempty M := ⟨⟨_, quarter_mem_M⟩⟩
  obtain ⟨c, hc⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (levels T l)
    (fun n ↦ antitone_levels T l (Nat.le_succ n)) (fun _ ↦ range_nonempty _)
    (isCompact_levels T l 0) (fun n ↦ (isCompact_levels T l n).isClosed)
  exact ⟨c, mem_iInter.mp hc⟩

/-- The diameters of the levels tend to zero exactly when the word determines
the parameter uniquely. -/
theorem tendsto_diam_iff (T : TuningData) (l : ℕ → T.P) :
    Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0) ↔
      ∀ c c', T.Itin c l → T.Itin c' l → c' = c := by
  rw [tendsto_diam_iff_subsingleton_iInter (antitone_levels T l) (isCompact_levels T l)]
  exact ⟨fun h _ _ hc hc' ↦ h (mem_iInter.mpr hc') (mem_iInter.mpr hc),
    fun h _ hc _ hc' ↦ h _ _ (mem_iInter.mp hc') (mem_iInter.mp hc)⟩

/-- A fixed initial word acts on all remaining levels by one continuous map. -/
theorem levels_add (T : TuningData) (l : ℕ → T.P) (r n : ℕ) :
    levels T l (r + n) = T.comp (T.pre l r) '' levels T (fun k ↦ l (r + k)) n := by
  rw [levels, T.pre_add, TuningData.copy, T.comp_append, range_comp]
  rfl

/-- After discarding a fixed prefix it is enough to show that the remaining
levels shrink. No numerical modulus estimate is needed on that prefix. -/
theorem tendsto_diam_of_tail (r : ℕ)
    (ht : Tendsto (fun n ↦ diam (levels T (fun k ↦ l (r + k)) n)) atTop (𝓝 0)) :
    Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0) := by
  have : CompactSpace M := isCompact_iff_compactSpace.mp isCompact_M
  have hu := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (T.continuous_comp (T.pre l r)))
  apply tendsto_order.mpr
  refine ⟨fun _ hb ↦ Eventually.of_forall (fun _ ↦ hb.trans_le diam_nonneg), ?_⟩
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := hu _ (half_pos hε)
  obtain ⟨n, hn⟩ := (ht.eventually (gt_mem_nhds hδ)).exists
  filter_upwards [eventually_ge_atTop (r + n)] with m hm
  apply lt_of_le_of_lt (diam_mono (antitone_levels T l hm) (isCompact_levels T l _).isBounded)
  rw [levels_add]
  refine lt_of_le_of_lt (diam_le_of_forall_dist_le (half_pos hε).le ?_) (half_lt_self hε)
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact (h (lt_of_le_of_lt (dist_le_diam_of_mem
    (isCompact_levels T (fun k ↦ l (r + k)) n).isBounded hx hy) hn)).le

/-- A parameter can follow only one itinerary of prime copies. -/
theorem word_unique {c : M} {l' : ℕ → T.P} (h : T.Itin c l) (h' : T.Itin c l') :
    l = l' := by
  funext n
  have he : T.pre l (n + 1) = T.pre l' (n + 1) := by
    rcases T.prefix_or_prefix (h (n + 1)) (h' (n + 1)) with hp | hp
    · exact hp.eq_of_length (by simp)
    · exact (hp.eq_of_length (by simp)).symm
  rw [T.pre_add, T.pre_add] at he
  simpa [TuningData.pre] using congrArg List.getLast? he

/-- A shrinking family codes the infinitely renormalisable parameters
continuously and without repetitions. -/
theorem exists_continuous_coding (T : TuningData) [TopologicalSpace T.P] [DiscreteTopology T.P]
    (hs : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0)) :
    ∃ f : (ℕ → T.P) → M, Continuous f ∧ Function.Injective f ∧
      (∀ l, T.Itin (f l) l) ∧ range f = {c | T.InfRen c} := by
  have hl (l : ℕ → T.P) (n : ℕ) : ∀ᶠ k in 𝓝 l, levels T k n = levels T l n := by
    have h : ∀ᶠ k in 𝓝 l, ∀ i ∈ Finset.range n, k i = l i :=
      (eventually_all_finset _).mpr fun i _ ↦ (continuous_apply i).continuousAt
        (isOpen_discrete ({l i} : Set T.P) |>.mem_nhds (mem_singleton _))
    filter_upwards [h] with k hk
    have he : T.pre k n = T.pre l n := List.map_congr_left (fun i hi ↦
      hk i (Finset.mem_range.mpr (List.mem_range.mp hi)))
    rw [levels, levels, he]
  choose f hf using exists_itinerary T
  have hi : Function.Injective f := by
    intro l k h
    have h₁ := hf l
    rw [h] at h₁
    exact word_unique h₁ (hf k)
  refine ⟨f, continuous_of_nested_selection (antitone_levels T) (isCompact_levels T)
    (fun l ↦ (tendsto_diam_iff_subsingleton_iInter (antitone_levels T l)
      (isCompact_levels T l)).mp (hs l)) hl hf, hi, hf, ?_⟩
  ext c
  constructor
  · rintro ⟨l, rfl⟩
    have hinj : Function.Injective (T.pre l) := by
      intro i j hij
      simpa only [TuningData.pre_length] using congrArg List.length hij
    change {w | f l ∈ T.copy w}.Infinite
    apply (Set.infinite_range_of_injective hinj).mono
    rintro _ ⟨n, rfl⟩
    exact hf l n
  · intro hc
    obtain ⟨l, h⟩ := TuningData.InfRen.exists_itin T hc
    exact ⟨l, (tendsto_diam_iff T l).mp (hs l) c _ h (hf l)⟩

end TopologyByExample.Tuning
