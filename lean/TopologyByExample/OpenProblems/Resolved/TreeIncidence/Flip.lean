/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Decisions
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.CoherentTree.Branches

/-!
# Flipping a fresh bit in a Souslin extension

The splitting argument of Larson and Tall uses an alternative branch agreeing up
to a specified level, with either prescribed next digit. No coherence is needed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

variable {K : Set ZFSet.{u}} [TransitiveModel K] {S α s t : ZFSet.{u}}
  {b : Set ZFSet.{u}}

/-- A branch contains an exact representative at each level. -/
theorem IsBranch.node_at (hb : IsBranch K S b) (hT : IsBinarySouslinTreeIn K S)
    (hα : α ∈ aleph1In K) : ∃ t ∈ b, dom t = α := by
  obtain ⟨t, ht, hd⟩ := hb.cofinal _ (isLimitOrdinal_aleph1In.2.2 α hα)
  have hαt := hd (ZFSet.mem_insert α α)
  have hs := hb.subset t ht
  exact ⟨_, hb.down t ht _ (hT.2.2.1 t hs α hαt) (restrictBin_subset t α),
    dom_eq_of_isFunc (restrictBin_isFunc
      ((isOrdinal_aleph1In.mem (hT.isOrdinal_dom hs)).subset_of_mem hαt) (bin_of_mem hT hs))⟩

/-- Lower nodes on the original branch persist on any branch sharing the upper node. -/
theorem IsBranch.persist {b' : Set ZFSet.{u}} (hb : IsBranch K S b)
    (hb' : IsBranch K S b') (hs : s ∈ b) (ht : t ∈ b) (ht' : t ∈ b') (hlt : dom s ∈ dom t) :
    s ∈ b' := by
  rcases hb.chain s hs t ht with h | h
  · exact hb'.down t ht' s (hb.subset s hs) h
  obtain ⟨c, hc⟩ := mem_dom.mp hlt
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨c, h hc⟩)).elim

/-- The bit at level `α` of a filter coded as a set. -/
@[expose] def Bit (B α i : ZFSet.{u}) : Prop :=
  ∃ t ∈ B, ZFSet.pair α i ∈ t

variable (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S)
  (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)

include hb in
/-- Each node of the generic filter gives all the bits below its height. -/
theorem bit_iff_of_node (ht : t ∈ b) (hα : α ∈ dom t) (i : ZFSet.{u}) :
    Bit (genericSet (b3SouslinTreePoset S hS hT) b) α i ↔ ZFSet.pair α i ∈ t := by
  refine ⟨?_, fun h ↦ ⟨t, (mem_genericSet hb.subset).mpr ht, h⟩⟩
  rintro ⟨s, hs, h⟩
  have hs' := (mem_genericSet hb.subset).mp hs
  rcases (isBranch_of_isGeneric hS hT hb).chain t ht s hs' with hts | hst
  · exact (bin_of_mem hT (hb.subset ht)).mem_of_subset (bin_of_mem hT (hb.subset hs'))
      hts hα h
  exact hst h

/-- A prescribed truth value for the bit immediately after a node can always be
realised by a generic filter containing that node. -/
theorem exists_generic_bit (N : CTM.{u}) (hs : S ∈ N.carrier)
    (htree : IsBinarySouslinTreeIn N.carrier S) (ht : t ∈ S) (p : Prop) :
    ∃ G, IsGeneric (b3SouslinTreePoset S hs htree) G ∧ t ∈ G ∧
      (Bit (genericSet (b3SouslinTreePoset S hs htree) G) (dom t) (zfNat 1) ↔ p) := by
  obtain ⟨i, hi, hp⟩ : ∃ i ∈ zfNat.{u} 2, zfNat 1 = i ↔ p := by
    by_cases h : p
    · exact ⟨zfNat 1, zfNat_mem_iff.mpr (by decide), iff_of_true rfl h⟩
    exact ⟨zfNat 0, zfNat_mem_iff.mpr (by decide),
      iff_of_false (fun e ↦ Nat.one_ne_zero (zfNat_injective e)) h⟩
  let u := insert (ZFSet.pair (dom t) i) t
  have hu : u ∈ S := htree.2.2.2.1 t ht i hi
  obtain ⟨G, hG, huG⟩ := exists_generic N (b3SouslinTreePoset S hs htree) hu
  have hd : ZFSet.pair (dom t) i ∈ u := ZFSet.mem_insert _ _
  refine ⟨G, hG, (isBranch_of_isGeneric hs htree hG).down u huG t ht
    (fun _ hz ↦ ZFSet.mem_insert_iff.mpr (.inr hz)), ?_⟩
  rw [bit_iff_of_node hs htree hG huG (mem_dom.mpr ⟨i, hd⟩)]
  exact Iff.trans ⟨fun h ↦ (bin_of_mem htree hu).uniq h hd, fun e ↦ e.symm ▸ hd⟩ hp

end TopologyByExample.Forcing.CoherentTree
