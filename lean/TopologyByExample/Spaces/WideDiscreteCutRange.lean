/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteCuts

/-!
# A large closed discrete subspace at the first uncountable exponent

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

namespace Cuts

open DiscreteNaturalsPower Cardinal

/-- At a zero column the index of a possible row is bounded and
the companion column determines it. -/
theorem isolate {x : OmegaOne × Bool → ℕ} (hx : x ∈ closure (range row)) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ (U ∩ range row).Subsingleton := by
  classical
  obtain ⟨i, hi⟩ := zero hx
  let F : Finset (OmegaOne × Bool) := {(i, false), (i, true)}
  refine ⟨cylinder x F, isOpen_cylinder x F, mem_cylinder x F, ?_⟩
  have read (a : OmegaOne) (h : row a ∈ cylinder x F) :
      a ≤ i ∧ code i a = x (i, true) := by
    have l : ¬i < a := by
      intro l
      have he := mem_cylinder_iff.mp h (i, false) (by simp [F])
      simp [row, l, hi] at he
    exact ⟨le_of_not_gt l, by
      simpa [row, l] using mem_cylinder_iff.mp h (i, true) (by simp [F])⟩
  rintro _ ⟨ha, a, rfl⟩ _ ⟨hb, b, rfl⟩
  obtain ⟨la, ea⟩ := read a ha
  obtain ⟨lb, eb⟩ := read b hb
  exact congrArg row (code_inj i la lb (ea.trans eb.symm))

theorem closed : IsClosed (range row) := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨U, ho, hu, hh⟩ := isolate hx
  exact (hh.finite.isClosed.closure_subset_iff.mpr Subset.rfl (ho.inter_closure ⟨hu, hx⟩)).2

theorem discrete : IsDiscrete (range row) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨U, ho, hu, hh⟩ := isolate (subset_closure hx)
  exact ⟨U, ho, hh.eq_singleton_of_mem ⟨hu, hx⟩⟩

theorem card : #(range row) = ℵ₁ :=
  (mk_range_eq row inj).trans OrdinalCardinalities.omegaOne

end Cuts

end TopologyByExample.WideDiscrete
