/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUnderPsi
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A universal weakly first countable family for the α-hierarchy

A maximal almost disjoint family of *converging* sets encodes a
convergence test via its double orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha.UnderPsi

open Orthogonal

variable {A : Set (Set ℕ)} {k l : Kind}

theorem triple (A : Set (Set ℕ)) : polar (polar (polar A)) = polar A := by
  have sub (B : Set (Set ℕ)) : B ⊆ polar (polar B) := by
    intro b hb t ht
    rw [inter_comm]
    exact ht b hb
  exact Subset.antisymm (fun _ h a ha ↦ h a (sub A ha)) (sub (polar A))

/-- Dualise the family of tests on a compactification, taking an
almost disjoint family without changing its orthogonal. -/
theorem represent (A : Set (Set ℕ)) :
    ∃ B : Set (Set ℕ), IsAlmostDisjointFamily B ∧ polar (polar B) = polar A := by
  let := topology (polar A)
  obtain ⟨B, hb, h⟩ := Psi.encode 0 (Equiv.refl ℕ)
  have e : polar B = polar (polar A) := by
    ext T
    exact (h T).symm.trans (converges_iff (polar A) T)
  exact ⟨B, hb, by rw [e, triple]⟩

theorem agreement (ha : IsAlmostDisjointFamily A) :
    ∃ B : Set (Set ℕ), IsAlmostDisjointFamily B ∧
      ∀ m, Space m (Model B) ↔ Space m (OnePoint (PsiSpace A)) := by
  obtain ⟨B, hb, he⟩ := represent A
  refine ⟨B, hb, fun m ↦ ?_⟩
  have ht (T : Set ℕ) : @Converges ℕ (topology A) 0 T ↔ Avoids (polar B) T :=
    (converges_iff A T).trans
      (show T ∈ polar A ↔ T ∈ polar (polar B) by rw [he])
  exact (space_iff_selects ht).trans (Psi.space_iff_selects ha (converges_iff A)).symm

/-- It suffices to test implications on these extensions of Ψ-spaces. -/
theorem test_iff :
    (∀ (Y : Type) [TopologicalSpace Y], Space k Y → Space l Y) ↔
      (∀ A : Set (Set ℕ), IsAlmostDisjointFamily A → Space k (Model A) → Space l (Model A)) := by
  refine ⟨fun h _ _ ↦ h _, fun h ↦ Psi.test_iff.mpr ?_⟩
  intro A ha hk
  obtain ⟨B, hb, he⟩ := agreement ha
  exact (he l).mp (h B hb ((he k).mpr hk))

end TopologyByExample.Alpha.UnderPsi
