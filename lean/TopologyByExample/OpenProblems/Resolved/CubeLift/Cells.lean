/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerCH
public import Mathlib.MeasureTheory.Measure.Filter

/-!
# Preserving local null relations in a lifting

The finite cells and recursion adapt the interval proof in `BorelLifting`.
Require every point of a lifted cell to belong to the measure support of the
original cell. This preserves each clopen set exactly. At a countable step,
the points already forced to lie on either side form two disjoint measurable
sets, provided the open part on which each measurable set is null belongs
to the same σ-algebra and cuts off only a null set.

The original proof in `BorelLifting` was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeLift

open MeasureTheory

variable {X : Type} [TopologicalSpace X] [MeasurableSpace X]

/-- Points with a clopen neighbourhood on which `A` is null. -/
def away (μ : Measure X) (A : Set X) :=
  {x | ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ μ (U ∩ A) = 0}

/-- Conditions ensuring that the local constraints can be imposed measurably. -/
structure Local (μ : Measure X) : Prop where
  pos : ∀ U : Set X, IsClopen U → U.Nonempty → μ U ≠ 0
  meas : ∀ A, MeasurableSet A → MeasurableSet (away μ A)
  null : ∀ A, MeasurableSet A → μ (away μ A ∩ A) = 0

/-- A finite Boolean combination. -/
def cell (A : OmegaOne → Set X) (s : Finset (OmegaOne × Bool)) : Set X :=
  {x | ∀ p ∈ s, x ∈ A p.1 ↔ p.2 = true}

variable {μ : Measure X} {A f g : OmegaOne → Set X}
variable {s : Finset (OmegaOne × Bool)} {a : OmegaOne}

omit [TopologicalSpace X] [MeasurableSpace X] in
theorem cell_congr (h : ∀ p ∈ s, f p.1 = g p.1) : cell f s = cell g s := by
  ext x
  exact forall₂_congr fun p hp ↦ by rw [h p hp]

omit [TopologicalSpace X] in
theorem cell_meas (h : ∀ p ∈ s, MeasurableSet (A p.1)) : MeasurableSet (cell A s) := by
  rw [show cell A s = ⋂ p ∈ s, {x | x ∈ A p.1 ↔ p.2 = true} from by ext; simp [cell]]
  exact s.measurableSet_biInter fun p hp ↦ (h p hp).iff (MeasurableSet.const _)

omit [TopologicalSpace X] in
theorem ae_cell (h : ∀ p ∈ s, f p.1 =ᵐ[μ] A p.1) :
    ∀ᵐ x ∂μ, x ∈ cell f s ↔ x ∈ cell A s := by
  have he : ∀ᵐ x ∂μ, ∀ p ∈ s, x ∈ f p.1 ↔ x ∈ A p.1 :=
    s.eventually_all.mpr fun p hp ↦ eventuallyEqSet_iff.mp (h p hp)
  exact he.mono fun _ hx ↦ forall₂_congr fun p hp ↦ by rw [hx p hp]

/-- At every point the new decision respects all local constraints from earlier cells. -/
def Respects (μ : Measure X) (A f : OmegaOne → Set X) (a : OmegaOne) (Y : Set X) : Prop :=
  ∀ s : Finset (OmegaOne × Bool), (∀ p ∈ s, p.1 < a) → ∀ x ∈ cell f s,
    (x ∈ away μ (cell A s \ A a) → x ∈ Y) ∧
    (x ∈ away μ (cell A s ∩ A a) → x ∉ Y)

theorem Respects.congr {Y : Set X} (h : Respects μ A f a Y)
    (he : ∀ b < a, f b = g b) : Respects μ A g a Y := by
  intro s hs
  rw [← cell_congr fun p hp ↦ he _ (hs p hp)]
  exact h s hs

theorem cell_pos (hl : Local μ) (h : ∀ p ∈ s, Respects μ A f p.1 (f p.1))
    {x : X} (hx : x ∈ cell f s) (U : Set X) (hu : IsClopen U) (hU : x ∈ U) :
    μ (U ∩ cell A s) ≠ 0 := by
  classical
  intro hn
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp only [cell, Finset.notMem_empty, IsEmpty.forall_iff, implies_true, ofPred_true,
      inter_univ] at hn
    exact hl.pos U hu ⟨x,hU⟩ hn
  obtain ⟨p,hp,hm⟩ := s.exists_max_image Prod.fst hne
  let t := s.filter (fun q ↦ q.1 < p.1)
  have ht : ∀ q ∈ t, q.1 < p.1 := fun _ h ↦ (Finset.mem_filter.mp h).2
  have ht' : x ∈ cell f t := fun q h ↦ hx q (Finset.filter_subset _ _ h)
  obtain ⟨h₁,h₂⟩ := h p hp t ht x ht'
  have hs {y} (hy : y ∈ cell A t) (he : y ∈ A p.1 ↔ x ∈ f p.1) :
      y ∈ cell A s := by
    intro q hq
    rcases (hm q hq).eq_or_lt with h | h
    · rw [← hx q hq, h]
      exact he
    exact hy q (Finset.mem_filter.mpr ⟨hq,h⟩)
  by_cases he : x ∈ f p.1
  · refine h₂ ⟨U,hu,hU,measure_mono_null ?_ hn⟩ he
    exact fun _ h ↦ ⟨h.1,hs h.2.1 (iff_of_true h.2.2 he)⟩
  refine he (h₁ ⟨U,hu,hU,measure_mono_null ?_ hn⟩)
  exact fun _ h ↦ ⟨h.1,hs h.2.1 (iff_of_false h.2.2 he)⟩

/-- Only countably many finite cells are involved before stage `a`. -/
theorem earlier (a : OmegaOne) :
    {s : Finset (OmegaOne × Bool) | ∀ p ∈ s, p.1 < a}.Countable := by
  classical
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  refine (countable_range fun t : Finset (Iio a × Bool) ↦
    t.image fun p ↦ (p.1.val,p.2)).mono fun s hs ↦ ?_
  refine ⟨s.attach.image fun p ↦ (⟨p.val.1,hs p.val p.property⟩,p.val.2), ?_⟩
  ext p
  simp only [Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
  constructor
  · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩
    exact hq
  · exact fun hp ↦ ⟨_, ⟨p, hp, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CubeLift
