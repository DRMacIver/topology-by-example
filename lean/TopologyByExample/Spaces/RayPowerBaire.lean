/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerDensity
public import Mathlib.Topology.Baire.Lemmas

/-!
# The Baire criterion for closed-ray powers

A coordinatewise upper bound puts a point of an arbitrary open set
into every prescribed dense open set. Dense rays at a single
coordinate give the converse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem baire (h : ∀ s : Set A, s.Countable → BddAbove s) :
    BaireSpace (Space I A) := by
  refine ⟨fun U ho hd ↦ dense_iff_inter_open.mpr fun V hv hn ↦ ?_⟩
  choose x hx hU using fun n ↦ (hd n).inter_open_nonempty V hv hn
  choose y hy using fun i ↦ h (range fun n ↦ ofUpperSet (x n i)) (countable_range _)
  have le (n) : x n ≤ fun i ↦ toUpperSet (y i) := fun i ↦ hy i (mem_range_self n)
  exact ⟨_, upper hv (le 0) (hx 0), mem_iInter.mpr fun n ↦ upper (ho n) (le n) (hU n)⟩

theorem upper_of_baire [Nonempty I] [Nonempty A] (h : BaireSpace (Space I A))
    (s : Set A) (hs : s.Countable) : BddAbove s := by
  let _ := hyperconnected (I := I) (A := A)
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨a⟩ := ‹Nonempty A›
  have : Nonempty (Space I A) := ⟨fun _ ↦ toUpperSet a⟩
  have := hs.to_subtype
  let U (b : s) := {x : Space I A | toUpperSet b.val ≤ x i}
  have ho (b : s) : IsOpen (U b) := coordinate _ _
  have hd (b : s) : Dense (U b) := (ho b).dense ⟨fun _ ↦ toUpperSet b.val, le_rfl⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact ⟨ofUpperSet (x i), fun b hb ↦ mem_iInter.mp hx ⟨b, hb⟩⟩

theorem baire_iff [Nonempty I] [Nonempty A] :
    BaireSpace (Space I A) ↔ ∀ s : Set A, s.Countable → BddAbove s :=
  ⟨upper_of_baire, baire⟩

end TopologyByExample.RayPowers
