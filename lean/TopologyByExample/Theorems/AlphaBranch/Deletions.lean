/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Pullback
import all TopologyByExample.Theorems.AlphaProperties

/-!
# λ′ and deletion of branches

The λ′ condition is exactly persistence of α₂ on all subfamilies.
It suffices to check deletion of any countable family of tips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

open PiNat

/-- The λ′ condition persists on every subfamily. -/
theorem lambdaPrime_mono {Y : Set Bits} (hl : LambdaPrime T) (hs : Y ⊆ T) :
    LambdaPrime Y :=
  lambdaPrime_of_injection hl continuous_id (fun _ h ↦ hs h) (injective_id.injOn)

/-- Testing α₂ after arbitrary countable deletions is equivalent to λ′. -/
theorem lambdaPrime_iff_deletions :
    LambdaPrime T ↔ ∀ C : Set Bits, C.Countable →
      Space .two (branches (T \ C)).compactum := by
  refine ⟨fun h _ _ ↦ two_of_lambdaPrime (lambdaPrime_mono h sdiff_subset), ?_⟩
  intro h
  refine lambdaPrime_iff_gdelta.mpr fun C hc ↦ ?_
  obtain ⟨G, hg, hs, hd⟩ := external (h C hc) hc disjoint_sdiff_right
  exact ⟨G, hg, hs, fun x hx h' ↦ by_contra fun hn ↦ disjoint_left.mp hd h' ⟨hx, hn⟩⟩

/-- Testing α₂ after arbitrary deletions gives the same condition. -/
theorem lambdaPrime_iff_subfamilies :
    LambdaPrime T ↔ ∀ Y ⊆ T, Space .two (branches Y).compactum :=
  ⟨fun h _ hs ↦ two_of_lambdaPrime (lambdaPrime_mono h hs),
    fun h ↦ lambdaPrime_iff_deletions.mpr fun _ _ ↦ h _ sdiff_subset⟩

/-- Destruction of α₂ by deleting labels places the original
compactification in the second gap and rules out pseudonormality of
the punctured space. -/
theorem gap_of_deletion {Y : Set Bits} (hs : Y ⊆ T)
    (h : Space .two (branches T).compactum) (hn : ¬Space .two (branches Y).compactum) :
    ¬Space .half (branches T).compactum ∧ ¬PseudonormalSpace (branches T).Space := by
  have h' : ¬LambdaPrime T := fun hl ↦ hn (lambdaPrime_iff_subfamilies.mp hl Y hs)
  exact ⟨fun hh ↦ h' (lambdaPrime_of_one (half_iff_one.mp hh)),
    fun hp ↦ h' (lambdaPrime_iff_pseudonormal_two.mpr ⟨hp, h⟩)⟩

end TopologyByExample.Alpha.Branch
