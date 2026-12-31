/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingJoint
public import TopologyByExample.Theorems.AlphaProductsLeadingRetracts

/-!
# The paired cells as a retract of the label square

Use a joined matrix as the label space. All paired cells, except the
pair of corners, are isolated points of the square. Collapsing the
complement of the closed diagonal to the pair of corners is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.Alpha.Crossed

open WedgeAt

variable (p : Pair)

/-- Away from the common corner each label is isolated. -/
theorem isolated_label (z : Joined p) (h : z ≠ glue) : IsOpen {z} := by
  rcases z with _ | a | b
  · exact (h rfl).elim
  · have he : (inl a.val : Joined p) = left a := inl_of_ne a.property
    rw [← he, ← image_singleton]
    exact isOpen_image_inl_of_notMem (single_side p false _ a.property)
      (fun e ↦ a.property (Eq.symm e))
  have he : (inr b.val : Joined p) = right b := inr_of_ne b.property
  rw [← he, ← image_singleton]
  exact isOpen_image_inr_of_notMem (single_side p true _ b.property)
    (fun e ↦ b.property (Eq.symm e))

/-- The corner is nonisolated. -/
theorem not_isolated_label : ¬IsOpen ({glue} : Set (Joined p)) := by
  obtain ⟨x, hx, -⟩ := (almostDiscrete_joined p).exists_not_isOpen_singleton
  have he : x = glue := Classical.byContradiction fun h ↦ hx (isolated_label p x h)
  exact he ▸ hx

/-- Enumerate the noncorner labels. -/
def enumeration : ℕ ≃ {z : Joined p // z ≠ glue} := by
  have := countable_joined p
  have := t1_joined p
  have hi : Set.Infinite {z : Joined p | z ≠ glue} := by
    intro hf
    exact not_isolated_label p (by simpa using hf.isClosed.isOpen_compl)
  have := hi.to_subtype
  exact Classical.choice nonempty_equiv_of_countable

/-- The group with the joined matrix as labels. -/
abbrev MatrixGroup := Leading.Group (enumeration p)

/-- First coordinate of the paired diagonal in the joined square. -/
def leftLabel (z : paired p) : Joined p := inl z.val.1

/-- Second coordinate of the paired diagonal in the joined square. -/
def rightLabel (z : paired p) : Joined p := inr z.val.2

theorem left_corner (z : paired p) :
    leftLabel p z = glue ↔ z = matchCell p (0, 0) := by
  rw [← fst_corner]
  exact ⟨fun h ↦ inl_injective (h.trans inl_base.symm), fun h ↦
    by rw [leftLabel, h, inl_base]⟩

theorem right_corner (z : paired p) :
    rightLabel p z = glue ↔ z = matchCell p (0, 0) := by
  rw [← snd_corner]
  exact ⟨fun h ↦ inr_injective (h.trans inr_base.symm), fun h ↦
    by rw [rightLabel, h, inr_base]⟩

/-- The matched pairs form a closed subspace of the label square. -/
theorem closed_pairs : IsClosedEmbedding (fun z ↦ (leftLabel p z, rightLabel p z)) := by
  have := t1 p false
  have := t1 p true
  have hl : IsClosedEmbedding (inl : Side p false → Joined p) :=
    isClosedEmbedding_inl isClosed_singleton
  have hr : IsClosedEmbedding (inr : Side p true → Joined p) :=
    isClosedEmbedding_inr isClosed_singleton
  exact (hl.prodMap hr).comp (paired_closed p).isClosedEmbedding_subtypeVal

/-- Collapse the complement of the matched pairs to the pair of corners. -/
theorem retract_pairs :
    ∃ g : Joined p × Joined p → paired p, Continuous g ∧
      ∀ z, g (leftLabel p z, rightLabel p z) = z := by
  refine Leading.collapse (matchCell p (0, 0)) (closed_pairs p) fun z hz ↦ ?_
  rw [← singleton_prod_singleton]
  exact (isolated_label p _ (mt (left_corner p z).mp hz)).prod
    (isolated_label p _ (mt (right_corner p z).mp hz))

/-- The diagonal is a retract through any chosen point of any dense
subspace of a nontrivial countable power. -/
theorem power_retract {I : Type*} [Countable I] [Nontrivial I]
    {A : Set (I → MatrixGroup p)} (hd : Dense A) (x : A) :
    ∃ (s : paired p → A) (q : A → paired p), Continuous s ∧ Continuous q ∧
      s (matchCell p (0, 0)) = x ∧ LeftInverse q s := by
  have := t1_joined p
  have := t1 p false
  have := t1 p true
  obtain ⟨g, hg, he⟩ := retract_pairs p
  exact Leading.dense_power_section (matchCell p (0, 0)) (paired_isolated p)
    (closed_pairs p).continuous.fst (closed_pairs p).continuous.snd
    (left_corner p) (right_corner p) hg he hd x

end TopologyByExample.Alpha.Crossed
