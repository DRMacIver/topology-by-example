/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.SouslinExtension.Sequences
public import TopologyByExample.OpenProblems.Resolved.TightModel.BranchLadder
public import TopologyByExample.OpenProblems.Resolved.TightModel.ConeTrace
public import TopologyByExample.OpenProblems.Resolved.TightModel.Recorded

/-!
# Countable traces on generic branches

A countable collection of ordinals in the trace has countably many
witnessing labels, already present before adding the branch. A single
node of the branch extends them all.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel

namespace TreeTrace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R X b r s w i δ Ω : ZFSet.{u}}

/-- A branch generic over a larger transitive model is generic over the
smaller one when the underlying tree is unchanged. -/
theorem restrict_generic {W : Set ZFSet.{u}} [TransitiveModel W] (h : V ⊆ W)
    (ht : T ∈ V) (hT : IsBinarySouslinTreeIn V T) {hw : T ∈ W}
    {hT' : IsBinarySouslinTreeIn W T} {G : Set ZFSet.{u}}
    (hg : IsGeneric (b3SouslinTreePoset T hw hT') G) :
    IsGeneric (b3SouslinTreePoset T ht hT) G :=
  ⟨⟨hg.subset, hg.one_mem, hg.upward, hg.directed⟩, fun D hd ↦ hg.meets_dense D (h hd)⟩

variable {M : CTM.{u}} (ht : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
  {G : Set ZFSet.{u}} (hg : IsGeneric (b3SouslinTreePoset T ht hT) G)

include hg

/-- Comparable labels from a single filter. -/
theorem match_of_mem (hs : s ∈ G) (hr : r ∈ G) : BranchLadder.Match s r := by
  obtain ⟨w, hw, hws, hwr⟩ := hg.directed hs hr
  have hsw := ((souslinTreePoset_le_iff M ht hT).mp hws).2.2
  have hrw := ((souslinTreePoset_le_iff M ht hT).mp hwr).2.2
  have hf := TreePoset.tree_isFunction hT (hg.subset hw)
  exact ((isOrdinal_aleph1In.mem (hT.isOrdinal_dom (hg.subset hs))).subset_total
    (isOrdinal_aleph1In.mem (hT.isOrdinal_dom (hg.subset hr)))).imp
    (TreePoset.subset_of_dom hf hsw hrw) (TreePoset.subset_of_dom hf hrw hsw)

/-- Countable sets of recorded ordinals have countable families of
witnessing pairs from the ground model. -/
theorem labels (hr : R ∈ M.carrier) (hx : X ∈ (M.extend _ hg).carrier)
    (hc : IsCountableIn (M.extend _ hg).carrier X) (hs : X ⊆ traceOf Ω R G) :
    ∃ Y ∈ M.carrier, Y ⊆ R ∧ IsCountableIn M.carrier Y ∧
      ∀ i ∈ X, ∃ s ∈ G, ZFSet.pair s i ∈ Y := by
  have := (M.extend _ hg).model
  let P := b3SouslinTreePoset T ht hT
  have hv : R ∈ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem hr
  have hw : genericSet P G ∈ (M.extend P hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  let A (i p : ZFSet.{u}) := ∃ s ∈ genericSet P G, p = ZFSet.pair s i
  have ha : Definable2 (M.extend P hg).carrier A := by unfold A; zfdef
  obtain ⟨f, hf, hfunc, hy⟩ := Singular.select_rel hx hv ha (by
    intro i hi
    obtain ⟨-, s, hs, hsi⟩ := mem_trace.mp (hs hi)
    exact ⟨_, hsi, s, (mem_genericSet hg.subset).mpr hs, rfl⟩)
  have hsub : ran f ⊆ R := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hfunc.1 hi)).2
  obtain ⟨hm, hcount⟩ := souslinTree_countable_mem M ht hT hg hr (ran_mem hf)
    (countable_ran_of_isFunction hf (isFunction_of_isFunc hfunc)
      (by rwa [dom_eq_of_isFunc hfunc])) hsub
  refine ⟨_, hm, hsub, hcount, fun i hi ↦ ?_⟩
  obtain ⟨p, hp, -⟩ := hfunc.2 i hi
  obtain ⟨s, hs, rfl⟩ := hy _ _ hp
  exact ⟨s, (mem_genericSet hg.subset).mp hs, mem_ran.mpr ⟨i, hp⟩⟩

/-- Each countable family of pairs can be read at a single node
when the first components are on the generic branch. -/
theorem above_labels (hr : R ∈ M.carrier) (hc : IsCountableIn M.carrier R)
    (hs : R ⊆ ZFSet.prod T (aleph1In M.carrier)) :
    ∃ t ∈ G, ∀ s ∈ G, ∀ i, ZFSet.pair s i ∈ R → s ⊆ t := by
  have := M.model
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let A (p i : ZFSet.{u}) := ∃ s ∈ T, ∃ j ∈ aleph1In M.carrier, p = ZFSet.pair s j ∧ dom s = i
  obtain ⟨α, hα, h⟩ := exists_countable_bound hr hc (R := A) (by unfold A; zfdef) (by
    intro p hp
    obtain ⟨s, hs, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    exact ⟨_, hT.isOrdinal_dom hs, s, hs, j, hj, rfl, rfl⟩)
  have hv := trans aleph1In_mem hα
  obtain ⟨t, ht', hle, -⟩ := hg.meets_definable_denseBelow hg.one_mem
    (Q := fun t ↦ α ⊆ dom t) (by zfdef) (by
      intro r hr _
      obtain ⟨t, ht', he, hrt⟩ := hT.2.2.2.2.1 _ hr _
        (union_mem_of_isOrdinal isOrdinal_aleph1In (hT.isOrdinal_dom hr) hα)
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
      refine ⟨_, ht', (souslinTreePoset_le_iff M ht hT).mpr ⟨ht', hr, hrt⟩, ?_⟩
      rw [he]
      exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  refine ⟨_, ht', fun s hs i hi ↦ ?_⟩
  obtain ⟨_, h', _, -, _, -, he, rfl⟩ := h _ hi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨w, hw, hws, hwt⟩ := hg.directed hs ht'
  exact TreePoset.subset_of_dom (TreePoset.tree_isFunction hT (hg.subset hw))
    ((souslinTreePoset_le_iff M ht hT).mp hws).2.2 ((souslinTreePoset_le_iff M ht hT).mp hwt).2.2
    (fun _ h ↦ hle ((isOrdinal_aleph1In.mem hα).subset_of_mem h' h))

end TreeTrace

end TopologyByExample.Forcing.TreePromises
