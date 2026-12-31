/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarLarge
public import TopologyByExample.Spaces.AlphaTwoPolarRun
public import TopologyByExample.Spaces.AlphaTwoPolarSeparation

/-!
# Polar spaces from tower partitions and from cofinal pairs

A tower partition gives the second alpha property without additional
hypotheses. If both polar ideals are generated modulo finite by their
opposite layers, the space has the first alpha property. Under CH the
recursion supplies a pair of this kind.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

open Cardinal

variable (G : Data)

theorem two_of_partitions (h : G.Partitions) : Space .two (Carrier G) :=
  alpha G (partitions_two G h) (first_two G)

theorem one_of_cofinal (h : Cofinal G) : Space .one (Carrier G) :=
  alpha G (one_by_layers G true _ (second G) (h false))
    (one_by_layers G false _ (first G) fun D hd ↦
      h true D (fun a ↦ hd _ (second G a)))

/-- A gap obtained by scheduling every subset of the natural numbers. -/
def tight (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Data :=
  (Recursion.exists_cofinal h).choose

theorem tight_cofinal (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Cofinal (tight h) :=
  (Recursion.exists_cofinal h).choose_spec

theorem one_of_small (h : towerNumber = ℵ₁ → Cofinal G) : Space .one (Carrier G) := by
  rcases aleph_one_le_towerNumber.eq_or_lt with ht | ht
  · exact one_of_cofinal G (h ht.symm)
  · exact large G ht

theorem exists_of_continuum (h : towerNumber = 𝔠) :
    ∃ G : Data, towerNumber = ℵ₁ → Cofinal G := by
  by_cases hs : towerNumber = ℵ₁
  · exact ⟨tight (h.symm.trans hs),fun _ ↦ tight_cofinal _⟩
  · exact ⟨towerPartition.cleared,fun he ↦ (hs he).elim⟩

end TopologyByExample.Alpha.PolarGap
