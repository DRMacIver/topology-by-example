/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallProduct
import TopologyByExample.Forcing.IndependentSplitting.Stationary

/-!
# A triple that witnesses proper extension by the NSV product

Use the first two members of the intersected tower. Strict increase
modulo finite gives a hit, and the tail club above one omits the interval
of the corresponding triple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

theorem product_splits_of_tower {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) {B c A : ZFSet.{u}} (hB : B ∈ M) (hc : c ∈ N)
    (hA : IsIncOmega1TowerIn N A)
    (he : ∀ α ∈ aleph1In M, apply A α = apply B α ∩ c) :
    (nsvProdPoset M N hMN hB hc).Splits := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have h1 : zfNat.{u} 1 ∈ aleph1In M := omega_subset_aleph1In (zfNat_mem_omega 1)
  have h0' : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have h1' : zfNat.{u} 1 ∈ aleph1In N := omega_subset_aleph1In (zfNat_mem_omega 1)
  have h01 : (∅ : ZFSet.{u}) ∈ zfNat 1 := ZFSet.mem_insert _ _
  obtain ⟨n, hn, hn'⟩ : ∃ n ∈ apply A (zfNat 1), n ∉ apply A ∅ := by
    by_contra! h
    exact (hA.2.2 _ h0' _ h1' h01).2 ⟨∅, ZFSet.omega_zero, fun m hm _ ↦ h m hm⟩
  have hnω := (hA.2.1 _ h1').1 hn
  rw [he _ h1] at hn
  rw [he _ h0] at hn'
  obtain ⟨hnB, hnc⟩ := ZFSet.mem_inter.mp hn
  let C := ZFSet.sep (fun δ ↦ zfNat 1 ∈ δ) (aleph1In M)
  have hC : C ∈ clubsIn M := mem_clubsIn.mpr (IndependentSplitting.isClubIn_above h1)
  let t := ZFSet.pair (ZFSet.pair ∅ (zfNat.{u} 1)) ∅
  have ht : t ∈ nsvTriplesIn M C := by
    refine mem_nsvTriplesIn.mpr ⟨_, h0, _, h1, ∅, ZFSet.omega_zero, rfl, h01,
      fun β hβ h ↦ ?_⟩
    have h1β := (ZFSet.mem_sep.mp hβ).2
    apply ZFSet.mem_irrefl (zfNat.{u} 1)
    rcases h.2 with hb | rfl
    · exact (isOrdinal_aleph1In.mem h1).isTransitive.mem_trans h1β hb
    · exact h1β
  exact product_splits hMN hB hc hC ht hnω hnc ⟨∅, zfNat 1, ∅, rfl,
    nsvBasicSet_mem_iff.mpr ⟨hnB, fun h ↦ hn' (ZFSet.mem_inter.mpr ⟨h, hnc⟩),
      ZFSet.notMem_empty n⟩⟩

end TopologyByExample.Forcing.Signed
