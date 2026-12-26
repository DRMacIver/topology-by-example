/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RelabelledBlocks
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.TinyBundle015
import Mathlib.Topology.LocalAtTarget

/-!
# Compact Hausdorff subspaces and relabelling

The compact Hausdorff test fails for every injective assignment of labels.
As for the original labels, a closed locally compact subspace of the ground
space has finite support and is compact. We separate the argument with the
one-point compactification from the proof of finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- When every closed locally compact part of a noncompact space is compact,
the point at infinity is isolated in each compact Hausdorff test subspace
of its KC one-point compactification. -/
theorem CompactTests.not_kThree_onePoint {X : Type*} [TopologicalSpace X]
    (hkc : KCSpace (OnePoint X)) (hn : ¬ CompactSpace X)
    (h : ∀ s : Set X, IsClosed s → WeaklyLocallyCompactSpace s → IsCompact s) :
    ¬ CompactTests.KThree (OnePoint X) := by
  intro ht
  let i : X → OnePoint X := (↑)
  apply hn
  apply isCompact_univ_iff.mp
  suffices IsClosed (i '' univ) from (OnePoint.isClosed_image_coe.mp this).2
  apply ht.out
  intro K hk h₂
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : LocallyCompactSpace (i ⁻¹' K) :=
    (OnePoint.isOpenEmbedding_coe.restrictPreimage K).locallyCompactSpace
  have hs : IsClosed (i ⁻¹' K) := (hkc.isClosed_of_isCompact _ hk).preimage OnePoint.continuous_coe
  have hc : IsClosed (i '' (i ⁻¹' K)) :=
    OnePoint.isClosed_image_coe.mpr ⟨hs, h _ hs inferInstance⟩
  rw [image_preimage_eq_inter_range] at hc
  simpa only [image_univ, Subtype.preimage_coe_self_inter] using
    hc.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ K))

namespace RelabelledBlocks

open InjectiveMAD (Block support)

variable {f : Labels}

/-- Completed supporting blocks and finitely many other points suffice. -/
theorem compact_closure {s : Set (Space f)} (h : (support s).Finite) : IsCompact (closure s) := by
  let K := ⋃ A ∈ support s, insert (label f A) (block f A)
  have hk : IsCompact K := by
    apply h.isCompact_biUnion
    intro A _
    simpa only [Subtype.range_coe] using (tendsto_block f A).isCompact_insert_range_of_cofinite
  have hf : (s \ K).Finite := by
    by_contra! hi
    obtain ⟨A, ha⟩ := InjectiveMAD.meets_infinite hi
    have hA : A ∈ support s := ha.mono (inter_subset_inter_right _ sdiff_subset)
    exact ha (finite_empty.subset fun _ hx ↦ hx.2.2 (mem_biUnion hA (Or.inr hx.1)))
  have hc := hk.union hf.isCompact
  apply hc.of_isClosed_subset isClosed_closure
  exact closure_minimal (fun _ hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩)
    (KCSpace.isClosed_of_isCompact _ hc)

/-- A compact relative neighbourhood cannot meet infinitely many supporting
labels in its relative interior. -/
theorem compact_of_closed {s : Set (Space f)} (hs : IsClosed s)
    (hl : WeaklyLocallyCompactSpace s) : IsCompact s := by
  suffices h : (support s).Finite by simpa only [hs.closure_eq] using compact_closure h
  by_contra! hi
  have labels : label f '' support s ⊆ s := image_subset_iff.mpr fun A ha ↦ closed_iff.mp hs A ha
  obtain ⟨A, ha⟩ := InjectiveMAD.meets_infinite (hi.image (label_injective f).injOn)
  have hm : label f A ∈ s := closed_iff.mp hs A (ha.mono (inter_subset_inter_right _ labels))
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (⟨label f A, hm⟩ : s)
  obtain ⟨U, hu, ho, hmem⟩ := mem_nhds_iff.mp hn
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  have hf := finite_support (hk.image continuous_subtypeVal)
  apply ha
  refine ((hv A hmem).union (hf.image (label f))).subset ?_
  rintro _ ⟨hx, B, hb, rfl⟩
  by_cases hy : label f B ∈ V
  · right
    refine ⟨B, ?_, rfl⟩
    apply ((show (block f B ∩ s).Infinite from hb).sdiff (hv B hy)).mono
    intro y h
    have hyv : y ∈ V := by_contra fun hn ↦ h.2 ⟨h.1.1, hn⟩
    exact ⟨h.1.1, ⟨⟨y, h.1.2⟩, hu hyv, rfl⟩⟩
  exact Or.inl ⟨hx, hy⟩

/-- The compactification is KC because the ground space is sequential and KC. -/
theorem kc (f : Labels) : KCSpace (OnePoint (Space f)) :=
  kcSpace_onePoint_of_compactlyGeneratedSpace

/-- Compact Hausdorff tests miss the nonclosed ground space. -/
theorem not_kThree (f : Labels) : ¬ CompactTests.KThree (OnePoint (Space f)) := by
  apply CompactTests.not_kThree_onePoint (kc f) _ fun _ ↦ compact_of_closed
  intro h
  have hc := countable_of_compact (isCompact_univ (X := Space f))
  have hs : Function.Surjective (InjectiveMAD.Space.bits : Space f → Set ℕ) :=
    fun s ↦ ⟨⟨s⟩, rfl⟩
  obtain ⟨u, hu⟩ := hc.exists_eq_range ⟨⟨∅⟩, trivial⟩
  exact Function.cantor_surjective _ (hs.comp (range_eq_univ.mp hu.symm))

/-- First cover infinity and then the countable remainder. -/
theorem strategicallyRothberger (f : Labels) : CoverGames.Wins .point .one .history
    (OnePoint (Space f)) := by
  apply CoverGames.strategic_of_cocountable OnePoint.infty
  intro U hu h
  have hc := countable_of_compact ((OnePoint.isOpen_iff_of_mem h).mp hu).2
  apply (hc.image ((↑) : Space f → OnePoint (Space f))).mono
  intro x hx
  cases x with
  | infty => exact (hx h).elim
  | coe y => exact ⟨y, hx, rfl⟩

end RelabelledBlocks

end TopologyByExample
