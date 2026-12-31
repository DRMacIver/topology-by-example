/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Projection

/-!
# Designated perfect subsets of the inverse limit

Each entry in the register specifies a perfect subset of the limit. Whether it meets a
basic open set can be tested on any level containing the support and above the rank of the
entry. Conversely every perfect closed subset of the limit contains a designated one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- The set of branches described by the entry `j`. -/
def plate (V : Set ZFSet.{u}) [TransitiveModel V] (H j : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ x ∩ fst j ∈ snd j) (branches V H)

/-- The designated set meets the basic clopen set. -/
def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (H j U : ZFSet.{u}) : Prop :=
  ∃ x ∈ plate V H j, Hits x U

/-- Record every intersection in a single table. -/
def contacts (V : Set ZFSet.{u}) [TransitiveModel V] (H J : ZFSet.{u}) :=
  ZFSet.pairSep (Meets V H) J (basic V (aleph1In V))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J D U x t a b j : ZFSet.{u}}

theorem plate_mem (hH : H ∈ V) (hj : j ∈ V) : plate V H j ∈ V :=
  sep_mem_of_definable (by zfdef) (branches_mem hH)

theorem mem_plate : x ∈ plate V H j ↔ x ∈ branches V H ∧ x ∩ fst j ∈ snd j := ZFSet.mem_sep

theorem definable_meets : Definable3 V (Meets V) := by
  unfold Meets plate branches
  zfdef

theorem contacts_mem (hH : H ∈ V) (hj : J ∈ V) : contacts V H J ∈ V :=
  pairSep_mem (by zfdef [definable_meets]) hj (basic_mem aleph1In_mem)

theorem mem_contacts : ZFSet.pair j U ∈ contacts V H J ↔
    j ∈ J ∧ U ∈ basic V (aleph1In V) ∧ Meets V H j U := pair_mem_pairSep

theorem fibre_sub_plate (hx : x ∈ plate V H j) (ha : fst j ⊆ a) :
    fibre V H a (x ∩ a) ⊆ plate V H j := by
  intro y hy
  obtain ⟨hy, he⟩ := mem_fibre.mp hy
  exact mem_plate.mpr ⟨hy, (cut_eq he ha).trans (cut_cut ha) ▸ (mem_plate.mp hx).2⟩

theorem plate_at (hx : x ∈ plate V H j) (ha : a ∈ aleph1In V) (hs : fst j ⊆ a) :
    x ∩ a ∈ lift H a j := by
  obtain ⟨hx, hh⟩ := mem_plate.mp hx
  exact mem_lift.mpr ⟨branch_at hx ha, (cut_cut (x := x) hs).symm ▸ hh⟩

theorem fibre_into_plate (ht : t ∈ lift H a j) (hs : fst j ⊆ a) :
    fibre V H a t ⊆ plate V H j := by
  intro x hx
  obtain ⟨hx, he⟩ := mem_fibre.mp hx
  exact mem_plate.mpr ⟨hx, cut_eq he hs ▸ (mem_lift.mp ht).2⟩

namespace System

variable (h : System V H J)
include h

theorem rank_mem (hj : j ∈ J) : fst j ∈ aleph1In V := (h.plate j hj).2.1

theorem meets_iff (ha : a ∈ aleph1In V) (hs : fst j ⊆ a) (hu : U ∈ basic V a) :
    Meets V H j U ↔ ∃ x ∈ lift H a j, Hits x U := by
  have ht := basic_support (trans aleph1In_mem ha) hu
  constructor
  · rintro ⟨x, hx, hh⟩
    exact ⟨_, plate_at hx ha hs, (inter_hits ht).mpr hh⟩
  rintro ⟨x, hx, hh⟩
  obtain ⟨y, hy⟩ := h.branch ha (mem_lift.mp hx).1
  exact ⟨y, fibre_into_plate hx hs hy, (inter_hits ht).mp ((mem_fibre.mp hy).2 ▸ hh)⟩

