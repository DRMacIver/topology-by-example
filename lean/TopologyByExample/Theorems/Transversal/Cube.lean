/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Large
public import TopologyByExample.Theorems.Transversal.Embedding
public import TopologyByExample.Theorems.AlphaTwoDyadic
import all TopologyByExample.Theorems.AlphaTwoDyadic
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# A common forbidden subspace for the two dichotomies

Either dichotomy excludes a copy of the Cantor cube of weight 𝔟.
On dyadic compacta this obstruction is complete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The space contains no topological copy of the Cantor cube on 𝔟 coordinates. -/
@[expose] def OmitsCube (X : Type*) [TopologicalSpace X] : Prop :=
  ¬∃ f : (boundingNumber.out → Bool) → X, IsEmbedding f

/-- The obstruction pulls back along embeddings of any universe levels. -/
theorem OmitsCube.subspace {Y : Type*} [TopologicalSpace Y] {e : Y → X}
    (h : OmitsCube X) (he : IsEmbedding e) : OmitsCube Y := by
  rintro ⟨f, hf⟩
  exact h ⟨_, he.comp hf⟩

/-- Either transversal dichotomy excludes the cube. -/
theorem omitsCube (h : FullTransversalDichotomy X ∨ PartialTransversalDichotomy X) :
    OmitsCube X := by
  rintro ⟨f, hf⟩
  have hc := Grid.failure_cube (mk_out boundingNumber).ge
  exact h.elim (fun ha ↦ hc.1 (ha.of_embedding hf)) (fun hb ↦ hc.2 (hb.of_embedding hf))

/-- Whenever absence of the cube suffices for α₁, both transversal
dichotomies and α₁ have exactly this forbidden subspace. -/
theorem cube_criterion (h : OmitsCube X → Space .one X) :
    (FullTransversalDichotomy X ↔ OmitsCube X) ∧
    (PartialTransversalDichotomy X ↔ OmitsCube X) ∧
    (Space .one X ↔ OmitsCube X) := by
  have hf (ha : Space .one X) := full_of_half (one_half ha)
  exact ⟨⟨fun h' ↦ omitsCube (.inl h'), fun h' ↦ hf (h h')⟩,
    ⟨fun h' ↦ omitsCube (.inr h'), fun h' ↦ partial_of_three (two_three (one_two (h h')))⟩,
    ⟨fun h' ↦ omitsCube (.inl (hf h')), h⟩⟩

variable [DyadicSpace X]

/-- A dyadic compactum omitting the cube has weight below 𝔟. -/
theorem OmitsCube.dyadic (h : OmitsCube X) : weight X < Cardinal.lift.{u} boundingNumber :=
  lt_of_not_ge fun hn ↦ h (CompactHausdorff.cube hn)

/-- Both dichotomies have the same exact weight bound on dyadic compacta. -/
theorem dyadic :
    (FullTransversalDichotomy X ↔ weight X < Cardinal.lift.{u} boundingNumber) ∧
    (PartialTransversalDichotomy X ↔ weight X < Cardinal.lift.{u} boundingNumber) ∧
    (OmitsCube X ↔ weight X < Cardinal.lift.{u} boundingNumber) := by
  obtain ⟨ha, hb, hc⟩ := cube_criterion (X := X) fun h ↦ one_of_small_weight h.dyadic
  have hw := hc.symm.trans (CompactHausdorff.dyadic_alpha_iff .one)
  exact ⟨ha.trans hw, hb.trans hw, hw⟩

/-- On dyadic compacta either dichotomy implies α₁. -/
theorem one_of_dyadic (h : FullTransversalDichotomy X ∨ PartialTransversalDichotomy X) :
    Space .one X :=
  one_of_small_weight (omitsCube h).dyadic

end TopologyByExample.Alpha.Transversal
