/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Trim
import TopologyByExample.Forcing.HitSystems.PointHits
import TopologyByExample.Forcing.OstaszewskiFull.Unbounded

/-!
# Weighted hits between full systems and point hits

For a full system, apply the limit property to the finite supports themselves.
In the other direction take masses on a given set of points. A neighbourhood
carrying at least half the mass must meet that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F : ZFSet.{u}}

/-- The support contains all the mass. -/
theorem heavy_support (hF : F ∈ masses V) (k : ℕ) : Heavy k F (support F) := by
  have he : portion F (· ∉ support F) = ∅ := by
    apply (ZFSet.eq_empty _).mpr
    intro z hz
    obtain ⟨hz, he⟩ := mem_portion.mp hz
    exact he (support_fst hF hz)
  exact ⟨(mem_masses.mp hF).2.1, by simp [he, count]⟩

/-- A full system has weighted hits at every precision. -/
theorem of_full (h : IsDenseSystemIn V T) (hT : T ∈ V) (hf : IsFullIn V T) :
    IsWeightedIn V T := by
  intro k Y hY hYs hu
  let Z := ZFSet.sep (fun E ↦ ∃ F ∈ Y, E = support F) (finSets V)
  have hZ : Z ∈ V := sep_mem_of_definable (by unfold support; zfdef) finSets_mem
  obtain ⟨β, hβ, hL⟩ := hf.hasLimits h hT hZ ZFSet.sep_subset fun c hc ↦ by
    obtain ⟨F, hF, hm⟩ := hu c hc
    exact ⟨_, ZFSet.mem_sep.mpr ⟨support_mem (hYs hF), F, hF, rfl⟩, hm⟩
  refine ⟨β, hβ, fun x hx hβx n hn ↦ ?_⟩
  obtain ⟨E, hE, hnear⟩ := hL x hx hβx n hn
  obtain ⟨he, F, hF, rfl⟩ := ZFSet.mem_sep.mp hE
  exact ⟨F, hF, _, he, heavy_support (hYs hF) k, hnear⟩

/-- Applying the weighted property at precision one gives point hits. -/
theorem IsWeightedIn.hits (hf : IsWeightedIn V T) : IsHitIn 1 V T := by
  apply isHitIn_one_iff_hitsPoints.mpr
  intro Y hY hYs hu
  let Z := ZFSet.sep (fun F ↦ support F ⊆ Y) (masses V)
  have hZ : Z ∈ V := sep_mem_of_definable (by unfold support; zfdef) masses_mem
  obtain ⟨β, hβ, hL⟩ := hf 1 Z hZ ZFSet.sep_subset fun c hc ↦ by
    obtain ⟨y, hy, hm⟩ := hu c hc
    let A : ZFSet.{u} := {ZFSet.pair y ∅}
    have hA : A ∈ masses V := mem_masses.mpr ⟨fun _ hz ↦ ZFSet.mem_singleton.mp hz ▸
      ZFSet.pair_mem_prod.mpr ⟨hYs hy, zfNat_mem_omega 0⟩, by simp [A],
      _, ZFSet.mem_singleton.mpr rfl⟩
    have hs (x) (hx : x ∈ support A) : x = y := by
      obtain ⟨z, hz⟩ := mem_dom.mp hx
      exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hz)).1
    exact ⟨A, ZFSet.mem_sep.mpr ⟨hA, fun x hx ↦ hs x hx ▸ hy⟩, fun x hx ↦ hs x hx ▸ hm⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨F, hF, E, -, hh, hnear⟩ := hL a ha hβa n hn
  obtain ⟨hm, hs⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨z, hz⟩ := (mem_masses.mp (Heavy.restrict (k := 0) hh hm)).2.2
  obtain ⟨hz, he⟩ := mem_portion.mp hz
  exact ⟨_, hs (support_fst hm hz), hnear _ he⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
