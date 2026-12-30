/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinResolution.InfiniteRank
public import TopologyByExample.Theorems.LuzinResolution.Separation
public import TopologyByExample.Theorems.LuzinResolution.Fixed
public import TopologyByExample.Theorems.LuzinResolution.Local
public import TopologyByExample.Theorems.LuzinResolution.HSpaces
public import TopologyByExample.Theorems.LuzinResolution.Perfect
public import TopologyByExample.Theorems.LuzinResolution.Outgoing
public import TopologyByExample.Theorems.LuzinResolution.Stabilizers
public import TopologyByExample.Theorems.LuzinResolution.Symmetric
public import TopologyByExample.Theorems.LuzinResolution.Group
public import TopologyByExample.Theorems.LuzinResolution.Cuts
public import TopologyByExample.Theorems.LuzinResolution.SlabDimension
public import TopologyByExample.Theorems.LuzinResolution.Hereditary

/-!
# The Luzin resolution of a prism

Collect the properties of the resolution at an uncountable Luzin set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable (h : SetTheory.ExistsLuzinSet)

theorem nontrivial : Nontrivial (Example h) := by
  obtain ⟨p, q, -, -, hn⟩ := (thin h).two_points (bounded h) (uncountable h)
  exact ⟨p, q, hn⟩

theorem perfect : PerfectlyNormalSpace (Example h) := (thin h).perfect

theorem weak : LocalHomotopy.WeakContractible (Example h) := (thin h).weak

theorem localSimple : LocalHomotopy.LocalSimple (Example h) := (thin h).localSimple

theorem not_locallySecondCountable : ¬LocallySecondCountableSpace (Example h) :=
  (thin h).not_locallySecondCountable (bounded h) (uncountable h)

theorem not_semi : ¬LocalHomotopy.SemiContractible (Example h) :=
  (thin h).not_semi (bounded h) (uncountable h)

theorem not_hSpace : ¬AdmitsHSpaceStructure (Example h) := by
  have := (thin h).simplyConnected
  exact (thin h).not_hSpace (bounded h) (uncountable h)

theorem fixedPoint : FixedPointProperty (Example h) := fixed (sitesOf h)

theorem not_monotoneNormal (h : SetTheory.ExistsLuzinSet) :
    ¬MonotonicallyNormalSpace (Example h) :=
  fun hm ↦ uncountable h ((monotoneNormal_iff (bounded h)).mp hm)

theorem noCut : ¬HasCutPoint (Example h) :=
  (full (sitesOf h)).no_cut

theorem noDispersion : ¬HasCountableDispersionSet (Example h) :=
  (full (sitesOf h)).no_dispersion

theorem uncountableMotion : ¬CountableHomeomorphismGroup (Example h) :=
  (full (sitesOf h)).uncountable_motion

theorem notAbelian : ¬AbelianHomeomorphismGroup (Example h) :=
  (full (sitesOf h)).not_abelian

theorem notTorsion : ¬TorsionHomeomorphismGroup (Example h) :=
  (full (sitesOf h)).not_torsion

theorem stabilizers (p : Example h) :
    ∃ e : Example h ≃ₜ Example h, e p = p ∧ e ≠ Homeomorph.refl _ :=
  (full (sitesOf h)).stabilizers p

theorem countableDim : CountableDimensionalSpace (Example h) := ZeroLayers.countable (sitesOf h)

theorem finiteDim : FiniteDimensionalSpace (Example h) := finiteDimension (sitesOf h)

theorem notDimOne : ¬DimAtMostOneSpace (Example h) := not_dimOne (sitesOf h)

theorem notSemiMetric : ¬Develop.Semi (Example h) :=
  (thin h).not_semiMetric (bounded h) (uncountable h) IsEmbedding.id
    (fun _ _ ↦ mem_range_self _)

end TopologyByExample.LuzinResolution
