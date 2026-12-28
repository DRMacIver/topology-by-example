/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchSlices

/-!
# Keeping the parental label

Retain all the chosen codes and blocks, but let each child take
the label of its parent. Every patch then lies on just one slice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set BernsteinRecursion

/-- A branch with unchanged codes and the parental binary labels. -/
def Branch.recolour (q : Branch) : Branch :=
  { child := fun i ↦ ((q.child i).1, i.1)
    block := q.block
    inside := q.inside
    clopen := q.clopen
    disjoint := q.disjoint }

/-- The modified assignment, using the same request enumeration. -/
def modified (a : Code) : Option Branch := (assignment a).map Branch.recolour

theorem modified_some {a : Code} {r : Branch} (h : modified a = some r) :
    ∃ q, assignment a = some q ∧ r = q.recolour := by
  cases he : assignment a with
  | none => simp [modified, he] at h
  | some q =>
    refine ⟨q, rfl, ?_⟩
    simpa [modified, he] using h.symm

theorem modified_wf : WellFounded (Child modified) := by
  have hh (x : Point) (h : x.1 ∉ range apex) : Acc (Child modified) x := by
    constructor
    rintro y ⟨q, hq, -⟩
    obtain ⟨r, hr, -⟩ := modified_some hq
    obtain ⟨d, hd, -⟩ := assign_some hr
    exact (h ⟨d, hd.symm⟩).elim
  have ha (d : Index) : ∀ x : Point, x.1 = apex d → Acc (Child modified) x := by
    have wf : WellFounded ((· < ·) : Index → Index → Prop) := wellFounded_lt
    induction d using wf.induction with
    | h d ih =>
      intro x hx
      constructor
      rintro y ⟨q, hq, n, rfl⟩
      obtain ⟨r, hr, rfl⟩ := modified_some hq
      by_cases he : (r.child (x.2, n)).1 ∈ range apex
      · obtain ⟨e, he⟩ := he
        exact ih e (child_earlier ⟨r, hr, n, rfl⟩ hx he.symm) _ he.symm
      exact hh _ he
  constructor
  intro x
  by_cases hx : x.1 ∈ range apex
  · obtain ⟨d, hd⟩ := hx
    exact ha d x hd.symm
  exact hh x hx

/-- The label-preserving forest. -/
def splitForest : Forest where
  branch := modified
  valid := by
    intro a q h
    obtain ⟨r, hr, rfl⟩ := modified_some h
    have hv := scheduled.valid (a := a) hr
    exact ⟨hv.avoid, hv.shrink⟩
  wf := modified_wf

theorem fixed_label {x y : Point} (h : y ∈ splitForest.patch x) : y.2 = x.2 := by
  change splitForest.Reaches x y at h
  induction h with
  | refl => rfl
  | step h _ _ _ ih =>
    obtain ⟨q, _, rfl⟩ := modified_some h
    exact ih

theorem split_label : splitForest.system.Split := by
  refine continuous_def.mpr fun U _ ↦ splitForest.system.open_iff.mpr fun x hx ↦ ⟨0, ?_⟩
  rintro _ ⟨⟨y, hy, rfl⟩, _⟩
  change y.2 ∈ U
  exact (fixed_label hy).symm ▸ (show x.2 ∈ U from hx)

end TopologyByExample.TwinPatches
