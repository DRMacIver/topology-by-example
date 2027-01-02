/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCharacter.Bases
public import TopologyByExample.Theorems.AlphaChoice.Repetitions
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable bases modulo finite

Countable control by neighbourhoods modulo finite entails Fréchet–Urysohn
closure. Conversely, given Fréchet–Urysohn closure, countable control
of convergence gives such a family of actual neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- The countable case, indexed by the natural numbers. -/
theorem countable_baseModFinite_iff :
    HasBaseModFinite x ℵ₀ ↔
      ∃ V : ℕ → Set X, (∀ i, V i ∈ 𝓝 x) ∧ ∀ U ∈ 𝓝 x, ∃ i, (V i \ U).Finite := by
  constructor
  · rintro ⟨B, hb, hc⟩
    obtain ⟨U, hu, -⟩ := hb.2 univ univ_mem
    obtain ⟨V, hv⟩ := (le_aleph0_iff_set_countable.mp hc).exists_eq_range ⟨U, hu⟩
    refine ⟨V, fun i ↦ hb.1 _ (hv.symm.subset (mem_range_self i)), fun W hw ↦ ?_⟩
    obtain ⟨T, ht, hf⟩ := hb.2 W hw
    obtain ⟨i, rfl⟩ := hv.subset ht
    exact ⟨i, hf⟩
  rintro ⟨V, hv, he⟩
  refine ⟨range V, ⟨forall_mem_range.mpr hv, fun U hu ↦ ?_⟩,
    le_aleph0_iff_set_countable.mpr (countable_range _)⟩
  obtain ⟨i, hi⟩ := he U hu
  exact ⟨_, mem_range_self i, hi⟩

/-- The complements of the neighbourhoods test all convergent sets. -/
theorem HasBaseModFinite.tested (h : HasBaseModFinite x ℵ₀) : CountablyTested x univ := by
  obtain ⟨V, hv, he⟩ := countable_baseModFinite_iff.mp h
  exact controlled_of_near (fun n _ ha ↦ ha _ (hv n)) he

/-- Such a base gives Fréchet–Urysohn closure at the point, without a
separation assumption. -/
theorem HasBaseModFinite.frechet (h : HasBaseModFinite x ℵ₀) {A : Set X}
    (ha : x ∈ closure A) : x ∈ seqClosure A := by
  by_cases hk : ∃ z ∈ A, z ⤳ x
  · obtain ⟨z, hz, he⟩ := hk
    exact ⟨fun _ ↦ z, fun _ ↦ hz, tendsto_const_nhds.mono_right he.nhds_le_nhds⟩
  obtain ⟨V, hv, he⟩ := countable_baseModFinite_iff.mp h
  let T (n : ℕ) := A ∩ ⋂ i ≤ n, V i
  have hi (n) : (T n).Infinite := by
    have hx : x ∈ closure (T n) := by
      apply mem_closure_iff_nhds.mpr
      intro U hu
      have hm : (⋂ i ≤ n, V i) ∈ 𝓝 x :=
        (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hv i
      obtain ⟨z, ⟨hz, he⟩, ha⟩ := mem_closure_iff_nhds.mp ha _ (inter_mem hu hm)
      exact ⟨z, hz, ha, he⟩
    intro hf
    have hc : IsClosed (⋃ z ∈ T n, closure ({z} : Set X)) :=
      hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
    obtain ⟨z, hz, he⟩ := mem_iUnion₂.mp
      (closure_minimal (fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, subset_closure rfl⟩) hc hx)
    exact hk ⟨z, hz.1, specializes_iff_mem_closure.mpr he⟩
  obtain ⟨u, hu, hm⟩ := choose_distinct T hi
  refine ⟨u, fun n ↦ (hm n).1, tendsto_def.mpr fun U hU ↦ ?_⟩
  obtain ⟨i, hi⟩ := he U hU
  have hf := (hi.preimage hu.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hf
  filter_upwards [eventually_ge_atTop i, hf] with n hn he
  exact by_contra fun h ↦ he ⟨mem_iInter₂.mp (hm n).2 i hn, h⟩

/-- Conversely the response ranges of a Markov strategy for the range
payoff are a base modulo finite at each Fréchet–Urysohn point. -/
theorem baseModFinite_of_tested [FrechetUrysohnSpace X] (h : CountablyTested x univ) :
    HasBaseModFinite x ℵ₀ := by
  obtain ⟨V, hv, he⟩ := (rangeMarkov_iff.mpr h).near
  exact countable_baseModFinite_iff.mpr ⟨V, fun i ↦ (hv i).mem_nhds, he⟩

/-- Global countable bases modulo finite are precisely the combination
of Fréchet–Urysohn closure and a Markov strategy for converging ranges. -/
theorem bases_iff_rangeMarkov :
    (∀ x : X, HasBaseModFinite x ℵ₀) ↔ FrechetUrysohnSpace X ∧ ∀ x : X, RangeMarkov x :=
  ⟨fun h ↦ ⟨⟨fun _ _ ha ↦ (h _).frechet ha⟩, fun x ↦ rangeMarkov_iff.mpr (h x).tested⟩,
    fun ⟨_, h⟩ x ↦ baseModFinite_of_tested (h x).tested⟩

end TopologyByExample.Alpha
