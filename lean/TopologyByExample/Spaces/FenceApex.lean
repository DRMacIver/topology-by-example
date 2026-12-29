/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.Bases
import Mathlib.Tactic.TypeStar

/-!
# Adjoining an isolated point over a subset

Adjoin a point to a space, requiring its presence in every open set
meeting a specified subset. The least lift of an arbitrary subset
adds the new point exactly when this requirement applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FenceApex

/-- The new point lies over the set `D`. -/
inductive Point (Y : Type*) (D : Set Y)
  | apex
  | old (y : Y)

open Point

variable {Y : Type*} [TopologicalSpace Y] {D : Set Y}

instance : TopologicalSpace (Point Y D) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ y ∈ D, old y ∈ U → apex ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ h g :=
    ⟨h.1.inter g.1, fun y hy h' ↦ ⟨h.2 y hy h'.1, g.2 y hy h'.2⟩⟩
  isOpen_sUnion s h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · intro y hy h'
      obtain ⟨U, hu, hu'⟩ := mem_sUnion.mp h'
      exact mem_sUnion.mpr ⟨U, hu, (h U hu).2 y hy hu'⟩

theorem isOpen_apex : IsOpen ({apex} : Set (Point Y D)) := by
  refine ⟨?_, fun _ _ h ↦ by simp at h⟩
  simp [preimage]

/-- Adjoin the apex just when the set meets the distinguished subset. -/
def liftSet (D U : Set Y) : Set (Point Y D) := {p | match p with
  | apex => (U ∩ D).Nonempty
  | old y => y ∈ U}

omit [TopologicalSpace Y] in
theorem liftSet_mono {U W : Set Y} (h : U ⊆ W) : liftSet D U ⊆ liftSet D W := by
  rintro (_ | y)
  · exact fun h' ↦ h'.mono (inter_subset_inter_left _ h)
  exact fun hy ↦ h hy

theorem isOpen_liftSet {U : Set Y} (ho : IsOpen U) : IsOpen (liftSet D U) :=
  ⟨ho, fun y hy h ↦ ⟨y, h, hy⟩⟩

theorem liftSet_preimage_subset {U : Set (Point Y D)} (ho : IsOpen U) :
    liftSet D (old ⁻¹' U) ⊆ U := by
  rintro (_ | y) h
  · obtain ⟨y, hy, hd⟩ := h
    exact ho.2 y hd hy
  exact h

theorem continuous_old : Continuous (old : Y → Point Y D) :=
  continuous_def.mpr fun _ hu ↦ hu.1

theorem isClosedEmbedding_old : IsClosedEmbedding (old : Y → Point Y D) := by
  refine ⟨⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, fun _ _ h ↦ old.inj h⟩, ?_⟩
  · change IsOpen U ↔ ∃ V : Set (Point Y D), IsOpen V ∧ old ⁻¹' V = U
    refine ⟨fun h ↦ ⟨liftSet D U, isOpen_liftSet h, rfl⟩, ?_⟩
    rintro ⟨V, hv, rfl⟩
    exact hv.1
  · have h : range (old : Y → Point Y D) = {apex}ᶜ := by
      ext x
      cases x <;> simp
    exact h.symm ▸ isOpen_apex.isClosed_compl

theorem isCompact_liftSet {K : Set Y} (h : IsCompact K) : IsCompact (liftSet D K) := by
  by_cases hK : (K ∩ D).Nonempty
  · have he : liftSet D K = insert apex (old '' K) := by
      ext z
      cases z <;> simp [liftSet, hK]
    rw [he]
    exact (h.image continuous_old).insert _
  · have he : liftSet D K = old '' K := by
      ext z
      cases z <;> simp [liftSet, hK]
    rw [he]
    exact h.image continuous_old

theorem liftSet_mem_nhds {U : Set Y} {y : Y} (h : U ∈ 𝓝 y) :
    liftSet D U ∈ 𝓝 (old y) := by
  obtain ⟨V, hV, ho, hy⟩ := mem_nhds_iff.mp h
  exact mem_of_superset ((isOpen_liftSet ho).mem_nhds hy) (liftSet_mono hV)

theorem exists_liftSet_subset {y : Y} {U : Set (Point Y D)} (h : U ∈ 𝓝 (old y)) :
    ∃ V ∈ 𝓝 y, liftSet D V ⊆ U := by
  obtain ⟨W, hw, ho, hy⟩ := mem_nhds_iff.mp h
  exact ⟨old ⁻¹' W, ho.1.mem_nhds hy, (liftSet_preimage_subset ho).trans hw⟩

instance [LocallyCompactSpace Y] : LocallyCompactSpace (Point Y D) where
  local_compact_nhds x U hu := by
    cases x with
    | apex =>
      exact ⟨{apex}, isOpen_apex.mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
        isCompact_singleton⟩
    | old y =>
      obtain ⟨V, hv, hs⟩ := exists_liftSet_subset hu
      obtain ⟨K, hk, hkv, hc⟩ := LocallyCompactSpace.local_compact_nhds y V hv
      exact ⟨_, liftSet_mem_nhds hk, (liftSet_mono hkv).trans hs, isCompact_liftSet hc⟩

instance [FirstCountableTopology Y] : FirstCountableTopology (Point Y D) := by
  constructor
  rintro (_ | y)
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp isOpen_apex]
    infer_instance
  obtain ⟨U, hb, -⟩ := (𝓝 y).exists_antitone_basis
  have h : (𝓝 (old y : Point Y D)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ liftSet D (U n)) := by
    refine ⟨fun {V} ↦ ⟨fun hv ↦ ?_, ?_⟩⟩
    · obtain ⟨W, hw, hs⟩ := exists_liftSet_subset hv
      obtain ⟨n, -, hn⟩ := hb.mem_iff.mp hw
      exact ⟨n, trivial, (liftSet_mono hn).trans hs⟩
    · rintro ⟨n, hn, hs⟩
      exact mem_of_superset (liftSet_mem_nhds (hb.mem_of_mem hn)) hs
  exact h.isCountablyGenerated

instance [SeparableSpace Y] : SeparableSpace (Point Y D) := by
  obtain ⟨s, hs, hd⟩ := exists_countable_dense Y
  refine ⟨⟨insert apex (old '' s), (hs.image old).insert _, ?_⟩⟩
  rintro (_ | y)
  · exact subset_closure (mem_insert _ _)
  exact closure_mono (subset_insert _ _)
    (image_closure_subset_closure_image continuous_old ⟨y, hd y, rfl⟩)

end TopologyByExample.FenceApex
