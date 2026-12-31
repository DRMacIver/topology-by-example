/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentChoices.Small
public import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# Finite conditions for deciding coherent sequences

A condition has a finite stem, a tame family of promises and a finite chain of
countable labels. The points outside each label are required to preserve the tameness
of every tame family on that label. The labels will record all the data needed in
a play of the properness game.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

/-- The ordinal of size `ℵ₁`. -/
abbrev W := PaperOmegaStar.OmegaOne

/-- Enumerations of countable, nonempty collections of families. -/
abbrev Label := ℕ → Family

/-- Record points in a countable collection by their singleton families. -/
def pointCode : W ↪ Family where
  toFun x := {{x}}
  inj' x y h := by simpa using h

/-- Countable lists of families can be coded as individual families. -/
def labelCode : Label ↪ Family := by
  have h : ℵ₀ ≤ #W := by rw [mk_ord_toType]; exact aleph0_le_aleph _
  have : Infinite W := aleph0_le_mk_iff.mp h
  have he : #Label = #Family := by
    unfold Label Family
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_set, ← power_mul, mk_finset_of_infinite,
      mul_aleph0_eq h]
  exact Classical.choice (Cardinal.le_def _ _ |>.mp he.le)

/-- A lower label contributes its own code and all its data to a higher one. -/
def Under (N M : Label) : Prop := labelCode N ∈ range M ∧ range N ⊆ range M

theorem Under.trans {N M L : Label} (h : Under N M) (h' : Under M L) : Under N L :=
  ⟨h'.2 h.1, h.2.trans h'.2⟩

open Classical in
/-- Points added beyond the information of a given label. -/
def outside (N : Label) (s : Finset W) : Finset W :=
  s.filter (fun x ↦ pointCode x ∉ range N)

@[simp] theorem mem_outside {N : Label} {s : Finset W} {x : W} :
    x ∈ outside N s ↔ x ∈ s ∧ pointCode x ∉ range N := by
  classical
  exact Finset.mem_filter

theorem outside_mono (N : Label) {s t : Finset W} (h : s ⊆ t) :
    outside N s ⊆ outside N t := by
  classical
  exact Finset.filter_subset_filter _ h

/-- The labels in a condition form a chain. -/
def Chain (C : Finset Label) : Prop :=
  ∀ N ∈ C, ∀ M ∈ C, Under N M ∨ N = M ∨ Under M N

/-- The stem preserves all the smallness requirements on the labels. -/
def Preserves (E : W → Set W) (s : Finset W) (C : Finset Label) :
    Prop :=
  ∀ N ∈ C, ∀ B ∈ range N, Tame E B → Tame E (residual B (outside N s))

/-- A finite approximation with additional restrictions on further points. -/
structure Cond (E : W → Set W) where
  /-- The finite approximation. -/
  stem : Finset W
  /-- Promises on future growth of the stem. -/
  promises : Family
  /-- Side conditions. -/
  labels : Finset Label
  /-- The promises admit finite transversals on each initial segment. -/
  tame : Tame E promises
  /-- Side conditions are linearly arranged. -/
  chain : Chain labels
  /-- Each label's requirements are respected. -/
  valid : Preserves E stem labels

variable {E : W → Set W}

instance : Nonempty (Cond E) :=
  ⟨⟨∅, ∅, ∅, tame_empty _, by simp [Chain], by simp [Preserves]⟩⟩

/-- Each extension inherits the promises, deleting the points added in the meantime. -/
instance : Preorder (Cond E) where
  le p q := p.stem ⊆ q.stem ∧ p.labels ⊆ q.labels ∧
    residual p.promises (q.stem \ p.stem) ⊆ q.promises
  le_refl p := ⟨Finset.Subset.refl _, Finset.Subset.refl _, by simp⟩
  le_trans p q r hp hq := by
    refine ⟨hp.1.trans hq.1, hp.2.1.trans hq.2.1, ?_⟩
    have he : r.stem \ p.stem = (q.stem \ p.stem) ∪ (r.stem \ q.stem) := by
      ext x
      simp only [Finset.mem_sdiff, Finset.mem_union]
      have h₁ : x ∈ p.stem → x ∈ q.stem := fun h ↦ hp.1 h
      have h₂ : x ∈ q.stem → x ∈ r.stem := fun h ↦ hq.1 h
      tauto
    rw [he, ← residual_residual]
    exact (residual_mono hp.2.2 _).trans hq.2.2

theorem Cond.add_promises (p : Cond E) {A : Family} (h : Tame E A) :
    ∃ q : Cond E, p ≤ q ∧ A ⊆ q.promises := by
  refine ⟨⟨p.stem, p.promises ∪ A, p.labels, p.tame.union h, p.chain, p.valid⟩,
    ⟨Finset.Subset.refl _, Finset.Subset.refl _, ?_⟩, subset_union_right⟩
  change residual p.promises (p.stem \ p.stem) ⊆ p.promises ∪ A
  simp

theorem Cond.omits {p q : Cond E} (hpq : p ≤ q) {x : W} (hx : {x} ∈ p.promises)
    (hxq : x ∈ q.stem) : x ∈ p.stem := by
  by_contra h
  have he : ({x} : Finset W) \ (q.stem \ p.stem) = ∅ :=
    Finset.sdiff_eq_empty_iff_subset.mpr
      (Finset.singleton_subset_iff.mpr (Finset.mem_sdiff.mpr ⟨hxq, h⟩))
  exact q.tame.empty_notMem (hpq.2.2 ⟨_, hx, he⟩)

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
