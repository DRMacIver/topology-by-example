/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoDualCapture
public import TopologyByExample.Spaces.AlphaTwoDiamond
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Algebra.Group.CompactOpen
import TopologyByExample.Theorems.CoverPairs

/-!
# All compact sets and continuity in the diamond group

Finite sums of the compact rows form a cofinal family of compact
subgroups. They suffice to test continuity of maps out of the group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.CompactDual

open TopologicalSpace

open DiamondGroup OrdinalCombinatorics

variable (h : Diamond)

/-- A finite sum of compact rows, regarded as a subgroup of the final group. -/
def piece (d : Finset R) : AddSubgroup (Carrier h) :=
  (block (chart h).M d).comap (Part (chart h)).subtype

theorem bounded (K : Set (Carrier h)) (hk : IsCompact K) :
    ∃ d, K ⊆ part (chart h) d := by
  have : CountablyTightSpace (Carrier h) := (strict h).strong.fan.countablyTight
  have : LindelofSpace (Carrier h) := CoverGames.menger_lindelof (kRothberger h).finite.point_finite
  apply capture (piece h) K (part_compact (chart h))
  intro C hc hd
  rcases C.eq_empty_or_nonempty with rfl | hh
  · exact ⟨∅,empty_subset _⟩
  obtain ⟨f,rfl⟩ := hd.exists_eq_range hh
  obtain ⟨d,he⟩ := DiamondGroup.capture h K hk f (range_subset_iff.mp hc)
  exact ⟨d,range_subset_iff.mpr he⟩

theorem on_pieces {Y : Type*} [TopologicalSpace Y] (f : Carrier h → Y) :
    Continuous f ↔ ∀ d, ContinuousOn f (part (chart h) d) := by
  refine ⟨fun hf _ ↦ hf.continuousOn,?_⟩
  intro hc
  have := (strict h).strong.frechet
  refine continuous_def.mpr fun U hu ↦ CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦ ?_
  obtain ⟨d,hd⟩ := bounded h K hk
  exact hu.preimage (continuousOn_iff_continuous_domRestrict.mp ((hc d).mono hd))

/-- The compact-open character group, with values in the discrete group of order two. -/
abbrev Dual := Carrier h →ₜ+ F

theorem annihilate (K : Set (Carrier h)) (hk : IsCompact K) :
    ∃ m : Dual h, m ≠ 0 ∧ ∀ x ∈ K, m x = 0 := by
  obtain ⟨d,hd⟩ := bounded h K hk
  obtain ⟨_,hc⟩ := (exists_chart h).choose_spec
  obtain ⟨n,hn⟩ := (hc.good.rich d (by rw [hc.rows]; exact subset_univ _)).nonempty
  obtain ⟨l,_,m,_,hm,hx⟩ := hn 0
  let t : Dual h := {
    toFun x := m x.val
    map_zero' := map_zero m
    map_add' x y := map_add m x.val y.val
    continuous_toFun := m.continuous.comp continuous_subtypeVal }
  refine ⟨t,fun ht ↦ hx ?_,fun _ hh ↦ hm _ (hd hh)⟩
  exact DFunLike.congr_fun ht (basisSeq (chart h) n l)

end TopologyByExample.Alpha.CompactDual
