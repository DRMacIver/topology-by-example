/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Density
public import TopologyByExample.Forcing.MarkedTree.Club.First
public import TopologyByExample.Forcing.Poset.Generic

/-!
# The covering club in a generic extension

The generic set of selections is unbounded by density. A missing limit height
is separated from the selections below it by one of the forbidden intervals,
so this set is closed. At a selected limit in the target, all sufficiently
late marks are covered by their first suitable ancestors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {κ T Y D : ZFSet.{u}} {G : Set ZFSet.{u}}
  (hκ : κ ∈ V) (hT : T ∈ V) (hY : Y ∈ V) (hl : IsLimitOrdinal κ) (ht : Labels κ T)
  (hG : IsGeneric (poset hκ hT (target_mem hκ hY)) G)
  (hs : ∀ d, d ∈ D ↔ d ∈ κ ∧ ∃ p ∈ G, ZFSet.pair d d ∈ p)

include hl hG hs in
private theorem closed_unbounded : IsClubInAt κ D := by
  refine ⟨fun d hd ↦ ((hs d).mp hd).1, ?_, ?_⟩
  · intro d hd
    have hdV := trans hκ hd
    obtain ⟨p, hp, b, hb, hdb, hbp⟩ := hG.meets_of_refinements
      (F := fun p ↦ ∃ b ∈ κ, d ∈ b ∧ ZFSet.pair b b ∈ p) (by zfdef) (by
        intro q hq
        have hq' := (mem_poset _ _ _).mp (hG.subset hq)
        obtain ⟨b, hb, hdb, h⟩ := unbounded hl hq' hd
        exact ⟨_, (mem_poset _ _ _).mpr h, (le_iff _ _ _).mpr
          ⟨h, hq', fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx⟩, b, hb, hdb, ZFSet.mem_insert _ _⟩)
    exact ⟨_, (hs b).mpr ⟨hb, p, hp, hbp⟩, hdb⟩
  intro d hd hn ha
  have hlim := isLimitOrdinal_of_unbounded (hl.1.mem hd) hn fun i hi ↦ by
    obtain ⟨b, -, hib, hbd⟩ := ha i hi
    exact ⟨b, hbd, hib⟩
  by_contra h
  have hdV := trans hκ hd
  obtain ⟨p, hp, i, hi, hip⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ i ∈ d, ZFSet.pair i d ∈ p) (by zfdef) (by
      intro q hq
      have hq' := (mem_poset _ _ _).mp (hG.subset hq)
      obtain ⟨i, hi, h'⟩ := blocked hl.1 hq' hd hlim fun hdd ↦
        h ((hs d).mpr ⟨hd, q, hq, hdd⟩)
      exact ⟨_, (mem_poset _ _ _).mpr h', (le_iff _ _ _).mpr
        ⟨h', hq', fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx⟩, i, hi, ZFSet.mem_insert _ _⟩)
  obtain ⟨b, hb, hib, hbd⟩ := ha i hi
  obtain ⟨-, q, hq, hbq⟩ := (hs b).mp hb
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  have hu := ((mem_poset _ _ _).mp (hG.subset hr)).permits
    (((le_iff _ _ _).mp hrp).2.2 hip) (((le_iff _ _ _).mp hrq).2.2 hbq)
  exact ZFSet.mem_asymm hbd (hu.1 hi hib)

include hl ht hG hs in
private theorem covered : Covers T Y D := by
  intro e he hlim hd
  obtain ⟨heκ, p, hp, hee⟩ := (hs e).mp hd
  have hr := (((mem_poset _ _ _).mp (hG.subset hp)).admits hee).1 rfl
    (mem_target.mpr ⟨⟨heκ, hlim⟩, he⟩)
  have heV := trans hκ heκ
  obtain ⟨q, hq, k, hk, hqk⟩ := hG.meets_of_refinements
    (F := fun q ↦ ∃ k ∈ ZFSet.omega, ZFSet.pair e k ∈ q) (by zfdef) (by
      intro q hq
      have hq' := (mem_poset _ _ _).mp (hG.subset hq)
      obtain ⟨k, hk, h'⟩ := commit hl.1 ht hq' heκ hlim hr
      exact ⟨_, (mem_poset _ _ _).mpr h', (le_iff _ _ _).mpr
        ⟨h', hq', fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx⟩, k, hk, ZFSet.mem_insert _ _⟩)
  refine ⟨k, hk, fun n hn hnk i hi hm ↦ ?_⟩
  obtain ⟨a, ha⟩ := hr.first hlim.1 hi
  obtain ⟨⟨-, hla⟩, hay⟩ := mem_target.mp ha.2.1.1
  refine ⟨a, hay, hla, ⟨ha.1, ha.2.1.2.2⟩, ha.2.1.2.1, fun d hd hid ↦ ?_⟩
  obtain ⟨hdκ, r, hr, hrd⟩ := (hs d).mp hd
  obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hr
  have hu := ((mem_poset _ _ _).mp (hG.subset hs)).permits
    (((le_iff _ _ _).mp hsq).2.2 hqk) (((le_iff _ _ _).mp hsr).2.2 hrd)
  exact ha.lt hlim.1 (hl.1.mem hdκ) (hu.2 (omega_subset hlim hk) i hi n hn hnk hm hid)

include hl ht hG in
/-- The covering club in any model containing the ground set and the generic filter. -/
theorem generic_club (hκ' : κ ∈ W)
    (hg : genericSet (poset hκ hT (target_mem hκ hY)) G ∈ W) :
    ∃ D ∈ W, IsClubInAt κ D ∧ Covers T Y D := by
  let D := ZFSet.sep (fun d ↦ ∃ p ∈ genericSet (poset hκ hT (target_mem hκ hY)) G,
    ZFSet.pair d d ∈ p) κ
  have hD : D ∈ W := sep_mem_of_definable (by zfdef) hκ'
  have hd (d) : d ∈ D ↔ d ∈ κ ∧ ∃ p ∈ G, ZFSet.pair d d ∈ p := by
    simp only [D, ZFSet.mem_sep, mem_genericSet hG.subset]
  exact ⟨D, hD, closed_unbounded hκ hT hY hl hG hd, covered hκ hT hY hl ht hG hd⟩

end TopologyByExample.Forcing.MarkedTree.Club
