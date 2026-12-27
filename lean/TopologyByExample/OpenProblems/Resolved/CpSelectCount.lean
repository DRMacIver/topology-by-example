/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Algebra.Order.Floor.Ring

/-!
# Countability forced by integer interpolation

Require the values at any two distinct points of A to be at least one
unit apart. Each requirement is closed in Cₚ(X). If all positive integer
assignments lift from countable subsets of A, every countable collection
of requirements can be met. Lindelöfness gives one function meeting them
all, so its integer part embeds A into the integers.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSelect

/-- Positive integer interpolation on all countable subsets of A forces A
to be countable if the pointwise function space is Lindelöf. -/
public theorem countable_of_lifts {X : Type} [TopologicalSpace X] [LindelofSpace (CpSpace X)]
    (A : Set X) (h : ∀ B : Set X, B.Countable → B ⊆ A → ∀ u : B → ℕ,
      ∃ f : CpSpace X, ∀ b : B, f.val b.val = (u b : ℝ) + 1) : A.Countable := by
  let P := {p : X × X // p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 ≠ p.2}
  let s (p : P) := p.val.1
  let t (p : P) := p.val.2
  let F (p : P) := {f : CpSpace X | f.val (s p) + 1 ≤ f.val (t p)} ∪
    {f : CpSpace X | f.val (t p) + 1 ≤ f.val (s p)}
  have ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  have hc (p : P) : IsClosed (F p) :=
    (isClosed_le ((ev _).add continuous_const) (ev _)).union
      (isClosed_le ((ev _).add continuous_const) (ev _))
  have step (C : Set P) (hC : C.Countable) : (univ ∩ ⋂ p ∈ C, F p).Nonempty := by
    let B := s '' C ∪ t '' C
    have hb : B.Countable := (hC.image s).union (hC.image t)
    have hs : B ⊆ A := by
      rintro _ (⟨p, -, rfl⟩ | ⟨p, -, rfl⟩)
      · exact p.property.1
      · exact p.property.2.1
    obtain ⟨u, hu⟩ := Set.countable_iff_exists_injective.mp hb
    obtain ⟨f, hf⟩ := h B hb hs u
    refine ⟨f, mem_univ _, mem_iInter₂.mpr fun p hp ↦ ?_⟩
    let a : B := ⟨s p, Or.inl (mem_image_of_mem s hp)⟩
    let b : B := ⟨t p, Or.inr (mem_image_of_mem t hp)⟩
    have hne : u a ≠ u b := hu.ne fun he ↦ p.property.2.2 (congrArg Subtype.val he)
    rcases lt_or_gt_of_ne hne with hl | hg
    · left
      change f.val a.val + 1 ≤ f.val b.val
      rw [hf a, hf b]
      have hle : (u a : ℝ) + 1 ≤ (u b : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hl
      linarith
    · right
      change f.val b.val + 1 ≤ f.val a.val
      rw [hf b, hf a]
      have hle : (u b : ℝ) + 1 ≤ (u a : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hg
      linarith
  obtain ⟨f, -, hf⟩ := isLindelof_univ.inter_iInter_nonempty F hc step
  let r (x : A) := ⌊f.val x.val⌋
  have hi : Function.Injective r := by
    intro a b he
    change ⌊f.val a.val⌋ = ⌊f.val b.val⌋ at he
    apply Subtype.ext
    by_contra hne
    let p : P := ⟨(a.val, b.val), a.property, b.property, hne⟩
    have ha := Int.lt_floor_add_one (f.val a.val)
    have hb := Int.lt_floor_add_one (f.val b.val)
    rcases mem_iInter.mp hf p with hlt | hgt
    · change f.val a.val + 1 ≤ f.val b.val at hlt
      rw [← he] at hb
      linarith [Int.floor_le (f.val a.val)]
    · change f.val b.val + 1 ≤ f.val a.val at hgt
      rw [he] at ha
      linarith [Int.floor_le (f.val b.val)]
  exact Set.countable_coe_iff.mp hi.countable

end TopologyByExample.OpenProblems.Resolved.CpSelect
