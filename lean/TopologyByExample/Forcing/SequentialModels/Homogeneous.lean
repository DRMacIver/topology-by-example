/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.SelfTree.Projection
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Souslin trees closed under prefix replacement are homogeneous

Let `S` be a Souslin tree of binary sequences closed under prefix replacement. For a
branch `b` of `S` and a node `s` we replace the first part of all sufficiently long
nodes in `b` by `s`. This gives a branch through `s` in the extension. Hence a property of
the extension given by a formula with parameters in the ground model, which holds in one extension
by a branch of `S`, holds in all of them if it passes to larger extensions of this kind.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

/-- Each sequence in the model which is covered by two nodes of its own level is a node. -/
@[expose] def ClosedUnderMerging (K : Set ZFSet.{u}) [TransitiveModel K] (S : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In K, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ K,
    Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ S

/-- A Souslin tree closed under merging is coherent. -/
theorem ClosedUnderMerging.coherent {K : Set ZFSet.{u}} [TransitiveModel K] {S : ZFSet.{u}}
    (hm : ClosedUnderMerging K S) (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S) : Coherent S :=
  coherent_of_merging hS hT hm

/-- Diamond gives a Souslin tree which is closed under merging. -/
theorem exists_closedUnderMerging {K : Set ZFSet.{u}} [TransitiveModel K] (h : DiamondIn K) :
    ∃ S ∈ K, IsBinarySouslinTreeIn K S ∧ ClosedUnderMerging K S :=
  diamondIn_exists_merging_souslin h

/-- **Closure under merging passes to larger models with the same `ω₁`.** For, a sequence covered
by two nodes differs from each of them at finitely many places. -/
theorem ClosedUnderMerging.mono {K L : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel L]
    {S : ZFSet.{u}} (hm : ClosedUnderMerging K S) (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S)
    (h1 : aleph1In L = aleph1In K) : ClosedUnderMerging L S := by
  intro α hα x hx y hy z _ hxb hyb hzb hz
  rw [h1] at hα
  refine hm α hα x hx y hy z ?_ hxb hyb hzb hz
  have hc := hm.coherent hS hT
  have hxK := trans hS hx
  have hyK := trans hS hy
  have hf : Set.Finite {p | p ∈ z ∧ p ∉ x} :=
    (hc y hy x hx (hyb.dom_eq.trans hxb.dom_eq.symm)).subset fun p ⟨hp, hpx⟩ ↦
      ⟨(ZFSet.mem_union.mp (hz hp)).resolve_left hpx, hpx⟩
  have hf' : Set.Finite {p | p ∈ x ∧ p ∉ z} := by
    refine (hc x hx y hy (hxb.dom_eq.trans hyb.dom_eq.symm)).subset fun p ⟨hp, hpz⟩ ↦
      ⟨hp, fun hpy ↦ hpz ?_⟩
    obtain ⟨ξ, hξ, b, -, rfl⟩ := hxb.cases hp
    obtain ⟨c, hc⟩ := hzb.total hξ
    rcases ZFSet.mem_union.mp (hz hc) with h | h
    · rwa [hxb.uniq hp h]
    · rwa [hyb.uniq hpy h]
  obtain ⟨F, hF, -, hFm⟩ := exists_isFiniteIn_of_finite (M := K) hf fun p hp ↦
    (ZFSet.mem_union.mp (hz hp.1)).elim (trans hxK ·) (trans hyK ·)
  obtain ⟨F', hF', -, hFm'⟩ := exists_isFiniteIn_of_finite (M := K) hf' fun p hp ↦
    trans hxK hp.1
  have : z = (x \ F') ∪ F := by
    ext p
    rw [ZFSet.mem_union, ZFSet.mem_sdiff, hFm, hFm']
    change _ ↔ p ∈ _ ∧ ¬ (p ∈ _ ∧ p ∉ _) ∨ p ∈ _ ∧ p ∉ _
    tauto
  exact this ▸ union_mem (sdiff_mem hxK hF') hF

/-- Closure under merging implies closure under prefix replacement. -/
theorem ClosedUnderMerging.patching {K : Set ZFSet.{u}} [TransitiveModel K] {S : ZFSet.{u}}
    (hm : ClosedUnderMerging K S) (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S) :
    SelfTree.Patching S := by
  intro t ht u hu htu
  obtain ⟨v, hv, he, htv⟩ := hT.2.2.2.2.1 t ht (dom u) (hT.isOrdinal_dom hu) htu
  have hm' := splice_mem (trans hS ht) (trans hS hu) (dom_mem (trans hS ht))
  refine hm (dom u) (hT.isOrdinal_dom hu) v hv u hu _ hm' (he ▸ bin_of_mem hT hv)
    (bin_of_mem hT hu) (SelfTree.patch_bin (bin_of_mem hT ht) (bin_of_mem hT hu) htu) ?_
  exact fun _ h ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp (splice_subset h)).imp_left (htv ·))

variable (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
  (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{u}}

/-- **Homogeneity.** For each generic branch and each node there is a generic branch through the
node whose extension is contained in that of the given branch. -/
theorem exists_branch_of_patching (hm : SelfTree.Patching S)
    (hG : IsGeneric (souslinTreePoset S hS hT) G) {s : ZFSet.{u}} (hs : s ∈ S) :
    ∃ (b : Set ZFSet.{u}) (hb : IsGeneric (souslinTreePoset S hS hT) b), s ∈ b ∧
      (N.extend _ hb).carrier ⊆ (N.extend _ hG).carrier := by
  have hb := isBranch_of_isGeneric hS hT hG
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have hbin {t : ZFSet.{u}} (ht : t ∈ S) : Bin (dom t) t := by
    obtain ⟨α, -, h⟩ := hT.1 t ht
    exact (dom_eq_of_isFunc h).symm ▸ h
  have hdom {t : ZFSet.{u}} (ht : t ∈ S) : dom t ∈ aleph1In N.carrier := hT.isOrdinal_dom ht
  -- The changed node.
  let Q (u v : ZFSet.{u}) := ∀ p ∈ v, p ∈ s ∨ p ∈ u ∧ ¬ ∃ ξ ∈ dom s, ∃ c ∈ zfNat.{u} 2,
    p = ZFSet.pair ξ c
  have h2 : zfNat.{u} 2 ∈ N.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hsN := trans hS hs
  have hchange {u : ZFSet.{u}} (hu : u ∈ S) (hsu : dom s ⊆ dom u) : ∃ z ∈ S, dom z = dom u ∧
      s ⊆ z ∧ Q u z ∧ ∀ v ∈ S, Q u v → v ⊆ z := by
    have hzm (p) : p ∈ SelfTree.patch s u ↔ p ∈ s ∨ p ∈ u ∧
        ¬ ∃ ξ ∈ dom s, ∃ c ∈ zfNat.{u} 2, p = ZFSet.pair ξ c := by
      rw [SelfTree.patch, splice, ZFSet.mem_union, ZFSet.mem_sdiff, mem_restrictBin]
      exact or_congr_right (and_congr_right fun h ↦ not_congr (and_iff_right h))
    exact ⟨_, hm s hs u hu hsu, (SelfTree.patch_bin (hbin hs) (hbin hu) hsu).dom_eq,
      SelfTree.subset_patch _ _, fun p hp ↦ (hzm p).mp hp,
      fun v _ h p hp ↦ (hzm p).mpr (h p hp)⟩
  -- Every node of the branch lies below a long one.
  have hlong {u : ZFSet.{u}} (hu : u ∈ G) : ∃ u' ∈ G, u ⊆ u' ∧ dom s ⊆ dom u' := by
    obtain ⟨w, hw, h⟩ := hb.cofinal _ (hdom hs)
    rcases hb.chain u hu w hw with h' | h'
    · exact ⟨w, hw, h', h⟩
    · exact ⟨u, hu, fun _ h ↦ h, h.trans ((hbin (hb.subset w hw)).dom_subset
        (hbin (hb.subset u hu)) h')⟩
  have hmono {u u' v : ZFSet.{u}} (h : u ⊆ u') (hv : Q u v) : Q u' v :=
    fun p hp ↦ (hv p hp).imp_right fun h' ↦ ⟨h h'.1, h'.2⟩
  let b : Set ZFSet.{u} := {v | v ∈ S ∧ ∃ u ∈ G, Q u v}
  have hbb : IsBranch N.carrier S b := by
    refine ⟨fun v hv ↦ hv.1, ?_, fun v ⟨_, u, hu, h⟩ t ht htv ↦ ⟨ht, u, hu, fun p hp ↦
      h p (htv hp)⟩, fun α hα ↦ ?_⟩
    · rintro v ⟨hv, u, hu, h⟩ v' ⟨hv', u', hu', h'⟩
      obtain ⟨w, hw, huw, huw'⟩ : ∃ w ∈ G, u ⊆ w ∧ u' ⊆ w := by
        rcases hb.chain u hu u' hu' with h | h
        exacts [⟨u', hu', h, fun _ h ↦ h⟩, ⟨u, hu, fun _ h ↦ h, h⟩]
      obtain ⟨w', hw', hww, hd⟩ := hlong hw
      obtain ⟨z, hz, -, -, -, hzQ⟩ := hchange (hb.subset _ hw') hd
      have hle := @souslinTreePoset_le_iff N.carrier _ S hS hT
      exact souslin_compat_comparable hS hT ⟨z, hz,
        hle.mpr ⟨hz, hv, hzQ v hv (hmono (huw.trans hww) h)⟩,
        hle.mpr ⟨hz, hv', hzQ v' hv' (hmono (huw'.trans hww) h')⟩⟩
    · obtain ⟨u, hu, hαu⟩ := hb.cofinal α hα
      obtain ⟨w, hw, huw, hd⟩ := hlong hu
      obtain ⟨z, hz, hzd, -, hzQ, -⟩ := hchange (hb.subset _ hw) hd
      exact ⟨z, ⟨hz, w, hw, hzQ⟩, hzd ▸ hαu.trans ((hbin (hb.subset u hu)).dom_subset
        (hbin (hb.subset w hw)) huw)⟩
  have hbG := hbb.isGeneric hS hT
  refine ⟨b, hbG, ⟨hs, _, hG.one_mem, fun p hp ↦ .inl hp⟩, ?_⟩
  -- The new branch belongs to the extension by the old one.
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier :=
    subset_genericExtension (souslinTreePoset S hS hT) hG.one_mem
  have hg : genericSet (souslinTreePoset S hS hT) G ∈ (N.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hsM := hsub hsN
  have h2M := hsub h2
  have hdM := dom_mem hsM
  let c := ZFSet.sep (fun v ↦ ∃ u ∈ genericSet (souslinTreePoset S hS hT) G, Q u v) S
  have hc : c ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef) (hsub hS)
  have he : genericSet (souslinTreePoset S hS hT) b = c := by
    ext v
    rw [mem_genericSet hbG.subset, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun u ↦ and_congr_left fun _ ↦
      (mem_genericSet hG.subset).symm
  exact genericExtension_subset_of_mem _ hbG.subset (N := (N.extend _ hG).carrier) hsub (he ▸ hc)

/-- Homogeneity for trees closed under merging. -/
theorem ClosedUnderMerging.exists_branch (hm : ClosedUnderMerging N.carrier S)
    (hG : IsGeneric (souslinTreePoset S hS hT) G) {s : ZFSet.{u}} (hs : s ∈ S) :
    ∃ (b : Set ZFSet.{u}) (hb : IsGeneric (souslinTreePoset S hS hT) b), s ∈ b ∧
      (N.extend _ hb).carrier ⊆ (N.extend _ hG).carrier :=
  exists_branch_of_patching N hS hT (hm.patching hS hT) hG hs

end TopologyByExample.Forcing.CoherentTree
