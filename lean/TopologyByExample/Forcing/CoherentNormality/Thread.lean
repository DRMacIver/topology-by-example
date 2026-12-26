/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomSouslin.Tree
import TopologyByExample.Forcing.TreePoset.Nodes
import TopologyByExample.Forcing.CoherentNormality.Trace
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Uncountable sets of nodes of a coherent Souslin tree in the extension by a branch

Let `K` be the extension by a branch of a coherent Souslin tree `S`. Each uncountable set of nodes
of `S` in `K` has an uncountable subset `T` such that for some generic branch the extension by the
branch is `K`, and each node of the branch is contained in all but countably many members of `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree SouslinPair

/-- An uncountable set has a member outside each countable set. -/
theorem exists_mem_notMem {K : Set ZFSet.{u}} [TransitiveModel K] {T P : ZFSet.{u}} (hT : T ∈ K)
    (hu : ¬ IsCountableIn K T) (hP : P ∈ K) (hc : IsCountableIn K P) : ∃ t ∈ T, t ∉ P := by
  by_contra h
  push Not at h
  exact hu (isCountableIn_of_subset hT hP h hc)

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

/-- Only finitely many places of a node are outside a given branch. -/
private theorem finite_outside (hc : Coherent S) (hb : IsBranch N.carrier S b)
    (hT : IsBinarySouslinTreeIn N.carrier S) {B t : ZFSet.{u}} (hB : ∀ z, z ∈ B ↔ ∃ s ∈ b, z ∈ s)
    (ht : t ∈ S) : Set.Finite {z | z ∈ t ∧ z ∉ B} := by
  obtain ⟨s, hs, hd⟩ := hb.cofinal _ (hT.isOrdinal_dom ht)
  obtain ⟨s', hs', hd', hss⟩ :=
    TreePoset.exists_restrict hT (hb.subset s hs) (hT.isOrdinal_dom ht) hd
  exact (hc t ht s' hs' hd'.symm).subset fun z ⟨hz, hzB⟩ ↦
    ⟨hz, fun h ↦ hzB ((hB z).mpr ⟨s, hs, hss h⟩)⟩

/-- Each uncountable set of nodes in the extension by a branch has an uncountable subset which
converges to a branch with the same extension. -/
theorem exists_thread (hc : Coherent S) (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    {T : ZFSet.{u}} (hTK : T ∈ (N.extend _ hb).carrier) (hTS : T ⊆ S)
    (hu : ¬ IsCountableIn (N.extend _ hb).carrier T) :
    ∃ T₁ ∈ (N.extend _ hb).carrier, T₁ ⊆ T ∧ ¬ IsCountableIn (N.extend _ hb).carrier T₁ ∧
      ∃ b' : Set ZFSet.{u}, ∃ hb' : IsGeneric (b3SouslinTreePoset S hS hT) b',
        (N.extend _ hb').carrier = (N.extend _ hb).carrier ∧
        ∀ u ∈ b', ∃ P ∈ (N.extend _ hb).carrier, IsCountableIn (N.extend _ hb).carrier P ∧
          ∀ t ∈ T₁, ¬ u ⊆ t → t ∈ P := by
  let K := (N.extend _ hb).carrier
  let κ := aleph1In N.carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb
  have hSK : S ∈ K := hNK hS
  have h2 : zfNat.{u} 2 ∈ K := trans omega_mem (zfNat_mem_omega 2)
  have h2c : IsCountableIn K (zfNat.{u} 2) := isCountableIn_of_subset h2 omega_mem
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) isCountableIn_omega
  have hbr := isBranch_of_isGeneric hS hT hb
  let g := genericSet (b3SouslinTreePoset S hS hT) b
  have hg : g ∈ K := genericSet_mem_genericExtension _ hb.toIsFilter
  let B := ZFSet.sUnion g
  have hBK : B ∈ K := sUnion_mem hg
  have hB (z) : z ∈ B ↔ ∃ s ∈ b, z ∈ s := ZFSet.mem_sUnion.trans
    ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, (mem_genericSet hb.subset).mp ht, h⟩,
      fun ⟨t, ht, h⟩ ↦ ⟨t, (mem_genericSet hb.subset).mpr ht, h⟩⟩
  have hBf {ξ c c'} (h : ZFSet.pair ξ c ∈ B) (h' : ZFSet.pair ξ c' ∈ B) : c = c' := by
    obtain ⟨s, hs, h⟩ := (hB _).mp h
    obtain ⟨s', hs', h'⟩ := (hB _).mp h'
    rcases hbr.chain s hs s' hs' with hss | hss
    · exact (TreePoset.tree_isFunction hT (hbr.subset s' hs')).2 _ _ _ (hss h) h'
    · exact (TreePoset.tree_isFunction hT (hbr.subset s hs)).2 _ _ _ h (hss h')
  obtain ⟨T₁, hT₁, hT₁T, hu₁, r, hr, hrC⟩ := exists_common_trace hTK hu hBK fun t ht ↦
    finite_outside hc hbr hT hB (hTS ht)
  let Q (u : ZFSet.{u}) : Prop := ∃ P ∈ K, IsCountableIn K P ∧ ∀ t ∈ T₁, ¬ u ⊆ t → t ∈ P
  have hcK := definable1_isCountableIn (M := K)
  have hQ : Definable1 K Q := by
    unfold Q
    zfdef [hcK]
  let c := ZFSet.sep Q S
  have hcm : c ∈ K := sep_mem_of_definable hQ hSK
  have hcomp {t u u'} (ht : t ∈ S) (hu : u ∈ S) (hu' : u' ∈ S) (h : u ⊆ t) (h' : u' ⊆ t) :
      u ⊆ u' ∨ u' ⊆ u := by
    have ho := isOrdinal_aleph1In (M := N.carrier)
    have hf := TreePoset.tree_isFunction hT ht
    have hd := ho.mem (hT.isOrdinal_dom hu)
    have hd' := ho.mem (hT.isOrdinal_dom hu')
    rcases hd.mem_trichotomous hd' with hlt | heq | hlt
    · exact .inl (TreePoset.subset_of_dom hf h h' (hd'.isTransitive _ hlt))
    · exact .inl (TreePoset.subset_of_dom hf h h' fun _ hx ↦ heq ▸ hx)
    · exact .inr (TreePoset.subset_of_dom hf h' h (hd.isTransitive _ hlt))
  have hbr' : IsBranch N.carrier S {u | u ∈ c} := by
    refine ⟨fun s hs ↦ (ZFSet.mem_sep.mp hs).1, fun s hs s' hs' ↦ ?_, fun s hs t ht hts ↦ ?_,
      fun α hα ↦ ?_⟩
    · obtain ⟨hs, P, hP, hPc, h⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨hs', P', hP', hPc', h'⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨t, ht, htP⟩ := exists_mem_notMem hT₁ hu₁ (union_mem hP hP')
        (isCountableIn_union hP hP' hPc hPc')
      refine hcomp (hTS (hT₁T ht)) hs hs' (by_contra fun hn ↦ htP ?_) (by_contra fun hn ↦ htP ?_)
      · exact ZFSet.mem_union.mpr (.inl (h t ht hn))
      · exact ZFSet.mem_union.mpr (.inr (h' t ht hn))
    · obtain ⟨-, P, hP, hPc, h⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨ht, P, hP, hPc, fun w hw hn ↦ h w hw fun hsw ↦
        hn fun _ hx ↦ hsw (hts hx)⟩
    have hαK := hNK (trans aleph1In_mem hα)
    let C := ZFSet.prod α (zfNat.{u} 2)
    have hC : C ∈ K := prod_mem hαK h2
    let P₁ := ZFSet.sep (fun t ↦ ∃ z ∈ C, ¬ ((z ∈ t ∧ z ∉ B) ↔ z ∈ r)) T₁
    have hP₁ : P₁ ∈ K := sep_mem_of_definable (by zfdef) hT₁
    have hP₁c : IsCountableIn K P₁ := hrC C hC (isCountableIn_prod hαK h2
      (isCountableIn_of_mem_aleph1In (h1.symm ▸ hα)) h2c)
    let P₂ := ZFSet.sep (fun t ↦ dom t ∈ α) S
    have hP₂N : P₂ ∈ N.carrier := by
      have hαN := trans aleph1In_mem hα
      refine sep_mem_of_definable (((PureDelta0.bex 1 (pureDelta0_dom_eq 1 0)).toDefinable1
        (M := N.carrier) [α] (by simp [hαN])).of_iff fun ρ _ ↦ ?_) hS
      exact ⟨fun ⟨_, h, he⟩ ↦ (show dom (ρ 0) = _ from he) ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩
    have hP₂c : IsCountableIn K P₂ :=
      let ⟨f, hf, h⟩ := isCountableIn_treeBelow hS hT hα
      ⟨f, hNK hf, h⟩
    have hP := union_mem hP₁ (hNK hP₂N)
    have hPc := isCountableIn_union hP₁ (hNK hP₂N) hP₁c hP₂c
    have hlong {t} (ht : t ∈ S) (h : t ∉ P₁ ∪ P₂) : α ⊆ dom t := by
      have ho := isOrdinal_aleph1In (M := N.carrier)
      rcases (ho.mem hα).mem_trichotomous (ho.mem (hT.isOrdinal_dom ht)) with hlt | heq | hlt
      · exact (ho.mem (hT.isOrdinal_dom ht)).isTransitive _ hlt
      · exact fun _ hx ↦ heq ▸ hx
      · exact (h (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ht, hlt⟩)))).elim
    have htr {t} (ht : t ∈ T₁) (h : t ∉ P₁ ∪ P₂) {z} (hz : z ∈ C) : z ∈ t ∧ z ∉ B ↔ z ∈ r :=
      by_contra fun hn ↦ h (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨ht, z, hz, hn⟩)))
    obtain ⟨t₀, ht₀, h₀⟩ := exists_mem_notMem hT₁ hu₁ hP hPc
    have ht₀S := hTS (hT₁T ht₀)
    obtain ⟨u, huS, hud, hut⟩ := TreePoset.exists_restrict hT ht₀S hα (hlong ht₀S h₀)
    refine ⟨u, ZFSet.mem_sep.mpr ⟨huS, _, hP, hPc, fun t ht hn ↦ ?_⟩, fun _ hx ↦ hud ▸ hx⟩
    by_contra htP
    refine hn fun z hz ↦ ?_
    obtain ⟨μ, -, hub⟩ := hT.1 u huS
    obtain ⟨ξ, hξ, d, hd, rfl⟩ := ZFSet.mem_prod.mp (hub.1 hz)
    rw [← dom_eq_of_isFunc hub, hud] at hξ
    have htS := hTS (hT₁T ht)
    obtain ⟨d', hd'⟩ := mem_dom.mp (hlong htS htP hξ)
    obtain ⟨ν, -, htb⟩ := hT.1 t htS
    have hd2 := (ZFSet.pair_mem_prod.mp (htb.1 hd')).2
    by_cases hzB : ZFSet.pair ξ d ∈ B
    · by_contra hzt
      have hdB : ZFSet.pair ξ d' ∉ B := fun h ↦ hzt (hBf hzB h ▸ hd')
      have hrz := (htr ht htP (ZFSet.pair_mem_prod.mpr ⟨hξ, hd2⟩)).mp ⟨hd', hdB⟩
      have h₂ := ((htr ht₀ h₀ (ZFSet.pair_mem_prod.mpr ⟨hξ, hd2⟩)).mpr hrz).1
      exact hzt ((TreePoset.tree_isFunction hT ht₀S).2 _ _ _ (hut hz) h₂ ▸ hd')
    · have hzC : ZFSet.pair ξ d ∈ C := ZFSet.pair_mem_prod.mpr ⟨hξ, hd⟩
      exact ((htr ht htP hzC).mpr ((htr ht₀ h₀ hzC).mp ⟨hut hz, hzB⟩)).1
  have hb' := hbr'.isGeneric hS hT
  have hgc : genericSet (b3SouslinTreePoset S hS hT) {t | t ∈ c} = c :=
    ZFSet.ext fun z ↦ mem_genericSet hb'.subset
  refine ⟨T₁, hT₁, hT₁T, hu₁, {t | t ∈ c}, hb', Set.Subset.antisymm ?_ ?_, fun u hu ↦
    (ZFSet.mem_sep.mp hu).2⟩
  · exact genericExtension_subset_of_mem _ hb'.subset hNK (hgc.symm ▸ hcm : _ ∈ K)
  · exact extend_subset_of_branch N hS hT hc hb hb' hcm fun z ↦ Iff.rfl

end TopologyByExample.Forcing.CoherentNormality
