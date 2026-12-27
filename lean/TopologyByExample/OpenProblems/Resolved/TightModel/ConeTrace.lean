/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.OpenProblems.Resolved.TightModel.StationaryMarks

/-!
# Stationarity of a name on a cone of a Souslin tree

Above each node take the set of possible members. If all of these
projections are stationary, the trace is stationary in every generic
extension through that cone. This criterion is preserved by any proper
forcing preserving the tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel

namespace TreeTrace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R X b r s w i δ Ω : ZFSet.{u}}

/-- The ordinals with a label compatible with r. -/
def possible (Ω T R r : ZFSet.{u}) := ZFSet.sep (fun i ↦
  ∃ w ∈ T, r ⊆ w ∧ ∃ s ∈ T, s ⊆ w ∧ ZFSet.pair s i ∈ R) Ω

/-- Stationary sets of possibilities on all subcones. -/
def Frequent (V : Set ZFSet.{u}) [TransitiveModel V] (T R b : ZFSet.{u}) : Prop :=
  ∀ r ∈ T, b ⊆ r → IsStationaryIn V (possible (aleph1In V) T R r)

/-- The possibilities form a ground set. -/
theorem possible_mem (ho : Ω ∈ V) (ht : T ∈ V) (hr : R ∈ V) (hp : r ∈ T) :
    possible Ω T R r ∈ V := by
  have hv := trans ht hp
  exact sep_mem_of_definable (by zfdef) ho

/-- The ordinals with a label in a given filter. -/
def traceOf (Ω R : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun i ↦ ∃ s ∈ G, ZFSet.pair s i ∈ R) Ω

/-- Membership in the trace. -/
theorem mem_trace {G : Set ZFSet.{u}} :
    i ∈ traceOf Ω R G ↔ i ∈ Ω ∧ ∃ s ∈ G, ZFSet.pair s i ∈ R := ZFSet.mem_sep

/-- A trace of a ground relation belongs to the extension. -/
theorem trace_mem {P : ForcingPoset V} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    {W : Set ZFSet.{u}} [TransitiveModel W] (ho : Ω ∈ W) (hr : R ∈ W)
    (h : genericSet P G ∈ W) : traceOf Ω R G ∈ W := by
  suffices he : traceOf Ω R G = ZFSet.sep (fun i ↦ ∃ s ∈ genericSet P G, ZFSet.pair s i ∈ R) Ω by
    rw [he]
    exact sep_mem_of_definable (by zfdef) ho
  ext x
  simp only [mem_trace, ZFSet.mem_sep, mem_genericSet hg.subset]

variable {M : CTM.{u}} (ht : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
  {G : Set ZFSet.{u}} (hg : IsGeneric (souslinTreePoset T ht hT) G)

include hg in
/-- Stationarity follows by taking a ground club inside each club
in the extension and meeting a dense set of labelled nodes. -/
theorem stationary (hr : R ∈ M.carrier) (hb : b ∈ G) (h : Frequent M.carrier T R b) :
    IsStationaryIn (M.extend _ hg).carrier (traceOf (aleph1In M.carrier) R G) := by
  have := M.model
  have hccc := souslinTreePoset_hasCCC T ht hT
  refine ⟨?_, fun C hc hcl ↦ ?_⟩
  · rw [ccc_aleph1In_eq M _ hccc hg]
    exact ZFSet.sep_subset
  obtain ⟨D, hd, hd', hdc⟩ := ccc_club_contains_ground_club M _ hccc hg hc hcl
  let P (w : ZFSet.{u}) := ∃ i ∈ D, ∃ s ∈ T, s ⊆ w ∧ ZFSet.pair s i ∈ R
  have hp : Definable1 M.carrier P := by unfold P; zfdef
  obtain ⟨w, hw, ⟨i, hi, s, hs, hsw, hsi⟩, -⟩ := hg.meets_definable_denseBelow hb hp (by
    intro r hr hle
    obtain ⟨i, hi, hiD⟩ := (h r hr ((souslinTreePoset_le_iff ht hT).mp hle).2.2).2 _ hd hd'
    obtain ⟨-, w, hw, hrw, s, hs, hsw, hsi⟩ := ZFSet.mem_sep.mp hi
    exact ⟨_, hw, (souslinTreePoset_le_iff ht hT).mpr ⟨hw, hr, hrw⟩,
      _, hiD, _, hs, hsw, hsi⟩)
  have hsg := hg.upward hw hs ((souslinTreePoset_le_iff ht hT).mpr ⟨hg.subset hw, hs, hsw⟩)
  exact ⟨i, mem_trace.mpr ⟨hd'.1 hi, s, hsg, hsi⟩, hdc hi⟩

/-- A proper extension preserves the cone criterion. -/
theorem preserve {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}} (hh : IsGeneric P H)
    (hp : IsProperIn M.carrier P) (ht : T ∈ M.carrier) (hr : R ∈ M.carrier)
    (h : Frequent M.carrier T R b) : Frequent (M.extend _ hh).carrier T R b := by
  intro r hw hbr
  rw [proper_preserves_aleph1 M P hp hh]
  exact ClubNames.proper_stationary hh hp (possible_mem aleph1In_mem ht hr hw) (h _ hw hbr)

end TreeTrace

end TopologyByExample.Forcing.TreePromises
