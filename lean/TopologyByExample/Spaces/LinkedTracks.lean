/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinkedTracksDimension
public import TopologyByExample.Spaces.LinkedTracksSequences
public import TopologyByExample.Spaces.LinkedTracksSigns
public import Mathlib.SetTheory.Cardinal.Aleph
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Linked tracks for prescribed limits

Apply the general results to the family of all tracks with prescribed
limits. No freeness or uniformity assumption on the ultrafilter is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.LinkedTracks

variable {ι X : Type} (D : Ultrafilter ι) (L : (ι → X) → X)

/-- At the limit vertex the two closed endpoints cannot be separated. -/
theorem via_not_normal [Nonempty X] : ¬NormalSpace (Via D L) :=
  not_normal (tracks D L) (fun _ ↦ Classical.arbitrary X) Branch.isClosed_limit

/-- Isolated links, together with any unused roots, are dense. -/
theorem via_baire : BaireSpace (Via D L) := baire (tracks D L)

/-- The ultrafilter branches are F-spaces. -/
theorem via_fSpace : FSpace (Via D L) := by
  have : ExtremallyDisconnected (Branch D) := Branch.extremallyDisconnected
  have : FSpace (Branch D) := CompactHausdorff.extremallyDisconnected_fSpace
  exact fSpace (tracks D L)

/-- The finite open covers admit shrinkings of order at most two. -/
theorem via_dimAtMostOne : DimAtMostOneSpace (Via D L) :=
  dimAtMostOne (tracks D L) (Branch.limit D) Branch.isOpen_singleton_of_ne

/-- Four discrete pieces suffice to cover the space. -/
theorem via_countableDimensional : CountableDimensionalSpace (Via D L) :=
  countableDimensional (tracks D L) (Branch.limit D) Branch.isOpen_singleton_of_ne

/-- The anticompact branches give the α₁ property. -/
theorem via_alphaOne : Alpha.Space .one (Via D L) := by
  have : AnticompactSpace (Branch D) := Branch.anticompact
  exact alphaOne (tracks D L)

/-- A bound on the size of the space when the index set has cardinality
at most an infinite cardinal and labels have size at most its power set. -/
theorem via_cardinality_le {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hi : #ι ≤ κ) (hx : #X ≤ 2 ^ κ) :
    #(Via D L) ≤ 2 ^ κ := by
  have hκ' := hκ.trans (cantor κ).le
  refine cardinality (tracks D L) hκ' hx ?_ ?_
  · rw [mk_arrow, lift_id, lift_id]
    refine (power_le_power_right hx).trans ?_
    rw [← power_mul]
    exact power_le_power_left two_ne_zero
      ((mul_le_mul' le_rfl hi).trans_eq (mul_eq_self hκ))
  · change #(Option ι) ≤ 2 ^ κ
    rw [mk_option]
    exact add_le_of_le hκ' (hi.trans (cantor κ).le) (one_le_aleph0.trans hκ')

/-- The cardinal bound for at most ℵ₁ indices. -/
theorem via_cardinality (hi : #ι ≤ ℵ₁) (hx : #X ≤ 2 ^ ℵ₁) : #(Via D L) ≤ 2 ^ ℵ₁ :=
  via_cardinality_le D L aleph0_lt_aleph_one.le hi hx

end TopologyByExample.LinkedTracks
