/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Commute

/-!
# Pattern orders on intervals

When the coordinates form an ordinal, the set difference of two cuts
is the interval between them. We use only inclusion between the cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {D B i j k l x y : ZFSet.{u}}

/-- The two successive intervals are disjoint. -/
theorem interval_disjoint (x : ZFSet.{u}) (hx : x ∈ j \ i) : x ∉ k \ j :=
  fun h ↦ (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_sdiff.mp hx).1

/-- Containment of intervals from containment of their endpoints. -/
theorem interval_sub (hij : i ⊆ j) (hkl : k ⊆ l) : k \ j ⊆ l \ i :=
  fun _ h ↦ ZFSet.mem_sdiff.mpr ⟨hkl (ZFSet.mem_sdiff.mp h).1,
    fun hi ↦ (ZFSet.mem_sdiff.mp h).2 (hij hi)⟩

namespace System

variable {wide : Bool}

variable (H : System V D B wide)

/-- The order of patterns on the interval between two cuts. -/
abbrev interval (hi : i ∈ V) (hj : j ∈ V) : ForcingPoset V := H.poset (sdiff_mem hj hi)

/-- The order of patterns on the suffix starting at a cut. -/
abbrev tail (hi : i ∈ V) : ForcingPoset V := H.interval hi H.coords

variable {H} {hi : i ∈ V} {hk : k ∈ V}

end System

variable {hD : D ∈ M.carrier}

/-- Every interval has the countable chain condition in the prepared model. -/
theorem interval_ccc (hG : IsGeneric (prep hD) G)
    (hi : i ∈ (M.extend _ hG).carrier) (hj : j ∈ (M.extend _ hG).carrier) :
    HasCCC (M.extend _ hG).carrier ((generic_system hG).interval hi hj) :=
  poset_ccc hG (sdiff_mem hj hi)

/-- Each interval adds no countable subsets of old sets in the prepared model. -/
theorem interval_noNew (hG : IsGeneric (prep hD) G)
    (hi : i ∈ (M.extend _ hG).carrier) (hj : j ∈ (M.extend _ hG).carrier) :
    NoNewReals.NoNew ((generic_system hG).interval hi hj) :=
  poset_noNew hG (sdiff_mem hj hi)

end TopologyByExample.Forcing.CapturePatterns
