/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparsePiBases
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.LocallyCountableDiscreteBase
import all TopologyByExample.Theorems.SparsePiBases

/-!
# Locally finite covers meeting countably many basic sets per member

Enumerating the basic sets meeting each cover member gives a network. A second
shrinking argument yields countably many families of pairwise disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HasSigmaLocallyCountableBase

variable {X : Type*} [TopologicalSpace X]

/-- The space has a basis with locally countable layers, and a cover with locally
finite layers such that each cover member meets only countably many basic sets. -/
def HasCover (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B D : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    (∀ n x, ∃ V ∈ 𝓝 x, (hits (B n) V).Countable) ∧
    (∀ x, ∃ i, ∃ S ∈ D i, x ∈ S) ∧
    (∀ i, LocallyFinite (fun S : D i ↦ (S : Set X))) ∧
    (∀ i, ∀ S ∈ D i, (hits (⋃ n, B n) S).Countable)

/-- Intersect the members of each locally finite layer with the basic sets that meet them. -/
theorem HasCover.network (h : HasCover X) : SigmaLocallyFiniteNetwork X := by
  obtain ⟨B, D, hb, -, hd, hl, hc⟩ := h
  choose U hu using fun i (S : D i) ↦
    ((hc i S.val S.property).insert ∅).exists_eq_range (insert_nonempty _ _)
  obtain ⟨p, hp⟩ := exists_surjective_nat (ℕ × ℕ)
  let F (q : ℕ × ℕ) (S : D q.1) := S.val ∩ U q.1 S q.2
  refine ⟨fun k ↦ range (F (p k)), ?_, fun k ↦
    (show LocallyFinite (F (p k)) from (hl (p k).1).subset fun _ ↦ inter_subset_left).on_range⟩
  intro x V hv hx
  obtain ⟨i, S, hs, hxS⟩ := hd x
  obtain ⟨W, hw, hxW, ht⟩ := hb.exists_subset_of_mem_open hx hv
  let s : D i := ⟨S, hs⟩
  obtain ⟨j, hj⟩ := (hu i s).subset (mem_insert_of_mem _
    (show W ∈ hits (⋃ n, B n) S from ⟨hw, x, hxW, hxS⟩))
  obtain ⟨k, hk⟩ := hp (i, j)
  refine ⟨F (i, j) s, mem_iUnion.mpr ⟨k, by rw [hk]; exact mem_range_self _⟩,
    ⟨hxS, hj.symm ▸ hxW⟩, inter_subset_right.trans ?_⟩
  exact hj.subset.trans ht

/-- Shrink basic neighbourhoods so that within each group the intersection graph
has countable components. -/
theorem HasCover.disjoint (h : HasCover X) : HasSigmaDisjointBase X := by
  obtain ⟨B, D, hb, hc, hd, hl, ht⟩ := h
  let C (p : ℕ × ℕ) := {W ∈ ⋃ n, B n | (hits (B p.2) W).Countable ∧
    ∃ V ∈ B p.2, W ⊆ V ∧ (hits (D p.1) V).Finite ∧ (hits (D p.1) W).Nonempty}
  refine sigmaDisjoint_of_star_countable C (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) ?_
  · intro W hw
    obtain ⟨p, hw, -⟩ := mem_iUnion.mp hw
    exact hb.isOpen hw
  · intro x U hx hu
    obtain ⟨i, S, hs, hxS⟩ := hd x
    obtain ⟨A, ha, hf⟩ := BasisMultiplicity.locallyFinite_iff.mpr (hl i) x
    obtain ⟨V, hv, hxV, hV⟩ := hb.mem_nhds_iff.mp (inter_mem (hu.mem_nhds hx) ha)
    obtain ⟨j, hj⟩ := mem_iUnion.mp hv
    obtain ⟨A', ha', hct⟩ := hc j x
    obtain ⟨W, hw, hxW, hW⟩ := hb.mem_nhds_iff.mp (inter_mem ((hb.isOpen hv).mem_nhds hxV) ha')
    refine ⟨W, mem_iUnion.mpr ⟨(i, j), hw, hct.mono ?_, V, hj, hW.trans inter_subset_left,
      Set.Finite.subset hf ?_, S, ⟨hs, x, hxS, hxW⟩⟩, hxW,
      (hW.trans inter_subset_left).trans (hV.trans inter_subset_left)⟩
    · rintro L ⟨hl, y, hy, hy'⟩
      exact ⟨hl, y, hy, (hW hy').2⟩
    · rintro L ⟨hl, y, hy, hy'⟩
      exact ⟨hl, y, hy, (hV hy').2⟩
  rintro p W ⟨-, hm, -⟩
  let G := {V ∈ hits (B p.2) W | (hits (D p.1) V).Finite}
  have hg : G.Countable := hm.mono fun _ h ↦ h.1
  refine (hg.biUnion fun V hV ↦ hV.2.countable.biUnion fun S hs ↦ ht p.1 S hs.1).mono ?_
  rintro W' ⟨⟨hw, -, V, hv, hsub, hf, S, hs, z, hz, hz'⟩, x, hx, hx'⟩
  exact mem_biUnion (show V ∈ G from ⟨⟨hv, x, hsub hx, hx'⟩, hf⟩)
    (mem_biUnion (show S ∈ hits (D p.1) V from ⟨hs, z, hz, hsub hz'⟩)
      ⟨hw, z, hz', hz⟩)

end TopologyByExample.HasSigmaLocallyCountableBase
