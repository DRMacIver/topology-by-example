/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchLayers

/-!
# Paracompactness of the group defined by branch tests

For each point of each layer take a clopen box subordinate to the given open cover.
The union of these boxes over any one layer is closed by local finiteness, so we may
remove the part already covered by earlier layers. This gives an open disjoint
refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

instance : ParacompactSpace G where
  locallyFinite_refinement α U hU hu := by
    classical
    have aux (x : G) : ∃ W : Set G, IsClopen W ∧ x ∈ W ∧ ∃ i, W ⊆ U i := by
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hu x
      obtain ⟨a, s, hs⟩ := basic (hU i) hi
      exact ⟨box x a s, clopen_box .., center .., i, hs⟩
    choose W hW hmem href using aux
    let B (n : ℕ) (x : layer n) := core n x ∩ W x
    let R (n : ℕ) := ⋃ x, B n x
    let T (p : Σ n, layer n) := B p.1 p.2 \ ⋃ m ∈ Iio p.1, R m
    have hclosed (n : ℕ) : IsClosed (R n) :=
      ((finite_layer n).subset (g := B n) (fun _ ↦ inter_subset_left)).isClosed_iUnion
        fun x ↦ (clopen_box ..).isClosed.inter (hW x).isClosed
    have ho (p) : IsOpen (T p) :=
      ((core_open p.1 p.2).inter (hW p.2).isOpen).sdiff
        ((finite_Iio _).isClosed_biUnion (fun m _ ↦ hclosed m))
    have hcover : ⋃ p, T p = univ := by
      refine iUnion_eq_univ_iff.mpr fun y ↦ ?_
      have hr : ∃ n, y ∈ R n := by
        obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp cover y
        exact ⟨n, mem_iUnion.mpr ⟨⟨y, hn⟩, mem_core .., hmem y⟩⟩
      obtain ⟨x, hx⟩ := mem_iUnion.mp (Nat.find_spec hr)
      refine ⟨⟨_, x⟩, hx, fun h ↦ ?_⟩
      obtain ⟨m, hm, hy⟩ := mem_iUnion₂.mp h
      exact Nat.find_min hr hm hy
    have he {p q} {y} (hp : y ∈ T p) (hq : y ∈ T q) : p = q := by
      obtain ⟨m, x⟩ := p
      obtain ⟨n, z⟩ := q
      rcases lt_trichotomy m n with h | h | h
      · exact (hq.2 (mem_iUnion₂.mpr ⟨m, h, mem_iUnion.mpr ⟨x, hp.1⟩⟩)).elim
      · subst n
        have hx : x = z := Subtype.ext (same_layer x.property z.property ⟨y, hp.1.1, hq.1.1⟩)
        rw [hx]
      · exact (hp.2 (mem_iUnion₂.mpr ⟨n, h, mem_iUnion.mpr ⟨z, hq.1⟩⟩)).elim
    refine ⟨_, T, ho, hcover, ?_, ?_⟩
    · intro y
      obtain ⟨p, hp⟩ := iUnion_eq_univ_iff.mp hcover y
      refine ⟨T p, (ho p).mem_nhds hp, (finite_singleton p).subset (fun q hq ↦ ?_)⟩
      obtain ⟨z, hz, hz'⟩ := hq
      exact he hz hz'
    · intro p
      obtain ⟨i, hi⟩ := href p.2
      exact ⟨i, fun _ hy ↦ hi hy.1.2⟩

end TopologyByExample.OpenProblems.Resolved.BranchParity
