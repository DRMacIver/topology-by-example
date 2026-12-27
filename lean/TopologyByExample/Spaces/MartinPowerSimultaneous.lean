/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerEquations
public import TopologyByExample.Spaces.MartinPowerFlexible

/-!
# A simultaneous matching under Martin's axiom

For infinite κ up to the continuum, the restriction to σ-centred
orders suffices. The single extra coordinate for the separating
projection does not increase the bound on the number of requests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Plan

variable {M X L J B D E : Type} [TopologicalSpace M] [TopologicalSpace X]
  {T : Tests M L} {S : Tests X J} (P : Plan T S B D E)
  [ZeroDimensionalSpace M] [T2Space M] [CompactSpace M] [CompactSpace X]

open Cardinal SetTheory

theorem simultaneous [Countable D] [Countable E] {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hi : #B ≤ κ) (hc : #B ≤ 𝔠) (hma : MartinsAxiomSigmaCentred κ) :
    ∃ f : Total M B X ≃ₜ Total M B X, f '' range P.d = range P.e := by
  have hopt {c : Cardinal} (h : ℵ₀ ≤ c) (h' : #B ≤ c) : #(Option B) ≤ c := by
    rw [mk_option]
    exact Cardinal.add_le_of_le h h' (one_le_aleph0.trans h)
  obtain ⟨R, hd, he, h⟩ :=
    P.flexible.simultaneous hκ (hopt hκ hi) (hopt aleph0_le_continuum hc) hma
  obtain ⟨f, hf⟩ := P.realize R h
  refine ⟨f, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨_, ⟨a, rfl⟩, rfl⟩
    obtain ⟨b, hb⟩ := hd a
    exact ⟨b, (hf _ hb).symm⟩
  rintro _ ⟨b, rfl⟩
  obtain ⟨a, ha⟩ := he b
  exact ⟨P.d a, mem_range_self a, hf _ ha⟩

end Plan

end TopologyByExample.MartinPower
