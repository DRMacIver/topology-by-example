/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.ZeroSets
public import Mathlib.Topology.Clopen

/-!
# Reflecting strong zero-dimensionality to the compact factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

omit [TopologicalSpace X] in
theorem Full.same_fibre (h : Full e κ) (hk : ℵ₀ ≤ κ)
    {g : K × (J → Bool) → Bool} (hg : Continuous g) (z : K × (J → Bool)) :
    ∃ x, (e x).1 = z.1 ∧ g (e x) = g z := by
  obtain ⟨F, hf, hw⟩ := window ((isOpen_discrete ({g z} : Set Bool)).preimage hg)
    (show z ∈ g ⁻¹' {g z} from rfl)
  obtain ⟨x, hx, hx'⟩ := h z.1 F ((le_aleph0_iff_set_countable.mpr hf.countable).trans hk) z.2
  exact ⟨x, hx, hw _ hx hx'⟩

/-- If a clopen in X separates two full inverse images, a fixed
section of the extended indicator yields a clopen in K. -/
theorem Full.reflect (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ)
    [StronglyZeroDimensionalSpace X] : StronglyZeroDimensionalSpace K := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  let q : X → K := fun x ↦ (e x).1
  have hq : Continuous q := hi.continuous.fst
  obtain ⟨a, ha, rfl⟩ := ha
  obtain ⟨b, hb, rfl⟩ := hb
  obtain ⟨U, hu, hA, hB⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨a ∘ q, ha.comp hq, rfl⟩ ⟨b ∘ q, hb.comp hq, rfl⟩ (hd.preimage q)
  obtain ⟨g, hg, he, -⟩ := h.extend_second_countable hi hk hc
    ((continuous_boolIndicator_iff_isClopen U).mpr hu)
  let s : K → K × (J → Bool) := fun k ↦ (k, fun _ ↦ false)
  have hs : Continuous s := continuous_id.prodMk continuous_const
  have aux (k) : ∃ x, q x = k ∧ (x ∈ U ↔ g (s k) = true) := by
    obtain ⟨x, hx, hx'⟩ := h.same_fibre hk hg (s k)
    refine ⟨x, hx, ?_⟩
    rw [show g (s k) = U.boolIndicator x from hx'.symm.trans (congrFun he x)]
    exact U.mem_iff_boolIndicator x
  have ht : IsClopen ({true} : Set Bool) := ⟨isClosed_singleton, isOpen_discrete _⟩
  refine ⟨_, ht.preimage (hg.comp hs), fun k hk ↦ ?_, fun k hk ↦ ?_⟩
  · obtain ⟨x, rfl, hx⟩ := aux k
    exact hx.mp (hA hk)
  obtain ⟨x, rfl, hx⟩ := aux k
  exact fun h' ↦ hB hk (hx.mpr h')

theorem Full.strong_iff [CompactSpace K] [T2Space K]
    (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ) :
    StronglyZeroDimensionalSpace X ↔ ZeroDimensionalSpace K := by
  constructor
  · intro h'
    have := h.reflect hi hk hc
    exact zeroDimensional_of_completelyRegular_strong
  intro h'
  exact h.strong hi hk hc

end

end TopologyByExample.StarUltrafilters
