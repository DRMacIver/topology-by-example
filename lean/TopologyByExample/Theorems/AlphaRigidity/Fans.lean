/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaInjection
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Sequences
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Large converging sets

If sequential limits are unique in a sequential space, a set converging
to a point in the cofinite sense gives a closed copy of the one-point
compactification of a discrete space. This applies to sets of any cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.Alpha.Converges

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- A Gδ set containing the limit misses at most countably many terms. -/
theorem countable_sdiff_of_isGδ (h : Converges x D) {G : Set X} (hg : IsGδ G) (hx : x ∈ G) :
    (D \ G).Countable := by
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  have hc (n) := (h _ ((hu n).mem_nhds (mem_iInter.mp hx n))).countable
  refine (countable_iUnion hc).mono fun z hz ↦ ?_
  by_contra hn
  exact hz.2 (mem_iInter.mpr fun n ↦ by_contra fun hm ↦
    hn (mem_iUnion.mpr ⟨n, hz.1, hm⟩))

/-- Adjoining the limit gives a compact subspace, even without separation. -/
theorem isCompact_insert (h : Converges x D) : IsCompact (insert x D) := by
  have ht : Tendsto (Subtype.val : D → X) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((h U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using
    ht.isCompact_insert_range_of_cofinite

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- The exact topology of a converging set together with its limit, including
closedness in the ambient space. -/
theorem closed_subsets (h : Converges x D) {F : Set X} (hf : F ⊆ insert x D) :
    IsClosed F ↔ F.Finite ∨ x ∈ F := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  constructor
  · intro hc
    refine or_iff_not_imp_right.mpr fun hx ↦ ?_
    refine (h _ (hc.isOpen_compl.mem_nhds hx)).subset fun z hz ↦ ⟨?_, fun hn ↦ hn hz⟩
    exact (hf hz).resolve_left fun he ↦ hx (he ▸ hz)
  rintro (hc | hx)
  · exact hc.isClosed
  refine IsSeqClosed.isClosed fun u y hu ht ↦ ?_
  by_contra hn
  have hl : Tendsto u atTop (𝓝 x) := by
    refine tendsto_def.mpr fun U hU ↦ ?_
    have he : (F \ U).Finite := (h U hU).subset fun z hz ↦
      ⟨(hf hz.1).resolve_left fun e ↦ hz.2 (e.symm ▸ mem_of_mem_nhds hU), hz.2⟩
    have hm := ht.eventually
      (he.isClosed.isOpen_compl.eventually_mem (show y ∈ (F \ U)ᶜ from fun h ↦ hn h.1))
    exact hm.mono fun n he' ↦ by_contra fun hn' ↦ he' ⟨hu n, hn'⟩
  exact hn ((UniqueSequentialLimitsSpace.eq_of_tendsto hl ht) ▸ hx)

/-- The only possible nonisolated point of a converging set is the limit. -/
theorem discrete_sdiff (h : Converges x D) : IsDiscrete (D \ {x}) := by
  refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun F hf ↦ ⟨insert x F, ?_, ?_⟩
  · exact (h.closed_subsets (insert_subset_insert (hf.trans sdiff_subset))).mpr
      (.inr (mem_insert _ _))
  ext y
  constructor
  · intro hy
    exact hy.1.resolve_left hy.2.2
  intro hy
  exact ⟨mem_insert_of_mem _ hy, hf hy⟩

end TopologyByExample.Alpha.Converges

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {Y : Set X}

/-- Test relative pseudocharacter by countable covers. The hypotheses concern
only subsets of the set to be separated from the point. -/
theorem disjoint_gdelta_iff_orthogonal_cover
    (hs : ∀ y ∈ Y, ¬ y ⤳ x) (hf : ∀ A ⊆ Y, x ∈ closure A → x ∈ seqClosure A) :
    (∃ G : Set X, IsGδ G ∧ x ∈ G ∧ Disjoint G Y) ↔
      ∃ C : ℕ → Set X, Y ⊆ ⋃ n, C n ∧
        ∀ n, ∀ A ⊆ Y, A.Countable → Converges x A → (C n ∩ A).Finite := by
  constructor
  · rintro ⟨G, hg, hx, hd⟩
    obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
    refine ⟨fun n ↦ (U n)ᶜ, fun y hy ↦ ?_, fun n A _ _ ha ↦ ?_⟩
    · by_contra hn
      exact disjoint_left.mp hd (mem_iInter.mpr fun n ↦ by_contra fun hm ↦
        hn (mem_iUnion.mpr ⟨n, hm⟩)) hy
    exact (ha _ ((hu n).mem_nhds (mem_iInter.mp hx n))).subset fun _ hz ↦ ⟨hz.2, hz.1⟩
  rintro ⟨C, hc, he⟩
  let G (n : ℕ) := (closure (C n ∩ Y))ᶜ
  refine ⟨⋂ n, G n, isGδ_iff_eq_iInter_nat.mpr
    ⟨G, fun _ ↦ isClosed_closure.isOpen_compl, rfl⟩, mem_iInter.mpr fun n ↦ ?_, ?_⟩
  · intro hn
    obtain ⟨u, hu, ht⟩ := hf _ inter_subset_right hn
    have hA : Converges x (range u) := by
      intro U hU
      have he' : (u ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
        rw [Nat.cofinite_eq_atTop]
        exact ht hU)
      exact (he'.image u).subset (by rintro _ ⟨⟨m, rfl⟩, h⟩; exact ⟨m, h, rfl⟩)
    have hm := range_subset_iff.mpr hu
    have hr : (range u).Finite :=
      (he n _ (hm.trans inter_subset_right) (countable_range u) hA).subset
        (subset_inter (hm.trans inter_subset_left) Subset.rfl)
    have hx : x ∈ closure (range u) := isClosed_closure.mem_of_tendsto ht
      (Eventually.of_forall fun m ↦ subset_closure (mem_range_self m))
    rw [← biUnion_of_singleton (range u), hr.closure_biUnion] at hx
    obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp hx
    exact hs _ (hm hy).2 (specializes_iff_mem_closure.mpr hy')
  refine disjoint_left.mpr fun y hy hy' ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hy')
  exact mem_iInter.mp hy n (subset_closure ⟨hn, hy'⟩)

end TopologyByExample.Alpha
