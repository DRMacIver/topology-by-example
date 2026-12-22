/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Disconnectedness

/-!
# Fixed points in scattered spaces with a dispersion point

An isolated point other than the dispersion point must specialize to it. Isolated points are
dense in a scattered space, which constrains every continuous self-map enough to give a fixed
point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
Claude (Anthropic's AI model) separated it from the solution of TBE-OP-8718 under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A scattered space with a dispersion point has the fixed-point property. -/
theorem fixedPointProperty_of_scattered_dispersionPoint {X : Type*} [TopologicalSpace X]
    [hd : HasDispersionPoint X] [hs : ScatteredSpace X] : FixedPointProperty X := by
  obtain ⟨p, hp⟩ := hd.exists_point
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

end TopologyByExample
