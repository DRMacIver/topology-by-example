/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerSpace

/-!
# Separating traces of disjoint unions of intervals

Compactness controls the exceptions simultaneously on each interval.
The two families may have arbitrary cardinality, and intervals within
a single family may overlap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology

/-- The open ordinal set determined by a family of intervals. -/
def domain (A : Set (OmegaOne × OmegaOne)) : Set OmegaOne := ⋃ p ∈ A, interval p

variable (C : Chain) {A B : Set (OmegaOne × OmegaOne)}

/-- All traces of the family lie in the indicated set modulo finite errors. -/
def Captures (A : Set (OmegaOne × OmegaOne)) (Z : Set ℕ) : Prop :=
  ∀ p ∈ A, C.label p ⊆* Z

/-- Separation of arbitrary families of intervals with disjoint unions. -/
def Splits : Prop := ∀ A B, Disjoint (domain A) (domain B) →
  ∃ Z, C.Captures A Z ∧ C.Captures B Zᶜ

theorem disjoint_closure (hd : Disjoint (domain A) (domain B)) :
    Disjoint (C.marked.old '' domain A) (closure (C.marked.old '' domain B)) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨x, hx, rfl⟩ hy
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hx
  obtain ⟨_, hh, y, hby, rfl⟩ := mem_closure_iff.mp hy _ (C.block_open p 0)
    ((C.old_mem p 0 x).mpr hxp)
  exact disjoint_left.mp hd (mem_iUnion₂.mpr ⟨p, hp, (C.old_mem p 0 y).mp hh⟩) hby

theorem captures_of_open {U : Set C.Space} (ho : IsOpen U)
    (hu : C.marked.old '' domain A ⊆ U) : C.Captures A (C.marked.added ⁻¹' U) := by
  intro p hp
  have hs : C.marked.old ⁻¹' C.block p 0 ⊆ C.marked.old ⁻¹' U := by
    rw [old_preimage]
    exact fun x hx ↦ hu ⟨x, mem_iUnion₂.mpr ⟨p, hp, hx⟩, rfl⟩
  have he := C.marked.eventual (C.block_compact p 0) ho hs
  rw [← integer_preimage, almostSubset_iff_eventuallyLE, Nat.cofinite_eq_atTop]
  exact he

theorem splits_of_completelyNormal (h : CompletelyNormalSpace C.Space) : C.Splits := by
  intro A B hd
  obtain ⟨U, V, hu, hv, hs, ht, he⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (C.disjoint_closure hd.symm).symm (C.disjoint_closure hd))
  refine ⟨_, C.captures_of_open hu hs, fun p hp ↦
    (C.captures_of_open hv ht p hp).trans_subset ?_⟩
  exact fun n hn h' ↦ disjoint_left.mp he h' hn

/-- One side of an open separation, using just the assigned integers. -/
def side (A : Set (OmegaOne × OmegaOne)) (Z : Set ℕ) :=
  (C.marked.old '' domain A) ∪ (C.marked.added '' Z)

theorem side_open {Z : Set ℕ} (h : C.Captures A Z) : IsOpen (C.side A Z) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ (⟨x, hx, rfl⟩ | ⟨n, hn, rfl⟩)
  · obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hx
    obtain ⟨k, hk⟩ := (h p hp).bddAbove
    refine mem_of_superset ((C.block_open p (k + 1)).mem_nhds
      ((C.old_mem p _ x).mpr hxp)) ?_
    intro y hy
    rcases C.marked.covers y with ⟨w, rfl⟩ | ⟨n, rfl⟩
    · exact Or.inl ⟨w, mem_iUnion₂.mpr ⟨p, hp, (C.old_mem p _ w).mp hy⟩, rfl⟩
    obtain ⟨hn, hk'⟩ := (C.added_mem p _ n).mp hy
    exact Or.inr ⟨n, by_contra fun hh ↦ (Nat.not_succ_le_self k)
      (hk'.trans (hk ⟨hn, hh⟩)), rfl⟩
  exact mem_of_superset ((C.marked.isolated n).mem_nhds rfl)
    (singleton_subset_iff.mpr (Or.inr (mem_image_of_mem _ hn)))

end TopologyByExample.GammaTowers.Chain
