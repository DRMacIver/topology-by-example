/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Mark

/-!
# Simultaneous destruction of trees that stay branchless

On each tree that stays branchless in every pattern extension,
the union of the generic marks is an antichain with
nodes of arbitrarily large countable height. It remains uncountable
in every larger model with the same first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B F H K R T : ZFSet.{u}}
  {a b c g h p q r s t u x α β : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The generic supplies an unbounded antichain on every tree that stays branchless. -/
theorem antichain (ha : A ∈ M.carrier) (hc : HasCCC M.carrier P)
    (hg : IsGeneric (poset P ha) G) (ht : T ∈ A) (hs : T ∈ trees M.carrier)
    (hn : StaysBranchless P T) :
    ∃ B ∈ (M.extend _ hg).carrier, B ⊆ T ∧ (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧
      ∀ β ∈ aleph1In M.carrier, ∃ x ∈ B, β ⊆ dom x := by
  let Q := poset P ha
  let W := (M.extend Q hg).carrier
  have hv : M.carrier ⊆ W := subset_genericExtension _ hg.one_mem
  have ht' := trans ha ht
  have hu := tag_mem P ha
  let g := genericSet Q G
  have hgv : g ∈ W := genericSet_mem_genericExtension _ hg.toIsFilter
  let R (x : ZFSet.{u}) := ∃ a ∈ W, ∃ F ∈ W, pack P A a F ∈ g ∧ ZFSet.pair T x ∈ a
  have hd : Definable1 W R := by
    have htag := hv hu
    have hT := hv ht'
    unfold R pack
    zfdef
  have hr {x} : R x ↔ ∃ a F, pack P A a F ∈ G ∧ ZFSet.pair T x ∈ a := by
    refine ⟨fun ⟨a, _, F, _, hp, h⟩ ↦ ⟨a, F, (mem_genericSet hg.subset).mp hp, h⟩, ?_⟩
    rintro ⟨a, F, hp, h⟩
    have he := (pack_mem ha).mp (hg.subset hp)
    exact ⟨_, hv he.marks, _, hv he.family, (mem_genericSet hg.subset).mpr hp, h⟩
  refine ⟨_, sep_mem_of_definable hd (hv ht'), ZFSet.sep_subset, fun s hs' t ht' hne hst ↦ ?_,
    fun β hβ ↦ ?_⟩
  · obtain ⟨a, F, hp, ha⟩ := hr.mp (ZFSet.mem_sep.mp hs').2
    obtain ⟨b, H, hq, hb⟩ := hr.mp (ZFSet.mem_sep.mp ht').2
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
    obtain ⟨c, K, rfl⟩ := unpack (hg.subset hr)
    obtain ⟨h, -, hca, -⟩ := pack_le.mp hrp
    have hcb := (pack_le.mp hrq).2.2.1
    exact hne (ZFSet.pair_inj.mp (h.apart _ (hca ha) _ (hcb hb) (nodeLe_pair.mpr
      ⟨rfl, hst⟩))).2
  have hβv := trans (aleph1In_mem (M := M.carrier)) hβ
  have he : Definable1 M.carrier fun p ↦ ∃ a ∈ M.carrier, ∃ F ∈ M.carrier, ∃ x ∈ T,
      p = pack P A a F ∧ ZFSet.pair T x ∈ a ∧ β ⊆ dom x := by
    unfold pack
    zfdef
  obtain ⟨p, hp, ⟨a, -, F, -, x, hx, rfl, hm, hβx⟩, -⟩ :=
    hg.meets_definable_denseBelow hg.one_mem he fun p hp _ ↦ by
      obtain ⟨q, hq, a, F, x, rfl, hx, hβx⟩ := mark ha hc hp ht hs hn hβ
      have h := (pack_mem ha).mp hq.mem_left
      exact ⟨_, hq.mem_left, hq, a, h.marks, F, h.family, x, (pair_mem_nodes.mp (h.nodes hx)).2,
        rfl, hx, hβx⟩
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hx, hr.mpr ⟨_, _, hp, hm⟩⟩, hβx⟩

/-- Each tree in the family that stays branchless fails to be Souslin
in any further extension preserving the first uncountable ordinal. -/
theorem destroys_of_branchless (ha : A ∈ M.carrier) (hc : HasCCC M.carrier P)
    (hg : IsGeneric (poset P ha) G) (hw : (M.extend _ hg).carrier ⊆ W)
    (h₁ : aleph1In W = aleph1In M.carrier) (ht : T ∈ A) (hs : T ∈ trees M.carrier)
    (hn : StaysBranchless P T) :
    ¬ IsBinarySouslinTreeIn W T := by
  intro hT
  obtain ⟨B, hb, hbt, ha, hu⟩ := antichain ha hc hg ht hs hn
  have hd : Definable2 W fun x α ↦ dom x = α := by zfdef
  obtain ⟨α, hα, h⟩ := exists_countable_bound (hw hb)
    (hT.2.2.2.2.2 _ (hw hb) hbt ha) hd fun x hx ↦ ⟨_, hT.isOrdinal_dom (hbt hx), rfl⟩
  obtain ⟨x, hx, he⟩ := hu _ (h₁ ▸ hα)
  obtain ⟨_, hγ, rfl⟩ := h _ hx
  exact ZFSet.mem_irrefl _ (he hγ)

/-- In particular the conclusion applies to every tree which remains
Souslin after the pattern forcing. -/
theorem Sound.destroys (hs : Sound P A) (hg : IsGeneric (poset P hs.mem) G)
    (hw : (M.extend _ hg).carrier ⊆ W) (h₁ : aleph1In W = aleph1In M.carrier) (ht : T ∈ A)
    (h : ∀ G (hg : IsGeneric P G), T ∈ TreePoset.trees (M.extend _ hg).carrier) :
    ¬ IsBinarySouslinTreeIn W T := by
  refine destroys_of_branchless hs.mem hs.ccc hg hw h₁ ht (hs.trees ht) fun G hg ↦ ?_
  obtain ⟨hm, hT⟩ := mem_trees.mp (h G hg)
  exact CoherentTree.branchless_of_souslin hm hT

end TopologyByExample.Forcing.CaptureMarks
