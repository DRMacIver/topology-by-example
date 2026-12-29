/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.DenseSlice

/-!
# Separating compact sets with sparse frontiers

A separation by a set with sparse frontier can be reversed and combined
by finite unions. Compact induction promotes pointwise separations to
a separation of two compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

/-- An open separator whose frontier meets a prescribed set sparsely. -/
def Separator (D K L : Set Pt) : Prop :=
  ∃ U, IsOpen U ∧ K ⊆ U ∧ Disjoint (closure U) L ∧ Dust (D ∩ frontier U)

namespace Separator

theorem empty (D L : Set Pt) : Separator D ∅ L :=
  ⟨∅, isOpen_empty, empty_subset _, by simp, by simpa using Dust.empty⟩

theorem mono (hs : Separator D K L) (ha : S ⊆ K) : Separator D S L := by
  obtain ⟨U, ho, hu, hd, hh⟩ := hs
  exact ⟨U, ho, ha.trans hu, hd, hh⟩

theorem symm (hs : Separator D K L) (hc : IsCompact D) : Separator D L K := by
  obtain ⟨U, ho, hu, hd, hh⟩ := hs
  refine ⟨(closure U)ᶜ, isClosed_closure.isOpen_compl, hd.symm.subset_compl_right, ?_, ?_⟩
  · have h : closure (closure U)ᶜ ⊆ Uᶜ := closure_minimal
      (compl_subset_compl.mpr subset_closure) ho.isClosed_compl
    exact disjoint_left.mpr fun _ hx hy ↦ h hx (hu hy)
  rw [frontier_compl]
  exact hh.subset (hc.inter_right isClosed_frontier)
    (inter_subset_inter_right _ frontier_closure_subset)

theorem union (ha : Separator D S L) (hb : Separator D T L) (hc : IsCompact D) :
    Separator D (S ∪ T) L := by
  obtain ⟨U, ho, hu, hd, hh⟩ := ha
  obtain ⟨V, ho', hu', hd', hh'⟩ := hb
  refine ⟨U ∪ V, ho.union ho', union_subset_union hu hu', ?_, ?_⟩
  · rwa [closure_union, disjoint_union_left, and_iff_right hd]
  apply (hh.union hh').subset (hc.inter_right isClosed_frontier)
  rw [← inter_union_distrib_left]
  exact inter_subset_inter_right _ ((frontier_union_subset ..).trans
    (union_subset_union inter_subset_left inter_subset_right))

theorem compact (hd : IsCompact D) (hk : IsCompact K)
    (he : ∀ x ∈ K, Separator D {x} L) : Separator D K L := by
  refine hk.induction_on (p := fun S ↦ Separator D S L) (empty _ _)
    (fun _ _ ha hs ↦ hs.mono ha) (fun _ _ hs ht ↦ hs.union ht hd) ?_
  intro x hx
  obtain ⟨U, ho, hu, h, hh⟩ := he x hx
  exact ⟨U, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (hu (mem_singleton _))),
    U, ho, Subset.rfl, h, hh⟩

theorem compact_both (hd : IsCompact D) (hk : IsCompact K) (hl : IsCompact L)
    (he : ∀ x ∈ K, ∀ y ∈ L, Separator D {x} {y}) : Separator D K L :=
  compact hd hk fun x hx ↦
    (compact hd hl fun y hy ↦ (he x hx y hy).symm hd).symm hd

end Separator

end TopologyByExample.FixedPointIndex.Cubical
