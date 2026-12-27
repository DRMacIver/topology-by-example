/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.StationaryTail
public import TopologyByExample.OpenProblems.Resolved.TightModel.Projection
public import TopologyByExample.OpenProblems.Resolved.TightModel.TraceLabels
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Transferring stationarity along the same branch

Recover the cone criterion from one stationary evaluation by
excluding all cones witnessing a missed club. Thus a stationarity
preserving inclusion remains such after adjoining a common branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open TreePromises TreeTrace ENS PPointLimit PartitionTight

variable {W : Set ZFSet.{u}} [TransitiveModel W] {S T R b : ZFSet.{u}}
  {N : CTM.{u}} {H : Set ZFSet.{u}}

/-- The relation between transitive models needed for the final lifting. -/
structure Lift (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] : Prop where
  /-- Inclusion of sets. -/
  sub : V ⊆ W
  /-- Preservation of the countable ordinals. -/
  one : aleph1In W = aleph1In V
  /-- Every old stationary subset remains stationary. -/
  stat : ∀ S ∈ V, IsStationaryIn V S → IsStationaryIn W S

namespace Lift

/-- A lower model contains every old stationary projection. -/
theorem frequent (l : Lift V W) (ht : T ∈ V) (hr : R ∈ V) (h : Frequent V T R b) :
    Frequent W T R b := by
  intro r hw hb
  rw [l.one]
  exact l.stat _ (possible_mem aleph1In_mem ht hr hw) (h r hw hb)

/-- Countability of an old set descends along this inclusion. -/
theorem countable (l : Lift V W) (ha : A ∈ V) (h : IsCountableIn W A) : IsCountableIn V A := by
  by_contra hn
  have hi := (hasInjectionIn_aleph1_of_not_isCountableIn ha hn).in_larger_model l.sub
  rw [← l.one] at hi
  exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem (l.sub ha) hi h)

/-- An old club remains a club when ω₁ is preserved. -/
theorem club (he : aleph1In W = aleph1In V) (hc : IsClubIn V C) : IsClubIn W C := by
  unfold IsClubIn IsClubInAt
  rw [he]
  exact hc

/-- Downward transfer of stationarity of any set of ordinals. -/
theorem stationary_down (hs : V ⊆ W) (he : aleph1In W = aleph1In V)
    (h : IsStationaryIn W S) : IsStationaryIn V S :=
  ⟨he ▸ h.1, fun _ hc hcl ↦ h.2 _ (hs hc) (club he hcl)⟩

/-- Extract a cone forcing stationarity from one stationary evaluation. -/
theorem cone_of_branch (ht : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hh : IsGeneric (souslinTreePoset T ht hT) H) (hr : R ∈ M.carrier)
    (hs : IsStationaryIn (M.extend _ hh).carrier (traceOf (aleph1In M.carrier) R H)) :
    ∃ b ∈ H, Frequent M.carrier T R b := by
  have he := souslinTree_aleph1In_eq M ht hT hh
  have hle := @souslinTreePoset_le_iff _ _ T ht hT
  have hn : ∀ r ∈ H, ¬ Bad M.carrier T R r := by
    rintro r hrg ⟨C, hc, ha⟩
    obtain ⟨hcm, hcl⟩ := mem_clubsIn.mp hc
    obtain ⟨i, hi, hic⟩ := hs.2 _ (subset_genericExtension _ hh.one_mem hcm) (club he hcl)
    obtain ⟨_, s, hsg, hsi⟩ := mem_trace.mp hi
    obtain ⟨w, hw, hwr, hws⟩ := hh.directed hrg hsg
    exact ha i hic w (hh.subset hw) (fun _ h ↦ (hle.mp hwr).2.2 h)
      s (hh.subset hsg) (fun _ h ↦ (hle.mp hws).2.2 h) hsi
  obtain ⟨b, hb, h⟩ := Prefix.avoids hh (bad_def ht hr) hn
  exact ⟨b, hb, fun r hr hs ↦ not_bad.mp (h r (hle.mpr ⟨hr, hh.subset hb, hs⟩))⟩

/-- Add a common generic branch to both models. -/
theorem branch (l : Lift M.carrier N.carrier)
    {ht : T ∈ M.carrier} {hT : IsBinarySouslinTreeIn M.carrier T}
    {ht' : T ∈ N.carrier} {hT' : IsBinarySouslinTreeIn N.carrier T}
    (hg : IsGeneric (souslinTreePoset T ht hT) H)
    (hh : IsGeneric (souslinTreePoset T ht' hT') H) :
    Lift (M.extend _ hg).carrier (N.extend _ hh).carrier := by
  have h₁ := souslinTree_aleph1In_eq M ht hT hg
  have h₂ := souslinTree_aleph1In_eq N ht' hT' hh
  refine ⟨fun _ ⟨τ, hm, hn, hv⟩ ↦ ⟨τ, l.sub hm, hn, hv⟩,
    h₂.trans (l.one.trans h₁.symm), fun S hS hs ↦ ?_⟩
  have hsub : S ⊆ aleph1In M.carrier := h₁ ▸ hs.1
  obtain ⟨R, hr, he⟩ := HighDiamond.ground_relation hg aleph1In_mem hS hsub
  have hsr : S = traceOf (aleph1In M.carrier) R H :=
    ZFSet.ext fun i ↦ (he i).trans mem_trace.symm
  rw [hsr] at hs ⊢
  obtain ⟨b, hb, hf⟩ := cone_of_branch ht hT hg hr hs
  have h := TreeTrace.stationary ht' hT' hh (l.sub hr) hb (l.frequent ht hr hf)
  rwa [l.one] at h

end Lift

end TopologyByExample.Forcing.TightIteration
