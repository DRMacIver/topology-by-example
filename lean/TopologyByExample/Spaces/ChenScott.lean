/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Spaces.ChenTopology

/-!
# The Scott topology of the selected sub-dcpo

We give a direct proof of the Scott topology assertion in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*, using a single reference
mask to absorb a diagonal sequence of proposed counterexamples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

private theorem scott_above {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x y : ChenDcpo} (hx : x ∈ U) (hxy : x ≤ y) : y ∈ U :=
  isSaturated_iff_forall_specLE.mp ho.1 _ hx _ (spec_iff.mpr hxy)

private theorem scott_seq {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (s : ℕ → ChenDcpo) (hm : Monotone s) (hl : ∀ n, s n ≤ x)
    (ht : Tendsto s atTop (𝓝 x)) : ∀ᶠ n in atTop, s n ∈ U := by
  have hd : DirectedOn SpecLE (range s) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), spec_iff.mpr (hm (le_max_left i j)),
      spec_iff.mpr (hm (le_max_right i j))⟩
  have hu : IsSpecLUB (range s) x := by
    apply lub_of_closure (mem_closure_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _))
    rintro _ ⟨i,rfl⟩
    exact hl i
  obtain ⟨_, ⟨i,rfl⟩, hi⟩ := ho.2 _ (range_nonempty _) hd _ hu hx
  exact eventually_atTop.mpr ⟨i, fun _ h ↦ scott_above ho hi (hm h)⟩

private theorem scott_ground {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hz : x.val.h = 0) :
    ∃ n, cyl (-1) x.val.A n ⊆ U := by
  let s := fun n ↦ ground fun j ↦ if j < n then x.val.A j else Finset.univ
  have hm : Monotone s := by
    intro n m h
    refine ⟨le_rfl, fun j ↦ ?_⟩
    dsimp [s, ground, floorPt]
    split_ifs <;> first | exact Finset.Subset.refl _ | exact Finset.subset_univ _ | omega
  have hl (n) : s n ≤ x := by
    refine ⟨x.val.low, fun j ↦ ?_⟩
    dsimp [s, ground, floorPt]
    split <;> first | exact Finset.Subset.refl _ | exact Finset.subset_univ _
  have ht : Tendsto s atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro W hw hmem
    obtain ⟨t, ht, n, hn⟩ := hw x hmem
    rw [hz] at ht
    filter_upwards [eventually_ge_atTop n] with i hi
    exact hn ⟨ht, fun j hj ↦ by simp [s, ground, floorPt, hj.trans_le hi]⟩
  obtain ⟨n, hn⟩ := (scott_seq ho hx s hm hl ht).exists
  refine ⟨n, fun y hy ↦ scott_above ho hn ⟨y.val.low, fun j ↦ ?_⟩⟩
  dsimp [s, ground, floorPt]
  split
  · exact hy.2 j ‹_›
  · exact Finset.subset_univ _

private theorem follow {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hp : 0 < x.val.h) {b : Key} (hb : Fits x.val.h (refMask b)) :
    ∃ a, Tracks (selection.choose a) x.val b ∧ ∀ᶠ n in atTop, pt a n ∈ U := by
  obtain ⟨c,m,he⟩ := x.mem.resolve_left hp.ne'
  obtain rfl := ChenDcpo.ext (x := x) (y := pt c m) he
  obtain ⟨a, ha⟩ := selection.choose_spec.chain c m b hp hb
  exact ⟨a, ha, scott_seq ho hx (pt a) (fun _ _ h ↦ ha.1.mono h)
    ha.1.le (tendsto_pt ha.1)⟩

private theorem lower {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hp : 0 < x.val.h) :
    ∃ r ∈ U, r ≤ x ∧ 0 < r.val.h ∧ r.val.h < x.val.h := by
  obtain ⟨c,_,_⟩ := x.mem.resolve_left hp.ne'
  have hb : Fits x.val.h (refMask (0,0,c)) := by
    intro j
    simpa [refMask] using cap_pos x.val.h j
  obtain ⟨a, ha, hU⟩ := follow ho hx hp hb
  obtain ⟨n, hn, hpos⟩ := (hU.and (ha.1.height 0 hp)).exists
  exact ⟨pt a n, hn, ha.1.le n, hpos, (ha.2 n).1⟩

private theorem scott_positive {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hp : 0 < x.val.h) :
    ∃ t < x.val.h, ∃ n, cyl t x.val.A n ⊆ U := by
  obtain ⟨r, hr, hrx, hrp, hlt⟩ := lower ho hx hp
  obtain ⟨t, hrt, htx⟩ := exists_between hlt
  obtain ⟨m, hm, hdiag⟩ := diagonal hrt (htx.trans x.val.high).le
  refine ⟨t, htx, ?_⟩
  by_contra hbad
  have hmiss (i : ℕ) : ∃ y ∈ cyl t x.val.A (m * (i + 1)), y ∉ U :=
    not_subset.mp fun he ↦ hbad ⟨_, he⟩
  choose y hy hout using hmiss
  have hfit (i) : Fits t (y i).val.A := fun j ↦
    ((y i).val.fits (hrp.trans (hrt.trans (hy i).1)) j).trans_le (cap_anti (hy i).1.le j)
  obtain ⟨b, hb, he⟩ := hdiag (fun i ↦ (y i).val.A) hfit
  obtain ⟨l, hl⟩ := eventually_atTop.mp he
  obtain ⟨a, ha, haU⟩ := follow ho hr hrp hb
  obtain ⟨n, hn, hnl⟩ := (haU.and (eventually_ge_atTop l)).exists
  obtain ⟨hu, k, hk, hfront, htail⟩ := ha.2 n
  let i := k / m
  have hi : k < m * (i + 1) := by
    rw [Nat.mul_comm]
    exact (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
  refine hout i (scott_above ho hn ⟨(hu.trans (hrt.trans (hy i).1)).le, fun j ↦ ?_⟩)
  change (y i).val.A j ⊆ (selection.choose a n).A j
  by_cases hj : j < k
  · rw [hfront j hj]
    exact ((hy i).2 j (hj.trans hi)).trans (hrx.2 j)
  · have hkj := le_of_not_gt hj
    exact (hl j (hnl.trans (hk.trans hkj)) i ((Nat.mul_div_le k m).trans hkj)).trans
      (htail j hkj)

instance : ScottTopologySpace ChenDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd x hs hx ↦ ?_⟩
      obtain ⟨s, hl, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hs.eq hl
      exact (mem_closure_iff.mp hc U ho hx).mono (inter_comm _ _).subset
    intro ho x hx
    rcases x.val.low.eq_or_lt with hz|hp
    · exact ⟨-1, by linarith, scott_ground ho hx hz.symm⟩
    exact scott_positive ho hx hp

end TopologyByExample.ChenDcpo
