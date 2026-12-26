/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCenter

/-!
# A countable test for convergence along a subsequence

It is enough to decide all the countable real basis tests and membership
in the singleton of every term of the given sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- Stabilisation on an ordinary countable basis forces convergence in the interval. -/
theorem exists_limit_level {u : ℕ → I} (h : ∀ V ∈ countableBasis I,
    (∀ᶠ n in atTop, u n ∈ V) ∨ (∀ᶠ n in atTop, u n ∉ V)) :
    ∃ t, Tendsto u atTop (𝓝 t) := by
  obtain ⟨t, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq u
  refine ⟨t, tendsto_def.mpr fun V hv ↦ ?_⟩
  obtain ⟨U, hu, htu, hus⟩ := (isBasis_countableBasis I).mem_nhds_iff.mp hv
  rcases h U hu with e | e
  · exact e.mono fun _ he ↦ hus he
  have hf := ht.eventually (((isBasis_countableBasis I).isOpen hu).mem_nhds htu)
  obtain ⟨n, hn, hn'⟩ := (hf.and (hφ.tendsto_atTop.eventually e)).exists
  exact (hn' hn).elim

/-- A convergent sequence of levels avoiding the limit level eventually
lifts to a sequence converging to the centre of that fibre. -/
theorem tendsto_center {u : ℕ → Space} {t : I} (h : Tendsto (level ∘ u) atTop (𝓝 t))
    (he : ∀ᶠ n in atTop, level (u n) ≠ t) : Tendsto u atTop (𝓝 (center t)) := by
  apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_point.mpr
  constructor
  · have ht : coord (center t).val = t := congrArg Subtype.val (level_center t)
    rw [ht]
    exact (continuous_subtypeVal.tendsto _).comp h
  filter_upwards [he] with n hn
  unfold center
  split_ifs with h₀ h₁
  · exact mem_right_sector zero_lt_one (u n).property
  · exact mem_left_sector zero_lt_one (u n).property
  exact Or.inr fun e ↦ hn (Subtype.ext e)

/-- Stabilise level tests and exact repetitions, and the sequence converges. -/
theorem exists_limit {u : ℕ → Space} (h : ∀ V ∈ countableBasis I,
    (∀ᶠ n in atTop, level (u n) ∈ V) ∨ (∀ᶠ n in atTop, level (u n) ∉ V))
    (he : ∀ k, (∀ᶠ n in atTop, u n = u k) ∨ (∀ᶠ n in atTop, u n ≠ u k)) :
    ∃ p, Tendsto u atTop (𝓝 p) := by
  by_cases e : ∃ k, ∀ᶠ n in atTop, u n = u k
  · obtain ⟨k, hk⟩ := e
    exact ⟨u k, tendsto_nhds_of_eventually_eq hk⟩
  have ha (p : Point) : ∀ᶠ n in atTop, (u n).val ≠ p := by
    by_cases h' : ∃ k, (u k).val = p
    · obtain ⟨k, rfl⟩ := h'
      exact ((he k).resolve_left fun h ↦ e ⟨k, h⟩).mono fun n hn h' ↦ hn (Subtype.ext h')
    exact Eventually.of_forall fun n hn ↦ h' ⟨n, hn⟩
  obtain ⟨t, ht⟩ := exists_limit_level (u := level ∘ u) h
  refine ⟨center t, tendsto_center ht ?_⟩
  filter_upwards [ha (left t), ha (ordinary t), ha (right t)] with n hl ho hr
  intro hn
  have hm : coord (u n).val = t := congrArg Subtype.val hn
  cases hp : (u n).val <;> simp [hp, coord] at hm <;> simp [hp, hm] at hl ho hr

end TopologyByExample.DirectionalInterval
