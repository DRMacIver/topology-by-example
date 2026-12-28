/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarLimits
public import TopologyByExample.Spaces.CanjarPPoint
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# A common pseudointersection in a countable power

A point nearly containing a fixed set in every row can change on only
finitely many columns of that set, per active row, in moving to another
such point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} {A : Set ℕ} {x y : Power p J}

/-- Each row contains the given pseudointersection up to finitely many positions. -/
def Thick (A : Set ℕ) (x : Power p J) : Prop :=
  ∀ j, (A \ ones (x j).val).Finite

/-- A P-point gives one common pseudointersection for all rows of each
point of a countable set. -/
theorem PPoint.thick [Countable J] (hp : PPoint p)
    {T : Set (Power p J)} (ht : T.Countable) :
    ∃ A ∈ p, ∀ x ∈ T, Thick A x := by
  have : Countable T := ht.to_subtype
  cases isEmpty_or_nonempty (T × J) with
  | inl h =>
    exact ⟨univ, univ_mem (f := p.toFilter), fun x hx j ↦
      isEmptyElim (⟨⟨x, hx⟩, j⟩ : T × J)⟩
  | inr h =>
    obtain ⟨e, he⟩ := Countable.exists_injective_nat (T × J)
    let F (d : T × J) := ones (d.1.val d.2).val
    obtain ⟨A, ha, hA⟩ := hp (F ∘ invFun e) (fun i ↦
      ((invFun e i).1.val (invFun e i).2).property)
    refine ⟨A, ha, fun x hx j ↦ ?_⟩
    obtain ⟨i, hi⟩ := invFun_surjective he (⟨x, hx⟩, j)
    have hf := hA i
    rw [comp_apply, hi] at hf
    exact hf

/-- Differences between two thick points occur in finitely many columns of
the common set in each fixed row. -/
theorem Thick.finite_changes (hx : Thick A x) (hy : Thick A y) (j : J) :
    {k ∈ A | (x j).val k ≠ (y j).val k}.Finite := by
  apply ((hx j).union (hy j)).subset
  rintro k ⟨hk, h⟩
  by_cases h₁ : (x j).val k = true
  · exact Or.inr ⟨hk, fun h₂ ↦ h (h₁.trans (Eq.symm h₂))⟩
  · exact Or.inl ⟨hk, h₁⟩

variable [Countable J]

/-- Agreement on a sufficiently large prefix gives agreement on the forbidden
columns in every active row. -/
theorem keep_at_depth (n : ℕ) {F : Set ℕ} (hf : F.Finite) :
    ∃ m ≥ n, ∀ x y : Power p J, Near m x y → Keep n F x y := by
  obtain ⟨b, hb⟩ := hf.bddAbove
  exact ⟨max n b, le_max_left _ _, fun _ _ h j hj k hk ↦
    h j (hj.trans (le_max_left _ _)) k ((hb hk).trans (le_max_right _ _))⟩

/-- The changes on all active rows avoid the prescribed columns. -/
theorem changes {n : ℕ} {F : Set ℕ} (hx : Thick A x) (hy : Thick A y)
    (hk : Keep n F x y) :
    ∃ T : Set ℕ, T.Finite ∧ Disjoint T F ∧ Keep n (A \ T) x y := by
  let s (j : J) := {k ∈ A | (x j).val k ≠ (y j).val k}
  let T := ⋃ j ∈ {i : J | row i ≤ n}, s j
  refine ⟨T, (finite_rows n).biUnion fun j _ ↦ hx.finite_changes hy j,
    disjoint_left.mpr ?_, ?_⟩
  · intro k ht hf
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp ht
    exact h.2 (hk j hj k hf)
  · intro j hj k h
    by_contra hne
    exact h.2 (mem_iUnion₂.mpr ⟨j, hj, h.1, hne⟩)

end TopologyByExample.Canjar
