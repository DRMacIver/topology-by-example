/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Pullback
public import TopologyByExample.Theorems.AlphaBranch.Relabelling
public import TopologyByExample.Theorems.TsabanSelection.Hulls
import TopologyByExample.Theorems.HurewiczSelection
import all TopologyByExample.Theorems.TinyBundle021

/-!
# Testing the Hurewicz property by homeomorphic copies in Cantor space

A Hurewicz set can be separated from any countable family of missing
paths by a σ-compact hull. On a λ-set this gives λ′. Conversely, if α₂
holds for every homeomorphic copy of the labels, delaying them by a
continuous map yields an eventual bound on that map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open SelectionPrinciples OpenProblems.Solutions.ClopenTranslationSwap

/-- Hurewicz selection separates any countable family of missing paths. -/
theorem external_of_hurewicz (h : Hurewicz T) (C : Set Bits)
    (hc : C.Countable) (hd : Disjoint C T) :
    ∃ G, IsGδ G ∧ C ⊆ G ∧ Disjoint G T := by
  obtain ⟨S, ⟨K, hk, he⟩, hs, ht⟩ :=
    h.exists_sigmaCompact_between hc.isGδ_compl (disjoint_right.mp hd)
  refine ⟨Sᶜ, ?_, fun _ hx hy ↦ ht hy hx, disjoint_right.mpr fun _ hx hy ↦ hy (hs hx)⟩
  rw [← he, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hk n).isClosed.isOpen_compl

/-- Hurewicz selection supplies the external part of λ′. -/
theorem lambdaPrime_of_hurewicz (hl : LambdaSet T) (h : Hurewicz T) : LambdaPrime T :=
  lambdaPrime_of_external hl (external_of_hurewicz h)

/-- Hurewicz selection is necessary for α₂ to persist on all
homeomorphic copies of the labels. -/
theorem hurewicz_of_homeomorphic_two
    (h : ∀ Y : Set Bits, (T ≃ₜ Y) → Space .two (branches Y).compactum) : Hurewicz T := by
  have : ZeroDimensionalSpace Bits := zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace T := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  refine hurewicz_of_continuous_images_bounded fun f hf ↦ ?_
  exact bounded_of_two_delayed (h _ (embedding_delayed hf).toHomeomorph)

/-- On λ-sets the Hurewicz property is exactly persistence of α₂
under arbitrary homeomorphic relabellings. -/
theorem hurewicz_iff_homeomorphic_two (hl : LambdaSet T) :
    Hurewicz T ↔ ∀ Y : Set Bits, (T ≃ₜ Y) → Space .two (branches Y).compactum := by
  refine ⟨fun h Y e ↦ ?_, hurewicz_of_homeomorphic_two⟩
  exact two_of_lambdaPrime (lambdaPrime_of_hurewicz
    (lambda_of_injection hl e.symm.continuous e.symm.injective) ((Hurewicz.invariant e).mp h))

end TopologyByExample.Alpha.Branch
