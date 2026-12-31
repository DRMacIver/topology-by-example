/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetaLindelofPoints
import Mathlib.Tactic.TypeStar

/-!
# Decreasing closed tails of a countable cover of an image closure

A point-countable open refinement has only countably many members meeting
a separable image. These members cover its closure. The parts left uncovered
by successively larger finite subfamilies eventually miss each countably compact
point closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Escape

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

private theorem cover_indices [SecondCountableTopology M] [hm : MetaLindelofSpace X]
    {f : M → X} (hf : Continuous f) (W : X → Set X)
    (ho : ∀ x, IsOpen (W x)) (hw : ∀ x, x ∈ W x) :
    ∃ S : Set X, S.Countable ∧ ∀ x ∈ closure (range f), ∃ i ∈ S, x ∈ W i := by
  have hW : ⋃₀ range W = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hw x⟩
  obtain ⟨V, hv, hc⟩ := hm.refineCover (range W) (forall_mem_range.mpr ho) hW
  obtain ⟨A, ha, hd⟩ := exists_countable_dense M
  let T := {v ∈ V 0 | (v ∩ range f).Nonempty}
  have ht : T.Countable := by
    apply (ha.biUnion fun a _ ↦ hc (f a)).mono
    rintro v ⟨hmv, _, hx, y, rfl⟩
    obtain ⟨a, hav, haa⟩ := hd.inter_open_nonempty _
      (((hv 0).isOpen v hmv).preimage hf) ⟨y, hx⟩
    exact mem_iUnion₂.mpr ⟨a, haa, hmv, hav⟩
  have hr (v : T) : ∃ i, v.val ⊆ W i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines v v.property.1
    exact ⟨i, hi⟩
  choose p hp using hr
  have : Countable T := ht
  refine ⟨range p, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨v, hmv, hxv⟩ := Refinements.member (hv 0).cover x
  let t : T := ⟨v, hmv, mem_closure_iff.mp hx v ((hv 0).isOpen v hmv) hxv⟩
  exact ⟨p t, mem_range_self t, hp t hxv⟩

private theorem misses_closure (hp : ∀ x : X, IsCountablyCompact (closure ({x} : Set X)))
    {D : ℕ → Set X}
    (hm : Antitone D) (hc : ∀ n, IsClosed (D n)) (he : ∀ x, ∃ n, x ∉ D n) (x : X) :
    ∃ n, Disjoint (closure {x}) (D n) := by
  have hcov : closure {x} ⊆ ⋃ n, (D n)ᶜ := fun y _ ↦ mem_iUnion.mpr (he y)
  obtain ⟨t, ht⟩ := isCountablyCompact_iff_countable_open_cover.mp
    (hp x)
    (fun n ↦ (D n)ᶜ) (fun n ↦ (hc n).isOpen_compl) hcov
  refine ⟨t.sup id, Set.disjoint_left.mpr fun y hy hd ↦ ?_⟩
  obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp (ht hy)
  exact hny (hm (Finset.le_sup (f := id) hn) hd)

/-- A neighbourhood assignment covers the closure of the image by finitely many
members outside each of a decreasing sequence of closed sets. Every point closure
eventually misses these sets. -/
theorem tails_of_points [SecondCountableTopology M] [MetaLindelofSpace X]
    (hp : ∀ x : X, IsCountablyCompact (closure ({x} : Set X)))
    {f : M → X} (hf : Continuous f) (W : X → Set X) (ho : ∀ x, IsOpen (W x))
    (hw : ∀ x, x ∈ W x) :
    ∃ D : ℕ → Set X, Antitone D ∧ (∀ n, IsClosed (D n)) ∧ (∀ x, ∃ n, x ∉ D n) ∧
      (∀ x : X, ∃ n, Disjoint (closure {x}) (D n)) ∧
      ∀ n, ∃ s : Finset X, closure (range f) \ D n ⊆ ⋃ x ∈ s, W x := by
  obtain ⟨S, hs, hcov⟩ := cover_indices hf W ho hw
  obtain ⟨e, hi⟩ := hs.to_subtype.exists_injective_nat
  let s (n : ℕ) := Subtype.val '' (e ⁻¹' Iic n)
  have hfin (n : ℕ) : (s n).Finite := ((finite_Iic n).preimage hi.injOn).image _
  have hmon : Monotone s := fun _ _ h ↦ image_mono (preimage_mono (Iic_subset_Iic.mpr h))
  let D (n : ℕ) := closure (range f) \ ⋃ i ∈ s n, W i
  have ha : Antitone D := by
    intro m n h x hx
    exact ⟨hx.1, fun h' ↦ hx.2 (biUnion_mono (hmon h) (fun _ _ ↦ Subset.rfl) h')⟩
  have hc (n : ℕ) : IsClosed (D n) :=
    isClosed_closure.sdiff (isOpen_biUnion fun i _ ↦ ho i)
  have he (x : X) : ∃ n, x ∉ D n := by
    by_cases hx : x ∈ closure (range f)
    · obtain ⟨i, hiS, hxi⟩ := hcov x hx
      let a : S := ⟨i, hiS⟩
      have hi : i ∈ s (e a) := ⟨a, mem_preimage.mpr (mem_Iic.mpr le_rfl), rfl⟩
      exact ⟨e a, fun h ↦ h.2 (mem_iUnion₂.mpr ⟨i, hi, hxi⟩)⟩
    exact ⟨0, fun h ↦ hx h.1⟩
  refine ⟨D, ha, hc, he, misses_closure hp ha hc he, fun n ↦ ⟨(hfin n).toFinset, ?_⟩⟩
  intro x hx
  have hu : x ∈ ⋃ i ∈ s n, W i := by_contra fun h ↦ hx.2 ⟨hx.1, h⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hu
  exact mem_iUnion₂.mpr ⟨i, (hfin n).mem_toFinset.mpr hi, hxi⟩

/-- Countable metacompactness supplies the countably compact point closures. -/
theorem tails [SecondCountableTopology M] [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    {f : M → X} (hf : Continuous f) (W : X → Set X) (ho : ∀ x, IsOpen (W x))
    (hw : ∀ x, x ∈ W x) :
    ∃ D : ℕ → Set X, Antitone D ∧ (∀ n, IsClosed (D n)) ∧ (∀ x, ∃ n, x ∉ D n) ∧
      (∀ x : X, ∃ n, Disjoint (closure {x}) (D n)) ∧
      ∀ n, ∃ s : Finset X, closure (range f) \ D n ⊆ ⋃ x ∈ s, W x :=
  tails_of_points isCountablyCompact_closure_singleton_of_countablyMetacompact hf W ho hw

end TopologyByExample.Escape
