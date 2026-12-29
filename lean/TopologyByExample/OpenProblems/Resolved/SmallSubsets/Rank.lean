/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UltrametricLength

/-!
# A colour of the ranks of an ordinal length

Count the steps following immediate predecessors in the set of ranks.
Above any given rank and below any limit of ranks the colours are
unbounded. Take the maximum colour along the normal form, and use the
same test on the inverse. The length and the one-sided form of this
colouring come from Deklan Webster's solution of TBE-OP-4182.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.SmallSubsets

open Cardinal hiding univ


open UltrametricLength

private def Previous (R : Set Ordinal.{0}) (a b : Ordinal.{0}) :=
  a ∈ R ∧ a < b ∧ ∀ c ∈ R, c < b → c ≤ a

open Classical in
private def rankColour (R : Set Ordinal.{0}) (b : Ordinal.{0}) : ℕ :=
  if h : ∃ a, Previous R a b then rankColour R h.choose + 1 else 0
termination_by b
decreasing_by exact h.choose_spec.2.1

private theorem next_colour {R : Set Ordinal.{0}} {a b : Ordinal.{0}}
    (h : Previous R a b) : rankColour R b = rankColour R a + 1 := by
  have he : ∃ x, Previous R x b := ⟨a,h⟩
  have ha := he.choose_spec
  have heq := le_antisymm (h.2.2 _ ha.1 ha.2.1) (ha.2.2 _ h.1 h.2.1)
  rw [rankColour,dite_eq_left he,heq]

private theorem later_colour {R : Set Ordinal.{0}} {β θ : Ordinal.{0}} (hβ : β < θ)
    (hu : ∀ α < θ, ∃ r ∈ R, α < r ∧ r < θ) (n : ℕ) :
    ∃ r ∈ R, β < r ∧ r < θ ∧ n ≤ rankColour R r := by
  induction n with
  | zero =>
    obtain ⟨r,hr,h₁,h₂⟩ := hu β hβ
    exact ⟨r,hr,h₁,h₂,Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨a,ha,hba,haθ,hn⟩ := ih
    obtain ⟨s,hs,has,hsθ⟩ := hu a haθ
    obtain ⟨b,⟨hb,hab⟩,hmin⟩ := wellFounded_lt.has_min {b | b ∈ R ∧ a < b} ⟨s,hs,has⟩
    have hp : Previous R a b :=
      ⟨ha,hab,fun c hc hcb ↦ le_of_not_gt fun hac ↦ hmin c ⟨hc,hac⟩ hcb⟩
    refine ⟨b,hb,hba.trans hab,(not_lt.mp (hmin s ⟨hs,has⟩)).trans_lt hsθ,?_⟩
    rw [next_colour hp]
    exact Nat.succ_le_succ hn

variable {G : Type} [Group G]

/-- A marker is a rank of high colour. Taking the low part of a
left factor never increases the normal-form test. -/
structure Test (G : Type) [Group G] where
  /-- An ordinal length on the group. -/
  L : Length G
  below : ∀ x, L.rk x < (#G).ord
  /-- The natural number read from the normal form. -/
  d : G → ℕ
  marker : ∀ θ : Cardinal.{0}, ℵ₀ < θ → θ ≤ #G → ∀ β < θ.ord, ∀ n : ℕ,
    ∃ v, β < L.rk v ∧ L.rk v < θ.ord ∧ ∀ w, L.rk w = L.rk v → n < d w
  low : ∀ b, ∀ θ : Ordinal.{0}, 0 < θ →
    ∃ h, L.rk h < θ ∧ ∀ v, L.rk v < θ → d (h * v) ≤ d (b * v)

theorem test_exists (G : Type) [Group G] [Infinite G] : Nonempty (Test G) := by
  obtain ⟨L,hL,-,hu⟩ := exists_length G
  obtain ⟨d,-,hd⟩ := L.exists_rec 0 fun x m ↦ max (rankColour (range L.rk) (L.rk x)) m
  refine ⟨L,hL,d,?_,?_⟩
  · intro θ hθ hθ' β hβ n
    obtain ⟨_,⟨v,rfl⟩,hv,hv',hn⟩ := later_colour (R := range L.rk) hβ
      (fun α hα ↦ by
        obtain ⟨x,hx,hx'⟩ := hu θ hθ hθ' α hα
        exact ⟨_,⟨x,rfl⟩,hx,hx'⟩) (n + 1)
    refine ⟨v,hv,hv',fun w hw ↦ ?_⟩
    have hne : w ≠ 1 := by
      rintro rfl
      rw [(L.rk_eq_zero 1).mpr rfl,eq_comm] at hw
      exact not_lt_zero (hw ▸ hv)
    rw [hd w hne,hw]
    exact hn.trans (le_max_left _ _)
  intro b θ hθ
  exact L.exists_low b hθ (fun x y ↦ d y ≤ d x) (fun _ ↦ le_rfl)
    fun x y hx hy ↦ hy.trans (hd x hx ▸ le_max_right _ _)

end TopologyByExample.OpenProblems.Resolved.SmallSubsets
