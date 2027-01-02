/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Models
public import TopologyByExample.Theorems.Transversal.Towers.Quotient
public import TopologyByExample.Theorems.Transversal.Towers.Compactum
public import TopologyByExample.Theorems.Transversal.Towers.Small
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Large branch compactifications at the same cardinal values

The comparison also records the two transversal dichotomies on
both sides of the deletion quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open PsiPartitions ScaleSets SelectionPrinciples CardinalCharacteristics
open Forcing RowBounds RowGraphs

/-- Adding the finite labels switches two adjacent gaps, while leaving the
truth values of both transversal dichotomies unchanged. -/
def Switches (X : Set (ℕ → ℕ)) : Prop :=
  let Y := rangeCode '' X
  let L := ScaleSets.finiteSupport ∪ Y
  let A := (branches L).compactum
  let B := (branches Y).compactum
  GerlitsNagy L ∧ ¬PseudonormalSpace (branches L).Space ∧
    PseudonormalSpace (branches Y).Space ∧
    Space .two A ∧ ¬Space .half A ∧ Space .three B ∧ ¬Space .two B ∧
    (∀ T ∈ ({L, Y} : Set (Set Bits)),
      let K := (branches T).compactum
      #T = #X ∧ #K = #X ∧ #(cbDerivedSet (univ : Set K)) = #X ∧
      cbDerivedSetIter 2 (univ : Set K) = {∞} ∧ cbDerivedSetIter 3 (univ : Set K) = ∅ ∧
      ¬FullTransversalDichotomy K ∧ PartialTransversalDichotomy K) ∧
    ∃ q : A → B, Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
      (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧ Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞}))

theorem switches {X : Set (ℕ → ℕ)} (h : GeneralizedTower X) : Switches X := by
  obtain ⟨-, -, hγ, hp, hp', ha, ha', hb, hb', q, hc, hm, hs, hi, -, -, -, ht, hf⟩ :=
    generalized_tower_quotient h
  refine ⟨hγ, hp, hp', ha, ha', hb, hb', ?_, q, hc, hm, hs, hi, ht, hf⟩
  intro T hT
  obtain ⟨hl, -, hk, hd, h₂, h₃⟩ := generalized_tower_size h T hT
  refine ⟨hl, hk, hd, h₂, h₃, ?_⟩
  rcases hT with rfl | hT
  · exact ⟨fun hu ↦ ha' (half_of_two_full ha hu), partial_of_three (two_three ha)⟩
  rw [mem_singleton_iff.mp hT]
  exact ⟨not_full_generalizedTower h, partial_of_three hb⟩

/-- Same values throughout Cichoń's diagram. On one side either of the
two positive conditions forces a small branch family. On the other the
very same family answering the interval question yields the quotient. -/
theorem tower_comparison :
    (Nonempty (ConsistentWithZFC (SetTheory.CohenRowTraces.Hypothesis ∧
        meagreUniformityNumber = ℵ₁)) ∧
      ((SetTheory.CohenRowTraces.Hypothesis ∧ meagreUniformityNumber = ℵ₁) →
        Diagram ∧ ∀ T : Set Bits,
          Space .two (branches T).compactum ∨ PseudonormalSpace (branches T).Space →
          #T ≤ ℵ₁)) ∧
    (Nonempty (ConsistentWithZFC (RowBounds.Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧
        ℵ₁ < meagreCoveringNumber)) ∧
      ((RowBounds.Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧ ℵ₁ < meagreCoveringNumber) →
        Diagram ∧ ∃ X : Set (ℕ → ℕ), ℵ₁ < #X ∧ #X = 𝔠 ∧ GeneralizedTower X ∧ CofiniteScale X ∧
          ExceedancePartitions X ∧ Switches X)) := by
  obtain ⟨⟨h, hn⟩, hp, hc⟩ := exceedance_comparison
  refine ⟨⟨h, fun H ↦ ⟨(hn H).1, fun _ ht ↦
    ht.elim (small_of_two H.1.1) (small_of_pseudonormal H.1.1)⟩⟩, hp, fun H ↦ ?_⟩
  obtain ⟨hd, X, hlt, he, hg, hs, hx⟩ := hc H
  exact ⟨hd, X, hlt, he, hg, hs, hx, switches hg⟩

assert_standard_axioms tower_comparison

end TopologyByExample.Alpha.Branch
