/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Merging
import all TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Changing the initial segment of a generic branch

A merging Souslin tree allows a change of generic filter through any given node,
leaving the extension fixed. This is the branch operation used in the model of
Larson and Todorčević.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

variable {K : Set ZFSet.{u}} [TransitiveModel K] {S v y B : ZFSet.{u}}
  {b : Set ZFSet.{u}}

/-- The union of a branch as a binary sequence of length the ground model's first
uncountable ordinal. -/
theorem IsBranch.union_bin (hb : IsBranch K S b) (hT : IsBinarySouslinTreeIn K S)
    (hB : ∀ z, z ∈ B ↔ ∃ t ∈ b, z ∈ t) : Bin (aleph1In K) B := by
  refine Bin.mk (fun z hz ↦ ?_) (fun ξ hξ ↦ ?_) fun ξ a c ha hc ↦ ?_
  · obtain ⟨t, ht, hz⟩ := (hB _).mp hz
    have hs := hb.subset t ht
    obtain ⟨ξ, hξ, a, ha, rfl⟩ := (bin_of_mem hT hs).cases hz
    exact ⟨ξ, isOrdinal_aleph1In.isTransitive.mem_trans hξ (hT.isOrdinal_dom hs), a, ha, rfl⟩
  · obtain ⟨t, ht, hd⟩ := hb.cofinal _ (isLimitOrdinal_aleph1In.2.2 ξ hξ)
    obtain ⟨a, ha⟩ := mem_dom.mp (hd (ZFSet.mem_insert ξ ξ))
    exact ⟨a, (hB _).mpr ⟨t, ht, ha⟩⟩
  obtain ⟨s, hs, ha⟩ := (hB _).mp ha
  obtain ⟨t, ht, hc⟩ := (hB _).mp hc
  rcases hb.chain s hs t ht with h | h
  · exact (bin_of_mem hT (hb.subset t ht)).uniq (h ha) hc
  exact (bin_of_mem hT (hb.subset s hs)).uniq ha (h hc)

/-- Replace the first part of a binary sequence by the node `v`. -/
@[expose] def replacePrefix (v y : ZFSet.{u}) : ZFSet.{u} :=
  v ∪ (y \ restrictBin y (dom v))

/-- Replacing a prefix in a merging tree gives another node. -/
theorem Merging.replacePrefix_mem (hm : Merging S) (hT : IsBinarySouslinTreeIn K S)
    (hv : v ∈ S) (hy : y ∈ S) (hle : dom v ⊆ dom y) : replacePrefix v y ∈ S := by
  obtain ⟨x, hx, he, hsub⟩ := hT.2.2.2.2.1 v hv _ (hT.isOrdinal_dom hy) hle
  have bx : Bin (dom y) x := he ▸ bin_of_mem hT hx
  have by' := bin_of_mem hT hy
  refine hm hx hy bx by' (splice_bin (bin_of_mem hT hv) by' hle) fun p hp ↦ ?_
  exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp (splice_subset hp)).imp_left (fun h ↦ hsub h))

