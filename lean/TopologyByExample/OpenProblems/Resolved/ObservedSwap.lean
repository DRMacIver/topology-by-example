/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedProbe
import Mathlib.LinearAlgebra.Finsupp.LSum

/-!
# Permuting two nonzero labels in the lowest level

A transposition fixes the test axes. It permutes the entries in every
displacement vector without changing its height or scalar alphabet.
Thus left multiplication by this transposition preserves the class of
motions that fit a prescribed finite table.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

/-- A label off the test axis. -/
abbrev Label := {a : ℝ // a ≠ 0}

variable {K : Type} [Field K]

/-- Exchange the two basis vectors at level zero with the given labels. -/
def flip (K : Type) [Field K] (a b : Label) : Line.groupOn high K := by
  let e : I ≃ I := Equiv.swap (0, a.val) (0, b.val)
  let L : V I K ≃ₗ[K] V I K := Finsupp.domLCongr e
  have fixed (i : I) (ha : i ≠ (0, a.val)) (hb : i ≠ (0, b.val)) :
      L (basis K i) = basis K i := by
    unfold L e basis
    rw [Finsupp.domLCongr_single, Equiv.swap_apply_of_ne_of_ne ha hb]
  refine ⟨⟨L.toAffineEquiv, ?_⟩, map_zero L⟩
  constructor
  · let d (i : I) := L (basis K i) - basis K i
    refine (((finite_singleton (0 : V I K)).insert (d (0, a.val))).insert
      (d (0, b.val))).subset ?_
    rintro _ ⟨i, rfl⟩
    change d i ∈ _
    by_cases ha : i = (0, a.val)
    · exact .inr (.inl (congrArg d ha))
    by_cases hb : i = (0, b.val)
    · exact .inl (congrArg d hb)
    exact .inr (.inr (sub_eq_zero.mpr (fixed i ha hb)))
  have h : Tendsto Prod.fst high atTop := tendsto_comap
  filter_upwards [h.eventually (eventually_gt_atTop 0)] with i hi
  exact fixed i (fun he ↦ hi.ne' (congrArg Prod.fst he))
    (fun he ↦ hi.ne' (congrArg Prod.fst he))

theorem flip_apply (a b : Label) (x : V I K) (j : I) :
    ((flip K a b).val • x) j = x (Equiv.swap (0, a.val) (0, b.val) j) := by
  rfl

private theorem flip_basis (a b : Label) (i : I) :
    (flip K a b).val • basis K i = basis K (Equiv.swap (0, a.val) (0, b.val) i) :=
  Finsupp.domLCongr_single (R := K) _ _ _

theorem flip_axis (a b : Label) (n : ℕ) :
    (flip K a b).val • basis K (n, (0 : ℝ)) = basis K (n, (0 : ℝ)) := by
  rw [flip_basis, Equiv.swap_apply_of_ne_of_ne
    (fun he ↦ a.property (congrArg Prod.snd he.symm))
    (fun he ↦ b.property (congrArg Prod.snd he.symm))]

theorem flip_swap (a b : Label) :
    (flip K a b).val • basis K (0, a.val) = basis K (0, b.val) := by
  rw [flip_basis, Equiv.swap_apply_left]

theorem flip_twice (a b : Label) : flip K a b * flip K a b = 1 := by
  refine Subtype.ext (faithful fun x ↦ ?_)
  change (flip K a b).val • (flip K a b).val • x = x
  ext i
  rw [flip_apply, flip_apply, Equiv.swap_apply_self]

theorem flip_fixed (a b : Label) {x : V I K} (ha : x (0, a.val) = 0) (hb : x (0, b.val) = 0) :
    (flip K a b).val • x = x := by
  ext i
  rw [flip_apply]
  by_cases h : i = (0, a.val)
  · rw [h, Equiv.swap_apply_left, ha, hb]
  by_cases k : i = (0, b.val)
  · rw [k, Equiv.swap_apply_right, ha, hb]
  rw [Equiv.swap_apply_of_ne_of_ne h k]

theorem flip_allow (a b : Label) {x : V I K} {B : Set K} {n : ℕ} (hx : x ∈ allowed B n) :
    (flip K a b).val • x ∈ allowed B n := by
  refine ⟨Finset.sup_le fun j hj ↦ ?_, fun j ↦ by rw [flip_apply]; exact hx.2 _⟩
  have hn := Finsupp.mem_support_iff.mp hj
  rw [flip_apply] at hn
  have eq : (Equiv.swap (0, a.val) (0, b.val) j).1 = j.1 := by
    by_cases h : j = (0, a.val)
    · rw [h, Equiv.swap_apply_left]
    by_cases k : j = (0, b.val)
    · rw [k, Equiv.swap_apply_right]
    rw [Equiv.swap_apply_of_ne_of_ne h k]
  have h := (Finset.le_sup (f := fun i : I ↦ i.1 + 1) (Finsupp.mem_support_iff.mpr hn)).trans hx.1
  rw [eq] at h
  exact h

theorem flip_fits (a b : Label) {B : Set K} {n : ℕ} {g : actionOn high K}
    (hg : fits (allowed B n) n g) : fits (allowed B n) n ((flip K a b).val * g) := by
  refine ⟨flip_allow a b hg.1, fun i hi ↦ ?_⟩
  have h := flip_allow a b (hg.2 i hi)
  rw [Line.linear, delta_apply, map_sub, ← Line.linear _ (basis K (i, (0 : ℝ))),
    flip_axis] at h
  exact h

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
