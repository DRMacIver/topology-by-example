/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerBase
public import Mathlib.Algebra.Field.ZMod
public import TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# Pairing mod-two cochains with homology

Every linear functional on homology is represented by a cocycle. A cocycle
represents zero exactly when it vanishes on cycles, hence factors through
the boundary by extension from the image of that boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower

open OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- A cochain fails to be a coboundary precisely when some cycle detects it. -/
theorem not_exact_iff (a : Co X (n + 1)) :
    ¬Exact a ↔ ∃ z : Chains X (n + 1), concreteBoundary F X n z = 0 ∧ a z = 1 := by
  constructor
  · intro ne
    by_contra! no
    apply ne
    let d := concreteBoundary F X n
    obtain ⟨s, hs⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
    obtain ⟨b, hb⟩ := (a.comp s).exists_extend
    refine ⟨b, LinearMap.ext fun x ↦ ?_⟩
    have h : d (s (d.rangeRestrict x)) = d x :=
      congrArg Subtype.val (LinearMap.congr_fun hs (d.rangeRestrict x))
    have he := no (s (d.rangeRestrict x) - x) (show d _ = 0 by rw [map_sub, h, sub_self])
    have hz := (show ∀ r : F, r = 0 ∨ r = 1 by decide) _ |>.resolve_right he
    rw [map_sub, sub_eq_zero] at hz
    exact (LinearMap.congr_fun hb (d.rangeRestrict x)).trans hz
  · rintro ⟨z, hz, ha⟩ ⟨b, rfl⟩
    simp [δ, hz] at ha

/-- Evaluation of a cocycle on chosen cycle representatives. -/
def cls (a : Co X n) (_ha : δ a = 0) : SingularHomology F X n →ₗ[F] F :=
  a.comp ((proj n).comp (rep n))

/-- The functional of a cocycle can be computed on any representing cycle. -/
theorem cls_eval (a : Co X n) (ha : δ a = 0) (x : Total F X) (hx : bd x = 0)
    (hg : inc n (proj n x) = x) : cls a ha (hc n x) = a (proj n x) := by
  obtain ⟨y, hy⟩ := rep_hc n x hx hg
  have h : a (proj n (bd y)) = 0 := by
    rw [proj_bd]
    exact LinearMap.congr_fun ha _
  rw [← hy, map_sub, map_sub, sub_eq_zero] at h
  exact h.symm

/-- The functional vanishes precisely for coboundaries. -/
theorem cls_zero_iff (a : Co X (n + 1)) (ha : δ a = 0) : cls a ha = 0 ↔ Exact a := by
  constructor
  · intro hz
    by_contra ne
    obtain ⟨z, hd, hv⟩ := (not_exact_iff a).mp ne
    have h := cls_eval a ha (inc (n + 1) z) (by simp [hd]) (by simp)
    simp [hz, hv] at h
  · rintro ⟨b, rfl⟩
    apply LinearMap.ext
    intro x
    change b (concreteBoundary F X n (proj (n + 1) (rep (n + 1) x))) = 0
    rw [← proj_bd, bd_rep, map_zero, map_zero]

/-- The pairing is natural. -/
theorem cls_pull (f : C(X, Y)) (a : Co Y n) (ha : δ a = 0) (h : δ (pull f a) = 0) :
    cls (pull f a) h = (cls a ha).comp (singularHomologyMap F f n).hom := by
  apply LinearMap.ext
  intro x
  have h₁ : inc n (proj n (push f (rep n x))) = push f (rep n x) := by
    rw [proj_push, ← push_inc, inc_proj_rep]
  have h₂ := cls_eval a ha (push f (rep n x)) (by simp) h₁
  rw [hc_push _ _ _ (bd_rep _ _), hc_rep, proj_push] at h₂
  exact h₂.symm

/-- All functionals on homology come from cocycles. -/
theorem exists_co (g : SingularHomology F X n →ₗ[F] F) :
    ∃ (a : Co X n) (ha : δ a = 0), cls a ha = g := by
  let a := g.comp ((hc n).comp (inc n))
  have ha : δ a = 0 := by
    apply LinearMap.ext
    intro z
    change g (hc n (inc n (concreteBoundary F X n z))) = 0
    rw [← bd_inc, hc_bd, map_zero]
  refine ⟨a, ha, LinearMap.ext fun x ↦ ?_⟩
  change g (hc n (inc n (proj n (rep n x)))) = g x
  rw [inc_proj_rep, hc_rep]

/-- Every positive-dimensional cocycle on a contractible space is exact. -/
theorem exact_contractible [ContractibleSpace X] (a : Co X (n + 1)) (h : δ a = 0) :
    Exact a := by
  have := contractible_singularHomology_subsingleton F (X := X) (Nat.succ_pos n)
  exact (cls_zero_iff a h).mp (LinearMap.ext fun x ↦ by
    rw [Subsingleton.elim x 0, map_zero, map_zero])

end TopologyByExample.CWPower
