/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Extension
public import TopologyByExample.Forcing.Internal.Separation
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Ground witnesses in a regenerated topology

Basic neighbourhoods test Hausdorffness and convergence in both directions.
Countable witnesses remain countable. A cover with no finite subcover remains
a counterexample because finite subsets of a ground set are absolute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Space

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  (S : Space M) (h : M ⊆ N)

/-- Separation of points can be tested on ground neighbourhoods. -/
theorem hausdorff_extend_iff :
    Hausdorff S.carrier (S.extend h).opens ↔ Hausdorff S.carrier S.opens := by
  constructor
  · intro hh x hx y hy hne
    obtain ⟨U, hu, hxU, V, hv, hyV, hd⟩ := hh _ hx _ hy hne
    obtain ⟨A, ha, hxa, hau⟩ := S.old_neighbourhood h hu hxU
    obtain ⟨B, hb, hyb, hbv⟩ := S.old_neighbourhood h hv hyV
    exact ⟨A, ha, hxa, B, hb, hyb, fun z hz hz' ↦ hd z (hau hz) (hbv hz')⟩
  · intro hh x hx y hy hne
    obtain ⟨U, hu, hxU, V, hv, hyV, hd⟩ := hh _ hx _ hy hne
    exact ⟨U, S.opens_subset h hu, hxU, V, S.opens_subset h hv, hyV, hd⟩

/-- Any ground first-countability witness remains a neighbourhood base. -/
theorem firstCountable_extend (hf : FirstCountable M S.carrier S.opens) :
    FirstCountable N S.carrier (S.extend h).opens := by
  intro x hx
  obtain ⟨B, hb, ⟨g, hg, hgi⟩, hxb, hr⟩ := hf _ hx
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hb
  refine ⟨B, (mem_powersetIn (S.extend h).opens_mem).mpr
    ⟨h hm, fun _ hu ↦ S.opens_subset h (hs hu)⟩, ⟨g, h hg, hgi⟩, hxb, ?_⟩
  intro U hu hxU
  obtain ⟨V, hv, hxv, hs⟩ := S.old_neighbourhood h hu hxU
  obtain ⟨W, hw, hwv⟩ := hr _ hv hxv
  exact ⟨W, hw, fun _ hy ↦ hs (hwv hy)⟩

/-- A countable dense subset remains such. -/
theorem separable_extend (hs : Separable M S.carrier S.opens) :
    Separable N S.carrier (S.extend h).opens := by
  obtain ⟨D, hd, ⟨g, hg, hgi⟩, ha⟩ := hs
  obtain ⟨hm, hsub⟩ := (mem_powersetIn S.carrier_mem).mp hd
  exact ⟨D, (mem_powersetIn (h S.carrier_mem)).mpr ⟨h hm, hsub⟩, ⟨g, h hg, hgi⟩,
    fun x hx ↦ (S.adherent_extend_iff h hsub hx).mpr (ha x hx)⟩

/-- A ground cover remains an internal family of open sets. -/
theorem cover_extend {𝒰 : ZFSet.{u}} (hu : 𝒰 ∈ powersetIn M S.opens) :
    𝒰 ∈ powersetIn N (S.extend h).opens := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hu
  exact (mem_powersetIn (S.extend h).opens_mem).mpr ⟨h hm, fun _ hx ↦ S.opens_subset h (hs hx)⟩

/-- A ground counterexample to compactness still works in an outer model. -/
theorem compact_of_extend (hc : Compact N S.carrier (S.extend h).opens) :
    Compact M S.carrier S.opens := by
  intro 𝒰 hu hv
  rw [← finSubsetsIn_eq_of_subset h ((mem_powersetIn S.opens_mem).mp hu).1]
  exact hc _ (S.cover_extend h hu) hv

/-- A countable cover with no finite subcover remains a counterexample. -/
theorem countablyCompact_of_extend (hc : CountablyCompact N S.carrier (S.extend h).opens) :
    CountablyCompact M S.carrier S.opens := by
  rintro 𝒰 hu ⟨g, hg, hgi⟩ hv
  rw [← finSubsetsIn_eq_of_subset h ((mem_powersetIn S.opens_mem).mp hu).1]
  exact hc _ (S.cover_extend h hu) ⟨g, h hg, hgi⟩ hv

/-- Every selected sequence, including a new one, converges to an old point
precisely when it eventually lies in each of the old neighbourhoods. -/
theorem convergesAlong_extend_iff {f D x : ZFSet.{u}} :
    ConvergesAlong (S.extend h).opens f D x ↔ ConvergesAlong S.opens f D x := by
  refine ⟨fun ht U hu ↦ ht U (S.opens_subset h hu), fun ht U hu hxu ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs⟩ := S.old_neighbourhood h hu hxu
  obtain ⟨k, hk, he⟩ := ht _ hv hxv
  exact ⟨k, hk, fun n hn hkn ↦ hs (he n hn hkn)⟩

end TopologyByExample.Forcing.Internal.Space
