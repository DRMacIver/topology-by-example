/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideColor
public import TopologyByExample.OpenProblems.Resolved.LinePairs
import Mathlib.Data.Set.Countable

/-!
# Pointwise stabilizers of countable subsets

The supports of countably many vectors together occupy only countably
many coordinates. A shear reading a fresh coordinate fixes all the given
vectors and hence also their projective images.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {K : Type} [Field K]

private theorem shear {A : Set (V I K)} (ha : A.Countable) :
    ∃ g : Line.groupOn (cofinite : Filter I) K, g.val ≠ 1 ∧ ∀ x ∈ A, g.val • x = x := by
  have hb := ha.biUnion fun x _ ↦ x.support.countable_toSet
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Prod.snd '' (⋃ x ∈ A, (↑x.support : Set I)) := by
    by_contra! h
    exact not_countable_univ (α := ℝ) ((hb.image Prod.snd).mono (fun x _ ↦ h x))
  let i : I := (0, r)
  obtain ⟨j, hj⟩ := exists_ne i
  obtain ⟨g, hg⟩ := Line.coord_on (le_refl (cofinite : Filter I)) i (basis K j)
    (Finsupp.single_eq_of_ne hj.symm)
  refine ⟨g, ?_, fun x hx ↦ ?_⟩
  · intro he
    have h := hg (basis K i)
    rw [he, one_smul, show basis K i i = 1 from Finsupp.single_eq_same, one_smul] at h
    exact Line.basis_ne K j (add_left_cancel (h.symm.trans (add_zero _).symm))
  · have h0 : x i = 0 := Finsupp.notMem_support_iff.mp fun hi ↦ hr ⟨i, mem_biUnion hx hi, rfl⟩
    rw [hg, h0, zero_smul, add_zero]

/-- Every countable affine configuration has a nonidentity pointwise stabilizer. -/
public theorem fixed {A : Set (V I K)} (ha : A.Countable) :
    ∃ g : actionOn (cofinite : Filter I) K, g ≠ 1 ∧ ∀ x ∈ A, g • x = x := by
  obtain ⟨g, hn, hg⟩ := shear ha
  exact ⟨g.val, hn, hg⟩

/-- The same obstruction holds for countably many lines. -/
public theorem fixed_line {A : Set (Line.POn I K)} (ha : A.Countable) :
    ∃ g : Line.groupOn (cofinite : Filter I) K, g ≠ 1 ∧ ∀ x ∈ A, g • x = x := by
  obtain ⟨g, hn, hg⟩ := shear (ha.image Projectivization.rep)
  refine ⟨g, fun he ↦ hn (congrArg Subtype.val he), fun p hp ↦ ?_⟩
  exact (congrArg (fun q ↦ g • q) (Line.proj_rep p)).symm.trans
    ((Line.smul_proj g p.rep_ne_zero).trans
      ((congrArg Line.proj (hg _ (mem_image_of_mem _ hp))).trans (Line.proj_rep p)))

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
