/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Bounds

/-!
# Finite character matrices for finite families of subgroups

Characters of a finite quotient realize its kernel as the common
kernel of a finite tuple. Pad rows by zero to give them equal length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D : Type} [AddCommGroup D]

theorem define_kernel (L : AddSubgroup D) [L.FiniteIndex] :
    ∃ n, ∃ y : Fin n → Dual D, K y = L := by
  classical
  let π := QuotientAddGroup.mk' L
  have sep (a : D ⧸ L) : ∃ χ : Dual (D ⧸ L), a ≠ 0 → χ a ≠ 0 := by
    by_cases h : a = 0
    · exact ⟨0, fun ha ↦ (ha h).elim⟩
    obtain ⟨χ, hχ⟩ := Wallace.exists_unit_character_apply_ne_zero h
    exact ⟨χ, fun _ ↦ hχ⟩
  choose χ hχ using sep
  let := Fintype.ofFinite (D ⧸ L)
  let e := Fintype.equivFin (D ⧸ L)
  refine ⟨_, fun i ↦ (χ (e.symm i)).comp π, ?_⟩
  ext x
  rw [mem_K, ← QuotientAddGroup.eq_zero_iff]
  change (∀ i, χ (e.symm i) (π x) = 0) ↔ π x = 0
  refine ⟨fun h ↦ by_contra fun hn ↦ hχ _ hn ?_, fun he i ↦ ?_⟩
  · simpa using h (e (π x))
  rw [he, map_zero]

theorem pad {k n : ℕ} (h : k ≤ n) (y : Fin k → Dual D) :
    ∃ Y : Fin n → Dual D, K Y = K y := by
  let Y (i : Fin n) := if hi : i.val < k then y ⟨i.val, hi⟩ else 0
  refine ⟨Y, ?_⟩
  ext x
  simp only [mem_K]
  constructor
  · intro hx i
    simpa [Y] using hx (Fin.castLE h i)
  intro hx i
  dsimp only [Y]
  split
  · exact hx _
  rfl

theorem matrix {I : Type} [Finite I] (L : I → AddSubgroup D) (h : ∀ i, (L i).FiniteIndex) :
    ∃ n, ∃ W : I → Fin n → Dual D, ∀ i, K (W i) = L i := by
  classical
  choose k y hy using fun i ↦ @define_kernel D _ (L i) (h i)
  let := Fintype.ofFinite I
  choose W hW using fun i ↦ pad (Finset.le_sup (f := k) (Finset.mem_univ i)) (y i)
  exact ⟨_, W, fun i ↦ (hW i).trans (hy i)⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
