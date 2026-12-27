/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerActivation
public import TopologyByExample.Spaces.MartinPowerBackward
public import TopologyByExample.Spaces.MartinPowerForward
public import TopologyByExample.Spaces.MartinPowerFilter

/-!
# Extending any finite family of matching constraints

The forward and backward neighbourhoods involve only finitely
many active equations at a time. One point in the dense family
therefore suffices for all the required adjustments.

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
  [ZeroDimensionalSpace M] [T1Space M]

theorem flexible : Flexible P.slots none := by
  classical
  constructor
  · rintro (_ | i) hi K f h
    · exact (hi rfl).elim
    exact P.activate i K f h
  · intro n K F _ s hs a
    by_cases ha : (P.d a).1 ∈ P.sources K
    · obtain ⟨⟨d, e⟩, hp, he⟩ := ha
      have h : d = a := P.injD he
      subst d
      exact ⟨e, fun i hi ↦ P.keep_pair n hp i (hs i hi)⟩
    have ht : ∀ᶠ z in 𝓝 (P.imagePoint s a), ∀ i ∈ F, ∀ b, P.e b = z →
        (P.slots i).Extends n (s i) (insert (a, b) K) :=
      (eventually_all_finset _).mpr fun i hi ↦ P.forward_at n K s a ha i (hs i hi)
    obtain ⟨b, hb⟩ := dense_pick P.denseE ht
    exact ⟨b, fun i hi ↦ hb i hi b rfl⟩
  intro n K F hr s hs b
  by_cases hb : (P.e b).1 ∈ P.targets K
  · obtain ⟨⟨d, e⟩, hp, he⟩ := hb
    have h : e = b := P.injE he
    subst e
    exact ⟨d, fun i hi ↦ P.keep_pair n hp i (hs i hi)⟩
  have ht : ∀ᶠ z in 𝓝 (P.sourcePoint s b), ∀ i ∈ F, ∀ a, P.d a = z →
      (P.slots i).Extends n (s i) (insert (a, b) K) :=
    (eventually_all_finset _).mpr fun i hi ↦ P.backward_at n K s (hs none hr) b hb i (hs i hi)
  obtain ⟨a, ha⟩ := dense_pick P.denseD ht
  exact ⟨a, fun i hi ↦ ha i hi a rfl⟩

end Plan

end TopologyByExample.MartinPower
