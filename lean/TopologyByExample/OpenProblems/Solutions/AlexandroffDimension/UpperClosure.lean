/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.AlexPoset

/-!
# Large inductive dimension at a closed set in an upper-set space

In a partial order with the upper-set (Alexandroff) topology, every set `F` has a smallest open
neighbourhood, its upper closure `↑F`. So in the definition of `Ind_F(X) ≤ k + 1` the worst open
set is `U = ↑F`, and the only admissible `V` is then `↑F` itself: `Ind_F(X) ≤ k + 1` holds exactly
when the frontier of `↑F` has `Ind ≤ k` (`largeIndAtClosedLe_succ_iff`), and `Ind_F(X) ≤ 0`
exactly when that frontier is empty (`largeIndAtClosedLe_zero_iff`). Likewise
`Ind(X) ≤ k + 1` as soon as every such frontier has `Ind ≤ k` (`largeInd_succ_of_upperClosure`).

These observations are elementary and the proofs are the agents' own; they are not claimed as new
and have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

/-- If `Ind(X) ≤ m` with `m > 0`, then `Ind_F(X) ≤ m` for every closed `F`. -/
theorem largeIndAtClosedLe_of_largeInd {X : Type} [TopologicalSpace X] {m : ℕ} (hm : 0 < m)
    (h : LargeInductiveDimLe m X) {F : Set X} (hF : IsClosed F) : LargeIndAtClosedLe m X F := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  intro U hU hFU
  obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
  exact ⟨V, hV, hFV, hVU, Or.inr ⟨k.succ_pos, by simpa using hfr⟩⟩

variable {α : Type} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- The upper closure of a set is open. -/
theorem isOpen_upperClosure (F : Set α) : IsOpen (upperClosure F : Set α) :=
  isOpen_iff.2 (upperClosure F).upper

/-- An open set containing `F` contains the upper closure of `F`. -/
theorem upperClosure_subset_of_isOpen {F U : Set α} (hU : IsOpen U) (hFU : F ⊆ U) :
    (upperClosure F : Set α) ⊆ U := by
  intro y hy
  obtain ⟨f, hf, hfy⟩ := mem_upperClosure.1 hy
  exact isOpen_iff.1 hU hfy (hFU hf)

/-- An open set between `F` and its upper closure is the upper closure. -/
theorem eq_upperClosure_of_isOpen {F V : Set α} (hV : IsOpen V) (hFV : F ⊆ V)
    (hVW : V ⊆ upperClosure F) : V = upperClosure F :=
  hVW.antisymm (upperClosure_subset_of_isOpen hV hFV)

/-- `Ind_F(X) ≤ k + 1` iff the frontier of the upper closure of `F` has `Ind ≤ k`. -/
theorem largeIndAtClosedLe_succ_iff {F : Set α} {k : ℕ} :
    LargeIndAtClosedLe (k + 1) α F ↔
      LargeInductiveDimLe k (frontier (upperClosure F : Set α)) := by
  constructor
  · intro h
    obtain ⟨V, hV, hFV, hVW, hk⟩ := h _ (isOpen_upperClosure F) subset_upperClosure
    obtain rfl := eq_upperClosure_of_isOpen hV hFV hVW
    rcases hk with ⟨h0, -⟩ | ⟨-, hk⟩
    · omega
    · simpa using hk
  · intro h U hU hFU
    exact ⟨_, isOpen_upperClosure F, subset_upperClosure, upperClosure_subset_of_isOpen hU hFU,
      Or.inr ⟨k.succ_pos, by simpa using h⟩⟩

/-- `Ind_F(X) ≤ 0` iff the frontier of the upper closure of `F` is empty. -/
theorem largeIndAtClosedLe_zero_iff {F : Set α} :
    LargeIndAtClosedLe 0 α F ↔ frontier (upperClosure F : Set α) = ∅ := by
  constructor
  · intro h
    obtain ⟨V, hV, hFV, hVW, hk⟩ := h _ (isOpen_upperClosure F) subset_upperClosure
    obtain rfl := eq_upperClosure_of_isOpen hV hFV hVW
    rcases hk with ⟨-, hk⟩ | ⟨h0, -⟩
    · exact hk
    · omega
  · intro h U hU hFU
    exact ⟨_, isOpen_upperClosure F, subset_upperClosure, upperClosure_subset_of_isOpen hU hFU,
      Or.inl ⟨rfl, h⟩⟩

/-- `Ind(X) ≤ k + 1` as soon as the frontier of the upper closure of every closed set has
`Ind ≤ k`. -/
theorem largeInd_succ_of_upperClosure {k : ℕ}
    (H : ∀ F : Set α, IsClosed F → LargeInductiveDimLe k (frontier (upperClosure F : Set α))) :
    LargeInductiveDimLe (k + 1) α := fun F _ hF hU hFU =>
  ⟨_, isOpen_upperClosure F, subset_upperClosure, upperClosure_subset_of_isOpen hU hFU, H F hF⟩

/-- A configuration `IndConfig k p q` all of whose points lie in a subset `S` gives
`Ind(S) > k`. -/
theorem not_largeInd_subtype_of_config (k : ℕ) (S : Set α) (p q : ℕ → α)
    (hp : ∀ i, p i ∈ S) (hq : ∀ j, q j ∈ S) (hc : IndConfig k p q) :
    ¬ LargeInductiveDimLe k S := by
  refine not_largeInd_of_config k (fun i => ⟨p i, hp i⟩) (fun j => ⟨q j, hq j⟩)
    ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i hi a ha
    exact Subtype.ext (hc.min i hi a.val ha)
  · intro i hi j hj h
    exact hc.inj i hi j hj (congrArg Subtype.val h)
  · intro i j h1 h2 h3
    exact hc.le i j h1 h2 h3
  · intro i j h1 h2 h3
    exact hc.not_le i j h1 h2 h3
  · intro j j' h1 h2 h3
    exact hc.mono j j' h1 h2 h3

end TopologyByExample.OpenProblems.Solutions.AlexPoset
