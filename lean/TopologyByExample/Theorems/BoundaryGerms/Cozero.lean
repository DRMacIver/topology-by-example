/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# Cozero complements on dense retracts

A continuous section with dense range reflects whether
two open sets are disjoint and whether their union is dense.
Apply the observation to cozero sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {s : Y → X} {r : X → Y} (hs : Continuous s) (hr : Continuous r)
  (hd : DenseRange s) (he : LeftInverse r s)

include hs hr hd he

theorem dense_retract_cozero :
    CozeroComplementedSpace X ↔ CozeroComplementedSpace Y := by
  constructor
  · intro h
    constructor
    intro U hu
    obtain ⟨V, hv, hV, hD⟩ := h.out _ (hu.preimage hr)
    refine ⟨_, hv.preimage hs, disjoint_left.mpr fun y hy hy' ↦
      disjoint_left.mp hV (show s y ∈ r ⁻¹' U by change r (s y) ∈ U; rwa [he y]) hy', ?_⟩
    apply dense_iff_inter_open.mpr
    rintro W hw ⟨y, hy⟩
    obtain ⟨x, hx, hx'⟩ := hD.inter_open_nonempty _ (hw.preimage hr)
      ⟨s y, show r (s y) ∈ W by rwa [he y]⟩
    obtain ⟨_, ⟨hw', hv'⟩, z, rfl⟩ := hd.inter_open_nonempty _
      ((hw.preimage hr).inter ((hu.preimage hr).isOpen.union hv.isOpen))
      ⟨x, hx, hx'⟩
    exact ⟨z, he z ▸ (show r (s z) ∈ W from hw'), hv'.imp
      (fun h ↦ he z ▸ (show r (s z) ∈ U from h)) id⟩
  intro h
  constructor
  intro U hu
  obtain ⟨V, hv, hV, hD⟩ := h.out _ (hu.preimage hs)
  refine ⟨_, hv.preimage hr, ?_, (hd.dense_image hs hD).mono ?_⟩
  · refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨_, ⟨hy, hy'⟩, y, rfl⟩ := hd.inter_open_nonempty _
      (hu.isOpen.inter (hv.preimage hr).isOpen) ⟨x, hx, hx'⟩
    exact disjoint_left.mp hV (show y ∈ s ⁻¹' U from hy) (he y ▸ (show r (s y) ∈ V from hy'))
  rintro _ ⟨y, hy, rfl⟩
  exact hy.imp id fun h ↦ show r (s y) ∈ V by rwa [he y]

end TopologyByExample.BoundaryGerms
