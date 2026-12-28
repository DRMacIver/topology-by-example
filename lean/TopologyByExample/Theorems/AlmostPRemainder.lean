/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Spaces.TinyBundle006
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Compactness.Paracompact

/-!
# Almost P-spaces from Stone–Čech remainders

A compact exhaustion allows a diagonal choice of points escaping to
infinity. Relatively compact neighbourhoods of these points and separation
of Stone–Čech closures provide an open set in the prescribed Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem closure_meets_remainder [CompletelyRegularSpace X]
    {A : Set X} (ha : IsClosed A) (hn : ¬IsCompact A) :
    ∃ p ∈ closure (stoneCechUnit '' A), p ∉ range (stoneCechUnit : X → StoneCech X) := by
  by_contra! h
  apply hn
  rw [isInducing_stoneCechUnit.isCompact_iff]
  have he : closure (stoneCechUnit '' A) = stoneCechUnit '' A := by
    apply Subset.antisymm _ subset_closure
    intro p hp
    obtain ⟨x, rfl⟩ := h p hp
    have hx : x ∈ closure A := by
      rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image]
      exact hp
    exact mem_image_of_mem _ (ha.closure_eq.subset hx)
  rw [← he]
  exact isClosed_closure.isCompact

private theorem closed_escaping [T1Space X] (K : CompactExhaustion X) {x : ℕ → X}
    (hx : ∀ n, x n ∉ K n) : IsClosed (range x) ∧ ¬IsCompact (range x) := by
  have hl : LocallyFinite (fun n ↦ {x n}) := by
    intro y
    obtain ⟨m, hm⟩ := K.exists_mem_nhds y
    refine ⟨K m, hm, (finite_lt_nat m).subset fun n hn ↦ ?_⟩
    obtain ⟨z, hz, hzm⟩ := hn
    obtain rfl := mem_singleton_iff.mp hz
    exact lt_of_not_ge fun le ↦ hx n (K.subset le hzm)
  refine ⟨?_, fun hc ↦ ?_⟩
  · simpa using hl.isClosed_iUnion (fun _ ↦ isClosed_singleton)
  obtain ⟨n, hn⟩ := K.exists_superset_of_isCompact hc
  exact hx n (hn (mem_range_self n))

/-- The Stone–Čech remainder of any locally compact σ-compact Hausdorff space
is an almost P-space. -/
theorem almostP_stoneCechRemainder (X : Type*) [TopologicalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    AlmostPSpace ↥((range (stoneCechUnit : X → StoneCech X))ᶜ) := by
  let e : X → StoneCech X := stoneCechUnit
  let K := CompactExhaustion.choice X
  have hc : Continuous e := continuous_stoneCechUnit
  have hd : DenseRange e := denseRange_stoneCechUnit
  have hk (n : ℕ) : IsClosed (e '' K n) := ((K.isCompact n).image hc).isClosed
  rintro S hg ⟨p, hp⟩
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  have hu (n : ℕ) : ∃ C : Set (StoneCech X), IsClosed C ∧ p.val ∈ interior C ∧
      Subtype.val ⁻¹' C ⊆ U n := by
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho n)
    have h : p.val ∈ V := by
      change p ∈ Subtype.val ⁻¹' V
      rw [he]
      exact mem_iInter.mp hp n
    obtain ⟨C, hn, hC, hs⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds h)
    exact ⟨C, hC, mem_interior_iff_mem_nhds.mpr hn, he ▸ preimage_mono hs⟩
  choose C hC hpC hsC using hu
  let V (n : ℕ) := ⋂ i ∈ Finset.range (n + 1), interior (C i)
  have hv (n : ℕ) : IsOpen (V n) := isOpen_biInter_finset fun _ _ ↦ isOpen_interior
  have hx (n : ℕ) : ∃ x : X, e x ∈ V n ∧ x ∉ K n := by
    obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open ((hv n).inter (hk n).isOpen_compl)
      ⟨p.val, mem_iInter₂.mpr fun i _ ↦ hpC i, fun h ↦ p.property (image_subset_range e _ h)⟩
    exact ⟨x, hx, fun h ↦ hx' (mem_image_of_mem e h)⟩
  choose x hxv hxk using hx
  let m (n : ℕ) := K.find (x n) + 1
  let W (n : ℕ) := interior (K (m n)) ∩ e ⁻¹' V n
  let B := (⋃ n, W n)ᶜ
  have hb : IsClosed B :=
    (isOpen_iUnion fun n ↦ isOpen_interior.inter ((hv n).preimage hc)).isClosed_compl
  have hdis : Disjoint (range x) B := by
    apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ hn
    exact hn (mem_iUnion.mpr ⟨n, K.subset_interior_succ _ (K.mem_find _), hxv n⟩)
  obtain ⟨hA, hnA⟩ := closed_escaping K hxk
  obtain ⟨z, hz, hzr⟩ := closure_meets_remainder hA hnA
  let O := (closure (e '' B))ᶜ
  have hO : IsOpen O := isClosed_closure.isOpen_compl
  have hzO : z ∈ O := disjoint_left.mp (disjoint_stoneCech_hulls hA hb hdis) hz
  refine ⟨⟨z, hzr⟩, interior_maximal ?_ (hO.preimage continuous_subtypeVal) hzO⟩
  intro q hq
  refine mem_iInter.mpr fun n ↦ hsC n ?_
  change q.val ∈ C n
  by_contra hqc
  let L := ⋃ i ∈ Finset.range n, e '' K (m i)
  have hl : IsClosed L := isClosed_biUnion_finset fun i _ ↦ hk (m i)
  have hql : q.val ∉ L := by
    intro h
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
    exact q.property (image_subset_range e _ hi)
  obtain ⟨y, ⟨hyo, hyc⟩, hyl⟩ := hd.exists_mem_open
    ((hO.inter (hC n).isOpen_compl).inter hl.isOpen_compl) ⟨q.val, ⟨hq, hqc⟩, hql⟩
  have hy : y ∉ B := fun h ↦ hyo (subset_closure (mem_image_of_mem e h))
  obtain ⟨i, hyi, hyv⟩ := mem_iUnion.mp (not_not.mp hy)
  rcases lt_or_ge i n with h | h
  · exact hyl (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr h,
      mem_image_of_mem e (interior_subset hyi)⟩)
  exact hyc (interior_subset (mem_iInter₂.mp hyv n (Finset.mem_range.mpr (Nat.lt_succ_of_le h))))

end TopologyByExample
