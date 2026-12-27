/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerPlan

/-!
# Centres of the forward and backward searches

Use all current coordinates to form a prospective image or
preimage. Density will be applied near that point with conditions
only on the finitely many coordinates in use.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Plan

variable {M X L J B D E : Type} [TopologicalSpace M] [TopologicalSpace X]
  {T : Tests M L} {S : Tests X J} (P : Plan T S B D E)

/-- The state at the distinguished coordinate. -/
def lead (s : ∀ i, (P.slots i).State) : (master P.c).Move := s none

/-- The vertical state for a given index. -/
def fibre (s : ∀ i, (P.slots i).State) (i : B) : (vertical T (P.u i)).Move := s (some i)

/-- Current proposed target for a source point. -/
def imagePoint (s : ∀ i, (P.slots i).State) (a : D) : Total M B X :=
  ((P.lead s).map (P.d a).1,
    fun i ↦ ((P.fibre s i).map ((P.d a).1, (P.d a).2 i)).2)

/-- Current proposed source for a target point. -/
def sourcePoint (s : ∀ i, (P.slots i).State) (b : E) : Total M B X :=
  let m := (P.lead s).map.symm (P.e b).1
  (m, fun i ↦ ((P.fibre s i).map.symm (m, (P.e b).2 i)).2)

open Classical in
theorem keep_pair {K : Finset (D × E)} (n : ℕ) {p : D × E} (h : p ∈ K)
    (i : Option B) {x : (P.slots i).State} (hx : (P.slots i).Fits x K) :
    (P.slots i).Extends n x (insert p K) := by
  rw [Finset.insert_eq_of_mem h]
  exact ⟨x, (P.slots i).refl _ _, hx⟩

end Plan

end TopologyByExample.MartinPower
