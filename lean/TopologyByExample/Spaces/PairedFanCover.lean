/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFan

/-!
# Covers and dimension of the paired fan

The least neighbourhoods of the hub and endpoints cover the fan with
multiplicity at most two. On each of its two levels every open subspace
is also closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.PairedFan

open Space

private def centre : Option ℝ → Space
  | none => hub false
  | some x => endpoint x

private def index : Space → Option ℝ
  | hub _ => none
  | endpoint x | tip x _ _ => some x

private theorem covers (z : Space) : z ∈ near (centre (index z)) := by
  cases z <;> simp [centre, index]

private theorem hits {z : Space} {i : Option ℝ} (h : z ∈ near (centre i)) :
    i ∈ ({none, index z} : Set (Option ℝ)) := by
  cases i with
  | none => exact Or.inl rfl
  | some x =>
    right
    cases z <;> simp_all [index, centre]

/-- The least neighbourhoods of the hub and endpoints give a point-finite
open refinement of every open cover. -/
theorem metacompact : MetacompactSpace Space := by
  constructor
  intro U ho hc
  let V (i : Option ℝ) := near (centre i)
  refine ⟨range V, forall_mem_range.mpr (fun _ ↦ near_open _), ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun z ↦ mem_sUnion.mpr ⟨_, mem_range_self _, covers z⟩
  · intro z
    have h : ({none, index z} : Set (Option ℝ)).Finite := by simp
    apply ((h.image V).preimage Subtype.val_injective.injOn).subset
    rintro ⟨_, i, rfl⟩ hz
    exact ⟨i, hits hz, rfl⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (show centre i ∈ ⋃₀ U by rw [hc]; trivial)
    exact ⟨v, hv, near_sub (ho _ hv) hm⟩

/-- Assigning each least neighbourhood to one covering index gives
an open shrinking of multiplicity at most two. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  constructor
  intro m U ho hc
  choose f hf using fun i ↦ mem_iUnion.mp (show centre i ∈ ⋃ j, U j by rw [hc]; trivial)
  refine ⟨fun j ↦ ⋃ i, ⋃ (_ : f i = j), near (centre i), ?_, ?_, ?_, ?_⟩
  · exact fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ near_open _
  · exact fun j ↦ iUnion₂_subset fun i hi ↦ hi ▸ near_sub (ho _) (hf i)
  · exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr
      ⟨f (index z), mem_iUnion₂.mpr ⟨index z, rfl, covers z⟩⟩
  · intro z
    have h : ({none, index z} : Set (Option ℝ)).ncard ≤ 1 + 1 := by
      simpa only [ncard_singleton] using ncard_insert_le none {index z}
    refine (ncard_le_ncard (t := f '' {none, index z}) ?_).trans
      ((ncard_image_le (by simp)).trans h)
    intro j hj
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp hj
    exact ⟨i, hits hz, hi⟩

private def level : Space → ℕ
  | hub _ | endpoint _ => 0
  | tip _ _ _ => 1

private theorem reverse {x y : Space} (hl : level x = level y) (hx : x ∈ near y) :
    y ∈ near x := by
  cases x <;> cases y <;> simp_all [level]

/-- Each of the two levels is a sum of indiscrete spaces, so its opens are clopen. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  let A (n : ℕ) := {z | level z = n}
  refine ⟨A, eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨level z, rfl⟩, fun n ↦ ?_⟩
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hx hw ↦ ?_
  refine ⟨W, ⟨isOpen_compl_iff.mp ?_, hw⟩, hx, subset_rfl⟩
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hw
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
    ⟨Subtype.val ⁻¹' near y.val, ?_, (near_open _).preimage continuous_subtypeVal, mem_near _⟩
  intro z hz hz'
  have he : level z.val = level y.val :=
    (show level z.val = n from z.property).trans (Eq.symm y.property)
  exact hy (near_sub hu hz' (reverse he hz))

end TopologyByExample.PairedFan
