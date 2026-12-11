/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertTorsion
public import TopologyByExample.Wip.FiniteT0FullHomologyCertExampleData

/-!
# Worked examples of homology certificates

* The four-point circle (`pseudocircleCode`) is neither acyclic nor rationally acyclic: a free
  cell at level `2` gives a cycle that is not a boundary, so `H₁` is nontrivial. Its first
  homology is torsion-free (`circle_torsionFreeHomology`): every pair has coefficient `±1`.
* The face poset of the six-vertex projective plane is rationally acyclic but not acyclic: its
  reduced complex has no free cells, and one pair `∂ b = ±2 a` at level `2`. So `H₁` contains a
  cycle that is not a boundary while twice it is, and its homology is not torsion-free.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert.Examples

open Code OrderHomologyR

/-! ### The four-point circle -/

theorem circle_code : Circle.code = pseudocircleCode := rfl

theorem circle_ok : Circle.cert.ok Circle.code Circle.top = true := by decide +kernel

theorem circle_sound : Circle.cert.Sound Circle.code Circle.top := Cert.sound_of_ok circle_ok

theorem circle_not_rationallyAcyclic : ¬RationallyAcyclicSpace Circle.code.Space := by
  obtain ⟨L, a, ha⟩ := exists_free (C := Circle.cert) (by decide +kernel)
  exact not_rationallyAcyclicSpace_of_free circle_sound ha

theorem circle_not_subsingleton_H₁ : ¬Subsingleton (SingularHomology ℤ Circle.code.Space 1) :=
  not_subsingleton_singularHomology_one circle_sound
    (exists_bad (C := Circle.cert) (L := 2) (by decide +kernel))

theorem circle_not_acyclic : ¬AcyclicSpace Circle.code.Space := fun h ↦
  circle_not_subsingleton_H₁ (h.vanish 1 le_rfl)

/-- The first homology of the circle is torsion-free, at the level of chains. -/
theorem circle_torsionFree_one (x : ChainSpace ℤ Circle.code.Space 2)
    (hx : boundary ℤ _ 1 x = 0) {n : ℤ} (hn : n ≠ 0)
    (hnx : n • x ∈ LinearMap.range (boundary ℤ _ 2)) :
    x ∈ LinearMap.range (boundary ℤ _ 2) :=
  mem_range_of_smul_mem_range circle_sound (fun v a b hB ↦ by
    rcases units (C := Circle.cert) (by decide +kernel) 2 v a b hB with rfl | rfl <;> simp)
    x hx hn hnx

theorem circle_torsionFreeHomology : TorsionFreeHomologySpace Circle.code.Space :=
  torsionFreeHomologySpace_of_cert circle_sound (units (by decide +kernel))

/-! ### The projective plane -/

theorem projectivePlane_ok :
    ProjectivePlane.cert.ok ProjectivePlane.code ProjectivePlane.top = true := by
  decide +kernel

theorem projectivePlane_sound :
    ProjectivePlane.cert.Sound ProjectivePlane.code ProjectivePlane.top :=
  Cert.sound_of_ok projectivePlane_ok

theorem projectivePlane_rationallyAcyclic :
    RationallyAcyclicSpace ProjectivePlane.code.Space :=
  rationallyAcyclicSpace_of_cert projectivePlane_sound (no_free (by decide +kernel))

theorem projectivePlane_not_subsingleton_H₁ :
    ¬Subsingleton (SingularHomology ℤ ProjectivePlane.code.Space 1) :=
  not_subsingleton_singularHomology_one projectivePlane_sound
    (exists_bad (C := ProjectivePlane.cert) (L := 2) (by decide +kernel))

theorem projectivePlane_not_acyclic : ¬AcyclicSpace ProjectivePlane.code.Space := fun h ↦
  projectivePlane_not_subsingleton_H₁ (h.vanish 1 le_rfl)

/-- Whether a block is a pair at level `L` with coefficient `±k`. -/
def pairWith (L : ℕ) (k : ℤ) : Block → Bool
  | .free .. => false
  | .pair M v _ _ => Nat.beq M L && (isz (v - k) || isz (v + k))

/-- **Two-torsion in the first homology of the projective plane**: a cycle that is not a
boundary, twice which is a boundary. -/
theorem projectivePlane_two_torsion :
    ∃ z : ChainSpace ℤ ProjectivePlane.code.Space 2, boundary ℤ _ 1 z = 0 ∧
      z ∉ LinearMap.range (boundary ℤ _ 2) ∧ (2 : ℤ) • z ∈ LinearMap.range (boundary ℤ _ 2) := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp
    (show ProjectivePlane.cert.blocks.any (pairWith 2 2) = true by decide +kernel)
  cases B with
  | free => simp [pairWith] at hf
  | pair M v a b =>
    simp only [pairWith, Bool.and_eq_true, Bool.or_eq_true, isz_iff, sub_eq_zero] at hf
    obtain ⟨hM, hv⟩ := hf
    obtain rfl := Nat.eq_of_beq_eq_true hM
    obtain ⟨hz, hzb, hunit⟩ := not_mem_range_of_pair (R := ℤ) projectivePlane_sound hB
    refine ⟨cycle ℤ 2 a.z, hz, fun hm ↦ ?_, ?_⟩
    · have := hunit hm
      rcases hv with rfl | h <;> simp_all [Int.isUnit_iff]
      omega
    · rcases hv with rfl | h
      · exact ⟨_, hzb⟩
      · obtain rfl : v = -2 := by omega
        refine ⟨-cycle ℤ 3 b.z, ?_⟩
        rw [map_neg, hzb]
        simp

theorem projectivePlane_not_torsionFreeHomology :
    ¬TorsionFreeHomologySpace ProjectivePlane.code.Space := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp
    (show ProjectivePlane.cert.blocks.any (pairWith 2 2) = true by decide +kernel)
  cases B with
  | free => simp [pairWith] at hf
  | pair M v a b =>
    simp only [pairWith, Bool.and_eq_true, Bool.or_eq_true, isz_iff, sub_eq_zero] at hf
    obtain rfl := Nat.eq_of_beq_eq_true hf.1
    exact not_torsionFreeHomologySpace_of_cert (k := 0) projectivePlane_sound hB (by omega)

assert_standard_axioms circle_torsionFreeHomology
assert_standard_axioms projectivePlane_not_torsionFreeHomology
assert_standard_axioms circle_not_rationallyAcyclic
assert_standard_axioms circle_not_acyclic
assert_standard_axioms circle_torsionFree_one
assert_standard_axioms projectivePlane_rationallyAcyclic
assert_standard_axioms projectivePlane_not_acyclic
assert_standard_axioms projectivePlane_two_torsion

end TopologyByExample.FinitePoset.HomologyCert.Examples
