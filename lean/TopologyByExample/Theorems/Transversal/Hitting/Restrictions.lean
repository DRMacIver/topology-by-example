/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowIdeals
public import TopologyByExample.Theorems.Transversal.Separation.Basic
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Cofinite capture and eventual domination on restrictions

As in `WideDiscrete.thin`, code the union of the rows by natural numbers.
A neighbourhood gives a function recording in each row the largest code missed,
or zero if there are no misses.
Cofinite capture of the rows indexed by E is equivalent to eventual boundedness
of all these functions on E. The rows can overlap or repeat.

The orthogonal of any family of sets has such a description using supports
of functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.RowGraphs

open Transversal.Separation

/-- The sets of indices on which F admits a common eventual upper bound. -/
def bounded (F : Set (ℕ → ℕ)) : Set (Set ℕ) :=
  {E | ∃ g : ℕ → ℕ, ∀ f ∈ F, {n ∈ E | g n < f n}.Finite}

/-- Every cofinite row ideal is determined by eventual domination on restrictions,
even for overlapping rows. -/
theorem of_rows {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} (hs : Rows x s) :
    ∃ F, rowIdeal .cofinite x s = bounded F := by
  obtain ⟨code, hi⟩ := countable_iff_exists_injOn.mp (countable_iUnion fun n ↦ (hs n).1)
  let b (U : Set X) (n : ℕ) := sSup (code '' (s n \ U))
  have le_b (U : Set X) (n : ℕ) (hf : (s n \ U).Finite) {y : X} (hy : y ∈ s n \ U) :
      code y ≤ b U n :=
    le_csSup (hf.image code).bddAbove (mem_image_of_mem code hy)
  refine ⟨b '' (𝓝 x).sets, Subset.antisymm ?_ ?_⟩
  · rintro E ⟨A, ha, ht⟩
    -- A fixed missed point can contribute only below its own code.
    refine ⟨fun n ↦ max n (b A n), ?_⟩
    rintro _ ⟨U, hu, rfl⟩
    obtain ⟨m, hm⟩ := ((ha U hu).image code).bddAbove
    refine (finite_Iio m).subset ?_
    rintro n ⟨hn, hlt⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ := exists_lt_of_lt_csSup' hlt
    have hyA : y ∈ A := by
      by_contra h'
      exact h.not_ge (le_max_of_le_right (le_b A n (ht n hn) ⟨hy.1, h'⟩))
    exact (lt_of_le_of_lt (le_max_left _ _) h).trans_le (hm ⟨y, ⟨hyA, hy.2⟩, rfl⟩)
  rintro E ⟨g, hg⟩
  let A := ⋃ n ∈ E, {y ∈ s n | g n < code y}
  refine ⟨A, fun U hu ↦ ?_, fun n hn ↦ ?_⟩
  · have he := hg (b U) ⟨U, hu, rfl⟩
    refine (he.biUnion (t := fun n ↦ s n \ U) fun n _ ↦ (hs n).2.2 U hu).subset ?_
    intro y hy
    obtain ⟨n, hn, hys, hc⟩ := mem_iUnion₂.mp hy.1
    have hmiss : y ∈ s n \ U := ⟨hys, hy.2⟩
    exact mem_iUnion₂.mpr ⟨n, ⟨hn, hc.trans_le (le_b U n ((hs n).2.2 U hu) hmiss)⟩, hmiss⟩
  apply Set.Finite.of_finite_image (f := code) _
    (hi.mono (sdiff_subset.trans (subset_iUnion s n)))
  refine (finite_Iic (g n)).subset ?_
  rintro _ ⟨y, hy, rfl⟩
  exact le_of_not_gt fun h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, hn, hy.1, h⟩)

/-- Orthogonality to J means eventual domination of all functions whose
supports belong to J. The zero function then suffices. -/
theorem orth_eq_bounded (J : Set (Set ℕ)) :
    orth J = bounded {f | Function.support f ∈ J} := by
  refine Subset.antisymm (fun E he ↦ ⟨fun _ ↦ 0, fun f hf ↦ ?_⟩) ?_
  · exact (he _ hf).subset fun _ hn ↦ ⟨hn.1, ne_of_gt hn.2⟩
  rintro E ⟨g, hg⟩ Z hz
  let f := Z.indicator fun n ↦ g n + 1
  have hs : Function.support f = Z := by
    unfold f
    rw [support_indicator, Function.support_eq_univ, inter_univ]
    exact fun _ ↦ Nat.succ_ne_zero _
  refine (hg f (show Function.support f ∈ J from hs.symm ▸ hz)).subset ?_
  intro n hn
  refine ⟨hn.1, ?_⟩
  unfold f
  rw [indicator_of_mem hn.2]
  exact Nat.lt_succ_self _

/-- Every bipolar ideal has the restriction form, including the full ideal. -/
theorem of_bipolar {I : Set (Set ℕ)} (h : Bipolar I) : ∃ F, I = bounded F :=
  ⟨_, (show orth (orth I) = I from h).symm.trans (orth_eq_bounded (orth I))⟩

end TopologyByExample.Alpha.RowGraphs
