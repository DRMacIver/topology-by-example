/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerConditions
public import TopologyByExample.Spaces.RayPowerLindelof
public import TopologyByExample.Spaces.RayPowerFixed
public import TopologyByExample.Spaces.RayPowerSober
public import TopologyByExample.Spaces.RayPowerPiBases
public import TopologyByExample.Spaces.RayPowerMenger
public import TopologyByExample.Spaces.RayPowerActions

/-!
# Failure of countability and covering conditions

Here the general criteria are used with or without endpoints and
with small or large sets of indices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace CoverGames

variable {I A : Type} [Infinite I] [LinearOrder A] [Nontrivial A]

omit [Nontrivial A] in
theorem not_separable (h : ¬ ∃ a : A, IsTop a) (hu : ∀ s : Set A, s.Countable → BddAbove s) :
    ¬ SeparableSpace (Space I A) :=
  fun hs ↦ h (top_of_cofinal (cofinal_of_separable hs) hu)

theorem not_baire (h : ¬ ∃ a : A, IsTop a) (hf : SmallCof A) :
    ¬ BaireSpace (Space I A) :=
  fun hb ↦ h (top_of_cofinal hf (upper_of_baire hb))

omit [Nontrivial A] in
theorem not_lindelof (h : ¬ ∃ a : A, IsBot a) (hl : ∀ s : Set A, s.Countable → BddBelow s) :
    ¬ LindelofSpace (Space I A) :=
  fun hs ↦ h (bot_of_coinitial (coinitial_of_lindelof hs) hl)

theorem not_countably_compact (h : ¬ ∃ a : A, IsBot a) (hf : SmallCoinit A) :
    ¬ CountablyCompactSpace (Space I A) :=
  fun hc ↦ h (bot_of_coinitial hf (lower_of_countably_compact hc))

theorem not_menger (h : ¬ ∃ a : A, IsBot a) :
    ¬ Wins .point .fin .sequence (Space I A) :=
  fun hm ↦ h (bot_of_menger hm)

omit [Nontrivial A] in
theorem not_fixed (h : ¬ ∀ S : Set A, ∃ a, IsLUB S a) :
    ¬ FixedPointProperty (Space I A) :=
  fun hf ↦ h (fixed_iff.mp hf)

omit [Nontrivial A] in
theorem not_d (h : ¬ WellFoundedGT A) : ¬ DSpace (Space I A) :=
  fun hd ↦ h (well_founded_of_d hd)

theorem not_second [Uncountable A] : ¬ SecondCountableTopology (Space I A) :=
  fun hs ↦ not_countable (second_iff.mp hs).2

omit [Infinite I] in
theorem not_tight [Uncountable I] : ¬ CountablyTightSpace (Space I A) :=
  fun ht ↦ not_countable (countable_of_tight ht)

omit [Infinite I] in
theorem not_pi [Uncountable I] : ¬ CountablePiCharacter (Space I A) :=
  fun hp ↦ not_countable (countable_of_pi hp)

omit [Infinite I] in
theorem not_lindelof_large [Uncountable I] (h : ¬ ∃ a : A, IsBot a) :
    ¬ LindelofSpace (Space I A) :=
  fun hl ↦ not_countable (countable_of_lindelof h hl)

end TopologyByExample.RayPowers
