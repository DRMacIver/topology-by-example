/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Pseudo
import all TopologyByExample.Spaces.SplitCompactum.Traces
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Diagonalisation with negative coordinate tests

On the union of the sequences in the remainder, only countably many
different traces of tests occur. Impose the first n relevant tests on
the nth sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NegativeSplit

open SplitCompactum

/-- One converging set contains almost all of each of countably many
sets converging to the same point. -/
theorem alpha : Alpha.Space .one Space := by
  classical
  constructor
  intro x s hs _
  have hx : x ∉ range nat := by
    rintro ⟨n, rfl⟩
    have hf := (hs 0).2.2 _ ((open_nat n).mem_nhds rfl)
    exact (hs 0).2.1 ((hf.insert (nat n)).subset fun z hz ↦
      or_iff_not_imp_left.mpr fun hn ↦ ⟨hz, hn⟩)
  let B := ⋃ n, s n
  let D := Space.val '' (B \ range nat)
  have hb : B.Countable := countable_iUnion fun n ↦ (hs n).1
  have hd := countable_traces D ((hb.mono sdiff_subset).image Space.val)
    (by rintro _ ⟨p, hp, rfl⟩; exact off hp.2)
  let T := trace D '' {i | x ∈ miss i}
  have ht : T.Countable := hd.mono (image_subset_range _ _)
  obtain ⟨code, hi⟩ := ht.to_subtype.exists_injective_nat
  choose r hr he using fun t : T ↦ t.property
  let F (n : ℕ) := r '' (code ⁻¹' Iic n)
  have hf (n) : (F n).Finite := ((finite_Iic n).preimage hi.injOn).image r
  have hm (n) : x ∈ avoid (F n) := by
    rintro _ ⟨t, _, rfl⟩
    exact hr t
  let A := ⋃ n, (s n \ range nat) ∩ avoid (F n)
  have ha : A ⊆ B := iUnion_mono fun _ ↦ inter_subset_left.trans sdiff_subset
  have almost (n) : (s n \ A).Finite := by
    refine ((finite_nat (hs n).2.2).union ((hs n).2.2 _
      ((open_avoid (hf n)).mem_nhds (hm n)))).subset ?_
    rintro z ⟨hz, hn⟩
    by_cases h : z ∈ range nat
    · exact Or.inl ⟨hz, h⟩
    · exact Or.inr ⟨hz, fun h' ↦ hn (mem_iUnion.mpr ⟨n, ⟨hz, h⟩, h'⟩)⟩
  have hai : A.Infinite := by
    apply ((hs 0).2.1.sdiff (almost 0)).mono
    intro z h
    by_contra hn
    exact h.2 ⟨h.1, hn⟩
  refine ⟨A, ha, hb.mono ha, hai, ?_, almost⟩
  have single (i : Set ℕ) (h : x ∈ miss i) : (A \ miss i).Finite := by
    let t : T := ⟨trace D i, mem_image_of_mem _ h⟩
    refine ((finite_Iio (code t)).biUnion (t := fun n ↦ s n \ miss i) fun n _ ↦
      (hs n).2.2 _ ((open_miss i).mem_nhds h)).subset ?_
    rintro z ⟨hz, hn⟩
    obtain ⟨n, ⟨hsn, hz'⟩, hu⟩ := mem_iUnion.mp hz
    refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hle ↦ ?_), hsn, hn⟩
    let d : D := ⟨z.val, mem_image_of_mem Space.val ⟨ha hz, hz'⟩⟩
    apply hu (r t) (mem_image_of_mem r (show t ∈ code ⁻¹' Iic n from hle))
    change d ∈ trace D (r t)
    rw [he]
    exact not_not.mp hn
  intro U hu
  obtain ⟨V, hsub, hv, hxv⟩ := mem_nhds_iff.mp hu
  obtain ⟨G, hg, hy, hs'⟩ := basis hv hxv hx
  refine (hg.biUnion fun i h ↦ single i (hy i h)).subset ?_
  rintro z ⟨hz, hn⟩
  by_contra he
  exact hn (hsub (hs' fun i hi hin ↦ he (mem_iUnion₂.mpr ⟨i, hi, hz, fun h ↦ h hin⟩)))

end TopologyByExample.NegativeSplit
