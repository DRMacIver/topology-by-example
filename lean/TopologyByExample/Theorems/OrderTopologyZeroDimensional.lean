/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Order.LeftRightNhds

/-!
# Totally disconnected linearly ordered spaces are zero-dimensional

Let `X` carry the order topology of a linear order. If `a ≤ w` and `[a, w]` is split by open sets
`u ∋ a` and `v ∋ w` that cover it and are disjoint on it, then the points `z ≥ a` such that
`[a, z] ⊄ u` or `z > w` form a clopen up-set containing `w` but not `a`. When `X` is totally
disconnected, every interval `[a, p]` with `a < p` is split in this way, so every point `p > a`
has a clopen neighbourhood inside `(a, →)`; dually below. Finite intersections of these give a
clopen base, so a totally disconnected linearly ordered space is zero-dimensional.

The declarations are in the namespace `TopologyByExample.OrderTopologyZeroDimensional`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OrderDual TopologicalSpace

namespace TopologyByExample.OrderTopologyZeroDimensional

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A separation of `[a, w]` with `a` and `w` on different sides yields a clopen up-set
containing `w` but not `a`. -/
theorem exists_isClopen_isUpperSet {a w : X} {u v : Set X} (haw : a ≤ w) (hu : IsOpen u)
    (hv : IsOpen v) (hcov : Icc a w ⊆ u ∪ v) (hdisj : ∀ z ∈ Icc a w, z ∈ u → z ∉ v)
    (ha : a ∈ u) (hw : w ∈ v) :
    ∃ E : Set X, IsClopen E ∧ IsUpperSet E ∧ a ∉ E ∧ w ∈ E := by
  have hwu : w ∉ u := fun h ↦ hdisj w ⟨haw, le_rfl⟩ h hw
  let D : Set X := Iio a ∪ {z | a ≤ z ∧ z ≤ w ∧ Icc a z ⊆ u}
  have hDlow : ∀ ⦃y z⦄, z ≤ y → y ∈ D → z ∈ D := by
    rintro y z hzy (hy | ⟨hay, hyw, hyu⟩)
    · exact Or.inl (lt_of_le_of_lt hzy hy)
    · rcases lt_or_ge z a with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, hzy.trans hyw, (Icc_subset_Icc_right hzy).trans hyu⟩
  have hup : ∀ r, a ≤ r → r ∉ u → Ici r ⊆ Dᶜ := by
    rintro r har hru y hy (hya | ⟨-, -, hyu⟩)
    · exact absurd (har.trans hy) (not_le.2 hya)
    · exact hru (hyu ⟨har, hy⟩)
  have hDopen : IsOpen D := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    rcases hz with hz | ⟨haz, hzw, hzu⟩
    · exact mem_of_superset (isOpen_Iio.mem_nhds hz) fun y hy ↦ Or.inl hy
    · have hzu' : z ∈ u := hzu ⟨haz, le_rfl⟩
      have hzw' : z < w := lt_of_le_of_ne hzw fun h ↦ hwu (h ▸ hzu')
      obtain ⟨d, hzd, hd⟩ := exists_Ico_subset_of_mem_nhds (hu.mem_nhds hzu') ⟨w, hzw'⟩
      have hdw : d ≤ w := by
        by_contra h
        exact hwu (hd ⟨hzw'.le, not_le.1 h⟩)
      refine mem_of_superset (isOpen_Iio.mem_nhds hzd) fun y hy ↦ ?_
      rcases lt_or_ge y a with hya | hya
      · exact Or.inl hya
      · refine Or.inr ⟨hya, (le_of_lt hy).trans hdw, fun r hr ↦ ?_⟩
        rcases le_or_gt r z with hrz | hrz
        · exact hzu ⟨hr.1, hrz⟩
        · exact hd ⟨hrz.le, lt_of_le_of_lt hr.2 hy⟩
  have hEopen : IsOpen Dᶜ := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    have haz : a ≤ z := not_lt.1 fun h ↦ hz (Or.inl h)
    rcases lt_or_ge w z with hwz | hzw
    · refine mem_of_superset (isOpen_Ioi.mem_nhds hwz) ?_
      rintro y hy (hya | ⟨-, hyw, -⟩)
      · exact absurd (lt_of_le_of_lt (haw.trans hy.le) hya) (lt_irrefl _)
      · exact absurd hyw (not_le.2 hy)
    · have : ¬Icc a z ⊆ u := fun h ↦ hz (Or.inr ⟨haz, hzw, h⟩)
      obtain ⟨r, hr, hru⟩ := not_subset.1 this
      rcases lt_or_eq_of_le hr.2 with hrz | rfl
      · exact mem_of_superset (isOpen_Ioi.mem_nhds hrz)
          ((Ioi_subset_Ici_self).trans (hup r hr.1 hru))
      · have hrv : r ∈ v := (hcov ⟨hr.1, hzw⟩).resolve_left hru
        have har : a < r := lt_of_le_of_ne hr.1 fun h ↦ hru (h ▸ ha)
        obtain ⟨c, hcr, hc⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hrv) ⟨a, har⟩
        refine mem_of_superset (isOpen_Ioi.mem_nhds (max_lt hcr har)) fun y hy ↦ ?_
        rcases le_or_gt r y with hry | hyr
        · exact hup r hr.1 hru hry
        · have hy' : max c a < y := hy
          have hyv : y ∈ v := hc ⟨(le_max_left c a).trans_lt hy', hyr.le⟩
          have hyaw : y ∈ Icc a w := ⟨((le_max_right c a).trans_lt hy').le, hyr.le.trans hzw⟩
          have hyu : y ∉ u := fun h ↦ hdisj y hyaw h hyv
          exact hup y hyaw.1 hyu le_rfl
  refine ⟨Dᶜ, ⟨hDopen.isClosed_compl, hEopen⟩, fun y z hyz hy hz ↦ hy (hDlow hyz hz),
    fun h ↦ h (Or.inr ⟨le_rfl, haw, by simpa using ha⟩), hup w haw hwu le_rfl⟩

variable [TotallyDisconnectedSpace X]

/-- In a totally disconnected linearly ordered space, a point `p > a` has a clopen neighbourhood
inside `(a, →)`. -/
theorem exists_isClopen_subset_Ioi {a p : X} (hap : a < p) :
    ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Ioi a := by
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → Icc a p ⊆ u ∪ v → a ∈ u →
      (Icc a p ∩ v).Nonempty → Icc a p ∩ (u ∩ v) = ∅ →
      ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Ioi a := by
    rintro u v hu hv hcov ha ⟨w, hw, hwv⟩ hdisj
    obtain ⟨E, hE, hEup, haE, hwE⟩ := exists_isClopen_isUpperSet hw.1 hu hv
      ((Icc_subset_Icc_right hw.2).trans hcov)
      (fun z hz hzu hzv ↦ (eq_empty_iff_forall_notMem.1 hdisj) z
        ⟨Icc_subset_Icc_right hw.2 hz, hzu, hzv⟩) ha hwv
    refine ⟨E, hE, hEup hw.2 hwE, fun z hz ↦ ?_⟩
    by_contra h
    exact haE (hEup (not_lt.1 h) hz)
  have hnc : ¬IsPreconnected (Icc a p) := fun h ↦ hap.ne
    (isTotallyDisconnected_of_totallyDisconnectedSpace (Icc a p) _ subset_rfl h
      (left_mem_Icc.2 hap.le) (right_mem_Icc.2 hap.le))
  by_contra hno
  apply hnc
  intro u v hu hv hcov hu' hv'
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  rcases hcov (left_mem_Icc.2 hap.le) with ha | ha
  · exact hno (key u v hu hv hcov ha hv' hempty)
  · exact hno (key v u hv hu (by rwa [union_comm]) ha hu' (by rwa [inter_comm v u]))

/-- In a totally disconnected linearly ordered space, a point `p < b` has a clopen neighbourhood
inside `(←, b)`. -/
theorem exists_isClopen_subset_Iio {b p : X} (hpb : p < b) :
    ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Iio b := by
  have : TotallyDisconnectedSpace Xᵒᵈ := ‹TotallyDisconnectedSpace X›
  obtain ⟨C, hC, hpC, hCs⟩ :=
    exists_isClopen_subset_Ioi (X := Xᵒᵈ) (a := toDual b) (p := toDual p) (toDual_lt_toDual.2 hpb)
  exact ⟨toDual ⁻¹' C, hC.preimage continuous_toDual, hpC,
    fun z hz ↦ toDual_lt_toDual.1 (hCs hz)⟩

/-- A totally disconnected linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hB := isTopologicalBasis_of_subbasis (OrderTopology.topology_eq_generate_intervals (α := X))
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun p U hpU hU ↦ ?_
  obtain ⟨_, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hpF, hFU⟩ := hB.exists_subset_of_mem_open hpU hU
  have hC : ∀ s ∈ F, ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ s := by
    intro s hs
    obtain ⟨c, rfl | rfl⟩ := hFsub hs
    · exact exists_isClopen_subset_Ioi (mem_sInter.1 hpF _ hs)
    · exact exists_isClopen_subset_Iio (mem_sInter.1 hpF _ hs)
  choose! C hC using hC
  refine ⟨⋂ s ∈ F, C s, ⟨isClosed_biInter fun s hs ↦ (hC s hs).1.1,
    hFfin.isOpen_biInter fun s hs ↦ (hC s hs).1.2⟩, mem_iInter₂.2 fun s hs ↦ (hC s hs).2.1, ?_⟩
  exact (subset_sInter fun s hs ↦ (biInter_subset_of_mem hs).trans (hC s hs).2.2).trans hFU

end TopologyByExample.OrderTopologyZeroDimensional
