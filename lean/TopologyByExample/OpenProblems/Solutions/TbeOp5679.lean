/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5679: the first uncountable ordinal has the homeomorphism fixed-point property

We prove `FrontierMined.PartialMatchOmegaOneHasHomeomorphismFixedPointProperty`: every
homeomorphism `h` of `ω₁` has a fixed point. Since countable sets of countable ordinals are
bounded, there is an increasing sequence `t₀ < t₁ < ⋯` such that `h` and `h⁻¹` map `[0, tₙ]` below
`tₙ₊₁`. Let `μ` be its supremum. Then `h` and `h⁻¹` map `[0, μ)` into itself, and `μ` lies in the
closure of the `tₙ`, so by continuity `h⁻¹ μ ≤ μ`. If `h⁻¹ μ < μ` then
`μ = h (h⁻¹ μ) < μ`, which is absurd; hence `h⁻¹ μ = μ` and `h μ = μ`. This is the usual
closing-off argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5679

open TopologyByExample TopologyByExample.OpenProblems Set Order

/-- A homeomorphism of `ω₁` mapping every point below `μ` below `μ`, where `μ` lies in the
closure of a set of points below it, satisfies `h μ ≤ μ`. -/
private theorem le_of_mapsTo (h : OmegaOne ≃ₜ OmegaOne) {s : Set OmegaOne} {μ : OmegaOne}
    (hs : ∀ x ∈ s, x < μ) (hmem : μ ∈ closure s) (hmaps : ∀ β < μ, h β < μ) : h μ ≤ μ := by
  have himg : h μ ∈ closure (h '' s) := mem_closure_image h.continuous.continuousAt hmem
  refine closure_minimal (t := Iic μ) ?_ isClosed_Iic himg
  rintro _ ⟨x, hx, rfl⟩
  exact (hmaps _ (hs x hx)).le

/-- TBE-OP-5679 holds: every homeomorphism of `ω₁` fixes the supremum of a closing-off
sequence. -/
theorem proved : FrontierMined.PartialMatchOmegaOneHasHomeomorphismFixedPointProperty := by
  refine ⟨fun h ↦ ?_⟩
  have hb : ∀ y : OmegaOne, ∃ b, ∀ z ≤ y, h z ≤ b ∧ h.symm z ≤ b := fun y ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (((OmegaOne.countable_Iic y).image h).union ((OmegaOne.countable_Iic y).image h.symm))
    exact ⟨b, fun z hz ↦ ⟨hb (Or.inl ⟨z, hz, rfl⟩), hb (Or.inr ⟨z, hz, rfl⟩)⟩⟩
  choose b hb using hb
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ y ↦ succ (max y (b y))) n
  have hts : ∀ n, t (n + 1) = succ (max (t n) (b (t n))) := fun _ ↦ rfl
  have hstep : ∀ n, t n < t (n + 1) ∧ b (t n) < t (n + 1) := fun n ↦ by
    rw [hts]
    exact ⟨(le_max_left _ _).trans_lt (lt_succ _), (le_max_right _ _).trans_lt (lt_succ _)⟩
  have hmono : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ (hstep n).1
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  have hlt : ∀ n, t n < ⨆ n, t n := fun n ↦
    (hmono n.lt_succ_self).trans_le (le_ciSup hbdd (n + 1))
  have hex : ∀ β < ⨆ n, t n, ∃ n, β < t n := fun β hβ ↦ exists_lt_of_lt_ciSup hβ
  have hmem : (⨆ n, t n) ∈ closure (range t) :=
    (isLUB_ciSup hbdd).mem_closure (range_nonempty t)
  generalize ⨆ n, t n = μ at hlt hex hmem
  have hmaps : ∀ β < μ, h β < μ ∧ h.symm β < μ := fun β hβ ↦ by
    obtain ⟨n, hn⟩ := hex β hβ
    have := hb (t n) β hn.le
    exact ⟨this.1.trans_lt ((hstep n).2.trans (hlt (n + 1))),
      this.2.trans_lt ((hstep n).2.trans (hlt (n + 1)))⟩
  have hs : ∀ x ∈ range t, x < μ := by
    rintro _ ⟨n, rfl⟩
    exact hlt n
  have h2 : h.symm μ ≤ μ := le_of_mapsTo h.symm hs hmem fun β hβ ↦ (hmaps β hβ).2
  refine ⟨μ, ?_⟩
  rcases h2.lt_or_eq with h2 | h2
  · have := (hmaps _ h2).1
    simp at this
  · have := congrArg h h2
    simpa using this.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5679
