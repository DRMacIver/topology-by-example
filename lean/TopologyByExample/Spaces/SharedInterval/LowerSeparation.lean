/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval.LowerStrips
public import TopologyByExample.Theorems.CollectionwisePairs

/-!
# Closed points and real functions on the descending chain with intervals

Every point specialises to a different original point. All original points are
specialisations of any one point of the common interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology WithLowerSet

namespace TopologyByExample.SharedInterval.Lower

open Space

local notation "D" => (univ : Set (WithLowerSet ℕ))

private theorem specializes_original (z : Lower) :
    ∃ x : WithLowerSet ℕ, z ⤳ old x ∧ old x ≠ z := by
  rcases z with n | ⟨(_ | d), t⟩
  · let m := toLowerSet (ofLowerSet n + 1)
    refine ⟨m, specializes_iff_forall_open.mpr ?_, ?_⟩
    · exact fun _ hu hm ↦ initial_min m hu hm (Nat.le_succ (ofLowerSet n))
    · exact fun h ↦ Nat.succ_ne_self (ofLowerSet n) (congrArg ofLowerSet (old.inj h))
  · exact ⟨toLowerSet 0, common D t _, by simp⟩
  · exact ⟨d.val, private_strip d t, by simp⟩

/-- Every singleton has another point in its closure. -/
theorem noClosedPoint : ¬HasClosedPoint Lower := by
  rintro ⟨⟨z, hz⟩⟩
  obtain ⟨x, hx, hne⟩ := specializes_original z
  exact hne (hx.mem_closed hz rfl)

/-- The only closed discrete subset is empty. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace Lower :=
  CollectionwiseHausdorffSpace.of_noClosedPoint noClosedPoint

/-- A continuous real function agrees everywhere with its value at a fixed point
of the common interval. -/
theorem stronglyConnected : StronglyConnectedSpace Lower := by
  constructor
  intro f
  have he (z : Lower) : f z = f (strip none 0) := by
    obtain ⟨x, hx, -⟩ := specializes_original z
    exact (hx.map f.continuous).eq.trans ((common D 0 x).map f.continuous).eq.symm
  exact fun x y ↦ (he x).trans (he y).symm

end TopologyByExample.SharedInterval.Lower
