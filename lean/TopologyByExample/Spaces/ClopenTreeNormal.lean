/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenTree
public import TopologyByExample.Theorems.ClopenSelections

/-!
# Open point-star refinements on the tree

Choose one member of the cover at the root and at the empty list. On the
copy joining them, extend these choices to upper semicontinuous finite
choices. Continue by induction on list length, always prescribing the
choices at the two previously treated points of each copy. Compatibility
on all copies yields upper semicontinuity in the final topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.ClopenTree

open Space FiniteSelections

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] [T1Space X]
  [ParacompactSpace X] {a b : X}

private theorem choices (h : a ≠ b) {ι : Type*} (U : ι → Set (Space a b))
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ L : Space a b → Set ι, (∀ x, Choice U x (L x)) ∧ ∀ D, IsOpen {x | L x ⊆ D} := by
  classical
  obtain ⟨A, ha⟩ := exists_choice hc root
  obtain ⟨B, hb⟩ := exists_choice hc (vertex [])
  have extend (w : List (Letter a b)) (S : Set ι) (hs : Choice U (vertex w) S) :
      ∃ L : X → Set ι, (∀ x, Choice U (cell w x) (L x)) ∧ L a = A ∧ L b = S ∧
        ∀ D, IsOpen {x | L x ⊆ D} := by
    let V (i : ι) := cell w ⁻¹' U i
    have h₁ : Choice V a A := ⟨ha.nonempty, ha.finite, fun i hi ↦ by
      change cell w a ∈ U i
      rw [cell_left]
      exact ha.mem i hi⟩
    have h₂ : Choice V b S := ⟨hs.nonempty, hs.finite, fun i hi ↦ by
      change cell w b ∈ U i
      rw [cell_right h]
      exact hs.mem i hi⟩
    obtain ⟨L, hl, hla, hlb, hlop⟩ := extend_pair V
      (fun i ↦ (ho i).preimage (continuous_cell w)) (fun x ↦ hc (cell w x)) h h₁ h₂
    exact ⟨L, fun x ↦ ⟨(hl x).nonempty, (hl x).finite, (hl x).mem⟩, hla, hlb, hlop⟩
  let step (w : List (Letter a b)) (S : Set ι) :=
    if hs : Choice U (vertex w) S then (extend w S hs).choose else fun _ ↦ ∅
  have hstep (w : List (Letter a b)) (S : Set ι) (hs : Choice U (vertex w) S) :
      (∀ x, Choice U (cell w x) (step w S x)) ∧ step w S a = A ∧ step w S b = S ∧
        ∀ D, IsOpen {x | step w S x ⊆ D} := by
    rw [show step w S = (extend w S hs).choose from dite_eq_left hs]
    exact (extend w S hs).choose_spec
  let labels : List (Letter a b) → Set ι :=
    List.rec (motive := fun _ ↦ Set ι) B (fun z w S ↦ step w S z.val)
  have good (w : List (Letter a b)) : Choice U (vertex w) (labels w) := by
    induction w with
    | nil => exact hb
    | cons z w ih =>
      have hz := (hstep w _ ih).1 z.val
      rw [cell_letter] at hz
      exact hz
  let L : Space a b → Set ι
    | root => A
    | vertex w => labels w
  have hcell (w : List (Letter a b)) (x : X) : L (cell w x) = step w (labels w) x := by
    rcases cases_point a b x with hx | hx | ⟨z, hx⟩ <;> subst x
    · rw [cell_left]
      exact (hstep w _ (good w)).2.1.symm
    · rw [cell_right h]
      exact (hstep w _ (good w)).2.2.1.symm
    · rw [cell_letter]
  refine ⟨L, ?_, fun D w ↦ ?_⟩
  · rintro (_ | w)
    · exact ha
    · exact good w
  · change IsOpen {x | L (cell w x) ⊆ D}
    simp_rw [hcell]
    exact (hstep w _ (good w)).2.2.2 D

/-- The tree of copies admits open point-star refinements. -/
public theorem fullyT4Space (h : a ≠ b) : FullyT4Space (Space a b) :=
  FiniteSelections.fullyT4Space fun _ U ↦ choices h U

/-- A disjoint union of copies of the tree admits open point-star refinements. -/
public theorem fullyT4Space_prod {I : Type*} [TopologicalSpace I] [DiscreteTopology I]
    (h : a ≠ b) : FullyT4Space (I × Space a b) := by
  apply FiniteSelections.fullyT4Space
  intro ι U ho hc
  choose L hl hop using fun i : I ↦ choices h (fun j ↦ Prod.mk i ⁻¹' U j)
    (fun j ↦ (ho j).preimage (continuous_const.prodMk continuous_id))
    (fun x ↦ hc (i, x))
  refine ⟨fun p ↦ L p.1 p.2, fun p ↦ ⟨(hl p.1 p.2).nonempty, (hl p.1 p.2).finite,
    (hl p.1 p.2).mem⟩, fun D ↦ isOpen_prod_iff.mpr fun i x hx ↦ ?_⟩
  refine ⟨{i}, {y | L i y ⊆ D}, isOpen_discrete _, hop i D, rfl, hx, ?_⟩
  rintro ⟨j, y⟩ ⟨(he : j = i), hy⟩
  subst j
  exact hy

end TopologyByExample.ClopenTree
