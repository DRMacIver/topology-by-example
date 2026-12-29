/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Blocks

/-!
# Discarding the common requirements

An anchored requirement occurring throughout a positive set can be met
by all remaining points. For a diagonal requirement it suffices to fix
the corresponding binary colour. After these two reductions, each vertex,
anchor and diagonal label is an obstruction on a nonpositive set only.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

variable {I S : Type} {R : I × S → S → Prop}

/-- Each colour class is admitted in addition to the oriented edges. -/
def Accept (R : I × S → S → Prop) (c : I → Set S) (a : I × S) (x : S) : Prop :=
  R a x ∨ (a.2 ∈ c a.1 ↔ x ∈ c a.1)

/-- The remaining requirements have no common obstruction of positive
size, and meeting them still gives all the original tests. -/
theorem trim (hr : Positive R univ) (c : I → Set S) (f : S → Finset (I × S)) :
    ∃ A : Set S, Positive R A ∧ ∃ H : S → Set (I × S), (∀ x, (H x).Finite) ∧
      (∀ t, ¬ Positive R {x ∈ A | t ∈ tokens H x}) ∧
      ∀ x ∈ A, ∀ y ∈ A, (∀ l ∈ H x, R l y) → ∀ l ∈ f x, Accept R c l y := by
  classical
  obtain ⟨K, A, -, ha, hk⟩ := hr.root f
  let diag (x : S) := ((f x).filter (fun l ↦ l.2 = x)).image Prod.fst
  obtain ⟨L, B, hbA, hb, hl⟩ := ha.root diag
  obtain ⟨v, hv⟩ := hb.colour fun x ↦ fun i : L ↦ decide (x ∈ c i)
  let W := {x ∈ B | (fun i : L ↦ decide (x ∈ c i)) = v}
  let H (x : S) := {l ∈ (f x : Set (I × S)) | l ∉ K ∧ (l.2 = x → l.1 ∉ L)}
  let Z := {x ∈ W | ∀ l ∈ K, R l x}
  refine ⟨Z, hv.meet K.countable_toSet, H, fun x ↦ (f x).finite_toSet.subset
    (fun _ h ↦ h.1), ?_, ?_⟩
  · intro t ht
    obtain ⟨x, hx, hx'⟩ := ht.nonempty
    cases t with
    | vertex x =>
      obtain ⟨y, ⟨-, hy⟩, hxy, -⟩ :=
        ht ∅ countable_empty {x} (small_countable (countable_singleton _))
      simp [tokens] at hy
      exact hxy hy.symm
    | anchor a =>
      have hm (z : S) (h : Token.anchor a ∈ tokens H z) : a ∈ H z := by
        simpa [tokens] using h
      exact hk a (hm x hx').2.1 (ht.mono fun z h ↦ ⟨hbA h.1.1.1, (hm z h.2).1⟩)
    | diagonal i =>
      have hm (z : S) (h : Token.diagonal i ∈ tokens H z) : (i, z) ∈ H z := by
        simpa [tokens] using h
      refine hl i ((hm x hx').2.2 rfl) (ht.mono ?_)
      intro z h
      exact ⟨h.1.1.1, Finset.mem_image.mpr
        ⟨(i, z), Finset.mem_filter.mpr ⟨(hm z h.2).1, rfl⟩, rfl⟩⟩
  · intro x hx y hy hm l hl
    by_cases h : l ∈ K
    · exact .inl (hy.2 l h)
    by_cases h' : l.2 = x ∧ l.1 ∈ L
    · refine .inr ?_
      have he := congrFun (hx.1.2.trans hy.1.2.symm) ⟨l.1, h'.2⟩
      simpa [h'.1] using he
    · exact .inl (hm l ⟨hl, h, fun he hi ↦ h' ⟨he, hi⟩⟩)

end TopologyByExample.Forcing.DowkerFilter
