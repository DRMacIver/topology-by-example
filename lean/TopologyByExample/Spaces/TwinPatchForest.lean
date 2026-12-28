/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchBranch

/-!
# Well-founded patch constructions

A path from a point to a descendant contributes to its patch
when the last point lies over every block traversed along the path.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set

/-- The immediate child relation, independently of restrictions by the blocks. -/
def Child (L : Code → Option Branch) (y x : Point) : Prop :=
  ∃ q : Branch, L x.1 = some q ∧ ∃ n, y = q.child (x.2, n)

/-- A well-founded system of assignments to the pairs. -/
structure Forest where
  /-- Some pairs receive branches. All other pairs will be isolated. -/
  branch : Code → Option Branch
  valid : ∀ {a q}, branch a = some q → q.At a
  wf : WellFounded (Child branch)

namespace Forest

variable (T : Forest)

/-- Finite descent subject to the clopen restrictions along the path. -/
inductive Reaches : Point → Point → Prop where
  /-- Each point belongs to its own patch. -/
  | refl (x) : Reaches x x
  /-- A child contributes the part of its patch in the corresponding block. -/
  | step {x y : Point} {q : Branch} (h : T.branch x.1 = some q)
      (n : ℕ) (hy : y.1 ∈ q.block (x.2, n)) (hp : Reaches (q.child (x.2, n)) y) :
      Reaches x y

/-- The patch at a given point. -/
def patch (x : Point) : Set Point := {y | T.Reaches x y}

theorem mem (x : Point) : x ∈ T.patch x := Reaches.refl _

theorem singleton {x : Point} (h : T.branch x.1 = none) : T.patch x = {x} := by
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (T.mem x))
  cases hy with
  | refl => rfl
  | step h' => simp [h] at h'

theorem decompose {x : Point} {q : Branch} (h : T.branch x.1 = some q) :
    T.patch x = insert x (⋃ n, T.patch (q.child (x.2, n)) ∩ Prod.fst ⁻¹' q.block (x.2, n)) := by
  ext y
  constructor
  · intro hy
    cases hy with
    | refl => exact Or.inl rfl
    | step h' n hy hp =>
      obtain rfl := Option.some.inj (h'.symm.trans h)
      exact Or.inr (mem_iUnion.mpr ⟨n, hp, hy⟩)
  rintro (rfl | hy)
  · exact T.mem _
  obtain ⟨n, h₁, h₂⟩ := mem_iUnion.mp hy
  exact Reaches.step h n h₂ h₁

theorem restriction {x y : Point} {q : Branch} (h : T.branch x.1 = some q)
    {n : ℕ} (hy : y.1 ∈ q.block (x.2, n)) :
    y ∈ T.patch x ↔ y ∈ T.patch (q.child (x.2, n)) := by
  rw [T.decompose h]
  constructor
  · rintro (rfl | hm)
    · exact False.elim ((T.valid h).avoid _ hy)
    obtain ⟨m, hp, he⟩ := mem_iUnion.mp hm
    obtain rfl : m = n := congrArg Prod.snd (Branch.unique he hy)
    exact hp
  exact fun hp ↦ Or.inr (mem_iUnion.mpr ⟨n, hp, hy⟩)

theorem child_mem {x : Point} {q : Branch} (h : T.branch x.1 = some q)
    (n : ℕ) : q.child (x.2, n) ∈ T.patch x :=
  (T.restriction h (q.inside (x.2, n))).mpr (T.mem _)

end Forest

end TopologyByExample.TwinPatches
