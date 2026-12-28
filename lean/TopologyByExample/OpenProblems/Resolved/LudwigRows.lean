/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LudwigIndependent

/-!
# Testing openness by finite patterns

Use the block colouring of Deklan Webster's proof of TBE-OP-0838 to
generate a bit at each earlier point for each label. A label specifies
an initial segment, and optionally two subsets F and U of that segment.
Its target set is F together with the points of U carrying the bit 1.
Without a pair of subsets the target is the endpoint together with all
earlier points carrying 1.

The crucial asymmetry is that we test the *raw bit* at an earlier
point against *membership in the target* at the point being tested.
This permits arbitrary finite interpolation despite the overrides on
F and outside U. We define openness by these tests directly, without
assuming the test sets themselves are open.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Ludwig

open TopologyByExample.OpenProblems.Solutions.TbeOp0838 Set

/-- A block colouring and a family of independent bit tests. -/
structure Data where
  /-- A colour for each ordered pair. -/
  c : Index → Index → Ix M
  /-- Every colour occurs constantly between two members of any
  family of arbitrarily high countable blocks. -/
  blocks : ∀ R : Set Index → Prop, (∀ B, R B → B.Countable) →
    (∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) → ∀ γ, ∃ A B, R A ∧ R B ∧
      ∀ x ∈ A, ∀ y ∈ B, x < y ∧ c x y = γ
  /-- Each bit depends on the label and the colour. -/
  h : Label → Ix M → Prop
  /-- Every prescribed finite string occurs at a common colour. -/
  hit : ∀ F : Finset Label, ∀ f : Label → Prop, ∃ t, ∀ l ∈ F, h l t = f l

theorem data_exists : Nonempty Data := by
  obtain ⟨c, hc⟩ := exists_block_color
  obtain ⟨h, hh⟩ := independent
  exact ⟨⟨c, hc, h, hh⟩⟩

namespace Data

variable (D : Data)

/-- The point's unmodified bit for this label. -/
def bit (l : Label) (x : Index) : Prop := D.h l (D.c x l.1)

/-- Override the bit on the two forced regions. -/
def target (l : Label) : Set Index :=
  match l.2 with
  | none => {x | x = l.1 ∨ x < l.1 ∧ D.bit l x}
  | some (F, U) => Subtype.val '' F ∪ (Subtype.val '' U ∩ {x | D.bit l x})

/-- Matching is automatic on the diagonal and above the cutoff.
Below the cutoff, test the bit against the prescribed membership. -/
def Match (x y : Index) (l : Label) : Prop :=
  x = y ∨ (l.1 < x ∧ l.1 < y) ∨ (x < l.1 ∧ (D.bit l x ↔ y ∈ D.target l))

/-- Membership is secured by matching finitely many labels. -/
def Allowed (U : Set Index) : Prop :=
  ∀ y ∈ U, ∃ F : Finset Label, ∀ x, (∀ l ∈ F, D.Match x y l) → x ∈ U

/-- The finite tests define a topology, as witnesses for two
conditions can be combined by taking their union. -/
@[instance_reducible] def topology : TopologicalSpace Index where
  IsOpen := D.Allowed
  isOpen_univ _ _ := ⟨∅, fun x _ ↦ mem_univ x⟩
  isOpen_inter _ _ hU hV y hy := by
    classical
    obtain ⟨A, ha⟩ := hU y hy.1
    obtain ⟨B, hb⟩ := hV y hy.2
    exact ⟨A ∪ B, fun x hx ↦ ⟨ha _ (fun l hl ↦ hx l (Finset.mem_union_left _ hl)),
      hb _ (fun l hl ↦ hx l (Finset.mem_union_right _ hl))⟩⟩
  isOpen_sUnion _ ho y hy := by
    obtain ⟨U, hu, hy'⟩ := mem_sUnion.mp hy
    obtain ⟨F, hf⟩ := ho U hu y hy'
    exact ⟨F, fun x hx ↦ mem_sUnion.mpr ⟨U, hu, hf x hx⟩⟩

end Data
end TopologyByExample.OpenProblems.Resolved.Ludwig
