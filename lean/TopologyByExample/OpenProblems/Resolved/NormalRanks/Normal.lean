/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Collision
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Ranks
import Mathlib.Tactic

/-!
# Normality

Above a single tail threshold the projections of both closed sets are
confined to disjoint closed parts of the prefix space. This supplies one
open set per prefix length with closure missing the opposite side. They
cover the first set except at bounded ranks. Cover that remainder with
countably many clopen neighborhoods and use the countable separation lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

theorem separate_tail {A B : Set s.Pt} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (m : ℕ) :
    ∃ (g : s.Cut) (V : Set s.Pt), IsOpen V ∧ Disjoint (closure V) B ∧
      A ∩ s.tail m g.val ⊆ V := by
  obtain ⟨a, h⟩ := s.capture A m
  obtain ⟨b, k⟩ := s.capture B m
  let g : s.Cut := ⟨fun n ↦ max (a.val n) (b.val n),
    fun n ↦ max_lt (a.property n) (b.property n)⟩
  obtain ⟨U, hu, he, ht⟩ := normal_exists_closure_subset (s.closed_core A m)
    (s.closed_core B m).isOpen_compl (disjoint_left.mp (s.core_disjoint ha hb hd m))
  let V := s.tail m g.val ∩ s.pre m ⁻¹' U
  have hc := s.tail_clopen g.property m
  have hp := s.continuous_pre m
  refine ⟨g, V, hc.isOpen.inter (hu.preimage hp), ?_, ?_⟩
  · have hs : closure V ⊆ s.tail m g.val ∩ s.pre m ⁻¹' closure U :=
      closure_minimal (fun _ hx ↦ ⟨hx.1, subset_closure hx.2⟩)
        (hc.isClosed.inter (isClosed_closure.preimage hp))
    exact disjoint_left.mpr fun x hx hy ↦ ht (hs hx).2 (k x hy
      (fun n hn ↦ (le_max_right _ _).trans_lt ((hs hx).1 n hn)))
  rintro x ⟨hx, hx'⟩
  exact ⟨hx', he (h x hx (fun n hn ↦ (le_max_left _ _).trans_lt (hx' n hn)))⟩

theorem separate_initial {A B : Set s.Pt} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) {β} (hβ : β < s.lam.ord) :
    HasSeparatingCover (A ∩ s.initial β) B := by
  let I := {U : Set s.Pt // IsClopen U ∧ Disjoint U B}
  have : Nonempty I := ⟨⟨∅, isClopen_empty, (disjoint_empty _).symm⟩⟩
  have h : IsLindelof (A ∩ s.initial β) := (s.initial_lindelof hβ).of_isClosed_subset
    (ha.inter (s.closed_initial hβ)) inter_subset_right
  have cover : A ∩ s.initial β ⊆ ⋃ i : I, i.val := by
    intro x hx
    obtain ⟨R, hr, he, hs⟩ := hb.isOpen_compl x (disjoint_left.mp hd hx.1)
    exact mem_iUnion.mpr ⟨⟨s.box R, ⟨s.closed_box hr, s.open_box hr⟩, disjoint_left.mpr hs⟩, he⟩
  obtain ⟨f, hf⟩ := h.indexed_countable_subcover (fun i : I ↦ i.val)
    (fun i ↦ i.property.1.isOpen) cover
  refine ⟨_, hf, fun n ↦ ⟨(f n).property.1.isOpen, ?_⟩⟩
  rw [(f n).property.1.isClosed.closure_eq]
  exact (f n).property.2

theorem separate {A B : Set s.Pt} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) : HasSeparatingCover A B := by
  choose g V hv hh he using s.separate_tail ha hb hd
  obtain ⟨b, hb', hg⟩ := s.diagonal (fun m ↦ (g m).val) (fun m n _ ↦ (g m).property n)
  obtain ⟨β, hβ, hf⟩ := s.f_cofinal b hb'
  obtain ⟨k, hk⟩ := eventually_atTop.mp hf
  obtain ⟨U, hu, ht⟩ := s.separate_initial ha hb hd hβ
  refine ⟨fun m ↦ U m ∪ V m, fun x hx ↦ ?_, fun n ↦ ⟨(ht n).1.union (hv n), ?_⟩⟩
  · rcases le_or_gt x.rank β with hl | hl
    · obtain ⟨m, hm⟩ := mem_iUnion.mp (hu ⟨hx, hl⟩)
      exact mem_iUnion.mpr ⟨m, Or.inl hm⟩
    obtain ⟨m, hm⟩ := (s.tail_iff x hβ).mp hl
    refine mem_iUnion.mpr ⟨max k m, Or.inr (he _ ⟨hx, fun n hn ↦ ?_⟩)⟩
    exact ((hg _ n hn).trans_lt (hk n ((le_max_left _ _).trans hn))).trans
      (hm n ((le_max_right _ _).trans hn))
  rw [closure_union]
  exact disjoint_union_left.mpr ⟨(ht n).2, hh n⟩

instance : NormalSpace s.Pt where
  normal _ _ ha hb hd := hasSeparatingCovers_iff_separatedNhds.mp
    ⟨s.separate ha hb hd, s.separate hb ha hd.symm⟩

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
