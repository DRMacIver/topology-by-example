/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CechCompleteCoordinates
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.ExtremallyDisconnected
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Countably tight completely regular F-spaces are extremally disconnected

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X] [CountablyTightSpace X]

/-- One cozero subset of an open set suffices to witness any single
point of its closure. -/
theorem cozero_witness {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ closure U) :
    ∃ V ⊆ U, IsCozero V ∧ x ∈ closure V := by
  obtain ⟨A, hs, hc, ha⟩ := CountablyTightSpace.out U x hx
  obtain ⟨V, hv, hav, hvu⟩ := exists_cozero_of_lindelof hc.isLindelof ho hs
  exact ⟨V, hvu, hv, closure_mono hav ha⟩

/-- Test the F-space property on witnesses from the given open set
and the exterior of its closure. -/
theorem extremal [FSpace X] : ExtremallyDisconnected X := by
  refine ⟨fun U ho ↦ isClosed_compl_iff.mp (isClosed_of_closure_subset ?_)⟩
  intro x hx he
  obtain ⟨V, hv, cv, xv⟩ := cozero_witness ho he
  obtain ⟨W, hw, cw, xw⟩ := cozero_witness isClosed_closure.isOpen_compl hx
  have hd : Disjoint V W :=
    disjoint_compl_right.mono (hv.trans subset_closure) hw
  obtain ⟨f, hf⟩ := cozero_repr cv
  obtain ⟨g, hg⟩ := cozero_repr cw
  have h := FSpace.out f g
  rw [hf, hg] at h
  exact disjoint_left.mp (h hd) xv xw

end

end TopologyByExample.ExtremalFan
