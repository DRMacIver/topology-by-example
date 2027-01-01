/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottSobriety
import Mathlib.Topology.Irreducible

/-!
# Choosing two separated successors in a Scott space

Suppose every nonempty open set contains two disjoint nonempty open
sets. We can start two children in disjoint open sets with a common
predecessor in the current window. Work on a single compact level of
the window and choose infinitely many children in pairwise disjoint
open sets. The Scott subsequence lemma gives the common predecessor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CoherentScott TopologyByExample.ScottDenseLower

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [TopologicalSpace X] {G : ℕ → Set X} {I : Set (Set X)}
  {W : Window X} {O : Set X}

private theorem disjoint_opens (hs : ∀ U : Set X, IsOpen U → ¬ IsIrreducible U)
    (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ U : ℕ → Set X, (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ O) ∧
      ∀ i j, i < j → Disjoint (U i) (U j) := by
  let T := {U : Set X // IsOpen U ∧ U.Nonempty}
  have step (A : T) : ∃ B C : T, B.val ⊆ A.val ∧ C.val ⊆ A.val ∧ Disjoint B.val C.val := by
    have h : ¬ IsPreirreducible A.val := fun hp ↦ hs _ A.property.1 ⟨A.property.2, hp⟩
    unfold IsPreirreducible at h
    push Not at h
    obtain ⟨u, v, hu, hv, h1, h2, h3⟩ := h
    exact ⟨⟨_, A.property.1.inter hu, h1⟩, ⟨_, A.property.1.inter hv, h2⟩,
      inter_subset_left, inter_subset_left,
      disjoint_left.mpr fun x hx hy ↦ not_nonempty_iff_eq_empty.mpr h3 ⟨x, hx.1, hx.2, hy.2⟩⟩
  choose left right hl hr hd using step
  let A : ℕ → T := Nat.rec ⟨O, ho, hne⟩ fun _ ↦ right
  have anti : Antitone fun i ↦ (A i).val := antitone_nat_of_succ_le fun i ↦ hr (A i)
  refine ⟨fun i ↦ (left (A i)).val, fun i ↦ ⟨(left _).property.1, (left _).property.2,
    (hl (A i)).trans (anti (Nat.zero_le i))⟩, ?_⟩
  exact fun i j hij ↦ (hd (A i)).mono_right ((hl (A j)).trans (anti hij))

variable [LocallyCompactSpace X] [ScottTopologySpace X]

/-- Some single compact level gives compatibility on an open set
outside one avoidable set. -/
private theorem compact_level (hi : Maximal (Avoidable univ) I)
    {q : Piece W} (hv : q.Viable I) :
    ∃ n : ℕ, saturation (W.level n ∩ closure {q.bound}) ∉ I := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  obtain ⟨B, hb, U, hu, hn, hcov⟩ :=
    cover_of_notMem hi (isSaturated_saturation _) (hv q.bound q.mem (specLE_refl _))
  by_contra! h
  obtain ⟨x, hx, he⟩ := hi.prop.avoid_seq isClosed_univ
    (fun n ↦ B ∪ saturation (W.level n ∩ closure {q.bound}))
    (fun n ↦ hi.prop.union_mem hb (h n)) hu hn
  obtain ⟨z, ⟨hz, hzb⟩, hzx⟩ :=
    mem_saturation_iff.mp ((hcov hx).resolve_left fun h ↦ he 0 (.inl h))
  obtain ⟨n, hn⟩ := W.exhausts z hz
  exact he n (.inr (mem_saturation_iff.mpr ⟨z, ⟨hn, hzb⟩, hzx⟩))

private theorem separated_seeds (hs : ∀ U : Set X, IsOpen U → ¬ IsIrreducible U)
    (hi : Maximal (Avoidable univ) I) (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i))
    (B : Bases X) : Tree.Seeds I G (fun x y ↦ Disjoint (𝓝 x) (𝓝 y)) := by
  intro i W q hv
  obtain ⟨n, hn⟩ := compact_level hi hv
  obtain ⟨E, he, V, hV, hvn, hcov⟩ := cover_of_notMem hi (isSaturated_saturation _) hn
  obtain ⟨U, hu, dis⟩ := disjoint_opens hs (hV.inter (ho (i + 1)))
    (dense_iff_inter_open.mp (hd _) V hV hvn.right)
  have child (j : ℕ) : ∃ t : Tree X, Tree.Valid I G (i + 1) W t ∧ t.carrier ⊆ U j ∧
      ∃ d ∈ W.level n, SpecLE d q.bound ∧ SpecLE d t.point := by
    obtain ⟨P, r, hr, hsub⟩ := exists_viable hi.prop (hu j).1 (hu j).2.1 he
    obtain ⟨a, ha⟩ := r.exists_strong B W
    have sub : r.carrier ⊆ U j := fun _ hx ↦ (hsub hx).1
    have h := hcov ⟨trivial, ((hu j).2.2 (sub ha.1.1)).1⟩
    obtain ⟨d, hd, hda⟩ := mem_saturation_iff.mp (h.resolve_left (hsub ha.1.1).2)
    exact ⟨Tree.node r a [], .mk hr (fun _ hx ↦ ((hu j).2.2 (sub hx)).2) ha
      (fun _ h ↦ (List.not_mem_nil h).elim) (fun _ h ↦ (List.not_mem_nil h).elim),
      sub, d, hd.1, hd.2, hda⟩
  choose t ht sub d hd hdb hdt using child
  obtain ⟨b, hb, h⟩ := exists_lower_bound W.isOpen
    (compact_wayBelow (W.compact n) (W.sub n)) d hd
  obtain ⟨j, -, hj⟩ := h 0
  obtain ⟨k, hk, hbk⟩ := h (j + 1)
  refine ⟨b, hb, hj.trans (hdb j), [t j, t k], ⟨(fun z ↦ if z then t k else t j),
    ?_, ?_⟩, ?_, ?_⟩
  · rintro (_ | _)
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ List.mem_cons_self
  · intro x hx y hy
    exact disjoint_of_disjoint_of_mem (dis j k hk) ((hu j).1.mem_nhds (sub j hx))
      ((hu k).1.mem_nhds (sub k hy))
  · intro f hf
    rcases List.mem_cons.mp hf with rfl | h
    · exact ht j
    rw [List.mem_singleton.mp h]
    exact ht k
  · intro f hf
    rcases List.mem_cons.mp hf with rfl | h
    · exact hj.trans (hdt j)
    rw [List.mem_singleton.mp h]
    exact hbk.trans (hdt k)

/-- A nonempty open set contains a point starting a binary tree
of increasing choices through the dense open sets. Siblings have
disjoint open neighbourhoods. -/
theorem separated_successors [FirstCountableTopology X]
    (hs : ∀ U : Set X, IsOpen U → ¬ IsIrreducible U)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i))
    (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ P : ℕ → Set X, (P 0 ∩ O).Nonempty ∧ (∀ i, P i ⊆ G i) ∧
      ∀ i, ∀ x ∈ P i, ∃ f : Bool → X,
        (∀ b, f b ∈ P (i + 1) ∧ SpecLE x (f b)) ∧ Disjoint (𝓝 (f false)) (𝓝 (f true)) := by
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  obtain ⟨I, hi⟩ := exists_maximal_avoidable (univ : Set X)
  exact exists_successors hi.prop (separated_seeds hs hi ho hd B) ho hd B hO hne

end TopologyByExample.FirstCountableScott
