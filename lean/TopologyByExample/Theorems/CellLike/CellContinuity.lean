/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.NewCell
import Mathlib.Topology.LocallyFinite

/-!
# Continuity by skeleta

The new skeleton is a finite closed union of the old one
and all strict simplices of the new dimension. Continuity
on those pieces is sufficient.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Weights

namespace Cells

variable {P X : Type} [PartialOrder P] [Fintype P] [TopologicalSpace X] {n : ℕ}
  {f : Weights P → X}

theorem split (P : Type) [PartialOrder P] [Fintype P] (n : ℕ) :
    Cells P (n + 1) = Cells P n ∪
      ⋃ a : {a : Fin (n + 1) →o P // StrictMono a}, Set.range (affine a.val) := by
  ext x
  constructor
  · intro hx
    by_cases h : x ∈ Cells P n
    · exact Or.inl h
    · obtain ⟨a, ha, z, e⟩ := present_new hx h
      exact Or.inr (Set.mem_iUnion.mpr ⟨⟨a, ha⟩, z, e⟩)
  · rintro (hx | hx)
    · exact mono (Nat.le_succ n) hx
    · obtain ⟨a, z, rfl⟩ := Set.mem_iUnion.mp hx
      exact simplex_mem a.val z

omit [Fintype P] in
theorem continuousOn_simplex (a : Fin n →o P) (h : Continuous (f ∘ affine a)) :
    ContinuousOn f (Set.range (affine a)) := by
  let : CompactSpace (Geo n) := McCord.compactSpace_realization
  have hq := Topology.IsQuotientMap.of_surjective_continuous
    Set.rangeFactorization_surjective (continuous_affine a).rangeFactorization
  rw [continuousOn_iff_continuous_domRestrict, hq.continuous_iff]
  exact h

theorem succ_continuousOn (hf : ContinuousOn f (Cells P n))
    (ha : ∀ a : Fin (n + 1) →o P, StrictMono a → Continuous (f ∘ affine a)) :
    ContinuousOn f (Cells P (n + 1)) := by
  let : CompactSpace (Geo (n + 1)) := McCord.compactSpace_realization
  have : Finite (Fin (n + 1) →o P) :=
    Finite.of_injective (fun a : Fin (n + 1) →o P ↦ (a : Fin (n + 1) → P))
      fun a b e ↦ OrderHom.ext a b e
  let F := fun a : {a : Fin (n + 1) →o P // StrictMono a} ↦ Set.range (affine a.val)
  have hl := locallyFinite_of_finite F
  have hc : ∀ i, IsClosed (F i) := fun _ ↦ (isCompact_range (continuous_affine _)).isClosed
  rw [split]
  exact hf.union_of_isClosed (hl.continuousOn_iUnion hc fun i ↦
    continuousOn_simplex i.val (ha i.val i.property)) (compact P n).isClosed
    (isClosed_iUnion_of_finite hc)

end Cells

end TopologyByExample.CellLike
