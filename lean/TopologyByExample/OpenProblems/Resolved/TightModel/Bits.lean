/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Remainder

/-!
# From subset guesses to ordinal labels

Encode a labelled function by a subset via an injection of the triples of
arguments and labels. At a cut, only use codes below that cut. A single
diagonal club suffices to include all needed codes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


variable {J : Type} [LinearOrder J]

/-- Ordinary subset diamond, with a row of bits for each cut. -/
def BitDiamond (S : Set J) : Prop :=
  ∃ d : J → Set J, ∀ A : Set J, IsStationary {a | a ∈ S ∧ ∀ x < a, x ∈ d a ↔ x ∈ A}

/-- Discarding the ordinal labels gives subset guesses. -/
theorem LabelDiamond.bits {S : Set J} (h : LabelDiamond S) : BitDiamond S := by
  classical
  obtain ⟨d, hd⟩ := h
  refine ⟨fun a ↦ {x | (d a x).1 = true}, fun A ↦
    (hd (fun x ↦ (decide (x ∈ A), x))).mono ?_⟩
  intro a ha
  exact ⟨ha.1, fun x hx ↦ by simp only [mem_ofPred, ha.2 x hx, decide_eq_true_eq]⟩

/-- At a regular uncountable cardinal, subset guesses recover the ordinal labels. -/
theorem BitDiamond.labels {κ : Cardinal.{0}} (hk : ℵ₀ < κ) (hr : κ.IsRegular)
    {S : Set κ.ord.ToType} (h : BitDiamond S) : LabelDiamond S := by
  classical
  let I := κ.ord.ToType
  have := regular_order hr
  have := no_max hk.le
  have hne : cof I ≠ ℵ₀ := ((Ordinal.cof_toType _).trans hr.cof_ord).trans_ne hk.ne'
  have hi := hk.le.trans_eq (mk_ord_toType κ).symm
  have hp : #(I × Bool × I) ≤ #I := by
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id]
    exact mul_le_of_le hi le_rfl (mul_le_of_le hi (mk_le_aleph0.trans hi) le_rfl)
  obtain ⟨p⟩ := (Cardinal.le_def _ _).mp hp
  obtain ⟨d, hd⟩ := h
  let T (a x : I) := {v : Bool × I | p (x,v) < a ∧ p (x,v) ∈ d a}
  let g (a x : I) := if h : (T a x).Nonempty then h.choose else (false,x)
  refine ⟨g, fun f C hc ↦ ?_⟩
  let A := range (fun x ↦ p (x,f x))
  have hdiag := IsClub.diag hne (fun x ↦ isClub_Ioi (p (x,f x)))
  obtain ⟨a, ⟨ha, hg⟩, hac, hcl⟩ := hd A (hc.inter hne hdiag)
  refine ⟨a, ⟨ha, fun x hx ↦ ?_⟩, hac⟩
  have hmem : (T a x).Nonempty :=
    ⟨f x, hcl _ hx, (hg _ (hcl _ hx)).mpr (mem_range_self x)⟩
  obtain ⟨y, hy⟩ := (hg _ hmem.choose_spec.1).mp hmem.choose_spec.2
  obtain ⟨rfl, he⟩ := Prod.mk.inj (p.injective hy)
  exact (dite_eq_left hmem).trans he.symm

end TopologyByExample.TightReflection
