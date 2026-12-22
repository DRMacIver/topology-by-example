/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.OpenProblems.Solutions.OscillatingFan
import all TopologyByExample.Spaces.DispersionWedges
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05

/-!
# Two further questions about dispersion and fixed points

An isolated point must specialize to the dispersion point. In a scattered
space this constrains continuous maps on a dense set. To force failure of
semiregularity instead, attach the one-point compactification of the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace OnePoint
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

open FrontierMined

/-- TBE-OP-8718. Scattered spaces with dispersion points have the fixed-point property. -/
public theorem op8718 : ¬Curated100Frontier8718 := by
  rintro ⟨X, t, hd, hs, hf⟩
  obtain ⟨p, hp⟩ := hd.exists_point
  apply hf
  refine ⟨fun f h ↦ ?_⟩
  by_contra! hn
  have anti {x y : X} (h₁ : x ⤳ y) (h₂ : y ⤳ x) : x = y := by
    obtain ⟨z, hz, U, hu, hu'⟩ := scatteredSpace_iff_exists_isolated.mp hs
      {x, y} ⟨x, Or.inl rfl⟩
    rcases hz with rfl | rfl
    · exact Eq.symm (hu' ⟨mem_of_mem_nhds (h₂.nhds_le_nhds hu), Or.inr rfl⟩)
    · exact hu' ⟨mem_of_mem_nhds (h₁.nhds_le_nhds hu), Or.inl rfl⟩
  have leaf {x y : X} (hx : x ≠ p) (hy : y ≠ p) (hxy : x ⤳ y) : x = y := by
    have hc : IsPreconnected ({x, y} : Set X) :=
      isPreconnected_singleton.subset_closure
        (singleton_subset_iff.mpr (Or.inl rfl))
        (insert_subset (subset_closure rfl)
          (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hxy)))
    exact hp _ (insert_subset hx (singleton_subset_iff.mpr hy)) hc (Or.inl rfl) (Or.inr rfl)
  have hq : ¬ f p ⤳ p := by
    intro hqp
    have hqp' := hqp.map h
    by_cases he : f (f p) = p
    · rw [he] at hqp'
      exact hn p (anti hqp hqp')
    exact hn (f p) (leaf he (hn p) hqp')
  have hq' : ¬ p ⤳ f p := by
    intro hpq
    have hpq' := hpq.map h
    by_cases he : f (f p) = p
    · rw [he] at hpq'
      exact hq hpq'
    exact hn (f p) (leaf (hn p) he hpq').symm
  have he (x : X) (hx : IsOpen ({x} : Set X)) : f x = f p := by
    by_cases hxp : x = p
    · rw [hxp]
    have hsp : x ⤳ p := by
      by_contra hn'
      have hc : IsClosed ({x} : Set X) := by
        apply isClosed_of_closure_subset
        intro y hy
        have hy' := specializes_iff_mem_closure.mpr hy
        by_cases he : y = p
        · exact (hn' (he ▸ hy')).elim
        exact (leaf hxp he hy').symm
      exact hxp (Eq.symm (show p ∈ ({x} : Set X) by
        rw [(show IsClopen ({x} : Set X) from ⟨hc, hx⟩).eq_univ ⟨x, rfl⟩]
        trivial))
    have hfx := hsp.map h
    exact leaf (fun h ↦ hq' (h ▸ hfx)) (hn p) hfx
  have hden : Dense {x : X | IsOpen ({x} : Set X)} := by
    refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
    obtain ⟨x, hx, T, ht, ht'⟩ := scatteredSpace_iff_exists_isolated.mp hs U hu
    exact ⟨x, hx, isOpen_iff_mem_nhds.mpr (by
      rintro _ rfl
      exact mem_of_superset (inter_mem ht (ho.mem_nhds hx)) ht')⟩
  have hs' : f p ⤳ f (f p) := by
    apply specializes_iff_forall_open.mpr
    intro U ho hu
    obtain ⟨x, hx, hm⟩ := hden.exists_mem_open (ho.preimage h) ⟨f p, hu⟩
    exact he x hx ▸ (show f x ∈ U from hm)
  by_cases he' : f (f p) = p
  · rw [he'] at hs'
    exact hq hs'
  exact hn (f p) (leaf (hn p) he' hs').symm

/-- TBE-OP-9261. Attach the one-point compactification of the rational line. -/
public theorem op9261 : Curated100Frontier9261 := by
  obtain ⟨X, t, hm, -, hd, hf⟩ := witness
  have : HasClosedPoint X := ⟨hd.exists_point.choose, isClosed_singleton⟩
  have : HasClosedPoint (OnePoint ℚ) := ⟨∞, isClosed_singleton⟩
  have : HasDispersionPoint (OnePoint ℚ) :=
    { toPreconnectedSpace := OpcRationals.dispersion_point.1
      exists_point := ⟨∞, fun s h ↦ OpcRationals.dispersion_point.2 s (fun h' ↦ h h' rfl)⟩ }
  refine ⟨ClosedPointWedge (OnePoint ℚ) X, inferInstance,
    ClosedPointWedge.hasDispersionPoint_of_t1_t1,
    fun h ↦ hf (wedge_fixedPointProperty_iff.mp h).2, ?_⟩
  exact DispersionWedges.wedge_obstruction (a := ∞) (b := ↑(0 : ℚ)) (c := ↑(1 : ℚ))
    (fun _ ho ha ↦ OpcRationals.dense_of_mem_nhds_infty (ho.mem_nhds ha))
    isClosed_singleton isClosed_singleton (by simp) (by simp) (by simp)

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
