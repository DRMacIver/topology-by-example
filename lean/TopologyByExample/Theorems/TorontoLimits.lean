/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.StrongKCDiscrete

/-!
# Punctured Toronto spaces and converging sequences

Puncturing an infinite Toronto space does not change its
homeomorphism type. Compactness properties of the complement
therefore force additional limits or cluster points of any
sequence converging nontrivially to the deleted point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Toronto

open Cardinal

variable {Y : Type*} [TopologicalSpace Y]

theorem cluster [KCSpace Y] {u : ℕ → Y} {x y : Y}
    (h : Tendsto u atTop (𝓝 x)) (hy : MapClusterPt y atTop u) : y = x := by
  by_contra hn
  have ho : IsOpen ({y}ᶜ : Set Y) :=
    (KCSpace.isClosed_of_isCompact _ (isCompact_singleton (x := y))).isOpen_compl
  have he : ∀ᶠ n in atTop, u n ≠ y := h.eventually (ho.mem_nhds (Ne.symm hn))
  obtain ⟨N, hh⟩ := eventually_atTop.mp he
  let v (n : ℕ) := u (n + N)
  have hv : Tendsto v atTop (𝓝 x) := h.comp (tendsto_add_atTop_nat N)
  have hc := KCSpace.isClosed_of_isCompact _ hv.isCompact_insert_range
  have hm : ∀ᶠ n in atTop, u n ∈ insert x (range v) := by
    filter_upwards [eventually_ge_atTop N] with n hn
    exact .inr ⟨n - N, congrArg u (Nat.sub_add_cancel hn)⟩
  obtain rfl | ⟨n, he'⟩ := hc.mem_of_mapClusterPt hy hm
  · exact hn rfl
  exact hh _ (Nat.le_add_left N n) he'

/-- In a countably compact KC space, failure of countable compactness
after deleting a point detects a nontrivial convergent sequence. -/
theorem punctures_iff [CountablyCompactSpace Y] [KCSpace Y] :
    SequentiallyDiscreteSpace Y ↔ ∀ x : Y, IsCountablyCompact ({x}ᶜ : Set Y) := by
  constructor
  · intro _ x
    simpa only [Set.sdiff_eq, univ_inter] using
      SequentiallyDiscreteSpace.isCountablyCompact_sdiff_singleton
        CountablyCompactSpace.isCountablyCompact_univ x
  intro hc
  refine ⟨fun u x h ↦ ?_⟩
  by_contra hn
  obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨y, hy, hy'⟩ := (hc x).seq_clusterPt (u ∘ φ) (.of_forall hne)
  exact hy (cluster (h.comp hφ.tendsto_atTop) hy')

variable [TorontoSpace Y]

theorem puncture [Infinite Y] (x : Y) : Nonempty (Y ≃ₜ (({x} : Set Y)ᶜ : Set Y)) := by
  have hm := mk_compl_of_infinite ({x} : Set Y)
    ((mk_singleton x).trans_lt (one_lt_aleph0.trans_le (aleph0_le_mk Y)))
  exact TorontoSpace.out _ (Cardinal.eq.mp hm.symm)

theorem kc [CountablyCompactSpace Y] [KCSpace Y] : SequentiallyDiscreteSpace Y := by
  apply punctures_iff.mpr
  intro x
  rcases finite_or_infinite Y with h | h
  · exact (Set.toFinite _).isCompact.isCountablyCompact
  obtain ⟨e⟩ := puncture x
  exact isCountablyCompact_iff_countablyCompactSpace.mpr
    ((Homeomorph.countablyCompactSpace_iff e).mp inferInstance)

theorem unique [SeqCompactSpace Y] [UniqueSequentialLimitsSpace Y] :
    SequentiallyDiscreteSpace Y := by
  refine ⟨fun u x h ↦ ?_⟩
  rcases finite_or_infinite Y with hf | hf
  · have : T1Space Y := t1Space_of_uniqueSequentialLimitsSpace
    exact h.eventually ((isOpen_discrete ({x} : Set Y)).mem_nhds (mem_singleton x))
  obtain ⟨e⟩ := puncture x
  have hc := isSeqCompact_iff_seqCompactSpace.mpr
    ((Homeomorph.seqCompactSpace_iff e).mp inferInstance)
  by_contra hn
  have hm : ∃ᶠ n in atTop, u n ∈ ({x}ᶜ : Set Y) := not_eventually.mp hn
  obtain ⟨y, hy, φ, hφ, hy'⟩ := hc.subseq_of_frequently_in hm
  exact hy (UniqueSequentialLimitsSpace.eq_of_tendsto hy' (h.comp hφ.tendsto_atTop))

end Toronto

end TopologyByExample.HalfLineBridges
