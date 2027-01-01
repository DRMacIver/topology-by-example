/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Positive
public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Grid
public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Full
public import TopologyByExample.Theorems.Transversal.Paths.Spectrum
import TopologyByExample.Theorems.Transversal.Embedding
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Every finite cutoff for the partial transversal dichotomy

For each k at least two there is a countably infinite Hausdorff
Fréchet space with one nonisolated point whose first failing power
for the partial dichotomy is the k-th power. The three full tests
all have threshold the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

open Cardinal hiding univ
open CardinalCharacteristics

namespace Model

variable {k : ℕ} (M : Model k)

/-- The heights over a single word form an infinite set. -/
theorem infinite : Infinite M.X :=
  Infinite.of_injective (fun n : ℕ ↦ M.tag M.firstTag (origin.1, n))
    fun _ _ h ↦ congrArg Prod.snd (M.tag_injective _ h)

/-- The diagonal obstruction persists in every power of at least
the specified size. -/
theorem partial_iff (I : Type) : PartialTransversalDichotomy (I → M.X) ↔ #I < k := by
  refine ⟨fun h ↦ ?_, M.partial_of_lt⟩
  by_contra hn
  have : Nonempty (Fin k) := ⟨M.firstTag⟩
  have he : #(Fin k) ≤ #I := (mk_fin k).trans_le (le_of_not_gt hn)
  let e := he.some
  let f (t : Fin k → M.X) (i : I) := t (invFun e i)
  let g (s : I → M.X) (j : Fin k) := s (e j)
  have hl : LeftInverse g f := fun t ↦ funext fun j ↦ congrArg t (leftInverse_invFun e.injective j)
  have hp := h.of_embedding (hl.isEmbedding (continuous_pi fun j ↦ continuous_apply (e j))
    (continuous_pi fun i ↦ continuous_apply (invFun e i)))
  exact M.not_partial_at (hp.out _)

/-- The base is homeomorphic to its first power. -/
theorem partial_base : PartialTransversalDichotomy M.X :=
  (partialTransversalDichotomy_iff (Homeomorph.funUnique (Fin 1) M.X)).mp
    (M.partial_of_lt ((mk_fin 1).trans_lt (Nat.cast_lt.mpr M.two)))

end Model

/-- Every finite exponent from two onwards occurs as the first
failure of the partial dichotomy, even with the full thresholds
fixed at the bounding number. -/
theorem exists_cutoff (k : ℕ) (hk : 2 ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧ T2Space X ∧
      FrechetUrysohnSpace X ∧ AlmostDiscreteSpace X ∧ ¬Space .four X ∧
      (∀ x : X, AllRowsAt x) ∧ PartialTransversalDichotomy X ∧
      ∀ I : Type, (PartialTransversalDichotomy (I → X) ↔ #I < k) ∧
        (FullTransversalDichotomy (I → X) ↔ #I < boundingNumber) ∧
        (UnrestrictedFullTransversalDichotomy (I → X) ↔ #I < boundingNumber) ∧
        ((∀ x : I → X, AllRowsAt x) ↔ #I < boundingNumber) := by
  obtain ⟨M⟩ := Model.exists_of_two hk
  exact ⟨M.X, _, inferInstance, M.infinite, inferInstance, inferInstance, inferInstance,
    M.not_four, M.all_rows, M.partial_base, fun I ↦ ⟨M.partial_iff I, thresholds M.all_rows I⟩⟩

/-- In particular the square can satisfy the partial dichotomy
while the cube fails it. -/
theorem exists_cube :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧ T2Space X ∧
      FrechetUrysohnSpace X ∧ AlmostDiscreteSpace X ∧ ¬Space .four X ∧
      (∀ x : X, AllRowsAt x) ∧ PartialTransversalDichotomy X ∧
      PartialTransversalDichotomy (X × X) ∧ ¬PartialTransversalDichotomy (X × X × X) := by
  obtain ⟨M⟩ := Model.exists_of_two (k := 3) (by decide)
  have he : (Fin 3 → M.X) ≃ₜ M.X × M.X × M.X :=
    (Fin.appendHomeomorph 1 2).symm.trans
      ((Homeomorph.funUnique (Fin 1) M.X).prodCongr (Homeomorph.finTwoArrow (X := M.X)))
  refine ⟨M.X, _, inferInstance, M.infinite, inferInstance, inferInstance, inferInstance,
    M.not_four, M.all_rows, M.partial_base, ?_, ?_⟩
  · exact (partialTransversalDichotomy_iff (Homeomorph.finTwoArrow (X := M.X))).mp
      (M.partial_of_lt ((mk_fin 2).trans_lt (Nat.cast_lt.mpr (by decide : 2 < 3))))
  exact fun h ↦ M.not_partial_at (((partialTransversalDichotomy_iff he).mpr h).out _)

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
