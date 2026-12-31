/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Marks
public import TopologyByExample.Theorems.SectionSum.Tuples
public import TopologyByExample.Theorems.SectionSum.Networks
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import Mathlib.Analysis.Real.Cardinality

/-!
# The marked ultrafilter sum of Cantor spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum.CantorRows

noncomputable section

open Cardinal

/-- A row is a copy of Cantor space. -/
abbrev Row := ℕ → Bool

/-- The marked point of every row is the all-zero sequence. -/
abbrev point (_ : ℕ) : Row := fun _ ↦ false

/-- The marked sum of countably many Cantor spaces along a free ultrafilter. -/
abbrev X := Space (hyperfilter ℕ) point

theorem size : #X = 𝔠 := by
  have hc : #Row = 𝔠 := by simp [Row, mk_pi, two_power_aleph0]
  change #(ℕ × Row) = 𝔠
  rw [mk_prod, lift_uzero, lift_uzero, mk_nat, hc, aleph0_mul_continuum]

theorem strong : StronglyKCSpace X := by
  let : StronglyKCSpace (ℕ × Row) :=
    ⟨fun _ h ↦ h.isCompact.isClosed⟩
  exact stronglyKC hyperfilter_le_cofinite

theorem kc : KCSquare X := kcSquare hyperfilter_le_cofinite

theorem small : PunctiformSpace X := punctiform hyperfilter_le_cofinite

theorem hemi : CompactTests.Hemicompact X := hemicompact

theorem hyper : PreirreducibleSpace X := hyperconnected

theorem nlc : NowhereLocallyCompactSpace X := nowhere hyperfilter_le_cofinite

theorem fpp : FixedPointProperty X := fixed_point

/-- A nonconstant self-map is continuous exactly when it is continuous on the ordinary sum and
fixes the marks of an ultrafilter set of rows. -/
theorem self_maps (f : X → X) :
    Continuous f ↔ (∀ x y, f x = f y) ∨
      (Continuous (val ∘ f ∘ put (hyperfilter ℕ) point) ∧
        {n | f (mark (hyperfilter ℕ) point n) = mark (hyperfilter ℕ) point n} ∈ hyperfilter ℕ) :=
  self_iff hyperfilter_le_cofinite f

theorem retract : ¬ClosedRetracts X := not_closed_retracts

theorem countable_network : CountableKNetwork X := by
  have : CountableKNetwork (ℕ × Row) := CountableKNetwork.of_secondCountable
  exact network hyperfilter_le_cofinite

private theorem crowded (x : Row) : NeBot (𝓝[≠] x) := by
  by_contra h
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at h
  let f (n k : ℕ) := if k = n then !(x k) else x k
  have ht : Tendsto f atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun k ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    exact (ite_eq_right hn.ne).symm
  obtain ⟨n, hn⟩ := (ht.eventually (h.eventually_mem (mem_singleton _))).exists
  have he : f n = x := hn
  have := congrFun he n
  simp [f] at this

theorem cdh : ¬CountableDenseHomogeneousSpace X := by
  have := crowded
  exact not_cdh

private theorem homog : HomogeneousSpace Row := by
  have := HomeoGroups.cantor_stronglyTwoHomogeneous
  have : BihomogeneousSpace Row := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

theorem pair : StronglyTwoHomogeneousSpace X := by
  have := homog
  exact strongly_two hyperfilter_le_cofinite

theorem local_move : StronglyLocallyHomogeneousSpace X := by
  have := homog
  exact strongly_local hyperfilter_le_cofinite

end

end TopologyByExample.SectionSum.CantorRows
