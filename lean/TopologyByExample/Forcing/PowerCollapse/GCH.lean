/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Collapse
public import TopologyByExample.Forcing.PowerCollapse.Eventual
import TopologyByExample.Forcing.Cardinals.RegularPowers

/-!
# Restoring GCH without new sequences of length `ω₁`

Assume CH and eventual GCH. Above the threshold for GCH, choose
`κ ≥ ℵ₂` and collapse `κ⁺` to size `ℵ₂`. This adds no `ω₁`-sequences,
so CH persists and the power set of `ω₁` now has size `ℵ₂`. The
forcing has size at most `κ⁺`, giving GCH at the new size of `κ⁺` and
at every larger cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EventualGCHIn

open TransitiveModel

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- A condition is a subset of `ω₂ × κ⁺` of size at most `ℵ₁`. -/
private theorem collapse_size (hk : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (h2 : aleph2In M.carrier ⊆ κ)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier κ) (cardSuccIn M.carrier κ)) :
    HasInjectionIn M.carrier (collapseAleph2Poset M.carrier _ (cardSuccIn_mem hk)).P
      (cardSuccIn M.carrier κ) := by
  have hs := cardSuccIn_mem hk
  have hw := (omega_subset_alephNatIn 2).trans h2
  have hks := (isOrdinal_cardSuccIn hk).isTransitive _ (mem_cardSuccIn_of_isOrdinal hk hc.1)
  have h1 := (isOrdinal_aleph2In (M := M.carrier)).isTransitive _ aleph1In_mem_aleph2In
  refine hasInjectionIn_small_subsets_of_power hk hc hw hp (collapseConds_mem hs)
    (prod_mem aleph2In_mem hs) ?_ (fun _ ha ↦ ((mem_collapseConds hs).mp ha).2.1) ?_
  · exact hasInjectionIn_prod_of_bounds hs (isCardinalIn_cardSuccIn hk) (hw.trans hks)
      aleph2In_mem hs (hasInjectionIn_of_subset aleph2In_mem (h2.trans hks))
      (hasInjectionIn_refl hs)
  intro a ha
  obtain ⟨hm, -, -, hi⟩ := (mem_collapseConds hs).mp ha
  exact hasInjectionIn_trans hm aleph1In_mem hk hi (hasInjectionIn_of_subset aleph1In_mem
    (h1.trans h2))

/-- Collapse a successor above a threshold for GCH. -/
private theorem collapse (hk : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (h2 : aleph2In M.carrier ⊆ κ) (hch : CHIn M.carrier)
    (hg : ∀ μ ∈ M.carrier, IsCardinalIn M.carrier μ → κ ⊆ μ →
      HasInjectionIn M.carrier (powersetIn M.carrier μ) (cardSuccIn M.carrier μ))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapseAleph2Poset M.carrier _ (cardSuccIn_mem hk)) G) :
    GCHIn (M.extend _ hG).carrier := by
  have hs := cardSuccIn_mem hk
  have hsc := isCardinalIn_cardSuccIn hk
  have hks := hsc.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hk hc.1)
  have hp := hg κ hk hc subset_rfl
  have hsize := collapse_size hk hc h2 hp
  have hn := collapseAleph2_noNewAleph1Sequences M hs hG
  have hi := collapseAleph2_hasInjectionIn M hs hG
  intro μ hm hmc hw
  rcases hmc.1.mem_or_subset (isOrdinal_aleph2In (M := (M.extend _ hG).carrier)) with h | h
  · have h1 := hmc.subset_of_mem_cardSuccIn aleph1In_mem isOrdinal_aleph1In h
    rcases hmc.1.mem_or_subset (isOrdinal_aleph1In (M := (M.extend _ hG).carrier)) with h' | h'
    · obtain rfl := (hmc.subset_of_mem_cardSuccIn omega_mem isOrdinal_omega h').antisymm hw
      exact hn.chIn_iff.mpr hch
    obtain rfl := h1.antisymm h'
    rw [hn.powersetIn_aleph1In_eq]
    have hle := ((isOrdinal_aleph2In (M := M.carrier)).isTransitive _
      aleph1In_mem_aleph2In).trans h2
    have hb := hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem hk
      (hasInjectionIn_of_subset aleph1In_mem hle)
    exact hasInjectionIn_trans (hn.subset (powersetIn_mem aleph1In_mem)) (hn.subset hs)
      aleph2In_mem ((hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem hk) hs
        hb hp).mono hn.subset) hi
  rcases hmc.1.mem_or_subset hsc.1 with hm' | hm'
  · exact power_bound hG hs hsc (((omega_subset_alephNatIn 2).trans h2).trans hks)
      (hg _ hs hsc hks) hsize hm (hsc.1.isTransitive _ hm')
      (hasInjectionIn_trans (hn.subset hs) aleph2In_mem hm hi (hasInjectionIn_of_subset
        aleph2In_mem h))
  have hmM := (isOrdinal_mem_genericExtension_iff hG hmc.1).mp hm
  have hcM : IsCardinalIn M.carrier μ :=
    ⟨hmc.1, fun α ha ha' ↦ hmc.2 α ha (ha'.mono hn.subset)⟩
  exact power_bound hG hmM hcM hw (hg _ hmM hcM (hks.trans hm'))
    (hasInjectionIn_trans (collapseConds_mem hs) hs hmM hsize (hasInjectionIn_of_subset hs hm'))
    hm subset_rfl (hasInjectionIn_refl hm)

/-- Restore GCH in a model of CH and eventual GCH without adding
any `ω₁`-sequences of ground elements. -/
theorem exists_gch (h : EventualGCHIn M.carrier) (hch : CHIn M.carrier) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ NoNewAleph1Sequences M.carrier N.carrier := by
  obtain ⟨θ, ht, ho, hg⟩ := h
  have hu := union_mem ht aleph2In_mem
  have huo := isOrdinal_union ho (isOrdinal_aleph2In (M := M.carrier))
  have hk := cardSuccIn_mem hu
  have hle := (isOrdinal_cardSuccIn hu).isTransitive _ (mem_cardSuccIn_of_isOrdinal hu huo)
  have h2 : aleph2In M.carrier ⊆ _ := fun _ hx ↦ hle (ZFSet.mem_union.mpr (.inr hx))
  let P := collapseAleph2Poset M.carrier _ (cardSuccIn_mem hk)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  refine ⟨M.extend _ hG, collapse hk (isCardinalIn_cardSuccIn hu) h2 hch ?_ hG,
    collapseAleph2_noNewAleph1Sequences M _ hG⟩
  intro μ hm hc hkm
  exact hg μ hm hc (((omega_subset_alephNatIn 2).trans h2).trans hkm)
    fun _ hx ↦ hkm (hle (ZFSet.mem_union.mpr (.inl hx)))

end TopologyByExample.Forcing.EventualGCHIn
