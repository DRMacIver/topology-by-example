/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.Spaces.SorgenfreyPlane
import TopologyByExample.Theorems.SeparationMore

/-!
# A closed subset of a perfect space that is not a zero set

Every closed set in the Sorgenfrey plane is a countable intersection of open sets.
If all of them were zero sets, comparing absolute values of defining functions
would separate disjoint closed sets by open neighbourhoods, contradicting
nonnormality of the plane.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.SeamWitness

/-- Every nonnormal space has a nonempty closed subset that is not a zero set. -/
theorem exists_closed_not_zeroSet {X : Type} [TopologicalSpace X] (h : ¬ NormalSpace X) :
    ∃ A : Set X, IsClosed A ∧ A.Nonempty ∧
      ¬ ∃ f : X → ℝ, Continuous f ∧ ∀ x, f x = 0 ↔ x ∈ A := by
  by_contra hn
  have zero (A : Set X) (ha : IsClosed A) :
      ∃ f : X → ℝ, Continuous f ∧ ∀ x, f x = 0 ↔ x ∈ A := by
    rcases A.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ 1, continuous_const, fun x ↦ by simp⟩
    exact Classical.byContradiction fun hf ↦ hn ⟨A, ha, hne, hf⟩
  apply h
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨f, hf, hA⟩ := zero A ha
  obtain ⟨g, hg, hB⟩ := zero B hb
  refine ⟨{x | |f x| < |g x|}, {x | |g x| < |f x|}, isOpen_lt hf.abs hg.abs,
    isOpen_lt hg.abs hf.abs, ?_, ?_, disjoint_left.mpr fun x hx hy ↦
      lt_asymm (show |f x| < |g x| from hx) (show |g x| < |f x| from hy)⟩
  · intro x hx
    change |f x| < |g x|
    rw [(hA x).mpr hx, abs_zero]
    exact abs_pos.mpr fun he ↦ disjoint_left.mp hd hx ((hB x).mp he)
  · intro x hx
    change |g x| < |f x|
    rw [(hB x).mpr hx, abs_zero]
    exact abs_pos.mpr fun he ↦ disjoint_left.mp hd ((hA x).mp he) hx

/-- The Sorgenfrey plane supplies the base and the closed set along which to glue. -/
theorem exists_space :
    ∃ X : Type, ∃ _ : TopologicalSpace X, T35Space X ∧ TkachukCpVol4.IsPerfectSpace X ∧
      ∃ A : Set X, IsClosed A ∧ A.Nonempty ∧
        ¬ ∃ f : X → ℝ, Continuous f ∧ ∀ x, f x = 0 ↔ x ∈ A :=
  ⟨SorgenfreyLine × SorgenfreyLine, inferInstance, inferInstance,
    fun _ h ↦ SorgenfreyLine.isGδ_of_isClosed_prod h,
    exists_closed_not_zeroSet SorgenfreyLine.not_normalSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.SeamWitness
