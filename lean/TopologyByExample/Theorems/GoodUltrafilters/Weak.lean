/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoodUltrafilters.Lift
public import TopologyByExample.Theorems.Consolidated.GeneralLayer022
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Weak P-points from full goodness at arbitrary infinite cardinals

Goodness implies the pair refinement used in the proof for TBE-OP-0375.
The resulting avoidance lemma supplies the ambient weak P-point property,
with no assumption that the size of the ground is regular.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

open OpenProblems.Solutions.TbeOp0375

variable {X Y I : Type} {p : Ultrafilter X}

/-- Keisler goodness implies the pair refinement property. -/
theorem Good.pairGood (h : Good p I) : PairGood p I := by
  classical
  intro G hg
  let B (s : Finset I) := ⋂ a ∈ s, ⋂ b ∈ s, G a b
  have hb (s) : B s ∈ p :=
    (biInter_finset_mem (f := (p : Filter X)) _).mpr fun a _ ↦
      (biInter_finset_mem _).mpr fun b _ ↦ hg a b
  obtain ⟨D, hd, he⟩ := h B hb
  refine ⟨D, hd, fun a b _ x hx ↦ ?_⟩
  have hu : x ∈ B {a, b} := he {a, b} (by simp) (mem_iInter₂.mpr fun i hi ↦ by
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hx.1
    · exact (Finset.mem_singleton.mp hi).symm ▸ hx.2)
  exact mem_iInter₂.mp (mem_iInter₂.mp hu a (by simp)) b (by simp)

/-- Good ultrafilters avoid every smaller family of other ultrafilters. -/
theorem ambient_of_good (h : ∀ I : Type, #I ≤ #X → Good p I) (S : Set (Ultrafilter X))
    (hs : #S < #X) (hn : p ∉ S) : p ∉ closure S := by
  obtain ⟨B, hb, he⟩ := exists_avoid (fun I hi ↦ (h I hi).pairGood) S hn hs
  intro hc
  obtain ⟨q, hq, hqs⟩ := mem_closure_iff_nhds.mp hc _ ((ultrafilter_isOpen_basic B).mem_nhds hb)
  exact he _ hqs hq

/-- A regular κ⁺-good ultrafilter which is a weak P-point of order κ in
the entire Stone–Čech compactification, for every infinite ground of size κ. -/
theorem exists_regular_good_weak (X : Type) [Infinite X] :
    ∃ p : Uniform X #X, Regularizing p.val ∧ (∀ I : Type, #I ≤ #X → Good p.val I) ∧
      ∀ S : Set (Ultrafilter X), #S < #X → p.val ∉ S → p.val ∉ closure S := by
  obtain ⟨p, hr, hg⟩ := exists_regular_good X
  exact ⟨p, hr, hg, ambient_of_good hg⟩

/-- Full goodness for a lifting to the product used for the inverse system
of TBE-OP-0375. The projected ultrafilter is arbitrary. -/
theorem exists_good_over_powerset [Infinite Y] (r : Ultrafilter Y) :
    ∃ p : Ultrafilter (Y × Set Y), p.map Prod.fst = r ∧ Regularizing p ∧
      (∀ I : Type, #I ≤ #(Y × Set Y) → Good p I) ∧ PairGood p (Y × Set Y) := by
  have h (y : Y) : #(Y × Set Y) ≤ #{z : Y × Set Y | z.1 = y} := by
    rw [card_pt]
    exact mk_le_of_injective (f := fun s : Set Y ↦
      (⟨(y, s), rfl⟩ : {z : Y × Set Y | z.1 = y})) fun _ _ he ↦
        congrArg (fun z ↦ z.val.2) he
  obtain ⟨p, hp, hr, hg⟩ := exists_good_lift Prod.fst h r
  exact ⟨p.val, hp, hr, hg, (hg _ le_rfl).pairGood⟩

end TopologyByExample.WeakPPoints
