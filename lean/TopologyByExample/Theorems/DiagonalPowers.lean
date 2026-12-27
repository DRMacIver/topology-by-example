/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.LindelofReindex
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Diagonals of products and powers

Pull back each diagonal under the paired coordinate projections.
In particular, for a space with Gδ diagonal, powerful Lindelöfness
can be tested on the deleted square of the countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The Gδ-diagonal property is productive for pairs of spaces. -/
theorem gdeltaDiagonal_prod (h : IsGδ (diagonal X)) (k : IsGδ (diagonal Y)) :
    IsGδ (diagonal (X × Y)) := by
  have he : diagonal (X × Y) =
      (Prod.map Prod.fst Prod.fst ⁻¹' diagonal X) ∩
      (Prod.map Prod.snd Prod.snd ⁻¹' diagonal Y) := by
    ext p
    exact Prod.ext_iff
  rw [he]
  exact (h.preimage (continuous_fst.prodMap continuous_fst)).inter
    (k.preimage (continuous_snd.prodMap continuous_snd))

/-- Countable products preserve Gδ diagonals. -/
theorem gdeltaDiagonal_pi {ι : Type*} [Countable ι] {A : ι → Type*}
    [∀ i, TopologicalSpace (A i)] (h : ∀ i, IsGδ (diagonal (A i))) :
    IsGδ (diagonal (∀ i, A i)) := by
  have he : diagonal (∀ i, A i) =
      ⋂ i, Prod.map (Function.eval i) (Function.eval i) ⁻¹' diagonal (A i) := by
    ext p
    exact ⟨fun hh ↦ mem_iInter.mpr (congrFun hh), fun hh ↦ funext (mem_iInter.mp hh)⟩
  rw [he]
  exact IsGδ.iInter fun i ↦
    (h i).preimage ((continuous_apply i).prodMap (continuous_apply i))

/-- Taking the countable power preserves and reflects Gδ diagonals. -/
theorem gdeltaDiagonal_power_iff : IsGδ (diagonal (ℕ → X)) ↔ IsGδ (diagonal X) :=
  ⟨gdeltaDiagonal_of_injective (f := fun x _ ↦ x)
      (continuous_pi fun _ ↦ continuous_id) (fun _ _ he ↦ congrFun he 0),
    fun h ↦ gdeltaDiagonal_pi fun _ ↦ h⟩

namespace LindelofDeletedSquare

/-- For a space with Gδ diagonal, the deleted square of the countable
power detects powerful Lindelöfness. -/
theorem power_iff (hd : IsGδ (diagonal X)) :
    LindelofDeletedSquare (ℕ → X) ↔ PowerfullyLindelof X :=
  ⟨fun h ↦ h.lindelof, fun h ↦ lindelof_deleted_square
    (PowerfullyLindelof.power_square_iff.mpr h) (gdeltaDiagonal_power_iff.mpr hd)⟩

/-- A closed point makes the first coordinate a closed copy. -/
theorem of_power [HasClosedPoint X] (h : LindelofDeletedSquare (ℕ → X)) :
    LindelofDeletedSquare X := by
  obtain ⟨a, ha⟩ := HasClosedPoint.exists_isClosed (X := X)
  let f : X → ℕ → X := fun x n ↦ if n = 0 then x else a
  have hf : Continuous f := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simp only [f, ite_eq_left hn]
      exact continuous_id
    simpa [f, hn] using (continuous_const (X := X) (y := a))
  have he : LeftInverse (fun x : ℕ → X ↦ x 0) f := fun _ ↦ rfl
  refine h.of_closedEmbedding ⟨he.isEmbedding (continuous_apply 0) hf, ?_⟩
  have hr : range f = ⋂ n : ℕ, (fun x : ℕ → X ↦ x (n + 1)) ⁻¹' {a} := by
    refine Subset.antisymm (range_subset_iff.mpr fun x ↦ mem_iInter.mpr fun n ↦ ?_)
      (fun x hx ↦ ⟨x 0, ?_⟩)
    · simp [f]
    funext n
    cases n with
    | zero => rfl
    | succ n => exact Eq.symm (mem_iInter.mp hx n)
  rw [hr]
  exact isClosed_iInter fun n ↦ ha.preimage (continuous_apply _)

end LindelofDeletedSquare

end TopologyByExample
