/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Marked
public import TopologyByExample.Theorems.FlatBundle.Transfer
public import TopologyByExample.Spaces.TrianglePair.Homology
import TopologyByExample.Theorems.Kunneth.IntegralSlant
import TopologyByExample.Theorems.HomologyRank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Three-torsion in fifth homology of the reflected-base bundle

Cross the degree-one class on the intermediate cover with the
four-dimensional integral generator of the fibre factor. The
transfer detects its image in the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open CWComplexes Kunneth

local notation "M" => PairedPlanes.Space

attribute [local instance] PairedPlanes.pathConnected PairedPlanes.compact PairedPlanes.cw

private theorem projective (n : ℕ) : Module.Projective ℤ (SingularHomology ℤ M n) := by
  cases n with
  | zero => exact Module.Projective.of_equiv' (pathConnectedSingularHomologyZeroEquiv ℤ).symm
  | succ n =>
    have := (cw_compact_finitelyGeneratedHomology (X := M)).fg (n + 1)
    obtain ⟨b⟩ := integralHomology_basis_of_torsionFree n (PairedPlanes.torsionFree.out (n + 1))
    exact Module.Projective.of_basis b

theorem productClass :
    ∃ z : SingularHomology ℤ (Marked × M) 5, z ≠ 0 ∧ (3 : ℤ) • z = 0 ∧
      singularHomologyMap ℤ (ContinuousMap.fst : C(Marked × M, Marked)) 5 z = 0 := by
  obtain ⟨a, ha, ht⟩ := markedClass
  obtain ⟨l⟩ := PairedPlanes.homology.fourth
  let b := l.symm 1
  have := projective
  obtain ⟨r, hr⟩ := cross_split Marked M 1 4 b l.toLinearMap (l.apply_symm_apply 1)
  refine ⟨cross Marked M 1 4 a b, ?_, ?_, fst_cross Marked M 1 4 (by decide) a b⟩
  · intro hz
    exact ha ((hr a).symm.trans ((congrArg r hz).trans (map_zero r)))
  let f : SingularHomology ℤ Marked 1 →+ SingularHomology ℤ (Marked × M) 5 := {
    toFun x := cross Marked M 1 4 x b
    map_zero' := by rw [map_zero]; rfl
    map_add' x y := by rw [map_add]; rfl }
  change (3 : ℤ) • f a = 0
  rw [← map_zsmul, ht, map_zero]

theorem fifth : ∃ z : SingularHomology ℤ Space 5, z ≠ 0 ∧ (3 : ℤ) • z = 0 := by
  obtain ⟨m⟩ := PairedPlanes.nonempty
  obtain ⟨j, hj⟩ := FlatBundle.insertion_survives ℤ base_cover mark_cover ρ 2
    mem_letter transitive fibreAction_apply m
  obtain ⟨z, hz, ht, hk⟩ := productClass
  refine ⟨singularHomologyMap ℤ j 5 z, hj 5 z hz hk, ?_⟩
  rw [← map_zsmul, ht, map_zero]

theorem not_torsionFree : ¬TorsionFreeHomologySpace Space := by
  intro h
  obtain ⟨z, hz, ht⟩ := fifth
  change ((3 : ℕ) : ℤ) • _ = _ at ht
  rw [natCast_zsmul] at ht
  exact hz (h.out 5 z 3 (by decide) ht)

assert_standard_axioms productClass
assert_standard_axioms fifth
assert_standard_axioms not_torsionFree

end TopologyByExample.TriangleGroups.Reflected
