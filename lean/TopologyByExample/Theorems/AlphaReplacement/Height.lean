/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Families
public import TopologyByExample.Theorems.AlphaCompanion.Height
import TopologyByExample.Theorems.BanachCK.FiniteRank
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Height of compact replacements

Taking a sum preserves a common bound on Cantor–Bendixson height.
Compactification raises it by at most one. The ground and tip layers
in a Ψ-space are exhausted after two steps, so the complete model
needs at most four.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha.CompactSum

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {K : I → Type*} [∀ i, TopologicalSpace (K i)] {n : ℕ}

/-- Bound the height of a one-point compactification. -/
theorem successor (h : cbDerivedSetIter n (univ : Set X) = ∅) :
    cbDerivedSetIter (n + 1) (univ : Set (OnePoint X)) = ∅ := by
  have hm : cbDerivedSetIter n (univ : Set (OnePoint X)) ⊆ {∞} := by
    have he := preimage_cbDerivedSetIter_of_isOpenEmbedding
      (isOpenEmbedding_coe (X := X)) n univ
    rw [preimage_univ, h] at he
    rintro (_ | y) hy
    · rfl
    exact (show y ∈ (∅ : Set X) from he ▸ (show y ∈
      OnePoint.some ⁻¹' cbDerivedSetIter n univ from hy)).elim
  refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
  obtain ⟨z, _, hz, hne⟩ := mem_closure_iff.mp hy.2 _ isOpen_univ (mem_univ _)
  have h₁ : z = ∞ := hm hz
  have h₂ : y = ∞ := hm hy.1
  exact hne (h₁.trans h₂.symm)

/-- One additional layer suffices for any number of summands. -/
theorem height (h : ∀ i, cbDerivedSetIter n (univ : Set (K i)) = ∅) :
    cbDerivedSetIter (n + 1) (univ : Set (SumSpace K)) = ∅ := by
  apply successor
  refine eq_empty_iff_forall_notMem.mpr ?_
  rintro ⟨i, x⟩ hx
  have he := preimage_cbDerivedSetIter_of_isOpenEmbedding
    (IsOpenEmbedding.sigmaMk (σ := K) (i := i)) n univ
  rw [preimage_univ, h] at he
  exact (show x ∈ (∅ : Set (K i)) by rw [← he]; exact hx).elim

/-- Embedded subspaces can only lose derivative points. -/
theorem restrict_height {f : X → Y} (hf : IsEmbedding f)
    (h : cbDerivedSetIter n (univ : Set Y) = ∅) : cbDerivedSetIter n (univ : Set X) = ∅ := by
  have he (m) : MapsTo f (cbDerivedSetIter m univ) (cbDerivedSetIter m univ) := by
    induction m with
    | zero => exact fun _ _ ↦ mem_univ _
    | succ m ih =>
      intro x hx
      refine ⟨ih hx.1, map_mem_closure hf.continuous hx.2 ?_⟩
      exact fun y hy ↦ ⟨ih hy.1, fun e ↦ hy.2 (hf.injective e)⟩
  exact eq_empty_iff_forall_notMem.mpr fun x hx ↦ notMem_empty (f x) (h ▸ he n hx)

end TopologyByExample.Alpha.CompactSum

namespace TopologyByExample.Alpha.Replacement

open PsiSpace

/-- The second derivative of any Ψ-space is empty. -/
theorem psi_height (A : Set (Set ℕ)) : cbDerivedSetIter 2 (univ : Set (PsiSpace A)) = ∅ := by
  have hn (n) : nat n ∉ cbDerivedSet (univ : Set (PsiSpace A)) := by
    intro h
    obtain ⟨z, hz, _, hne⟩ := mem_closure_iff.mp h.2 _ (isOpen_singleton_nat n) rfl
    exact hne hz
  refine eq_empty_iff_forall_notMem.mpr ?_
  rintro (n | a) h
  · exact hn n h.1
  obtain ⟨(m | b), hz, hh, hne⟩ :=
    mem_closure_iff.mp h.2 _ (isOpen_basic a ∅) (mem_basic a ∅)
  · exact hn m hh
  exact hne (congrArg point (inr_mem_basic_iff.mp hz))

/-- The compact sum has height at most four, uniformly over all families. -/
theorem fourth (V : Set Family) : cbDerivedSetIter 4 (univ : Set (Model V)) = ∅ :=
  CompactSum.height (n := 3) (fun _ ↦ CompactSum.successor (n := 2) (psi_height _))

end TopologyByExample.Alpha.Replacement
