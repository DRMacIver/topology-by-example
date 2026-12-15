/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals

/-!
# A closure-free square sequence on `ω₂` and its walks

`SquareOmegaOne` is a closure-free variant of Jensen's principle `□_{ω₁}`: a `C`-sequence
`⟨C_β : β < ω₂⟩` with `C_β` a cofinal subset of `β`, every proper initial segment of every `C_β`
countable (so `C_β` has order type at most `ω₁`), and coherent at accumulation points:
`C_μ = C_β ∩ μ` whenever `μ < β` is an accumulation point of `C_β`. Unlike `□_{ω₁}`, the sets
`C_β` are not required to be closed. No equivalence with `□_{ω₁}` is claimed or used.

For a `C`-sequence `C`, the walk from `η` down to `ξ ≤ η` repeatedly moves to the least element
of `C_η` that is `≥ ξ` (`nxt C ξ η`). `rho2 C ξ η` is the number of steps of this walk. The file
develops the basic properties of `nxt` and `rho2` for a square sequence.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Chapter 7
  (the function `ρ₂`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.SquareSequence

/-- `μ` is an accumulation point of `S` (the least element is vacuously one). -/
def IsAcc (S : Set Omega2) (μ : Omega2) : Prop := ∀ ν < μ, ∃ c ∈ S, ν < c ∧ c < μ

/-- A closure-free square sequence on `ω₂`: each `C β` is a cofinal subset of `β` whose proper
initial segments are countable, and `C μ = C β ∩ μ` at every accumulation point `μ < β` of
`C β`. -/
structure IsSquareSeq (C : Omega2 → Set Omega2) : Prop where
  /-- `C β` lies below `β`. -/
  subset : ∀ β, C β ⊆ Iio β
  /-- `C β` is cofinal in `β`. -/
  cofinal : ∀ ξ β, ξ < β → ∃ c ∈ C β, ξ ≤ c
  /-- Proper initial segments of `C β` are countable. -/
  countable : ∀ β, ∀ c ∈ C β, (C β ∩ Iio c).Countable
  /-- Coherence at accumulation points. -/
  coherent : ∀ β μ, μ < β → IsAcc (C β) μ → C μ = C β ∩ Iio μ

/-- The principle `□_{ω₁}`, in a closure-free form: some `C`-sequence on `ω₂` is a square
sequence (`IsSquareSeq`). This is a variant of Jensen's `□_{ω₁}`, not literally the same
statement: the sets `C β` are not required to be closed. -/
def SquareOmegaOne : Prop := ∃ C : Omega2 → Set Omega2, IsSquareSeq C

/-- Unbounded subsets of `ω₂` have the same cardinality-bound property as countable ones: a set
of size at most `ℵ₁` is bounded. -/
theorem exists_gt_of_mk_le_aleph1 {S : Set Omega2} (hS : #S ≤ ℵ₁) : ∃ b, ∀ s ∈ S, s < b := by
  by_contra h
  have hcof : IsCofinal S := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, hx⟩
  have h1 := Order.cof_le hcof
  rw [cof_omega2] at h1
  exact (lt_succ ℵ₁).not_ge (h1.trans hS)

/-! ### The step function -/

/-- The first step of the walk from `η` towards `ξ`: the least element of `C η` in `[ξ, η)`
(and `ξ` itself when there is none). -/
def nxt (C : Omega2 → Set Omega2) (ξ η : Omega2) : Omega2 :=
  open Classical in
  if h : (C η ∩ Ico ξ η).Nonempty then wellFounded_lt.min _ h else ξ

theorem nxt_lt (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : ξ < η) : nxt C ξ η < η := by
  unfold nxt
  split_ifs with h'
  · exact (wellFounded_lt.min_mem _ h').2.2
  · exact h

section Square

variable {C : Omega2 → Set Omega2}

theorem nonempty_inter_Ico (hC : IsSquareSeq C) {ξ η : Omega2} (h : ξ < η) :
    (C η ∩ Ico ξ η).Nonempty := by
  obtain ⟨c, hc, hξc⟩ := hC.cofinal ξ η h
  exact ⟨c, hc, hξc, hC.subset η hc⟩

theorem nxt_mem (hC : IsSquareSeq C) {ξ η : Omega2} (h : ξ < η) : nxt C ξ η ∈ C η := by
  have h' := nonempty_inter_Ico hC h
  simp only [nxt, h', ↓reduceDIte]
  exact (wellFounded_lt.min_mem _ h').1

theorem le_nxt (hC : IsSquareSeq C) {ξ η : Omega2} (h : ξ < η) : ξ ≤ nxt C ξ η := by
  have h' := nonempty_inter_Ico hC h
  simp only [nxt, h', ↓reduceDIte]
  exact (wellFounded_lt.min_mem _ h').2.1

theorem nxt_le (hC : IsSquareSeq C) {ξ η c : Omega2} (h : ξ < η) (hc : c ∈ C η) (hξc : ξ ≤ c) :
    nxt C ξ η ≤ c := by
  have h' := nonempty_inter_Ico hC h
  simp only [nxt, h', ↓reduceDIte]
  exact not_lt.mp (wellFounded_lt.not_lt_min (C η ∩ Ico ξ η) (x := c) ⟨hc, hξc, hC.subset η hc⟩)

/-- If no point of `C η` lies in `[ξ, ξ')`, the first steps from `ξ` and `ξ'` agree. -/
theorem nxt_eq_of_empty (hC : IsSquareSeq C) {ξ ξ' η : Omega2} (hξ : ξ ≤ ξ') (hη : ξ' < η)
    (hempty : ∀ c ∈ C η, ξ ≤ c → ¬ c < ξ') : nxt C ξ η = nxt C ξ' η := by
  have hξη : ξ < η := hξ.trans_lt hη
  refine le_antisymm (nxt_le hC hξη (nxt_mem hC hη) ?_) ?_
  · exact hξ.trans (le_nxt hC hη)
  · refine nxt_le hC hη (nxt_mem hC hξη) ?_
    by_contra hlt
    push Not at hlt
    exact hempty _ (nxt_mem hC hξη) (le_nxt hC hξη) hlt

end Square

/-! ### Number of steps -/

/-- `rho2 C ξ η` is the number of steps of the walk from `η` down to `ξ` along `nxt C`
(and `0` when `η ≤ ξ`). -/
def rho2 (C : Omega2 → Set Omega2) (ξ : Omega2) : Omega2 → ℕ :=
  wellFounded_lt.fix fun η IH ↦ if h : ξ < η then 1 + IH (nxt C ξ η) (nxt_lt C h) else 0

theorem rho2_eq (C : Omega2 → Set Omega2) (ξ η : Omega2) :
    rho2 C ξ η = if ξ < η then 1 + rho2 C ξ (nxt C ξ η) else 0 := by
  rw [rho2, WellFounded.fix_eq]
  split_ifs <;> rfl

theorem rho2_of_lt (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : ξ < η) :
    rho2 C ξ η = 1 + rho2 C ξ (nxt C ξ η) := by
  rw [rho2_eq]
  split_ifs
  rfl

theorem rho2_of_le (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : η ≤ ξ) : rho2 C ξ η = 0 := by
  rw [rho2_eq]
  split_ifs with h'
  · exact absurd h' (not_lt.mpr h)
  · rfl

@[simp]
theorem rho2_self (C : Omega2 → Set Omega2) (ξ : Omega2) : rho2 C ξ ξ = 0 :=
  rho2_of_le C le_rfl

theorem one_le_rho2 (C : Omega2 → Set Omega2) {ξ η : Omega2} (h : ξ < η) : 1 ≤ rho2 C ξ η := by
  rw [rho2_of_lt C h]
  omega

end TopologyByExample.SquareSequence
