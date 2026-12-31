/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Graph

/-!
# Retopologising pseudocompact abelian groups

The unbounded case combines the free rank estimate with the topology
constructed on a bounded quotient. The bounded case uses the quotient
construction directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups

variable {G : Type} [AddCommGroup G] {κ : Cardinal.{0}}

theorem enough (hch : 𝔠 = (ℵ₁ : Cardinal.{0})) (hc : 𝔠 ≤ κ) (hk : κ ^ ℵ₀ ≤ κ)
    (hs : Supply G κ 0) (hm : Small G (capacity κ)) (ht : Stable G (capacity κ)) :
    Admissible G := by
  have hK : ℵ₀ ≤ capacity κ :=
    (aleph0_le_continuum.trans hc).trans ((cantor _).le.trans (cantor _).le)
  obtain ⟨H, hh, hf, hu, N, hn, hb⟩ := quotient hK ht hm hs
  obtain ⟨t, h₁, h₂, h₃, h₄⟩ := thick_topology hch hu hn hb
  exact graph hc hk (π := QuotientAddGroup.mk' H) (fun _ ↦ QuotientAddGroup.eq_zero_iff _)
    QuotientAddGroup.mk_surjective h₄ hf hh

variable [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G] [PseudocompactSpace G]

theorem rank_bound (h : Cardinals.GCH.{0})
    (hu : ∀ n : ℕ, 0 < n → ∃ x : G, n • x ≠ 0) :
    ∃ κ : Cardinal.{0}, 𝔠 ≤ κ ∧ κ ^ ℵ₀ ≤ κ ∧ Supply G κ 0 ∧ Small G (capacity κ) := by
  obtain ⟨X, hx, hmin⟩ := least_meeting G
  obtain ⟨κ, hc, hk, he, hm⟩ := capacity_bound h hx (large_meeting hu hx)
  refine ⟨κ, hc, hk, ?_, hm⟩
  by_contra hn
  obtain ⟨Y, hy, hl⟩ := small_meeting hn
  exact hl.not_ge (he.trans (hmin Y hy))

theorem retopologise (h : Cardinals.GCH.{0}) : Admissible G := by
  by_cases hu : ∀ n : ℕ, 0 < n → ∃ x : G, n • x ≠ 0
  · obtain ⟨κ, hc, hk, hs, hm⟩ := rank_bound h hu
    have hK : ℵ₀ ≤ capacity κ :=
      (aleph0_le_continuum.trans hc).trans ((cantor _).le.trans (cantor _).le)
    exact enough (Cardinals.ch_of_gch h) hc hk hs hm (stable_pseudo h hK)
  push Not at hu
  obtain ⟨N, hn, hb⟩ := hu
  have hr : Thick G := by
    intro n hi
    have : PseudocompactSpace (times G n).range := pseudo_range (continuous_times _)
    exact power_le h
  obtain ⟨t, ht, h₂, hc, hs⟩ := thick_topology (Cardinals.ch_of_gch h) hr hn hb
  have hp : @PseudocompactSpace G t := @PseudocompactSpace.of_countablyCompactSpace G t hc
  exact ⟨t, ht, h₂, hp, hs⟩

end TopologyByExample.OpenProblems.Resolved.Fibres
