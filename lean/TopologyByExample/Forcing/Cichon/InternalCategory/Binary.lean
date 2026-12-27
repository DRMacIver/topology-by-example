/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cichon.InternalCategory.Blocks
public import TopologyByExample.Forcing.Cichon.Reflection.Words
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Binary words and finite graphs

Use the same graph representation for both alphabets. The bound on the
values distinguishes the binary prefix tree inside the natural words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

theorem binary_graph {s : Word} (hs : Binary s) : graph.{u} s ∈ rndBinSeqs := by
  refine mem_finSeqs.mpr ⟨_, zfNat_mem_omega s.length, ?_, ?_⟩
  · intro z hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt,
      zfNat_mem_iff.mpr (hs _ (List.getElem_mem i.isLt))⟩
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hz
    refine ⟨_, Cylinder.entry s hi, fun y hy => ?_⟩
    exact ((entry_iff _ _ _).mp hy).choose_spec

theorem get_binary {z : ZFSet.{u}} (hz : z ∈ rndBinSeqs) :
    ∃ s, Binary s ∧ graph s = z := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hz
  have hw : isWord z := by
    refine ⟨n, hn, ?_, hf.2⟩
    intro w hw
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_prod.mp (hf.1 hw)
    exact pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  obtain ⟨s, rfl⟩ := onto hw
  refine ⟨s, ?_, rfl⟩
  intro k hk
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hk
  exact zfNat_mem_iff.mp (pair_mem_prod.mp (hf.1 (Cylinder.entry s hi))).2

theorem prefix_in {f Y : ZFSet.{u}} (hf : IsFunc omega Y f)
    {s t : Word} (hs : graph s ⊆ f) (ht : graph t ⊆ f) (hlen : s.length ≤ t.length) :
    s <+: t := by
  refine List.prefix_iff_getElem?.mpr fun i hi => ?_
  have hj := hi.trans_le hlen
  have he := (hf.2 _ (zfNat_mem_omega i)).unique
    (hs (Cylinder.entry s hi)) (ht (Cylinder.entry t hj))
  rw [List.getElem?_eq_getElem hj, zfNat_injective he]

theorem comparable {f Y : ZFSet.{u}} (hf : IsFunc omega Y f)
    {s t : Word} (hs : graph s ⊆ f) (ht : graph t ⊆ f) :
    s <+: t ∨ t <+: s :=
  (le_total s.length t.length).imp (prefix_in hf hs ht) (prefix_in hf ht hs)

theorem extension {z : ZFSet.{u}} (hz : z ∈ rndBinSeqs) :
    ∃ s, z ⊆ graph (encode s) := by
  obtain ⟨t, ht, rfl⟩ := get_binary hz
  obtain ⟨s, hs⟩ := binary_complete ht
  exact ⟨s, (prefix_iff _ _).mpr hs⟩

end TopologyByExample.Forcing.Reflection.Cantor
