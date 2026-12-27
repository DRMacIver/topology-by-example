/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Across
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Decisions
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Models

/-!
# The partition principle holds after binary Souslin forcing

At a cut closed under the reading levels, flipping the partition bit keeps the
current table, all earlier bits and all earlier labels. The new label therefore
works against all earlier indices on the original side. This proves the
combinatorial version of the Larson–Tall splitting argument.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreeSplit

open TransitiveModel CoherentTree

private theorem table_subset {a x : ZFSet.{u}} (hx : Table ZFSet.omega a x) :
    x ⊆ ZFSet.prod a (ZFSet.prod ZFSet.omega ZFSet.omega) := by
  intro z hz
  obtain ⟨b, hb, n, hn, m, hm, rfl⟩ := hx z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩⟩

variable (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
  (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

include hG in
private theorem table_ground {a x : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier)
    (hx : x ∈ (N.extend _ hG).carrier) (h : Table ZFSet.omega a x) :
    x ∈ powersetIn N.carrier
      (ZFSet.prod (aleph1In N.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) := by
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hp := prod_mem hw hw
  have hq := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  have han := trans (aleph1In_mem (M := N.carrier)) ha
  refine (mem_powersetIn (prod_mem aleph1In_mem hp)).mpr
    ⟨souslinTree_subset_mem N hS hT hG hx (prod_mem han hp)
      (isCountableIn_prod han hp (isCountableIn_of_mem_aleph1In ha) hq)
      (table_subset h), fun z hz ↦ ?_⟩
  obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp (table_subset h hz)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ ha hb, ht⟩

include hG in
/-- Every binary Souslin extension satisfies the partition principle. -/
theorem splitIn_extension : SplitIn (N.extend _ hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let κ := aleph1In N.carrier
  let W := (N.extend P hG).carrier
  have hs : N.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hbr := isBranch_of_isGeneric hS hT hG
  unfold SplitIn
  rw [ccc_aleph1In_eq N P (b3SouslinTreePoset_hasCCC S hS hT) hG]
  rintro _ ⟨R, hR, hnR, rfl⟩ hfun
  obtain ⟨f, hf, hff, hread⟩ := exists_reading_levels N hS hT hR hnR
    (powersetIn_mem (prod_mem hκ (prod_mem hw hw)))
  obtain ⟨_, ⟨A, hA, hnA, rfl⟩, hsub, hpart⟩ := exists_partition (hs hκ) (hs hf) hff
    (show genericSet P G ∈ W from genericSet_mem_genericExtension _ hG.toIsFilter)
  refine ⟨_, ⟨A, hA, hnA, rfl⟩, hsub, ?_⟩
  rintro _ ⟨h, hh, hnh, rfl⟩ hhh hx
  obtain ⟨p, hp, hforce⟩ := force_across N P hG hκ hf hR hnR hA hnA hh hnh hpart hhh hx
  obtain ⟨g, hg, hgg, hlabel⟩ := exists_reading_levels N hS hT hh hnh hw
  refine ⟨_, hT.isOrdinal_dom (hG.subset hp), f, hs hf, g, hs hg, hff, hgg, ?_⟩
  intro a x hax ha htab hra hfa hga
  obtain ⟨δ, hδ, -⟩ := hff.2 _ ha
  have hδκ := (ZFSet.pair_mem_prod.mp (hff.1 hδ)).2
  obtain ⟨haδ, hdec⟩ := hread a δ hδ
  obtain ⟨t, ht, hd⟩ := hbr.node_at hT hδκ
  obtain ⟨H, hH, htH, hbit⟩ := exists_generic_bit N hS hT (hG.subset ht) (a ∉ val G A)
  rw [hd] at hbit
  have hbr' := isBranch_of_isGeneric hS hT hH
  have hao := isOrdinal_aleph1In.mem ha
  have hdo := isOrdinal_aleph1In.mem hδκ
  have hap := hbr.persist hbr' hp ht htH (hd.symm ▸ hdo.isTransitive _ haδ hra)
  obtain ⟨hpart', hhh', hx'⟩ := hforce H hH hap
  have hae : a ∈ val H A ↔ a ∉ val G A := (hpart' a ha δ hδκ hδ).trans hbit
  have hxW : x ∈ W := trans (ran_mem (show val G R ∈ W from ⟨R, hR, hnR, rfl⟩))
    (mem_ran.mpr ⟨a, hax⟩)
  have hax' := hdec G H hG hH hfun t ht htH (hd.symm ▸ fun _ h ↦ h)
    x (table_ground N hS hT hG ha hxW htab) hax
  obtain ⟨n, hn, -⟩ := hhh'.2 _ ha
  refine ⟨n, (ZFSet.pair_mem_prod.mp (hhh'.1 hn)).2, fun b hb m hm hbm he ↦ ?_⟩
  have hbκ := isOrdinal_aleph1In.isTransitive _ ha hb
  obtain ⟨ε, hε, -⟩ := hgg.2 _ hbκ
  have hεa := hga _ hb _ (ZFSet.pair_mem_prod.mp (hgg.1 hε)).2 hε
  have hεt : ε ∈ dom t := hd.symm ▸ hdo.isTransitive _ haδ hεa
  have hbm' := (hlabel _ _ hε).2 G H hG hH (isFunction_of_isFunc hhh)
    t ht htH ((isOrdinal_aleph1In.mem (hT.isOrdinal_dom (hG.subset ht))).subset_of_mem hεt)
    m hm hbm
  refine hx' a x hax' ha n (ZFSet.pair_mem_prod.mp (hhh'.1 hn)).2 hn b hb m hm hbm' ?_
  obtain ⟨β, hβ, -⟩ := hff.2 _ hbκ
  have hβκ := (ZFSet.pair_mem_prod.mp (hff.1 hβ)).2
  have hβt : β ∈ dom t := hd.symm ▸ hdo.isTransitive _ haδ (hfa _ hb _ hβκ hβ)
  have hbe : b ∈ val H A ↔ b ∈ val G A :=
    (hpart' b hbκ β hβκ hβ).trans ((bit_iff_of_node hS hT hH htH hβt _).trans
      ((bit_iff_of_node hS hT hG ht hβt _).symm.trans (hpart b hbκ β hβκ hβ).symm))
  rw [hae, hbe, ← he]
  tauto

/-- Consistency of the partition principle at the first uncountable ordinal. -/
noncomputable def splitConsistent : ConsistentWithZFC (SplitIn (Set.univ : Set ZFSet.{0})) := by
  classical
  let σ := Classical.choose exists_sentence
  have hσ := Classical.choose_spec exists_sentence
  refine ⟨σ, hσ.1, hσ.2 _, ?_⟩
  obtain ⟨N, S, hS, hT, G, hG, -⟩ := exists_merging_extension.{0}
  exact ⟨N.extend _ hG, (hσ.2 _).mpr (splitIn_extension N hS hT hG)⟩

end TopologyByExample.Forcing.TreeSplit
