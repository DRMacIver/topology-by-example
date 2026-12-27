/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerAlmost
public import TopologyByExample.Spaces.MartinPowerCantor
public import TopologyByExample.Spaces.MartinPowerCoordinates
public import TopologyByExample.Spaces.MartinPowerInfinite
public import TopologyByExample.Spaces.MartinPowerObstruction
public import TopologyByExample.Spaces.MartinPowerProfiles
public import TopologyByExample.Spaces.MartinPowerPseudo
public import TopologyByExample.Spaces.MartinPowerSpectrum
public import TopologyByExample.Spaces.MartinPowerSplit
public import TopologyByExample.Spaces.MartinPowerSymmetric
public import TopologyByExample.Spaces.MartinPowerThreshold
public import TopologyByExample.Spaces.MartinPowerTwins

/-!
# Further properties of split Cantor powers

The binary and split examples have the same behaviour under
Martin's axiom for sigma-centred orders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal Cardinals SetTheory SplitPower

theorem binary_iff {I : Type} (hma : MartinsAxiomSigmaCentredFull) :
    CountableDenseHomogeneousSpace (I → Bool) ↔ #I ≠ 𝔠 := by
  constructor
  · exact fun h hi ↦ continuum_not_cdh hi h
  intro h
  rcases lt_or_gt_of_ne h with hi | hi
  · exact binary_small hi hma
  constructor
  intro D _ hc hd
  have hs : SeparableSpace (I → Bool) := ⟨D, hc, hd⟩
  exact (hi.not_ge ((density_lower le_rfl (density_eq_aleph0_iff.mpr hs).le).trans_eq
    two_power_aleph0)).elim

end TopologyByExample.MartinPower
