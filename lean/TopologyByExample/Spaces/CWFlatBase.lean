/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.Algebra.ProperAction.CompactlyGenerated

/-!
# The mapping torus of a cyclic coordinate permutation

Act on the product of the line and the three-torus by a unit translation coupled
with a cyclic permutation. Bounding the translation coordinate proves that the
action is properly discontinuous. Each orbit has a unique representative with
first coordinate in the half-open unit interval.

The covering argument adapts the Klein bottle construction in TinyBundle016.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFlat

open Set Topology CWComplexes CWManifolds

/-- The fibre of the bundle over the circle. -/
abbrev T := Circle × Circle × Circle

/-- Unwrap the base circle to obtain a product. -/
abbrev E := ℝ × T

/-- Cycle the three factors of the fibre. -/
def cycle : T ≃ₜ T where
  toFun x := (x.2.1, x.2.2, x.1)
  invFun x := (x.2.2, x.1, x.2.1)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem cycle_apply (x : T) : cycle x = (x.2.1, x.2.2, x.1) := rfl

theorem cycle_three (x : T) : cycle (cycle (cycle x)) = x := rfl

/-- The group of deck transformations. -/
abbrev G := Multiplicative ℤ

/-- The generator translates the real coordinate and cycles the three circle factors. -/
scoped instance : MulAction G E where
  smul g p := ((g.toAdd : ℝ) + p.1, (cycle ^ g.toAdd) p.2)
  one_smul p := by
    change (((0 : ℤ) : ℝ) + p.1, (cycle ^ (0 : ℤ)) p.2) = p
    rw [Int.cast_zero, zero_add, zpow_zero]
    rfl
  mul_smul g h p := by
    change (((g.toAdd + h.toAdd : ℤ) : ℝ) + p.1, (cycle ^ (g.toAdd + h.toAdd)) p.2) =
      ((g.toAdd : ℝ) + (h.toAdd + p.1), (cycle ^ g.toAdd) ((cycle ^ h.toAdd) p.2))
    rw [Int.cast_add, add_assoc, zpow_add]
    rfl

theorem action (g : G) (p : E) :
    g • p = ((g.toAdd : ℝ) + p.1, (cycle ^ g.toAdd) p.2) := rfl

scoped instance : ContinuousConstSMul G E where
  continuous_const_smul g := by simp only [action]; fun_prop

scoped instance : IsCancelSMul G E := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g p hp
  have h : (g.toAdd : ℝ) + p.1 = p.1 := congrArg Prod.fst hp
  have hz : g.toAdd = 0 := by exact_mod_cast (show (g.toAdd : ℝ) = 0 by linarith)
  exact congrArg Multiplicative.ofAdd hz

private theorem bounded (K : Set E) (h : IsCompact K) :
    ∃ n : ℤ, ∀ p ∈ K, |p.1| ≤ (n : ℝ) := by
  obtain ⟨r, hr⟩ := ((h.image continuous_fst).image continuous_abs).bddAbove
  obtain ⟨n, hn⟩ := exists_int_gt r
  exact ⟨n, fun p hp ↦ (hr (mem_image_of_mem _ (mem_image_of_mem _ hp))).trans hn.le⟩

scoped instance : ProperlyDiscontinuousSMul G E where
  finite_disjoint_inter_image := by
    intro K L hk hl
    obtain ⟨r, hr⟩ := bounded K hk
    obtain ⟨s, hs⟩ := bounded L hl
    refine ((finite_Icc (-(r + s)) (r + s)).image Multiplicative.ofAdd).subset ?_
    rintro g ⟨_, ⟨a, ha, rfl⟩, hga⟩
    refine ⟨g.toAdd, ?_, rfl⟩
    have hu := abs_le.mp (hr a ha)
    have hv := abs_le.mp (hs _ hga)
    simp only [action] at hv
    change -(r + s) ≤ g.toAdd ∧ g.toAdd ≤ r + s
    exact_mod_cast (show -((r : ℝ) + s) ≤ g.toAdd ∧ (g.toAdd : ℝ) ≤ r + s by
      constructor <;> linarith)

/-- The mapping torus as an orbit space. -/
abbrev Space := Quotient (MulAction.orbitRel G E)

/-- Projection to the orbit space. -/
def q : E → Space := Quotient.mk _

/-- The ℤ-action makes the quotient map a covering. -/
theorem cover : IsQuotientCoveringMap q G :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem continuous_q : Continuous q := cover.continuous

/-- One full turn advances the fibre coordinates. -/
theorem turn (t : ℝ) (x : T) : q (1 + t, cycle x) = q (t, x) := by
  have h := cover.map_smul (e := (t, x)) (Multiplicative.ofAdd 1)
  simpa [action] using h

/-- The two ends of the closed strip are identified by a permutation. -/
theorem seam (x : T) : q (1, x) = q (0, cycle.symm x) := by
  simpa using turn 0 (cycle.symm x)

/-- Every orbit meets the half-open strip. -/
theorem surj (z : Space) : ∃ y ∈ Ico (0 : ℝ) 1 ×ˢ (univ : Set T), q y = z := by
  obtain ⟨p, rfl⟩ := cover.surjective z
  let g : G := Multiplicative.ofAdd (-⌊p.1⌋)
  refine ⟨g • p, ⟨?_, mem_univ _⟩, cover.map_smul _⟩
  change ((-⌊p.1⌋ : ℤ) : ℝ) + p.1 ∈ Ico (0 : ℝ) 1
  rw [Int.cast_neg]
  constructor <;> linarith [Int.floor_le p.1, Int.lt_floor_add_one p.1]

/-- Projection is injective on every half-open unit strip. -/
theorem strip_inj (r : ℝ) : InjOn q (Ico r (r + 1) ×ˢ (univ : Set T)) := by
  intro p hp v hv he
  obtain ⟨g, hg⟩ := cover.apply_eq_iff_mem_orbit.mp he
  have ht : (g.toAdd : ℝ) + v.1 = p.1 := congrArg Prod.fst hg
  have hlo : (-1 : ℝ) < g.toAdd := by linarith [hp.1.1, hv.1.2]
  have hhi : (g.toAdd : ℝ) < 1 := by linarith [hp.1.2, hv.1.1]
  norm_cast at hlo hhi
  have h : g = 1 := congrArg Multiplicative.ofAdd (show g.toAdd = 0 by omega)
  change g • v = p at hg
  rw [h, one_smul] at hg
  exact hg.symm

/-- The unique-representative property of the standard half-open strip. -/
theorem inj : InjOn q (Ico (0 : ℝ) 1 ×ˢ (univ : Set T)) := by simpa using strip_inj 0

/-- Properness of the action separates distinct orbits. -/
theorem t2 : T2Space Space := by
  have : ProperSMul G E := properlyDiscontinuousSMul_iff_properSMul.mp inferInstance
  infer_instance

/-- The closed unit strip is compact and maps onto the space. -/
theorem compact : CompactSpace Space := by
  rw [← isCompact_univ_iff]
  have h : q '' (Icc (0 : ℝ) 1 ×ˢ (univ : Set T)) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨y, hy, rfl⟩ := surj z
    exact mem_image_of_mem _ ⟨Ico_subset_Icc_self hy.1, hy.2⟩
  rw [← h]
  exact (isCompact_Icc.prod isCompact_univ).image continuous_q

/-- Paths in the product project onto paths between orbits. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := circle_cwComplexSpace
  have : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
  exact cover.surjective.pathConnectedSpace continuous_q

theorem connected : PreconnectedSpace Space := by
  have := pathConnected
  infer_instance

end TopologyByExample.CWFlat
