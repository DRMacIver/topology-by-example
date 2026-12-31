/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Poset
public import TopologyByExample.Axioms.Diamond
import Mathlib.Tactic

/-!
# Refining an uncountable set by Martin’s axiom

Every family of at most ℵ₁ countable subsets of ω₁ with pairwise
finite intersections admits an uncountable set meeting each one
only finitely often, assuming Martin’s axiom for ℵ₁ dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

open SetTheory OrdinalCombinatorics

/-- The ordinal of countable indices. -/
abbrev W := OrdinalCombinatorics.OmegaOne

theorem size_W : #W = ℵ₁ := by simp [W, OrdinalCombinatorics.OmegaOne]

theorem outside {S : Set W} (hc : S.Countable) : ∃ x, x ∉ S := by
  by_contra! h
  have hu : (Set.univ : Set W).Countable := hc.mono fun x _ ↦ h x
  exact (uncountable_iff.mpr (by rw [mk_univ, size_W])) hu

theorem refine_set (hMA : MartinsAxiomKappa ℵ₁) {I : Type} (hi : #I ≤ ℵ₁)
    (A : I → Set W) (hc : ∀ i, (A i).Countable)
    (hf : Pairwise fun i j ↦ (A i ∩ A j).Finite) :
    ∃ B : Set W, ¬ B.Countable ∧ ∀ i, (A i ∩ B).Finite := by
  classical
  let d : W ⊕ I → Set (Pos A)
    | .inl x => {p | ∃ y ∈ p.x, x ≤ y}
    | .inr i => {p | i ∈ p.f}
  have hd : ∀ D ∈ range d, IsCofinal D := by
    rintro _ ⟨x | i, rfl⟩ p
    · have hb : (ban A p.f).Countable := p.f.countable_toSet.biUnion fun i _ ↦ hc i
      obtain ⟨y, hy⟩ := outside (hb.union (show (Iio x).Countable from
        countable_coe_iff.mp inferInstance))
      refine ⟨⟨insert y p.x, p.f⟩,
        ⟨y, Finset.mem_insert_self _ _, le_of_not_gt fun h ↦ hy (Or.inr h)⟩,
        Finset.subset_insert _ _, Finset.Subset.refl _, fun e he hb ↦ ?_⟩
      exact (Finset.mem_insert.mp he).resolve_left fun h ↦ hy (Or.inl (h ▸ hb))
    · exact ⟨⟨p.x, insert i p.f⟩, Finset.mem_insert_self _ _, Finset.Subset.refl _,
        Finset.subset_insert _ _, fun _ h _ ↦ h⟩
  have hsize : #(range d) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_sum, lift_id, lift_id]
    exact add_le_of_le aleph0_lt_aleph_one.le size_W.le hi
  obtain ⟨G, hg, hd⟩ := (martinsAxiomKappa_iff_cofinal _).mp hMA _
    (Pos.ccc hc hf) _ hd hsize
  let B := ⋃ p ∈ G, (p.x : Set W)
  refine ⟨B, fun h ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨x, hx⟩ := exists_bound_of_countable h
    obtain ⟨p, hp, y, hy, hxy⟩ := hd _ (mem_range_self (Sum.inl x))
    exact hxy.not_gt (hx (mem_biUnion hp hy))
  obtain ⟨p, hp, hi⟩ := hd _ (mem_range_self (Sum.inr i))
  apply p.x.finite_toSet.subset
  rintro x ⟨hx, h⟩
  obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp h
  obtain ⟨r, _, hpr, hqr⟩ := hg.2.1 p hp q hq
  exact hpr.2.2 x (hqr.1 hxq) (mem_biUnion hi hx)

end TopologyByExample.OpenProblems.Resolved.GluedHeights
