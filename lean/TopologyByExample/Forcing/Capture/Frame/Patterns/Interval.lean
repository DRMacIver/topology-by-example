/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Decomposition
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

/-- An interval is the disjoint union of its parts at a cut. -/
theorem interval_eq (hij : i ⊆ j) (hjk : j ⊆ k) : k \ i = (j \ i) ∪ (k \ j) := by
  ext x
  rw [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_sdiff]
  by_cases h : x ∈ j
  · exact ⟨fun h' ↦ .inl ⟨h, h'.2⟩, fun h' ↦ ⟨hjk h, (h'.resolve_right fun hh ↦ hh.2 h).2⟩⟩
  exact ⟨fun h' ↦ .inr ⟨h'.1, h⟩, fun h' ↦ ⟨(h'.resolve_left fun hh ↦ h hh.1).1,
    fun hi ↦ h (hij hi)⟩⟩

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

/-- Restriction splits the pattern order as a product at any cut. -/
theorem interval_factor (hi : i ∈ V) (hj : j ∈ V) (hk : k ∈ V) (hij : i ⊆ j) (hjk : j ⊆ k) :
    OrderMatch (H.interval hi hk) (prodPoset (H.interval hi hj) (H.interval hj hk))
      (fun p q ↦ q = splitGraph (j \ i) (k \ j) p) :=
  H.factor _ _ _ (interval_eq hij hjk) interval_disjoint

/-- Restriction splits the suffix pattern order at any later cut. -/
theorem tail_factor (hi : i ∈ V) (hj : j ∈ V) (hij : i ⊆ j) (hjd : j ⊆ D) :
    OrderMatch (H.tail hi) (prodPoset (H.interval hi hj) (H.tail hj))
      (fun p q ↦ q = splitGraph (j \ i) (D \ j) p) :=
  H.interval_factor hi hj H.coords hij hjd

variable {H} {hi : i ∈ V} {hk : k ∈ V}

/-- The projections to adjacent intervals are jointly generic. -/
theorem interval_generic (hG : IsGeneric (H.interval hi hk) G) (hj : j ∈ V)
    (hij : i ⊆ j) (hjk : j ⊆ k) :
    IsGeneric (prodPoset (H.interval hi hj) (H.interval hj hk))
      (joint (H.project (sdiff_mem hj hi) G) (H.project (sdiff_mem hk hj) G)) :=
  joint_project hG _ _ (interval_eq hij hjk) interval_disjoint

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
