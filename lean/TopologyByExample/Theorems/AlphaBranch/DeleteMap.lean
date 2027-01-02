/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Remove
public import TopologyByExample.Theorems.AlphaBranch.Deletions
import all TopologyByExample.Theorems.AlphaBranch.Remove
import all TopologyByExample.Spaces.PsiBranches

/-!
# The quotient associated with deleting countably many branches

Keep every node and every undeleted branch tip. The remaining tips
together with infinity form a convergent sequence, which is collapsed
to the new infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

/-- Deleting countably infinitely many labels amounts to collapsing a
single convergent sequence. Every other fibre is a singleton. -/
theorem quotient_by_deletion {Y : Set Bits} (hs : Y ⊆ T) (hc : (T \ Y).Countable)
    (hi : (T \ Y).Infinite) :
    ∃ q : (branches T).compactum → (branches Y).compactum,
      Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
      (∀ n, q ↑((branches T).pt n) = ↑((branches Y).pt n)) ∧
      (∀ y : Y, q ((branches T).compactTip ⟨y, hs y.property⟩) =
        (branches Y).compactTip y) ∧
      (∀ x : T, x.val ∉ Y → q ((branches T).compactTip x) = ∞) ∧
      (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
      Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) := by
  let A := branches T
  let B := branches Y
  have ht : range B.trace ⊆ range A.trace := by
    rintro _ ⟨y, rfl⟩
    exact ⟨⟨y, hs y.property⟩, rfl⟩
  have he (x : T) : x ∈ A.removed B ↔ x.val ∈ T \ Y := by
    refine ⟨fun h ↦ ⟨x.property, fun h' ↦ h ⟨⟨x, h'⟩, rfl⟩⟩, ?_⟩
    rintro h ⟨y, hy⟩
    have hx : (⟨y, hs y.property⟩ : T) = x := A.injective hy
    exact h.2 ((congrArg Subtype.val hx) ▸ y.property)
  have hcount : (A.removed B).Countable :=
    (hc.preimage Subtype.val_injective).mono fun x ↦ (he x).mp
  have hinf : (A.removed B).Infinite := by
    intro hf
    exact hi ((hf.image Subtype.val).subset fun x hx ↦
      ⟨⟨x, hx.1⟩, (he _).mpr hx, rfl⟩)
  have : T2Space A.Space := A.t2Space
  have : T2Space B.Space := B.t2Space
  have hc' := Data.removeTips_continuous ht
  refine ⟨Data.removeTips ht, hc', hc'.isClosedMap, Data.removeTips_surjective ht,
    OpenCollapse.infty (Data.inclusion ht), ?_, ?_, ?_, Data.removeTips_singletons ht,
    Data.removeTips_exceptional ht hcount hinf⟩
  · exact fun n ↦ OpenCollapse.embedded (Data.openEmbedding_inclusion ht).injective (B.pt n)
  · exact fun y ↦ OpenCollapse.embedded (Data.openEmbedding_inclusion ht).injective (B.tip y)
  intro x hx
  change A.compactTip x ∈ OpenCollapse.collapse (Data.inclusion ht) ⁻¹' {∞}
  rw [OpenCollapse.infty_fibre, Data.complement_inclusion]
  exact .inr ⟨_, mem_image_of_mem _ ((he x).mpr ⟨x.property, hx⟩), rfl⟩

end TopologyByExample.Alpha.Branch
