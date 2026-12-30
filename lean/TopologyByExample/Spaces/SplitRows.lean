/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingExtension
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.LindelofNetworkProduct

/-!
# Separating the two sides of the oscillating pairs

Record the side of each row as one more discrete coordinate. Matching
a row on the first side with the corresponding row on the second side
gives an uncountable closed discrete set in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample

namespace SplitRows

open OscillatingPairs (row point)

/-- The rows with a tag recording their side. -/
abbrev Old := ↥(range (fun p : Ω × Bool ↦ (row p, p.2)))

/-- A row with its tag. -/
@[expose] noncomputable def mark (p : Ω × Bool) : Old := ⟨(row p, p.2), mem_range_self p⟩

theorem surjective_mark : Function.Surjective mark := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

theorem injective_mark : Function.Injective mark :=
  fun _ _ he ↦ OscillatingPairs.injective_row (congrArg (fun x : Old ↦ x.val.1) he)

/-- The rows of one side, with their original topology. -/
@[expose] noncomputable def side (b : Bool) : Set OscillatingPairs.Space :=
  range fun a : Ω ↦ point (a, b)

/-- The inclusion of one side into the tagged space. -/
@[expose] def tag (b : Bool) (x : side b) : Old := ⟨(x.val.val, b), by
  obtain ⟨a, ha⟩ := x.property
  exact ⟨(a, b), Prod.ext (congrArg Subtype.val ha) rfl⟩⟩

theorem continuous_tag (b : Bool) : Continuous (tag b) :=
  ((continuous_subtypeVal.comp continuous_subtypeVal).prodMk continuous_const).subtype_mk _

theorem covered (x : Old) : ∃ b, x ∈ range (tag b) := by
  obtain ⟨⟨a, b⟩, rfl⟩ := surjective_mark x
  exact ⟨b, ⟨point (a, b), ⟨a, rfl⟩⟩, rfl⟩

theorem old_hereditarilyLindelof : HereditarilyLindelofSpace Old := by
  have : HereditarilyLindelofSpace OscillatingPairs.Space := OscillatingPairs.hereditarilyLindelof
  exact hereditarilyLindelof_of_images (fun b ↦ inferInstance) tag continuous_tag covered

/-- The paired rows in the two different clopen sides. -/
noncomputable def pair (a : Ω) : Old × Old := (mark (a, false), mark (a, true))

private def readAt (a : Ω) (x : Old) : ℕ × Bool := (x.val.1 a, x.val.2)

private theorem continuous_readAt (a : Ω) : Continuous (readAt a) :=
  ((continuous_apply a).comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (continuous_snd.comp continuous_subtypeVal)

/-- A coordinate beyond both indices isolates the point from every other matched pair. -/
private theorem separates (x : Old × Old) :
    ∃ a : Ω, ∀ b, Prod.map (readAt a) (readAt a) (pair b) =
      Prod.map (readAt a) (readAt a) x → pair b = x := by
  obtain ⟨x, y⟩ := x
  obtain ⟨⟨i, s⟩, rfl⟩ := surjective_mark x
  obtain ⟨⟨j, t⟩, rfl⟩ := surjective_mark y
  let a := max i j
  have hi : i ≤ a := le_max_left _ _
  have hj : j ≤ a := le_max_right _ _
  refine ⟨a, fun b he ↦ ?_⟩
  have h₀ : row (b, false) a = row (i, s) a := congrArg (fun p ↦ p.1.1) he
  have h₁ : row (b, true) a = row (j, t) a := congrArg (fun p ↦ p.2.1) he
  rcases le_or_gt b a with hb | hb
  · exact Prod.ext (congrArg mark (OscillatingPairs.eq_of_coord hb hi h₀))
      (congrArg mark (OscillatingPairs.eq_of_coord hb hj h₁))
  have h : row (b, false) a = row (b, true) a := by
    rw [OscillatingPairs.row_before (p := (b, false)) hb,
      OscillatingPairs.row_before (p := (b, true)) hb]
  have e := OscillatingPairs.eq_of_coord (p := (i, s)) (q := (j, t)) hi hj
    (h₀.symm.trans (h.trans h₁))
  have hs : false = s := congrArg (fun p ↦ p.1.2) he
  have ht : true = t := congrArg (fun p ↦ p.2.2) he
  exact (Bool.false_ne_true (hs.trans ((congrArg Prod.snd e).trans ht.symm))).elim

/-- The matching is closed discrete and uncountable. -/
theorem matching : IsClosed (range pair) ∧ IsDiscrete (range pair) ∧
    ¬ (range pair).Countable := by
  have hi : Function.Injective pair := fun _ _ h ↦
    congrArg Prod.fst (injective_mark (congrArg Prod.fst h))
  have hunc : ¬ (range pair).Countable := by
    intro h
    have hs := h.preimage hi
    rw [preimage_range, countable_univ_iff] at hs
    exact not_countable hs
  refine and_assoc.mp ⟨isClosed_and_discrete_iff.mpr ?_, hunc⟩
  intro x
  obtain ⟨a, ha⟩ := separates x
  let g := Prod.map (readAt a) (readAt a)
  have hc : Continuous g := (continuous_readAt a).prodMap (continuous_readAt a)
  rw [Filter.disjoint_principal_right]
  refine mem_nhdsWithin.mpr ⟨g ⁻¹' {g x}, (isOpen_discrete _).preimage hc, rfl, ?_⟩
  rintro _ ⟨h, hn⟩ ⟨b, rfl⟩
  exact hn (ha b h)

theorem old_not_lindelofSquare : ¬ LindelofSquare Old := by
  intro h
  exact matching.2.2 (matching.1.isLindelof.countable_of_isDiscrete matching.2.1)

end SplitRows

end TopologyByExample
