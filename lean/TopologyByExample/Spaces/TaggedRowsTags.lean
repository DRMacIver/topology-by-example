/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsBasic

/-!
# Detecting private coordinates from the ordinary entries

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


/-- The private labels appearing in a point. -/
def tags (x : A.Space) := {d : D | Sum.inr d ∈ x.val}

theorem along_generator {s : Set (I ⊕ D)} (hs : s ∈ A.generators) (d : D) :
    ∀ᶠ i in atTop, i ∈ A.row d → (Sum.inl i ∈ s ↔ Sum.inr d ∈ s) := by
  rcases hs with ⟨e, rfl⟩ | ⟨e, a, rfl⟩
  · by_cases h : d = e
    · subst e
      exact Eventually.of_forall fun _ hi ↦ iff_of_true (A.inl.mpr hi) (A.inr.mpr rfl)
    obtain ⟨a, ha⟩ := A.separate _ _ h
    filter_upwards [eventually_ge_atTop a] with i hi hm
    exact iff_of_false (mt A.inl.mp (ha i hi hm)) (mt A.inr.mp h)
  filter_upwards [eventually_ge_atTop a] with i hi _
  exact iff_of_false (fun h ↦ hi.not_gt (A.part_inl.mp h).2) A.part_inr

theorem along (x : A.Space) (d : D) :
    ∀ᶠ i in atTop, i ∈ A.row d → (Sum.inl i ∈ x.val ↔ d ∈ A.tags x) := by
  change ∀ᶠ i in atTop, i ∈ A.row d → (Sum.inl i ∈ x.val ↔ Sum.inr d ∈ x.val)
  obtain ⟨L, he⟩ := x.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact Eventually.of_forall fun _ _ ↦ iff_of_false id id
  | cons y ys ih =>
    filter_upwards [A.along_generator y.mem d, ih] with i h h' hi
    rw [add, mem_symmDiff, mem_symmDiff, h hi, h' hi]

theorem unique [Nonempty I] {x y : A.Space}
    (h : ∀ i : I, Sum.inl i ∈ x.val ↔ Sum.inl i ∈ y.val) : x = y := by
  apply Row.ext
  ext t
  rcases t with i | d
  · exact h i
  obtain ⟨a, ha⟩ := eventually_atTop.1 ((A.along x d).and (A.along y d))
  obtain ⟨i, hi, hm⟩ := A.cofinal d a
  exact ((ha i hi.le).1 hm).symm.trans ((h i).trans ((ha i hi.le).2 hm))

end Data

end TopologyByExample.TaggedRows
