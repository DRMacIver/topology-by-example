/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.BoundaryTable
public import TopologyByExample.Forcing.HitSystems.Limit
import TopologyByExample.Forcing.PartitionTight.Quotient

/-!
# Clopens accessible over an initial generic

The clopens which can still be put into the hit code over an earlier
generic filter satisfy the same two conditions as the final hit code,
by applying density in the quotient to each obligation separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel PPointLimit SubOstaszewski

variable {M : CTM.{u}} {κ β k s D p : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {K : Set ZFSet.{u}} {A : Boundary.{u}}

theorem hit_stageValues (hB : A.T.B ∈ M.carrier) (hkb : k ⊆ β) (hK : IsGeneric (P S hk) K)
    (hD : IsFamily (P S hβ) A.T.B D) (ho : A.Offers (P S hβ) p D s) :
    A.Hit (stageValues S hβ hk K s A.T.B D) := by
  refine (hit_iff hB).mpr ⟨ZFSet.sep_subset, fun b hb F hF hcov ↦ ?_⟩
  obtain ⟨hb, r, hr, hrs, hrb, _, hu, rfl⟩ := ZFSet.mem_sep.mp hb
  have hrQ : r ∈ PartitionTight.quot S hβ k K :=
    PartitionTight.mem_quot.mpr ⟨hr, (mem_genericSet hK.subset).mp hu⟩
  have hFm := mem_of_mem_finSubsetsIn hB hF
  have hDm := hD.mem
  obtain ⟨t, ht, htr, c, hc, htc⟩ := PartitionTight.quot_dense hkb hK
    (R := fun t ↦ ∃ c ∈ F, ZFSet.pair t c ∈ D) (by zfdef) hrQ fun v hvr ↦ by
      obtain ⟨t, -, htv, hh⟩ := (ho v hvr.mem_left (hvr.trans hrs)).1 b hb
        (hD.down hrb hvr) F hF (covered_iff.mpr hcov)
      exact ⟨t, htv, hh⟩
  exact ⟨c, hc, ZFSet.mem_sep.mpr ⟨subset_of_mem_finSubsetsIn hB hF hc,
    t, htr.mem_left, htr.trans hrs, htc, _,
    (mem_genericSet hK.subset).mpr (PartitionTight.mem_quot.mp ht).2, rfl⟩⟩

theorem reaches_stageValues (hB : A.T.B ∈ M.carrier) (hJ : A.J ∈ M.carrier)
    (hkb : k ⊆ β) (hK : IsGeneric (P S hk) K) (hs : s ∈ (P S hβ).P) (hsK : restrict s k ∈ K)
    (hD : D ∈ M.carrier) (ho : A.Offers (P S hβ) p D s) :
    A.Reaches p (stageValues S hβ hk K s A.T.B D) := by
  have hsQ : s ∈ PartitionTight.quot S hβ k K := PartitionTight.mem_quot.mpr ⟨hs, hsK⟩
  intro U hU hpU J hj
  have hUm := trans hB hU
  have hjm := trans hJ hj
  obtain ⟨t, ht, hts, c, hc, hcu, htc⟩ := PartitionTight.quot_dense hkb hK
    (R := fun t ↦ ∃ c ∈ A.T.B, Outside c U J ∧ ZFSet.pair t c ∈ D)
    (by unfold Outside; zfdef) hsQ fun v hvs ↦ by
      obtain ⟨t, -, htv, h⟩ := (ho v hvs.mem_left hvs).2 U hU hpU J hj
      exact ⟨t, htv, h⟩
  exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, t, hts.mem_left, hts, htc, _,
    (mem_genericSet hK.subset).mpr (PartitionTight.mem_quot.mp ht).2, rfl⟩, outside_iff.mp hcu⟩

end TopologyByExample.Forcing.Tracked.Boundary
