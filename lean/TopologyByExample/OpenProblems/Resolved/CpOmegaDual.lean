/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Countable supports in a space of ultrafilters

Countably many countably supported ultrafilters share a countable support.
The ultrafilters carried by this one set form a compact piece. Continuous
images in a Hausdorff space inherit compact closures of countable subsets.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

/-- The ultrafilters having a countable member. -/
abbrev Q (T : Type) := {p : Ultrafilter T // ∃ S : Set T, S.Countable ∧ S ∈ p}

theorem common {T : Type} (A : Set (Q T)) (hA : A.Countable) :
    ∃ S : Set T, S.Countable ∧ ∀ p ∈ A, S ∈ p.val := by
  choose B hb hp using fun p : Q T ↦ p.property
  exact ⟨⋃ p ∈ A, B p, hA.biUnion fun p _ ↦ hb p,
    fun p h ↦ mem_of_superset (hp p) (subset_biUnion_of_mem h)⟩

theorem compact_piece {T : Type} {S : Set T} (hS : S.Countable) :
    IsCompact {p : Q T | S ∈ p.val} := by
  apply IsEmbedding.subtypeVal.isCompact_iff.mpr
  have he : Subtype.val '' {p : Q T | S ∈ p.val} = {p : Ultrafilter T | S ∈ p} := by
    ext p
    exact ⟨by rintro ⟨q, h, rfl⟩; exact h, fun hp ↦ ⟨⟨p, S, hS, hp⟩, hp, rfl⟩⟩
  rw [he]
  exact (ultrafilter_isClosed_basic S).isCompact

theorem image_bounded {T Y : Type} [TopologicalSpace Y] [T2Space Y]
    (f : Q T → Y) (hf : Continuous f) : QagtPartQ3.IsOmegaBounded (range f) := by
  intro A hA
  let g : Q T → range f := rangeFactorization f
  have hg : Continuous g := hf.subtype_mk _
  have hs : Function.Surjective g := rangeFactorization_surjective
  choose u hu using hs
  obtain ⟨S, hS, ha⟩ := common _ (hA.image u)
  have hc := (compact_piece hS).image hg
  refine hc.of_isClosed_subset isClosed_closure (closure_minimal ?_ hc.isClosed)
  exact fun x hx ↦ ⟨u x, ha _ (mem_image_of_mem _ hx), hu x⟩

theorem compact_of_bounded {Y : Type} [TopologicalSpace Y]
    (h : QagtPartQ3.IsOmegaBounded Y) : CountablyCompactSpace Y := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun x _ ↦ ?_⟩
  obtain ⟨y, _, hy⟩ := (h _ (countable_range x)).isCountablyCompact.seq_clusterPt x
    (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))
  exact ⟨y, mem_univ _, hy⟩

end TopologyByExample.OpenProblems.Resolved.CpConnected
