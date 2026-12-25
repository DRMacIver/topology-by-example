/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Cylinders

/-!
# The internal density bound as a clopen measure estimate

Membership in a tree body means lying in the clopen corresponding to
every finite level. The required density is equivalent to the budget
on the measure of the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet Preparation Preparation.Random MeasureTheory

/-- The clopen test associated with one level. -/
def layer (T : ZFSet.{u}) (n : ℕ) : ClopenPiece := ⟨n, cantorLevelSet T n⟩

theorem mem_layer (T : ZFSet.{u}) (n : ℕ) (x : Bits) :
    x ∈ region (layer T n) ↔ node (take x n) ∈ T :=
  level_iff T _

theorem layers_anti {T : ZFSet.{u}} (ht : rndIsTree T) :
    Antitone (fun n => region (layer T n)) := by
  intro m n hm x hx
  have hs := (mem_layer T n x).mp hx
  have hdom : zfNat.{u} m ⊆ dom (node (take x n)) := by
    rw [dom_eq_of_isFunc (node_func _)]
    exact zfNat_subset_iff.mpr hm
  have he := ht.2 _ hs _ (zfNat_mem_omega m) hdom
  exact (mem_layer T m x).mpr (restrict_node x hm ▸ he)

theorem in_body {a : ZFSet.{u}} (ha : IsFunc omega (zfNat 2) a) (T : ZFSet.{u}) :
    InTreeBody a T ↔ ∀ n, sequence a ∈ region (layer T n) := by
  rw [inTreeBody_iff_restrict ha]
  exact forall_congr' fun n => by rw [mem_layer, sequence_node ha]

theorem density_iff (T : ZFSet.{u}) (k n : ℕ) :
    k * 2 ^ n ≤ (k + 1) * (cantorLevelSet T n).card ↔
      1 - 1 / ((k : ℝ) + 1) ≤ μ.real (region (layer T n)) := by
  have he : (1 : ℝ) - 1 / ((k : ℝ) + 1) = k / ((k : ℝ) + 1) := by
    field_simp
    ring
  rw [region_measure, he, inv_pow, ← div_eq_mul_inv, div_le_div_iff₀
    (by positivity) (by positivity), mul_comm ((layer T n).2.card : ℝ)]
  simp only [layer]
  norm_cast

theorem complement_bound {T : ZFSet.{u}} {k n : ℕ}
    (h : k * 2 ^ n ≤ (k + 1) * (cantorLevelSet T n).card) :
    μ.real (region (layer T n))ᶜ ≤ 1 / ((k : ℝ) + 1) := by
  rw [probReal_compl_eq_one_sub (region_clopen _).isOpen.measurableSet]
  exact sub_le_comm.mp ((density_iff _ _ _).mp h)

end TopologyByExample.Forcing.Reflection.NullTrees
