/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Regions
public import TopologyByExample.Theorems.CofinalitySpectrum.Recursion

/-!
# Countable sampling from nonempty closed Gδ sets

If we can choose a label and a smaller region in every region, then a countable family
of labels admitting the same smaller region samples it densely in the ambient space.
Failure would yield an uncountable free sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

variable {Y : Type}

private structure Pick (X Y : Type) [TopologicalSpace X] where
  y : Y
  start : Region X
  stop : Region X
  early : Set X

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- If every region admits an option, a single output region lies in the closure
of the points of countably many options which all admit it as output. -/
theorem countable_sample (A : Region X) (x : Y → X) (P : Y → Region X → Prop)
    (mono : ∀ y ⦃B E⦄, B ≤ E → P y E → P y B)
    (many : ∀ E ≤ A, ∃ y, x y ∈ E.val ∧ ∃ H ≤ E, P y H) :
    ∃ Q ≤ A, ∃ S : Set Y, S.Countable ∧ Q.val ⊆ closure (x '' S) ∧ ∀ y ∈ S, P y Q := by
  classical
  by_contra hn
  obtain ⟨y, _, _, _, _⟩ := many A le_rfl
  have : Nonempty (Pick X Y) := ⟨⟨y, A, A, ∅⟩⟩
  let Valid (_ : OrdinalCombinatorics.OmegaOne) (p : Pick X Y) :=
    p.start ≤ A ∧ p.stop ≤ p.start ∧ P p.y p.stop ∧ x p.y ∈ p.start.val ∧
      IsClosed p.early ∧ Disjoint p.early p.start.val
  let R (p q : Pick X Y) := q.start ≤ p.stop ∧ x p.y ∈ q.early
  have step (i) (f : Iio i → Pick X Y) (hf : ∀ j, Valid j.val (f j))
      (hd : ∀ ⦃j k⦄, j < k → R (f j) (f k)) : ∃ p, Valid i p ∧ ∀ j, R (f j) p := by
    have hanti : Antitone (fun j ↦ (f j).stop) := by
      intro j k hjk
      rcases hjk.eq_or_lt with rfl | hlt
      · exact le_rfl
      exact (hf k).2.1.trans (hd hlt).1
    obtain ⟨E, he, hE⟩ := Region.lower_below A _ hanti fun j ↦ (hf j).2.1.trans (hf j).1
    let S := range fun j ↦ (f j).y
    let C := closure (x '' S)
    have hc : IsClosed C := isClosed_closure
    have hsub : ¬E.val ⊆ C := by
      intro e
      refine hn ⟨E, he, S, countable_range _, e, ?_⟩
      rintro _ ⟨j, rfl⟩
      exact mono _ (hE j) (hf j).2.2.1
    obtain ⟨z, hz, hz'⟩ := not_subset.mp hsub
    obtain ⟨B, hb, hbc⟩ := E.shrink hc.isOpen_compl ⟨z, hz, hz'⟩
    obtain ⟨v, hv, H, hh, hP⟩ := many B (hb.trans he)
    refine ⟨⟨v, B, H, C⟩, ⟨hb.trans he, hh, hP, hv, hc, disjoint_left.2 ?_⟩,
      fun j ↦ ⟨hb.trans (hE j), subset_closure ⟨_, mem_range_self j, rfl⟩⟩⟩
    exact fun _ h₁ h₂ ↦ hbc h₂ h₁
  obtain ⟨f, hf, hr⟩ := CofinalitySpectrum.sequence_of_step Valid R step
  have hfree : IsFreeSeq (fun i ↦ x (f i).y) := by
    intro i
    refine (hf i).2.2.2.2.2.mono (closure_minimal ?_ (hf i).2.2.2.2.1)
      (closure_minimal ?_ (f i).start.property.2.1)
    · rintro _ ⟨j, hj, rfl⟩
      exact (hr hj).2
    rintro _ ⟨j, hj, rfl⟩
    rcases (mem_Ici.mp hj).eq_or_lt with rfl | hlt
    · exact (hf _).2.2.2.1
    exact ((hr hlt).1.trans (hf i).2.1 : (f j).start.val ⊆ (f i).start.val) (hf j).2.2.2.1
  exact not_countablyTightSpace_of_isFreeSeq hfree inferInstance

end TopologyByExample.PfaCharacter
