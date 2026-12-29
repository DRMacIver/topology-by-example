/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePatch
public import TopologyByExample.OpenProblems.Resolved.ProfileCompactGraph
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import Mathlib.Tactic

/-!
# Small shifts cannot interchange almost complementary patterns

A continuous image of a compact group containing a copy of the Cantor cube
of weight ℵ₁ gives a set of group elements sending some lift of a pattern
to a lift of its complement modulo countably many coordinates. In a subgroup
of countable tightness, the identity is outside the closure of these shifts.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactGraph


open TopologyByExample.OpenProblems.Solutions

variable {G K X : Type} [Group G] [Group K] [TopologicalSpace G] [TopologicalSpace K]
  [TopologicalSpace X] [T2Space X] [IsTopologicalGroup K] [CompactSpace K] [T2Space K]

private theorem small (i : G →* K) (hi : IsEmbedding i) (F : K → X)
    (hF : Continuous F) (e : Pattern → X) (he : IsEmbedding e) [CountablyTightSpace G] :
    ∃ W ∈ 𝓝 (1 : K), ∀ a : G, i a ∈ W → ∀ x y : G, x⁻¹ * y = a →
      ∀ p q : Pattern, F (i x) = e p → F (i y) = e q →
        ¬ {α | p α = q α}.Countable := by
  let D : Set G := {a | ∃ (x y : G) (p q : Pattern),
    x⁻¹ * y = a ∧ F (i x) = e p ∧ F (i y) = e q ∧ {α | p α = q α}.Countable}
  have hD : 1 ∉ closure D := by
    intro h
    obtain ⟨C, hs, hc, hC⟩ := CountablyTightSpace.out D 1 h
    have : Countable C := hc.to_subtype
    choose x y p q ha hp hq hh using fun c : C ↦ hs c.property
    have hd : (⋃ c : C, {α | p c α = q c α}).Countable := countable_iUnion hh
    obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable hd
    obtain ⟨α, hα⟩ := exists_gt β
    let R : Set ((K × K) × Pattern × Pattern) :=
      {r | F r.1.1 = e r.2.1} ∩ ({r | F r.1.2 = e r.2.2} ∩
        {r | r.2.1 α ≠ r.2.2 α})
    have he' := he.continuous
    have hR : IsClosed R := by
      unfold R
      refine IsClosed.inter (isClosed_eq (by fun_prop) (by fun_prop))
        (IsClosed.inter (isClosed_eq (by fun_prop) (by fun_prop)) ?_)
      exact (isClosed_discrete {s : Bool × Bool | s.1 ≠ s.2}).preimage
        (show Continuous fun r : (K × K) × Pattern × Pattern ↦ (r.2.1 α, r.2.2 α) by fun_prop)
    let g (r : (K × K) × Pattern × Pattern) := r.1.1⁻¹ * r.1.2
    have hcl : IsClosed (i ⁻¹' (g '' R)) :=
      (hR.isCompact.image (show Continuous g by unfold g; fun_prop)).isClosed.preimage hi.continuous
    have hs' : C ⊆ i ⁻¹' (g '' R) := by
      intro a h
      let c : C := ⟨a, h⟩
      have hne : p c α ≠ q c α := fun h' ↦
        hα.not_ge (hb (mem_iUnion.mpr ⟨c, h'⟩))
      refine ⟨((i (x c), i (y c)), p c, q c), ⟨hp c, hq c, hne⟩, ?_⟩
      change (i (x c))⁻¹ * i (y c) = i a
      rw [← map_inv, ← map_mul, ha]
    obtain ⟨⟨⟨t, s⟩, u, v⟩, ⟨hu, hv, hn⟩, hts⟩ := closure_minimal hs' hcl hC
    change t⁻¹ * s = i 1 at hts
    rw [map_one, inv_mul_eq_one] at hts
    subst s
    exact hn (congrFun (he.injective (hu.symm.trans hv)) α)
  have hW := isClosed_closure.isOpen_compl.mem_nhds hD
  rw [hi.isInducing.nhds_eq_comap, map_one] at hW
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hW
  exact ⟨W, hw, fun a h x y ha p q hp hq hh ↦
    hs h (subset_closure ⟨x, y, p, q, ha, hp, hq, hh⟩)⟩

/-- The group admits a finite closed cover whose pieces do not contain lifts of opposing
patterns, even allowing countably many exceptional coordinates. -/
public theorem pieces [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G]
    [CountablyTightSpace G] [CompactSpace X] (f : G → X) (hf : Continuous f)
    (e : Pattern → X) (he : IsEmbedding e) :
    ∃ (ι : Type) (C : ι → Set G) (s : Finset ι), (∀ a, IsClosed (C a)) ∧
      (∀ a, ∀ x ∈ C a, ∀ y ∈ C a, ∀ p q : Pattern, f x = e p → f y = e q →
        ¬ {α | p α = q α}.Countable) ∧ ∀ x, ∃ a ∈ s, x ∈ C a := by
  obtain ⟨K, _, _, _, _, _, i, hi, hd⟩ := TbeOp0898.exists_compact_completion G
  obtain ⟨F, hF, ha⟩ := extend i hi hd f hf
  obtain ⟨W, hw, hW⟩ := small i hi F hF e he
  have cover (a : K) : ∃ C ∈ 𝓝 a, IsClosed C ∧ ∀ x ∈ C, ∀ y ∈ C, x⁻¹ * y ∈ W := by
    have hm : Continuous fun p : K × K ↦ p.1⁻¹ * p.2 := by fun_prop
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp
      ((hm.continuousAt (x := (a, a))).preimage_mem_nhds (t := W) (by simpa using hw))
    obtain ⟨C, hc, hC, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hA hB)
    exact ⟨C, hc, hC, fun x hx y hy ↦ hAB
      (show (x, y) ∈ A ×ˢ B from ⟨(hs hx).1, (hs hy).2⟩)⟩
  choose C hC hc hs using cover
  obtain ⟨s, h⟩ := isCompact_univ.elim_finite_subcover (fun a ↦ interior (C a))
    (fun _ ↦ isOpen_interior) (fun a _ ↦ mem_iUnion.mpr ⟨a, mem_interior_iff_mem_nhds.mpr (hC a)⟩)
  refine ⟨K, fun a ↦ i ⁻¹' C a, s, fun a ↦ (hc a).preimage hi.continuous, ?_, ?_⟩
  · intro a x hx y hy p q hp hq
    have ht := hs a (i x) hx (i y) hy
    exact hW (x⁻¹ * y) (by simpa using ht) x y rfl p q
      ((ha x).trans hp) ((ha y).trans hq)
  · intro x
    obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp (h (mem_univ (i x)))
    exact ⟨a, ha, show i x ∈ C a from interior_subset hx⟩

assert_standard_axioms pieces

end TopologyByExample.OpenProblems.Resolved.CompactGraph
