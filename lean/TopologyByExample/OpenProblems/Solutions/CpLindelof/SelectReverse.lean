/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelof.SelectSwitches
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.MakeFrame

/-!
# Switches for the inverse function map

Read a bounded normalization of the inverse at each input point. The selected switches
can themselves be taken as coordinates. A label passing all switches at an actual
output point cannot pass at a point of the prescribed compact remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.CompactLabels0015 Solutions.OriginalCoord0015
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Read the clipped absolute value of the rescaled inverse at an actual point. -/
noncomputable def scaledTest (G : CpSpace Y → CpSpace X) (k : ℕ) (b : ℚ)
    (f : CpSpace Y) (x : X) : I :=
  clip 1 b |((k : ℝ) + 2) * ((G f).val x - (G (cpConst 0)).val x)|

/-- The normalized inverse reading is continuous in the function argument. -/
theorem scaledTest_f (G : CpSpace Y → CpSpace X) (hG : Continuous G)
    (k : ℕ) (b : ℚ) (x : X) : Continuous (fun f ↦ scaledTest G k b f x) :=
  (cclip 1 b).comp ((continuous_const.mul
    ((((continuous_apply x).comp continuous_subtypeVal).comp hG).sub continuous_const)).abs)

/-- The normalized inverse reading is continuous in the point argument. -/
theorem scaledTest_x (G : CpSpace Y → CpSpace X) (k : ℕ) (b : ℚ) (f : CpSpace Y) :
    Continuous (scaledTest G k b f) :=
  (cclip 1 b).comp ((continuous_const.mul ((G f).prop.sub (G (cpConst 0)).prop))).abs

/-- The pair of functions, rescaling index, switch margin, and upper threshold for a label. -/
abbrev selectionCode (Y : Type) [TopologicalSpace Y] := CpSpace Y × CpSpace Y × ℕ × ℚ × ℚ

variable [LindelofSpace X] (P : Set (StoneCech Y)) (hc : IsClosed P)
  (disj : ∀ y, stoneCechUnit y ∉ P) (G : CpSpace Y → CpSpace X) (hG : Continuous G)

/-- A countable family of switches detecting this label throughout the remainder. -/
noncomputable def witnessSet (c : selectionCode Y) : Set C(StoneCech Y, I) :=
  if h : 0 < c.2.2.2.1 then
    (select_switches P hc disj c.1 c.2.1 c.2.2.2.1 h (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose else ∅

/-- The family of selected switches for a given label is countable. -/
theorem witness_count (c : selectionCode Y) : (witnessSet P hc disj G hG c).Countable := by
  unfold witnessSet
  split
  · rename_i h
    exact (select_switches P hc disj c.1 c.2.1 c.2.2.2.1 h (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.1
  · exact countable_empty

/-- A compactified coordinate recording a switch as a real number. -/
def switchCoord (s : C(StoneCech Y, I)) : CpSpace (StoneCech Y) :=
  ⟨fun p ↦ (s p).val, continuous_subtypeVal.comp s.continuous⟩

/-- The compactified coordinates selected to rule out a label on the remainder. -/
noncomputable def extras (c : selectionCode Y) : Set (CpSpace (StoneCech Y)) :=
  switchCoord '' witnessSet P hc disj G hG c

/-- For a fixed label, countably many additional coordinates suffice. -/
theorem extras_countable (c : selectionCode Y) : (extras P hc disj G hG c).Countable :=
  (witness_count P hc disj G hG c).image _

private theorem clip_unit (x : I) : clip 0 1 x.val = x := by
  apply Subtype.ext
  change max 0 (min 1 _) = _
  norm_num [min_eq_right x.prop.2]
  exact x.prop.1

variable {P hc disj G hG}

/-- A selected switch contradicts the label at an actual input point paired with a remainder
point. -/
theorem exclude_label (D : Set (CpSpace (StoneCech Y))) (u v : CpSpace Y) (k : ℕ)
    (δ b : ℚ) (pos : 0 < δ) (inc : extras P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (x : X) (p : StoneCech Y) (hp : p ∈ P) :
    ∃ j : D × Bool × ℚ × ℚ, ¬ (
      (((switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 0) ∧
      ((1 - (switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 1)) := by
  let c : selectionCode Y := (u, v, k, δ, b)
  have H := (select_switches P hc disj u v δ pos (scaledTest G k b)
    (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.2 x p hp
  obtain ⟨s, hs, bad⟩ := H
  have hm : s ∈ witnessSet P hc disj G hG c := by
    simpa only [witnessSet, c, dite_eq_left pos] using hs
  let a : D := ⟨switchCoord s, inc (mem_image_of_mem _ hm)⟩
  let j : D × Bool × ℚ × ℚ := (a, false, 0, 1)
  have val (q : StoneCech Y) : switches D j (project D q) = s q := clip_unit (s q)
  have same : blendFn D u v j = rawBlend u v s := by
    apply Subtype.ext; funext t
    change (1 + -(originalSwitch D j).val t) * u.val t +
      (originalSwitch D j).val t * v.val t = _
    rw [originalSwitch_val, val]
    rfl
  exact ⟨j, by simpa only [val, same] using bad⟩

/-- A compactified output coordinate model containing the selected switches for each hit
separates the realized output points from the entire prescribed remainder set. -/
theorem separates_of_hits (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ x : X, ∃ u ∈ B, ∃ v ∈ B, ∃ (k : ℕ) (δ b : ℚ), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  intro y p hp he
  obtain ⟨x, u, hu, v, hv, k, δ, b, pos, hit⟩ := hits y
  obtain ⟨j, bad⟩ := exclude_label D u v k δ b pos (stable u hu v hv k δ b) x p hp
  apply bad
  rw [← he]
  exact hit j

/-- Actual reverse labels separate the original output from the prescribed compact remainder. -/
theorem separates_of_reverse_hit (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ (u v : B) (k : ℕ) (δ b : ℚ) (x : X), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  apply separates_of_hits B D stable
  intro y
  obtain ⟨u, v, k, δ, b, x, h, test⟩ := hits y
  exact ⟨x, u.val, u.prop, v.val, v.prop, k, δ, b, h, test⟩

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
