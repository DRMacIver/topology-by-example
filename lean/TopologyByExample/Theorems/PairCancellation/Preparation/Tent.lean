/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Preparation.Ends
public import TopologyByExample.Theorems.PairCancellation.Preparation.Lift
public import TopologyByExample.Theorems.PairCancellation.Preparation.Conjugate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving an image arc onto a raised graph

Raise the full destination interval before moving the arc. Both
the given motion and its initial arc are carried by this change of
coordinates. The tails are already in their required positions,
and the final middle part is disjoint from the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Preparation

/-- Prepare an image arc as a forward graph raised over an open
subinterval, preserving the fixed set and all its germs. -/
theorem prepare (X : Type) [MetricSpace X] [CompactSpace X] : Prepare X := by
  intro e O W f G he hw h₀ h₁ hfix ho ha hf ht hr hm
  let U := O \ {e 0, e (1, 0)}
  have hU : IsOpen U := ho.sdiff ((finite_singleton _).insert _).isClosed
  have hfree (x) (hx : x ∈ U) : f x ≠ x := by
    intro h
    apply hx.2
    exact hf x hx.1 h
  have avoids (s) (hs : s ∈ Ioo (0 : ℝ) 1) : e (s, 0) ∉ ({e 0, e (1, 0)} : Set X) := by
    rintro (h | h)
    · exact hs.1.ne' (congrArg Prod.fst (he.injective h))
    exact hs.2.ne (congrArg Prod.fst (he.injective h))
  obtain ⟨u, v, hu, huv, hv, htail⟩ := cut_tails he hw h₀ h₁ hr
  obtain ⟨b, hvb, hb, hγ⟩ := destination he hu hv (hfix 1 _ h₁) hr hm
  have hsub : ∀ s ∈ Icc u b, e (s, 0) ∈ U := by
    intro s hs
    have hs' : s ∈ Ioo (0 : ℝ) 1 := ⟨hu.trans_le hs.1, hs.2.trans_lt hb⟩
    exact ⟨ha s (Ioo_subset_Icc_self hs'), avoids _ hs'⟩
  have htrack (t s) (hs : s ∈ Ioo u v) : G.map t (f (e (s, 0))) ∈ U := by
    have hs' : s ∈ Ioo (0 : ℝ) 1 := ⟨hu.trans hs.1, hs.2.trans hv⟩
    refine ⟨ht t s hs', ?_⟩
    rintro (h | h)
    · have h' := (G.map t).injective (h.trans (hfix t _ h₀).symm)
      exact avoids _ hs' (.inl (f.injective (h'.trans hr.zero.symm)))
    have h' := (G.map t).injective (h.trans (hfix t _ h₁).symm)
    exact avoids _ hs' (.inr (f.injective (h'.trans hr.one.symm)))
  obtain ⟨R, l, hR, hr', hra, hl, hz, hp, hspan⟩ :=
    lift_tent he hU sdiff_subset hsub hfree ha
  obtain ⟨P, Q, hP, hQ, hfixed, haxis, hmove⟩ :=
    move_lifted he hu huv hv hU hfree hw hfix htail htrack hγ hR hr' hra hp
  refine ⟨P, Q, u, b, l, hP, hQ, hfixed, haxis,
    hu, huv.trans hvb, hb, hl, hz, hp, fun t h ↦ ?_, fun s hs ↦ ?_, hspan⟩
  · rw [← hra]
    exact supported_maps (hR.mono sdiff_subset) (ha t h)
  obtain ⟨t, ht, heq, hadv⟩ := hm s hs
  refine ⟨t, ht, ?_, hadv⟩
  change Q.map 1 (f (P.map 1 (e (s, 0)))) = _
  change G.map 1 (f (e (s, 0))) = _ at heq
  rw [haxis s hs, hmove s hs, heq, hra]

assert_standard_axioms prepare

end TopologyByExample.FixedPointIndex.Cancellation.Three
