/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Kernels
public import TopologyByExample.Theorems.HalfLineBridges.High

/-!
# A common fixed point of all homeomorphisms

The first pole is the only point whose regular open neighbourhoods
all contain a common uncountable set. This distinguishes it even
without specifying the two circles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Invariance

open Circles Bands

variable {X : Type} [TopologicalSpace X] [T1Space X] (T : Layout X) [Countable T.leaf]

theorem countable (h : Realizes T) {y : Space T} (hy : y ≠ p T)
    (hs : ∀ x : X, ∃ U ∈ 𝓝 x, (closure U).Countable) : (kernel y).Countable := by
  have := t1 T
  have he : (embed T ⁻¹' kernel y).Countable := by
    rcases cases_cover T y with ⟨x, rfl⟩ | ⟨v, rfl⟩ | ⟨v, rfl⟩
    · obtain ⟨U, hu, hc⟩ := hs x
      exact on_centres T h hu hc
    · have hv : v ∈ range strip := by
        rw [range_strip]
        rintro (rfl : v = pole)
        exact hy rfl
      obtain ⟨t, rfl⟩ := hv
      exact on_strip T h t
    rw [on_second_circle T h v]
    exact countable_empty
  refine ((he.image (embed T)).union ((few_irregular T h).insert y)).mono fun z hz ↦ ?_
  by_cases hx : z ∈ range (embed T)
  · obtain ⟨x, rfl⟩ := hx
    exact .inl ⟨x, hz, rfl⟩
  refine .inr ?_
  by_cases hr : RegularPoint z
  · exact .inl (regular_eq hz hr)
  exact .inr ⟨hx, hr⟩

theorem large (h : Realizes T) (hl : ¬T.leafᶜ.Countable) :
    ¬(kernel (p T)).Countable := by
  intro hc
  exact hl ((hc.preimage (embedding T h).injective).mono
    (fun x hx ↦ closure_at_first T h hx))

theorem fixed (h : Realizes T) (hl : ¬T.leafᶜ.Countable)
    (hs : ∀ x : X, ∃ U ∈ 𝓝 x, (closure U).Countable)
    (e : Space T ≃ₜ Space T) : e (p T) = p T := by
  by_contra hn
  have hc := countable T h hn hs
  exact large T h hl ((hc.preimage e.injective).mono fun _ hz ↦ invariant e hz)

end Invariance

end TopologyByExample.HalfLineBridges
