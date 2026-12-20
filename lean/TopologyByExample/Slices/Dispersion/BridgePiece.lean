/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.BridgeAlpha
public import TopologyByExample.Slices.Dispersion.BridgeArcs
public import TopologyByExample.Slices.Dispersion.BridgeBases
public import TopologyByExample.Slices.Dispersion.BridgeCover
public import TopologyByExample.Slices.Dispersion.BridgeFixed
public import TopologyByExample.Slices.Dispersion.BridgeHomology
public import TopologyByExample.Slices.Dispersion.BridgeLocal
public import TopologyByExample.Slices.Dispersion.BridgePi
public import TopologyByExample.Slices.Dispersion.BridgeTransfers
public import TopologyByExample.Slices.Dispersion.Profiles
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Joining two pilot pieces by a bridge

For the simply connected acyclic pieces used in the pilot, the bridge carries the
whole profile. Its midpoint is a closed cut point for the next iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PilotBridge

/-- The bridge of two simply connected spaces is simply connected. -/
theorem simplyConnected {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (x : X) (y : Y) [SimplyConnectedSpace X] [SimplyConnectedSpace Y] :
    SimplyConnectedSpace (Space x y) := by
  have := (leftEquiv x y).simplyConnectedSpace
  have := (rightEquiv x y).simplyConnectedSpace
  have := overlap_contractible x y
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_left x y) (open_right x y) (open_cover x y)

private theorem arm_t1 {Z : Type*} [TopologicalSpace Z] [T1Space Z] (z : Z) : T1Space (Arm z) :=
    (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩

/-- All points stay closed, including those on the interval. -/
theorem t1Space {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] (x : X) (y : Y) : T1Space (Space x y) := by
  have := arm_t1 x
  have := arm_t1 y
  exact (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

end TopologyByExample.PilotBridge

namespace TopologyByExample.Pilot

open PilotBridge

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
  {b l m c A C b' l' m' c' A' C' : Prop}

/-- Combining simply connected, acyclic pieces preserves all fixed signs of the profile. -/
theorem Piece.bridge (h : Piece X b l m c A C)
    (k : Piece Y b' l' m' c' A' C') (hx : IsClosed ({x} : Set X))
    (hy : IsClosed ({y} : Set Y)) :
    Piece (Space x y) (b ∧ b') (l ∧ l') (m ∧ m') (c ∧ c') (A ∧ A') True := by
  obtain ⟨ha, hb, hz, hp, hd, hl, hm, hs, hc, hsc, hh, hw, hA, hf, _⟩ := h
  obtain ⟨ka, kb, kz, kp, kd, kl, km, ks, kc, ksc, kh, kw, kA, kf, _⟩ := k
  have ht := simplyConnected x y
  have hag : AcyclicSpace (Space x y) := by
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    have := hh.vanish n hn
    have := kh.vanish n hn
    exact (assembly_surjective x y n).subsingleton
  exact ⟨(alpha_iff hx hy).mpr ⟨ha, ka⟩,
    (baire_iff hx hy).trans (and_congr hb kb),
    (countableDimensional_iff hx hy).mpr ⟨hz, kz⟩,
    (pi_iff hx hy).mpr ⟨hp, kp⟩,
    fun h' ↦ hd ((hasCountableDispersionSet_iff hx hy).mp h').1,
    (local_iff hx hy).trans (and_congr hl kl),
    (semiContractible_iff hx hy).trans (and_congr hm km),
    (strong_iff hx hy).mpr ⟨hs, ks⟩,
    (subpara_iff hx hy).trans (and_congr hc kc),
    ht, hag, (weight_iff hx hy).mpr ⟨hw, kw⟩, (arc_iff hx hy).trans (and_congr hA kA),
    (fixedPointProperty_iff x y).mpr ⟨hf, kf⟩,
    iff_true_intro ((hasCutPoint_iff hx hy).mpr ⟨inferInstance, inferInstance⟩)⟩

open PilotCorner in
private theorem cornerChoices (p q : Prop) :
    ∃ r s : Rule, (r ≠ .double ∧ s ≠ .double) = p ∧
      (r ≠ .restricted ∧ s ≠ .restricted) = q := by
  by_cases hp : p <;> by_cases hq : q
  · exact ⟨.plain, .plain, by simp [hp, hq]⟩
  · exact ⟨.plain, .restricted, by simp [hp, hq]⟩
  · exact ⟨.double, .plain, by simp [hp, hq]⟩
  · exact ⟨.double, .restricted, by simp [hp, hq]⟩

open PilotCorner in
/-- Any combination of Baire, subparacompactness and arc connectedness is realized
with local arc connectedness, a cut point, and failure of semilocal contractibility.
Two corners control the last two choices and adding the finite-support tail loses Baire. -/
theorem bridgePieces (b c A : Prop) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T1Space Z ∧ Piece Z b True False c A True := by
  obtain ⟨r, s, hc, hA⟩ := cornerChoices c A
  let x := up r 0
  let y := up s 0
  have hx : IsClosed {x} := isClosed_singleton
  have hy : IsClosed {y} := isClosed_singleton
  have pair : Piece (PilotBridge.Space x y) True True False c A True := by
    simpa only [true_and, false_and, hc, hA] using
      (cornerPiece r).bridge (cornerPiece s) hx hy
  by_cases hb : b
  · refine ⟨PilotBridge.Space x y, inferInstance, PilotBridge.t1Space x y, ?_⟩
    simpa only [hb] using pair
  have hm := closed_midpoint hx hy
  have hv : IsClosed {PilotTail.Space.vertex} := isClosed_singleton
  have := PilotBridge.t1Space x y
  refine ⟨PilotBridge.Space PilotTail.Space.vertex (WedgeAt.glue : PilotBridge.Space x y),
    inferInstance, PilotBridge.t1Space _ _, ?_⟩
  simpa only [hb, false_and, true_and] using tailPiece.bridge pair hv hm

/-- Read off all sixteen signs for the eight choices. -/
theorem bridgeRows (b c A : Prop) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Row Z b True False c A True := by
  obtain ⟨Z, t, _, h⟩ := bridgePieces b c A
  exact ⟨Z, t, h.row⟩

end TopologyByExample.Pilot