/-- Every branch can be changed to pass through a specified node by replacing its prefix. -/
theorem IsBranch.withPrefix (hb : IsBranch K S b) (hT : IsBinarySouslinTreeIn K S)
    (hm : Merging S) (hv : v ∈ S) (hB : ∀ z, z ∈ B ↔ ∃ t ∈ b, z ∈ t) :
    IsBranch K S {s | s ∈ S ∧ s ⊆ replacePrefix v B} := by
  have ho := isOrdinal_aleph1In (M := K)
  have hω := ho.subset_of_mem (hT.isOrdinal_dom hv)
  have hbin : Bin (aleph1In K) (replacePrefix v B) :=
    splice_bin (bin_of_mem hT hv) (hb.union_bin hT hB) hω
  have sub {s t} (hs : s ∈ S ∧ s ⊆ replacePrefix v B) (ht : t ∈ S ∧ t ⊆ replacePrefix v B)
      (h : dom s ⊆ dom t) : s ⊆ t := by
    intro p hp
    obtain ⟨ξ, hξ, a, -, rfl⟩ := (bin_of_mem hT hs.1).cases hp
    exact (bin_of_mem hT ht.1).mem_of_subset hbin ht.2 (h hξ) (hs.2 hp)
  refine ⟨fun _ h ↦ h.1, fun s hs t ht ↦ ?_,
    fun _ hs _ ht h ↦ ⟨ht, fun _ hz ↦ hs.2 (h hz)⟩, fun α hα ↦ ?_⟩
  · by_cases h : dom s ⊆ dom t
    · exact .inl (sub hs ht h)
    have ht' := ho.mem (hT.isOrdinal_dom ht.1)
    have hs' := ho.mem (hT.isOrdinal_dom hs.1)
    exact .inr (sub ht hs (hs'.subset_of_mem ((hs'.not_subset_iff_mem ht').mp h)))
  obtain ⟨t, ht, hd⟩ := hb.cofinal _ (union_mem_of_isOrdinal ho hα (hT.isOrdinal_dom hv))
  have hvt : dom v ⊆ dom t := fun _ h ↦ hd (ZFSet.mem_union.mpr (.inr h))
  have hts := hb.subset t ht
  have he : dom (replacePrefix v t) = dom t :=
    (splice_bin (bin_of_mem hT hv) (bin_of_mem hT hts) hvt).dom_eq
  refine ⟨replacePrefix v t, ⟨hm.replacePrefix_mem hT hv hts hvt, ?_⟩,
    he.symm ▸ (show α ⊆ dom t from fun _ h ↦ hd (ZFSet.mem_union.mpr (.inl h)))⟩
  intro p hp
  rcases ZFSet.mem_union.mp hp with hp | hp
  · exact ZFSet.mem_union.mpr (.inl hp)
  obtain ⟨hpt, hp'⟩ := ZFSet.mem_sdiff.mp hp
  exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨(hB p).mpr ⟨t, ht, hpt⟩,
    fun h ↦ hp' (ZFSet.mem_sep.mpr ⟨hpt, (ZFSet.mem_sep.mp h).2⟩)⟩))

/-- A cofinal branch belonging to a coherent tree extension generates that very extension. -/
theorem extension_eq_of_branch (N : CTM.{u}) (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hc : Coherent S)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {a : Set ZFSet.{u}} {c : ZFSet.{u}}
    (ha : IsBranch N.carrier S a) (hmem : c ∈ (N.extend _ hb).carrier)
    (he : ∀ z, z ∈ c ↔ z ∈ a) :
    (N.extend _ (ha.isGeneric hS hT)).carrier = (N.extend _ hb).carrier := by
  have hg := ha.isGeneric hS hT
  have hc' : genericSet _ a = c :=
    ZFSet.ext fun z ↦ (mem_genericSet hg.subset).trans (he z).symm
  exact Set.Subset.antisymm
    (genericExtension_subset_of_mem _ hg.subset (subset_genericExtension _ hb.one_mem)
      (hc'.symm ▸ hmem))
    (extend_subset_of_branch N hS hT hc hb hg hmem he)

/-- In the same extension by a merging tree, any prescribed node lies on a generic
branch generating that extension. -/
theorem exists_generic_same_extension (N : CTM.{u}) (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hm : Merging S)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) (hv : v ∈ S) :
    ∃ a, ∃ ha : IsGeneric (b3SouslinTreePoset S hS hT) a, v ∈ a ∧
      (N.extend _ ha).carrier = (N.extend _ hb).carrier := by
  let W := (N.extend _ hb).carrier
  have hs : N.carrier ⊆ W := subset_genericExtension _ hb.one_mem
  let B := ZFSet.sUnion (genericSet (b3SouslinTreePoset S hS hT) b)
  have hB : B ∈ W := sUnion_mem (genericSet_mem_genericExtension _ hb.toIsFilter)
  have hBm (p) : p ∈ B ↔ ∃ t ∈ b, p ∈ t := by
    simp only [B, ZFSet.mem_sUnion, mem_genericSet hb.subset]
  have h := (isBranch_of_isGeneric hS hT hb).withPrefix hT hm hv hBm
  have hvW := hs (trans hS hv)
  have hp : replacePrefix v B ∈ W := splice_mem hvW hB (dom_mem hvW)
  let c := ZFSet.sep (fun x ↦ x ⊆ replacePrefix v B) S
  have hc : c ∈ W := sep_mem_of_definable
    (((PureDelta0.subset 0 1).toDefinable1 (M := W) [replacePrefix v B] (by simp [hp])).of_iff
      fun _ _ ↦ Iff.rfl) (hs hS)
  exact ⟨_, h.isGeneric hS hT, ⟨hv, fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
    extension_eq_of_branch N hS hT (hm.coherent hS hT) hb h hc (fun _ ↦ ZFSet.mem_sep)⟩

end TopologyByExample.Forcing.CoherentTree
