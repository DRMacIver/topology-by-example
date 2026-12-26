/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.UnitInterval

/-!
# Finite changes in rows of the unit cube

A basic open box in a product of intervals is specified by finitely many
coordinates and a countable basis in each. Given two nonempty countable
unions of boxes, there is a fixed finite set of coordinates on which any
point can be changed so that membership in the two unions agrees. Indeed,
choose one box in each union and allow all coordinates mentioned by either
box to vary. This gives a connected subset meeting both unions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.ConnectedRows

/-- A pair of countable ordinals indexes a column. -/
abbrev Index := OmegaOne × OmegaOne

/-- A row of the matrix. -/
abbrev Point := Index → unitInterval

/-- The finite list of coordinate restrictions defining a box. -/
abbrev Box := Finset (Index × ℕ)

/-- A countable family of boxes. -/
abbrev Code := ℕ → Box

/-- Enumerate the countable basis, with repetitions allowed. -/
theorem enumeration : ∃ e : ℕ → Set unitInterval,
    countableBasis unitInterval = range e := by
  obtain ⟨B, hb, -⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
    (mem_univ 0) isOpen_univ
  exact (countable_countableBasis _).exists_eq_range ⟨B, hb⟩

/-- The named basis of the unit interval. -/
def basic : ℕ → Set unitInterval := enumeration.choose

/-- The set of points satisfying the restrictions of a box. -/
def box (p : Box) : Set Point := {f | ∀ u ∈ p, f u.1 ∈ basic u.2}

/-- The coordinates mentioned by a box. -/
def dom (p : Box) := p.image Prod.fst

/-- The union of a sequence of boxes. -/
def boxes (p : Code) := ⋃ n, box (p n)

/-- Each box is open. -/
theorem open_box (p : Box) : IsOpen (box p) := by
  simp only [box, ofPred_forall]
  refine isOpen_biInter_finset fun u _ ↦ IsOpen.preimage (continuous_apply u.1) ?_
  apply isOpen_of_mem_countableBasis
  rw [enumeration.choose_spec]
  exact ⟨u.2, rfl⟩

/-- Countable unions of boxes are open. -/
theorem open_boxes (p : Code) : IsOpen (boxes p) := isOpen_iUnion fun _ ↦ open_box _

/-- Membership in a box only depends on the coordinates it mentions. -/
theorem mem_box_of_eq {p : Box} {f g : Point} (hf : f ∈ box p)
    (h : ∀ i ∈ dom p, g i = f i) : g ∈ box p := by
  intro u hu
  rw [h u.1 (Finset.mem_image.mpr ⟨u, hu, rfl⟩)]
  exact hf u hu

/-- A neighbourhood can be specified by one named basic open set at each
of finitely many coordinates. -/
theorem basic_neighbourhood {U : Set Point} (ho : IsOpen U) {f : Point} (hf : f ∈ U) :
    ∃ (F : Finset Index) (n : Index → ℕ), (∀ i ∈ F, f i ∈ basic (n i)) ∧
      ∀ g : Point, (∀ i ∈ F, g i ∈ basic (n i)) → g ∈ U := by
  classical
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp ho f hf
  have h (i : Index) (hi : i ∈ F) : ∃ n, f i ∈ basic n ∧ basic n ⊆ W i := by
    obtain ⟨B, hb, hfi, he⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
      (hw i hi).2 (hw i hi).1
    obtain ⟨n, rfl⟩ := show B ∈ range basic from enumeration.choose_spec.subset hb
    exact ⟨n, hfi, he⟩
  choose! n hn hs' using h
  exact ⟨F, n, hn, fun _ hg ↦ hs fun i hi ↦ hs' i hi (hg i hi)⟩

/-- The named boxes are a basis. -/
theorem exists_box {U : Set Point} (ho : IsOpen U) {f : Point} (hf : f ∈ U) :
    ∃ p : Box, f ∈ box p ∧ box p ⊆ U := by
  obtain ⟨F, n, hn, hs⟩ := basic_neighbourhood ho hf
  refine ⟨F.image (fun i ↦ (i, n i)), ?_, fun g hg ↦ hs g fun i hi ↦
    hg (i, n i) (Finset.mem_image.mpr ⟨i, hi, rfl⟩)⟩
  intro u hu
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hu
  exact hn i hi

/-- The column indices supporting countably many boxes are bounded in
their first coordinate. -/
theorem bounded (p : Code) :
    ∃ b : OmegaOne, ∀ n, ∀ i ∈ dom (p n), i.1 ≤ b := by
  have ht := countable_iUnion fun n ↦ ((dom (p n)).finite_toSet.image Prod.fst).countable
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  exact ⟨b, fun n i hi ↦ hb (mem_iUnion.mpr ⟨n, i, hi, rfl⟩)⟩

/-- A fixed finite set of coordinates suffices to prevent two specified
countable unions of boxes from separating the rows of a matrix. -/
theorem finite_change (p q : Code) :
    ∃ F : Finset Index, ∀ f : Point, ∃ g : Point, (∀ i ∉ F, g i = f i) ∧
      ((boxes p).Nonempty → (boxes q).Nonempty → (g ∈ boxes p ↔ g ∈ boxes q)) := by
  classical
  rcases (boxes p).eq_empty_or_nonempty with hp | ⟨x, hx⟩
  · exact ⟨∅, fun f ↦ ⟨f, fun _ _ ↦ rfl, fun h ↦ (h.ne_empty hp).elim⟩⟩
  rcases (boxes q).eq_empty_or_nonempty with hq | ⟨y, hy⟩
  · exact ⟨∅, fun f ↦ ⟨f, fun _ _ ↦ rfl, fun _ h ↦ (h.ne_empty hq).elim⟩⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  let F := dom (p m) ∪ dom (q n)
  refine ⟨F, fun f ↦ ?_⟩
  let patch (g : Point) (i : Index) := if i ∈ F then g i else f i
  have hc : Continuous patch := continuous_pi fun i ↦ by
    by_cases h : i ∈ F
    · simp only [patch, ite_eq_left h]
      exact continuous_apply i
    · simp only [patch, ite_eq_right h]
      exact continuous_const
  have h₁ : (range patch ∩ boxes p).Nonempty :=
    ⟨_, mem_range_self x, mem_iUnion.mpr ⟨m, mem_box_of_eq hm fun _ hi ↦
      ite_eq_left (Finset.mem_union_left _ hi)⟩⟩
  have h₂ : (range patch ∩ boxes q).Nonempty :=
    ⟨_, mem_range_self y, mem_iUnion.mpr ⟨n, mem_box_of_eq hn fun _ hi ↦
      ite_eq_left (Finset.mem_union_right _ hi)⟩⟩
  have he : ∃ g ∈ range patch, g ∈ boxes p ↔ g ∈ boxes q := by
    by_contra h
    have hu : range patch ⊆ boxes p ∪ boxes q := fun g hg ↦ by
      by_contra ht
      exact h ⟨g, hg, iff_of_false (fun t ↦ ht (.inl t)) (fun t ↦ ht (.inr t))⟩
    obtain ⟨g, hg, hp, hq⟩ := isPreconnected_range hc _ _ (open_boxes p) (open_boxes q) hu h₁ h₂
    exact h ⟨g, hg, iff_of_true hp hq⟩
  obtain ⟨_, ⟨g, rfl⟩, h⟩ := he
  exact ⟨patch g, fun _ hi ↦ ite_eq_right hi, fun _ _ ↦ h⟩

end TopologyByExample.ConnectedRows