theorem perfect_plate (hj : j ∈ J) : Perfect V (aleph1In V) (SplittingLimit.plate V H j) := by
  obtain ⟨_, ha, hs, hc, ⟨t, ht⟩, _⟩ := h.plate j hj
  obtain ⟨x, hx⟩ := h.branch ha (hs ht)
  obtain ⟨hx, he⟩ := mem_fibre.mp hx
  refine ⟨⟨fun _ hy ↦ (mem_branches.mp (mem_plate.mp hy).1).1, ?_⟩,
    ⟨x, mem_plate.mpr ⟨hx, he ▸ ht⟩⟩, ?_⟩
  · intro y hy hh
    have hyb := h.closed_branches.2 _ hy fun U hU hu ↦ by
      obtain ⟨z, hz, hz'⟩ := hh U hU hu
      exact ⟨z, (mem_plate.mp hz).1, hz'⟩
    refine mem_plate.mpr ⟨hyb, hc.of_projected (trans aleph1In_mem ha) aleph1In_mem
      (isOrdinal_aleph1In.isTransitive _ ha) (trans (powersetIn_mem aleph1In_mem) hy) ?_⟩
    intro U hU hu
    obtain ⟨z, hz, hz'⟩ := hh U hU hu
    exact ⟨z, hz', (mem_plate.mp hz).2⟩
  intro y hy U hU hu
  have hyb := (mem_plate.mp hy).1
  obtain ⟨z, hz, hn, hz'⟩ := (h.perfect_fibre ha (branch_at hyb ha)).2.2 _
    (mem_fibre.mpr ⟨hyb, rfl⟩) U hU hu
  exact ⟨z, fibre_sub_plate hy (fun _ h ↦ h) hz, hn, hz'⟩

/-- Every perfect closed set of branches contains the set specified by some entry. -/
theorem exists_plate (hd : D ∈ V) (hs : D ⊆ branches V H) (hp : Perfect V (aleph1In V) D) :
    ∃ j ∈ J, SplittingLimit.plate V H j ⊆ D := by
  obtain ⟨a, ha, hp'⟩ := hp.exists_project hd
  have haV := trans aleph1In_mem ha
  have hm : project V a D ⊆ apply H a := by
    intro t ht
    obtain ⟨x, hx, rfl⟩ := (mem_project haV hd).mp ht
    exact branch_at (hs hx) ha
  obtain ⟨j, hj, haj, hreg⟩ := h.register a ha _ (project_mem haV hd) hm hp'
  refine ⟨j, hj, fun x hx ↦ hp.1.2 _ (mem_branches.mp (mem_plate.mp hx).1).1 ?_⟩
  intro U hU hu
  obtain ⟨b, hb, hjb, hub⟩ := exists_basic_level hU (h.rank_mem hj)
  obtain ⟨t, ht, he⟩ := hreg b hb hjb U hub ((h.meets_iff hb hjb hub).mp ⟨x, hx, hu⟩)
  obtain ⟨y, hy, hey⟩ := (mem_project haV hd).mp ht
  exact ⟨y, hy, (inter_hits (basic_support (trans aleph1In_mem hb) hub)).mp
    (he _ (branch_at (hs hy) hb) ((cut_cut fun _ h ↦ hjb (haj h)).trans hey))⟩

theorem plate_in_fibre (ha : a ∈ aleph1In V) (ht : t ∈ apply H a) :
    ∃ j ∈ J, SplittingLimit.plate V H j ⊆ fibre V H a t :=
  h.exists_plate (fibre_mem h.mem (trans aleph1In_mem ha) (trans (h.level ha) ht))
    ZFSet.sep_subset (h.perfect_fibre ha ht)

theorem plate_in_slice (hj : j ∈ J) (hU : U ∈ basic V (aleph1In V)) (hu : Meets V H j U) :
    ∃ i ∈ J, SplittingLimit.plate V H i ⊆ slice (SplittingLimit.plate V H j) U :=
  h.exists_plate (slice_mem (plate_mem h.mem (trans h.reg hj))
    (trans (basic_mem aleph1In_mem) hU))
    (fun _ hx ↦ (mem_plate.mp (mem_slice.mp hx).1).1)
      ((h.perfect_plate hj).slice aleph1In_mem hU hu)

end System

end TopologyByExample.Forcing.SplittingLimit
