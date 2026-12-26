/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterPSpace
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Theorems.GenericPoints

/-!
# A locally supercompact P-space without a compact witness of countable character

The initial segment of the lexicographic integer power ending at the
zero sequence carries the topology of strict upper rays. Countably
many cuts below any point leave a gap. No nonempty open set is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.UpperLexSegment

/-- The ordinary lexicographic order used to define the rays. -/
abbrev L := LexicographicIntegerOmegaOne

/-- The zero sequence. -/
def endpoint : L := toLex (fun _ ↦ 0)

/-- The initial segment with its own topology. -/
structure Space where
  /-- The sequence in the ambient order. -/
  val : L
  /-- Only sequences at or below the endpoint are used. -/
  le : val ≤ endpoint

/-- The maximum point belongs to all nonempty opens. -/
def last : Space := ⟨endpoint, le_rfl⟩

/-- A basic strict upper ray. -/
def ray (a : L) : Set Space := {x | a < x.val}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ a, a < x.val ∧ ray a ⊆ U
  isOpen_univ := fun x _ ↦ by
    obtain ⟨a, ha⟩ := exists_lt x.val
    exact ⟨a, ha, subset_univ _⟩
  isOpen_inter _ _ hU hV x hx := by
    obtain ⟨a, ha, hu⟩ := hU _ hx.1
    obtain ⟨b, hb, hv⟩ := hV _ hx.2
    exact ⟨max a b, max_lt ha hb, fun y hy ↦
      ⟨hu ((le_max_left a b).trans_lt (show max a b < y.val from hy)),
        hv ((le_max_right a b).trans_lt (show max a b < y.val from hy))⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, hs⟩ := h _ hu _ hm
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

/-- Rays are open in the upper topology. -/
theorem open_ray (a : L) : IsOpen (ray a) := fun _ hx ↦ ⟨a, hx, Subset.rfl⟩

/-- Countably many cuts strictly below a point can be raised simultaneously. -/
theorem gap (x : Space) (a : ℕ → L) (h : ∀ n, a n < x.val) :
    ∃ y : Space, y.val < x.val ∧ ∀ n, a n < y.val := by
  have ho : IsOpen (⋂ n, Ioi (a n)) :=
    LexicographicIntegerOmegaOne.isOpen_iInter _ (fun _ ↦ isOpen_Ioi)
  obtain ⟨i, -, hi⟩ := (LexicographicIntegerOmegaOne.nhds_basis x.val).mem_iff.mp
    (ho.mem_nhds (mem_iInter.mpr h))
  let y := LexicographicIntegerOmegaOne.change x.val i (x.val i - 1)
  have hy : y < x.val := LexicographicIntegerOmegaOne.change_lt _ _ (by omega)
  have hm : y ∈ LexicographicIntegerOmegaOne.cylinder x.val i := by
    intro j hj
    simp [y, LexicographicIntegerOmegaOne.change, Function.update_of_ne hj.ne]
  exact ⟨⟨y, hy.le.trans x.le⟩, hy, mem_iInter.mp (hi hm)⟩

/-- Every countable intersection of open sets is open. -/
theorem pSpace : PSpace Space where
  isOpen_of_isGδ _ hg := by
    obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
    intro x hx
    choose a ha hs using fun n ↦ hu n x (mem_iInter.mp hx n)
    obtain ⟨y, hy, ht⟩ := gap x a ha
    exact ⟨y.val, hy, fun z hz ↦ mem_iInter.mpr fun n ↦
      hs n ((ht n).trans (show y.val < z.val from hz))⟩

/-- Every point lies above a smaller point of the same open set. -/
theorem lower {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ y ∈ U, y.val < x.val := by
  obtain ⟨a, ha, hs⟩ := hu x hx
  obtain ⟨y, hy, ht⟩ := gap x (fun _ ↦ a) (fun _ ↦ ha)
  exact ⟨y, hs (ht 0), hy⟩

instance : Nontrivial Space := by
  obtain ⟨y, -, hy⟩ := lower isOpen_univ (mem_univ last)
  exact ⟨y, last, fun h ↦ hy.ne (congrArg Space.val h)⟩

/-- A ray separates any two distinct sequences. -/
theorem t0 : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  rcases lt_trichotomy x y with hl | rfl | hg
  · exact (lt_irrefl x ((h.mem_open_iff (open_ray x)).mpr hl)).elim
  · rfl
  exact (lt_irrefl y ((h.mem_open_iff (open_ray y)).mp hg)).elim

/-- The endpoint is generic. -/
theorem generic : HasGenericPoint Space := by
  refine HasGenericPoint.iff_dense.mpr ⟨last, dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨a, ha, hs⟩ := hu x hx
  exact ⟨last, hs (ha.trans_le x.le), rfl⟩

/-- A small principal upper set contains a ray about the given point. -/
theorem cSpace : CSpace Space := by
  refine ⟨fun _ hu x hx ↦ ?_⟩
  obtain ⟨y, hy, hl⟩ := lower hu hx
  refine ⟨y, hy, mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset ((open_ray y.val).mem_nhds hl) ?_)⟩
  rintro z hz V ⟨hv, hs⟩
  obtain ⟨a, ha, ht⟩ := hv y (hs rfl)
  exact ht (ha.trans (show y.val < z.val from hz))

/-- The extension by rays has no nonempty compact open subset. -/
theorem not_compact_open {U : Set Space} (hn : U.Nonempty) (ho : IsOpen U) :
    ¬ IsCompact U := by
  intro hk
  let F (y : U) := ray y.val.val
  have : Nonempty U := hn.coe_sort
  have hc : U ⊆ ⋃ y, F y := by
    intro x hx
    obtain ⟨y, hy, hl⟩ := lower ho hx
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hl⟩
  have hd : Directed (· ⊆ ·) F := by
    intro y z
    rcases le_total y.val.val z.val.val with h | h
    · exact ⟨y, Subset.rfl, fun w hz ↦ h.trans_lt (show z.val.val < w.val from hz)⟩
    exact ⟨z, fun w hy ↦ h.trans_lt (show y.val.val < w.val from hy), Subset.rfl⟩
  obtain ⟨y, hy⟩ := hk.elim_directed_cover F (fun _ ↦ open_ray _) hc hd
  exact lt_irrefl y.val.val (hy y.property)

/-- No nonempty compact subset has countable character. -/
theorem no_witness : ¬ HasCompactSetOfCountableCharacter Space := by
  have := pSpace
  intro h
  obtain ⟨_, hn, hk, ho⟩ := HasCompactSetOfCountableCharacter.iff_compact_open.mp h
  exact not_compact_open hn ho hk

end TopologyByExample.UpperLexSegment
