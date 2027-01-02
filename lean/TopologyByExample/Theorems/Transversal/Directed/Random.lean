/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Principles
public import TopologyByExample.Theorems.Transversal.Directed.EventIdeals
public import TopologyByExample.Theorems.Transversal.Directed.Threshold
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The first uncountable power can already lose both dichotomies below 𝔟

Consequences of the principles in the random extension. The mixed
product example has strongly Fréchet–Urysohn α₃ factors. The single
power example has a countably infinite Fréchet–Urysohn base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.RandomPrinciples

open CardinalCharacteristics Transversal DirectedIdeals

theorem bounding (h : RandomPrinciples) : boundingNumber = 𝔠 := by
  have h₂ : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  exact boundingNumber_le_continuum.antisymm
    ((h.2.1.trans h₂).le.trans (Order.succ_le_of_lt h.2.2.1))

/-- A simultaneous obstruction by strongly directed ideals, with the
additional data for topological realisation. -/
theorem family (h : RandomPrinciples) :
    ∃ (I : Type) (J : I → Set (Set ℕ)), #I = ℵ₁ ∧ (∀ i, Good (J i)) ∧
      (∀ E, (∀ i, E ∈ J i) → E.Finite) ∧ (∀ i, Nonempty (Bounds (J i))) ∧ Nonempty Supply := by
  obtain ⟨D, hd⟩ := h.1
  obtain ⟨I, J, hi, hj, hf⟩ := exists_directed hd h.2.1 h.2.2.1 h.2.2.2
  have hb := boundingNumber_le_dominatingNumber.antisymm
    (dominatingNumber_le_continuum.trans_eq h.bounding.symm)
  exact ⟨I, J, hi, hj, hf, fun i ↦ (hj i).bounds h.bounding, supply_of_eq hb⟩

/-- At this obstruction all four lower bounds are ℵ₁. -/
theorem cardinals (h : RandomPrinciples) :
    pseudoIntersectionNumber = ℵ₁ ∧ towerNumber = ℵ₁ ∧ distributivityNumber = ℵ₁ ∧
      groupwiseDensityNumber = ℵ₁ ∧ ℵ₁ < boundingNumber ∧ boundingNumber = 𝔠 := by
  obtain ⟨I, J, hi, hj, hf, -⟩ := h.family
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq hi.symm)
  have hg := (groupwise_le hj hf).trans_eq hi
  have hh := distributivityNumber_le_groupwiseDensityNumber.trans hg
  have ht := towerNumber_le_distributivityNumber.trans hh
  have ht' := aleph_one_le_pseudoIntersectionNumber.trans pseudoIntersectionNumber_le_towerNumber
  have hd := ht'.trans towerNumber_le_distributivityNumber
  exact ⟨(pseudoIntersectionNumber_le_towerNumber.trans ht).antisymm
    aleph_one_le_pseudoIntersectionNumber, ht.antisymm ht', hh.antisymm hd,
    hg.antisymm (hd.trans distributivityNumber_le_groupwiseDensityNumber), h.2.2.1, h.bounding⟩

/-- Both dichotomies can fail at one point of a product of ℵ₁ spaces
each with α₃ and the unrestricted full dichotomy. -/
theorem product (h : RandomPrinciples) :
    ∃ (I : Type) (Y : I → Type) (_ : ∀ i, TopologicalSpace (Y i)), #I = ℵ₁ ∧
      (∀ i, Countable (Y i) ∧ T2Space (Y i) ∧ AlmostDiscreteSpace (Y i) ∧
        StronglyFrechetUrysohn (Y i) ∧ Space .three (Y i) ∧
        UnrestrictedFullTransversalDichotomy (Y i)) ∧
      ∃ x : ∀ i, Y i, ¬FullAt x ∧ ¬PartialAt x := by
  obtain ⟨I, J, hi, hj, hf, he, ⟨P⟩⟩ := h.family
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq hi.symm)
  let B (i) := (he i).some
  refine ⟨I, fun i ↦ (B i).X P, fun _ ↦ inferInstance, hi, fun i ↦ ?_,
    fun i ↦ (B i).apex P, mixed B P hj hf⟩
  have hG := (B i).ground P
  exact ⟨hG.countable, hG.hausdorff, hG.almostDiscrete, (B i).positive P (hj i)⟩

/-- A countably infinite almost discrete Hausdorff Fréchet–Urysohn base
with both first failures at ℵ₁, already at constant tuples. -/
theorem both (h : RandomPrinciples) :
    ∃ _ : TopologicalSpace ℕ, T2Space ℕ ∧ FrechetUrysohnSpace ℕ ∧ AlmostDiscreteSpace ℕ ∧
      ¬Space .four ℕ ∧ UnrestrictedFullTransversalDichotomy ℕ ∧ PartialTransversalDichotomy ℕ ∧
      ∀ K : Type, (FullTransversalDichotomy (K → ℕ) ↔ #K < ℵ₁) ∧
        (UnrestrictedFullTransversalDichotomy (K → ℕ) ↔ #K < ℵ₁) ∧
        (PartialTransversalDichotomy (K → ℕ) ↔ #K < ℵ₁) ∧
        (ℵ₁ ≤ #K → ¬FullAt (fun _ : K ↦ (0 : ℕ)) ∧ ¬PartialAt (fun _ : K ↦ (0 : ℕ))) := by
  obtain ⟨I, J, hi, hj, hf, he, ⟨P⟩⟩ := h.family
  exact simultaneous hi h.2.2.1 hj hf (fun i ↦ (he i).some) P

assert_standard_axioms product
assert_standard_axioms both

end TopologyByExample.Alpha.RandomPrinciples
