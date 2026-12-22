/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Topology.Homeomorph.Quotient
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Homogeneity of the space of antipodal sequences

A rank-one perturbation of the identity sends the constant sequence of
ones to any prescribed nonzero sequence and commutes with sign reversal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.AntipodalSequences

private def reference : Punctured :=
  ⟨1, one_ne_zero⟩

private def linearMotion (x : ℕ → ℝ) (i : ℕ) (hi : x i ≠ 0) : (ℕ → ℝ) ≃ₜ (ℕ → ℝ) where
  toFun z := z + z i • (x - 1)
  invFun z := z - (z i / x i) • (x - 1)
  left_inv z := by
    ext j
    simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, Pi.one_apply, smul_eq_mul]
    field_simp
    ring
  right_inv z := by
    ext j
    simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, Pi.one_apply, smul_eq_mul]
    field_simp
    ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem move_from_reference (p : Punctured) :
    ∃ g : Space ≃ₜ Space, g (project reference) = project p := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp p.property
  let e := linearMotion p.val i hi
  have hz : e 0 = 0 := by simp [e, linearMotion]
  let h : Punctured ≃ₜ Punctured := e.subtype fun z ↦
    not_congr (show z = 0 ↔ e z = 0 by rw [← hz, e.injective.eq_iff, hz])
  have hm : h reference = p := by
    apply Subtype.ext
    change (1 : ℕ → ℝ) + (1 : ℝ) • (p.val - 1) = p.val
    simp
  have ho (z : Punctured) : h (opposite z) = opposite (h z) := by
    apply Subtype.ext
    change -z.val + (-z.val i) • (p.val - 1) = -(z.val + z.val i • (p.val - 1))
    rw [neg_smul, neg_add]
  let r := MulAction.orbitRel (Multiplicative (ZMod 2)) Punctured
  have hr (x y : Punctured) : r x y ↔ r (h x) (h y) := by
    rw [← Quotient.eq'', ← Quotient.eq'']
    change project x = project y ↔ project (h x) = project (h y)
    rw [project_eq_iff, project_eq_iff, ← ho, h.injective.eq_iff, h.injective.eq_iff]
  exact ⟨Homeomorph.Quotient.congr h hr, congrArg project hm⟩

/-- All antipodal pairs lie in one homeomorphism orbit. -/
public theorem homogeneous : HomogeneousSpace Space := by
  constructor
  intro x y
  obtain ⟨p, rfl⟩ := quotient_covering.surjective x
  obtain ⟨q, rfl⟩ := quotient_covering.surjective y
  obtain ⟨g, hg⟩ := move_from_reference p
  obtain ⟨h, hh⟩ := move_from_reference q
  exact ⟨g.symm.trans h, by rw [Homeomorph.trans_apply, ← hg, g.symm_apply_apply, hh]⟩

/-- A single pair suffices to meet all orbits. -/
public theorem orbits : FinitelyManyOrbitsSpace Space := by
  have := homogeneous
  exact HomeoGroups.homogeneous_finitelyManyOrbits

end TopologyByExample.AntipodalSequences
