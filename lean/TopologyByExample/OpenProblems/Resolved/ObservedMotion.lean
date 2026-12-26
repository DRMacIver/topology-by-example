/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionObservations
public import TopologyByExample.OpenProblems.Resolved.LinePairs
import Mathlib.Tactic.Abel

/-!
# Motions determined by their action on the countable axes

Require the displacement to vanish on the common kernel of a finite
family of observations. This restriction is stable under composition and
inversion. Every vector can be matched on any finite list of observations
by a finite linear combination of the test axes. Consequently the origin
and those axes determine an entire motion, including arbitrary products
of shears and translations.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {K : Type} [Field K]

/-- Affine motions whose linear part fixes the kernel of finitely many observations. -/
def affine (K : Type) [Field K] : Subgroup (actionOn high K) where
  carrier := {g | ∃ s : Finset ℕ, ∀ x, (∀ i ∈ s, measure i x = 0) → g.val.linear x = x}
  one_mem' := ⟨∅, fun _ _ ↦ rfl⟩
  mul_mem' := by
    rintro g h ⟨s, hs⟩ ⟨t, ht⟩
    refine ⟨s ∪ t, fun x hx ↦ ?_⟩
    change g.val.linear (h.val.linear x) = x
    rw [ht x fun i h ↦ hx i (Finset.mem_union_right _ h)]
    exact hs x fun i h ↦ hx i (Finset.mem_union_left _ h)
  inv_mem' := by
    rintro g ⟨s, hs⟩
    exact ⟨s, fun x hx ↦ g.val.linear.symm_apply_eq.mpr (hs x hx).symm⟩

/-- The corresponding linear group acting on projective space. -/
def linear (K : Type) [Field K] : Subgroup (Line.groupOn high K) where
  carrier := {g | g.val ∈ affine K}
  one_mem' := (affine K).one_mem
  mul_mem' := fun a b ↦ (affine K).mul_mem a b
  inv_mem' := fun a ↦ (affine K).inv_mem a

theorem axes_determine {g h : actionOn high K} (hg : g ∈ affine K) (hh : h ∈ affine K)
    (h0 : g • (0 : V I K) = h • (0 : V I K))
    (he : ∀ i : ℕ, delta g (basis K (i, (0 : ℝ))) = delta h (basis K (i, (0 : ℝ)))) :
    g = h := by
  obtain ⟨s, hs⟩ := hg
  obtain ⟨t, ht⟩ := hh
  apply faithful
  intro x
  let z := ∑ i ∈ s ∪ t, measure i x • basis K (i, (0 : ℝ))
  have hz (i : ℕ) (hi : i ∈ s ∪ t) : measure i (x - z) = 0 := by
    rw [map_sub]
    unfold z
    rw [map_sum, Finset.sum_eq_single_of_mem i hi]
    · rw [map_smul, axis, ite_eq_left rfl, smul_eq_mul, mul_one, sub_self]
    · intro j _ hj
      rw [map_smul, axis, ite_eq_right hj, smul_zero]
  have eg : delta g x = delta g z := by
    rw [← sub_eq_zero, ← map_sub, delta_apply]
    exact sub_eq_zero.mpr (hs _ fun i hi ↦ hz i (Finset.mem_union_left _ hi))
  have eh : delta h x = delta h z := by
    rw [← sub_eq_zero, ← map_sub, delta_apply]
    exact sub_eq_zero.mpr (ht _ fun i hi ↦ hz i (Finset.mem_union_right _ hi))
  have ez : delta g z = delta h z := by
    unfold z
    rw [map_sum, map_sum]
    exact Finset.sum_congr rfl fun i _ ↦ by rw [map_smul, map_smul, he]
  rw [motion, motion h, h0, eg, eh, ez]

/-- Every translation belongs to the group. -/
def move (v : V I K) : affine K := ⟨translation high v, ∅, fun _ _ ↦ rfl⟩

theorem move_apply (v x : V I K) : move v • x = v + x := rfl

theorem shear (m : ℕ) (v : V I K) (hv : measure m v = 0) :
    ∃ g : linear K, ∀ x : V I K, g.val.val • x = x + measure m x • v := by
  obtain ⟨g, hg⟩ := shear_on (measure m) v hv (measure_finite m) (measure_high m)
  have hz : g • (0 : V I K) = 0 := by simp [hg]
  let u : Line.groupOn high K := ⟨g, hz⟩
  have h : g ∈ affine K := by
    refine ⟨{m}, fun x hx ↦ ?_⟩
    change u.val.val.linear x = x
    rw [← Line.linear u x]
    change g • x = x
    rw [hg, hx m (Finset.mem_singleton_self _), zero_smul, add_zero]
  exact ⟨⟨u, h⟩, hg⟩

/-- Inclusion of the linear subgroup into the affine group. -/
def underlying (g : linear K) : affine K := ⟨g.val.val, g.property⟩

theorem normalize (x : V I K) (hx : x ≠ 0) (m : ℕ) (hm : measure m x = 0) :
    ∃ g : linear K, g.val.val • x = basis K (m, (0 : ℝ)) := by
  obtain ⟨i, hi⟩ := observe hx
  have hmi : m ≠ i := fun h ↦ hi (h ▸ hm)
  obtain ⟨g, hg⟩ := shear i ((measure i x)⁻¹ • basis K (m, (0 : ℝ)))
    (by rw [map_smul, axis, ite_eq_right hmi, smul_zero])
  obtain ⟨h, hh⟩ := shear m (-x) (by rw [map_neg, hm, neg_zero])
  refine ⟨h * g, ?_⟩
  change h.val.val • g.val.val • x = _
  rw [hg, smul_inv_smul₀ hi, hh, map_add, hm, axis, ite_eq_left rfl, zero_add, one_smul]
  abel

theorem pairs (x y u v : V I K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : affine K, g • x = u ∧ g • y = v := by
  obtain ⟨n, hx, hu⟩ := ((fresh (y - x)).and (fresh (v - u))).exists
  obtain ⟨g, hg⟩ := normalize _ (sub_ne_zero.mpr hxy.symm) _ hx
  obtain ⟨h, hh⟩ := normalize _ (sub_ne_zero.mpr huv.symm) _ hu
  change underlying g • (y - x) = _ at hg
  change underlying h • (v - u) = _ at hh
  have hg' : underlying g • (0 : V I K) = 0 := Line.zero g.val
  have hh' : underlying h • (0 : V I K) = 0 := Line.zero h.val
  refine ⟨move u * (underlying h)⁻¹ * underlying g * move (-x), ?_, ?_⟩
  · rw [mul_smul, mul_smul, mul_smul, move_apply (-x), neg_add_cancel, hg', ← hh',
      inv_smul_smul, move_apply, add_zero]
  · rw [mul_smul, mul_smul, mul_smul, move_apply (-x), neg_add_eq_sub, hg, ← hh,
      inv_smul_smul, move_apply]
    abel

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
