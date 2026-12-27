/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteSupports
public import TopologyByExample.Theorems.SeparationMore

/-!
# Coding repetitions by off-diagonal entries

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open DiscreteNaturalsPower

variable {J : Type} [Uncountable J]

namespace Markers

open Classical in
/-- The diagonal is the original sequence of values. Off the diagonal,
mark equal pairs with the (positive) number of the row. -/
def row (d : ℕ → J → ℕ) (n : ℕ) (p : J × J) : ℕ :=
  if p.1 = p.2 then d n p.1 else if d n p.1 = d n p.2 then n + 1 else 0

omit [Uncountable J] in
@[simp] theorem diag (d : ℕ → J → ℕ) (n : ℕ) (i : J) : row d n (i, i) = d n i := by
  simp [row]

private theorem collision (x : J → ℕ) : ∃ i j, i ≠ j ∧ x i = x j := by
  by_contra! h
  exact not_countable (α := J) (show Injective x from
    fun i j he ↦ by_contra fun hn ↦ h i j hn he).countable

/-- Since some primary value repeats, three positions force the row
number throughout the intersection of this cylinder with the range. -/
theorem isolates (d : ℕ → J → ℕ) (x : J × J → ℕ) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∃ m, U ∩ range (row d) ⊆ {row d m} := by
  classical
  obtain ⟨i, j, hn, he⟩ := collision fun i ↦ x (i, i)
  let E : Finset (J × J) := {(i, i), (j, j), (i, j)}
  refine ⟨cylinder x E, isOpen_cylinder _ _, mem_cylinder _ _, x (i, j) - 1, ?_⟩
  rintro _ ⟨hc, n, rfl⟩
  have h := mem_cylinder_iff.mp hc
  have hi := h (i, i) (by simp [E])
  have hj := h (j, j) (by simp [E])
  rw [diag] at hi hj
  have hn' : d n i = d n j := hi.trans (he.trans hj.symm)
  have hk : n + 1 = x (i, j) := by
    simpa only [row, hn, ite_false, hn', ite_true] using h (i, j) (by simp [E])
  rw [← hk, Nat.add_sub_cancel]
  exact mem_singleton _

theorem closed (d : ℕ → J → ℕ) : IsClosed (range (row d)) := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨U, ho, hu, m, hm⟩ := isolates d x
  have hh := closure_minimal hm isClosed_singleton (ho.inter_closure ⟨hu, hx⟩)
  exact ⟨m, (mem_singleton_iff.mp hh).symm⟩

/-- Functions supported on the diagonal. -/
def plain (J : Type) : Set (J × J → ℕ) :=
  {x | ∀ i j, i ≠ j → x (i, j) = 0}

omit [Uncountable J] in
theorem closed_plain : IsClosed (plain J) := by
  have h (i j : J) : IsClosed {x : J × J → ℕ | i ≠ j → x (i, j) = 0} :=
    (isClosed_discrete {a : ℕ | i ≠ j → a = 0}).preimage
      (show Continuous (fun x : J × J → ℕ ↦ x (i, j)) from continuous_apply _)
  simpa only [plain, ofPred_forall] using isClosed_iInter fun i ↦ isClosed_iInter (h i)

theorem disjoint (d : ℕ → J → ℕ) : Disjoint (range (row d)) (plain J) := by
  classical
  apply disjoint_left.mpr
  rintro _ ⟨n, rfl⟩ hp
  obtain ⟨i, j, hn, he⟩ := collision (d n)
  have h := hp i j hn
  simp [row, hn, he] at h

end Markers

end TopologyByExample.WideDiscrete
