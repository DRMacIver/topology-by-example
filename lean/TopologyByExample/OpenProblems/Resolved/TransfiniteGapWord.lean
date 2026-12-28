/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCross
public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapTwo
import Mathlib.Tactic

/-!
# A finite-coordinate model for words of length at most two on a sphere

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Square parameters. -/
abbrev Box := I × I

/-- The activity is one on the central square and vanishes at the boundary. -/
def weight (p : Box) : ℝ := min 1 (4 * min (min (p.1 : ℝ) (1 - p.1))
  (min (p.2 : ℝ) (1 - p.2)))

/-- The sphere is a square with its boundary collapsed. -/
def mark (p : Box) : ℝ × ℝ × ℝ :=
  (weight p,weight p * p.1,weight p * p.2)

/-- The parametrization is continuous. -/
theorem mark_cont : Continuous mark := by unfold mark weight; fun_prop

/-- A two-sphere in three coordinates. -/
abbrev S := ↥(range mark)

/-- The sphere is compact. -/
instance compactS : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_range mark_cont)

/-- The sphere is connected. -/
instance connectedS : PreconnectedSpace S :=
  isPreconnected_iff_preconnectedSpace.mp (isPreconnected_range mark_cont)

/-- The quotient parametrization. -/
def p (w : Box) : S := ⟨_,w,rfl⟩

/-- Continuity of the quotient parametrization. -/
theorem cp : Continuous p := mark_cont.subtype_mk _

/-- Endpoints of the interval. -/
def endAt (i : Bool) : I := cond i 1 0

/-- The origin. -/
def star : S := p (0,0)

/-- All points with zero weight are equal. -/
theorem weight_zero (w : Box) (hw : weight w = 0) : (p w).val = 0 := by
  change mark w = _
  simp [mark,hw]

/-- The origin has zero coordinates. -/
theorem star_zero : star.val = 0 := weight_zero _ (by norm_num [weight])

/-- The horizontal edges go to the origin. -/
theorem p_end (i : Bool) (x : I) : p (x,endAt i) = star := by
  apply Subtype.ext
  rw [star_zero]
  apply weight_zero
  have h := le_min (show (0 : ℝ) ≤ x from x.property.1) (sub_nonneg.mpr x.property.2)
  cases i <;> simp [weight,endAt,min_eq_right h]

/-- The vertical edges go to the origin. -/
theorem end_p (i : Bool) (x : I) : p (endAt i,x) = star := by
  apply Subtype.ext
  rw [star_zero]
  apply weight_zero
  have h := le_min (show (0 : ℝ) ≤ x from x.property.1) (sub_nonneg.mpr x.property.2)
  cases i <;> simp [weight,endAt,min_eq_left h]

/-- A two-letter word retains the order when both letters are live. -/
def word (a : S × S) :=
  let w := a.1.val.1 * a.2.val.1
  (a.1.val + a.2.val, w, w • a.1.val, w • a.2.val)

/-- Continuity of the word. -/
theorem word_cont : Continuous word := by unfold word; fun_prop

/-- The reduced word space. -/
abbrev Z := ↥(range word)

/-- Compactness of the base. -/
instance compactZ : CompactSpace Z := isCompact_iff_compactSpace.mp (isCompact_range word_cont)

/-- The base admits finite real coordinates. -/
theorem euclZ : Gap.Eucl Z := by
  have h := Gap.Eucl.real.prod (Gap.Eucl.real.prod Gap.Eucl.real)
  exact (h.prod (Gap.Eucl.real.prod (h.prod h))).sub _

/-- Represent the ordered pair as a point of the base. -/
def join (x y : S) : Z := ⟨_,(x,y),rfl⟩

/-- Continuity of joining. -/
theorem cjoin : Continuous (fun a : S × S ↦ join a.1 a.2) := word_cont.subtype_mk _

/-- The common axis. -/
def j (x : S) := join x star

/-- Continuity of the axis. -/
theorem cj : Continuous j := cjoin.comp (continuous_id.prodMk continuous_const)

/-- The two axes agree. -/
theorem star_join (x : S) : join star x = j x := by
  apply Subtype.ext
  change word (star,x) = word (x,star)
  simp [word,star_zero]

/-- Square mapping to the common axis. -/
def axis := j ∘ p

/-- Continuity of the marked square. -/
theorem ca : Continuous axis := cj.comp cp

/-- The four-dimensional test space over the sphere. -/
abbrev Quad := (S × I) × I

/-- Add the second letter parametrized by the square. -/
def full (z : Quad) := join z.1.1 (p (z.1.2,z.2))

/-- The reference map forgetting the second letter. -/
def base (z : Quad) := j z.1.1

/-- Continuity on the product. -/
theorem cf : Continuous full :=
  cjoin.comp (continuous_fst.fst.prodMk (cp.comp (continuous_fst.snd.prodMk continuous_snd)))

/-- Continuity after forgetting the square. -/
theorem cb : Continuous base := cj.comp continuous_fst.fst

/-- On either end in the second parameter the two maps agree. -/
theorem full_time (i : Bool) : full ∘ atT (endAt i) = base ∘ atT (endAt i) := by
  funext x
  simp [full,base,atT,p_end,j]

/-- On either end in the first parameter the two maps agree. -/
theorem full_side (i : Bool) : full ∘ cyl (atT (endAt i)) = base ∘ cyl (atT (endAt i)) := by
  funext x
  simp [full,base,atT,cyl,end_p,j]

end TopologyByExample.OpenProblems.Resolved.GapProduct
