/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GroupTheoryHigman
public import TopologyByExample.Wip.FiniteT0FullGroupCertWord

/-!
# Higman's group as a certificate presentation

The finite model of the presentation complex of Higman's group (`presentation` in
`tools/finite_poset_constructions.py`, recipe `higman`) uses the relators
`b a b⁻¹ a⁻¹ a⁻¹`, `c b c⁻¹ b⁻¹ b⁻¹`, `d c d⁻¹ c⁻¹ c⁻¹`, `a d a⁻¹ d⁻¹ d⁻¹`. This file writes that
presentation in the word encoding of the group certificates (`GroupCert.Pres`: the letter `2 * s`
is the generator `s` and `2 * s + 1` its inverse), identifies the group it presents with
`HigmanGroup` (`higmanPresEquiv`), and transfers the group-theoretic facts proved there:
`higmanPres.Group` is infinite, torsion-free, nonabelian and perfect.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

open TopologyByExample.GroupTheory

/-- The presentation of Higman's group used for its finite model, in the certificate encoding. -/
def higmanPres : Pres :=
  ⟨4, [[2, 0, 3, 1, 1], [4, 2, 5, 3, 3], [6, 4, 7, 5, 5], [0, 6, 1, 7, 7]]⟩

theorem higmanPres_relSet : higmanPres.relSet = Set.range higmanRelator := by
  ext y
  simp only [Pres.relSet, higmanPres, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro ⟨r, hr, rfl⟩
    rcases hr with rfl | rfl | rfl | rfl
    · exact ⟨0, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨1, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨2, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨3, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
  · rintro ⟨i, rfl⟩
    fin_cases i
    · exact ⟨_, Or.inl rfl, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨_, Or.inr (Or.inl rfl), by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨_, Or.inr (Or.inr (Or.inl rfl)),
        by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨_, Or.inr (Or.inr (Or.inr rfl)),
        by simp [evalWord, letter, higmanRelator, mul_assoc]⟩

/-- The certificate presentation presents Higman's group. -/
def higmanPresEquiv : higmanPres.Group ≃* HigmanGroup :=
  @QuotientGroup.quotientMulEquivOfEq (FreeGroup (Fin 4)) _
    (Subgroup.normalClosure higmanPres.relSet)
    (Subgroup.normalClosure (Set.range higmanRelator))
    Subgroup.normalClosure_normal Subgroup.normalClosure_normal
    (congrArg Subgroup.normalClosure higmanPres_relSet)

instance : IsMulTorsionFree higmanPres.Group :=
  higmanPresEquiv.injective.isMulTorsionFree higmanPresEquiv.toMonoidHom

/-- Torsion-freeness in the form used for fundamental groups by the certificates. -/
theorem higmanPres_torsionFree (g : higmanPres.Group) (n : ℕ) (hn : n ≠ 0) (hg : g ^ n = 1) :
    g = 1 :=
  (pow_eq_one_iff_left hn).1 hg

instance : Infinite higmanPres.Group :=
  Infinite.of_injective _ higmanPresEquiv.symm.injective

theorem higmanPres_exists_mul_ne_mul : ∃ g h : higmanPres.Group, g * h ≠ h * g := by
  obtain ⟨g, h, hgh⟩ := HigmanGroup.exists_mul_ne_mul
  refine ⟨higmanPresEquiv.symm g, higmanPresEquiv.symm h, fun he => hgh ?_⟩
  simpa using congrArg higmanPresEquiv he

instance : Group.IsPerfect higmanPres.Group :=
  Group.IsPerfect.ofSurjective (f := higmanPresEquiv.symm.toMonoidHom)
    higmanPresEquiv.symm.surjective

end TopologyByExample.GroupCert
