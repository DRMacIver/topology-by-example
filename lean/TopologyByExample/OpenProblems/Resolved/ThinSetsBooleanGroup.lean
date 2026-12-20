/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.BooleanPuncturedSubgroups
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04

/-!
# Closed thin sets on a countable Boolean group

A thin set cannot contain a punctured coset of an infinite subgroup. In the
topology of TBE-OP-0684, every punctured basic neighbourhood can be shrunk to a
punctured coset which decides membership in the set. At a point outside a thin
set the chosen coset is therefore disjoint from the set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThinSetsBooleanGroup

open QagtPartQ3 Solutions.AgySetTheoryWave8B

private theorem no_coset {G : Type} [CommGroup G] {A : Set G}
    (ha : IsMThinFinitary (finitaryGroupCoarse G) 1 A)
    (x : G) (H : Subgroup G) (hi : (H : Set G).Infinite) :
    ¬ ∀ y ∈ H, y ≠ 1 → x * y ∈ A := by
  classical
  intro hall
  obtain ⟨z, hz, hz'⟩ := (hi.sdiff (finite_singleton (1 : G))).nonempty
  let F : Finset G := {1, z}
  let E := {p : G × G | ∃ f ∈ F, p.2 = f * p.1}
  obtain ⟨B, hb⟩ := ha E ⟨F, subset_rfl⟩
  have hf : ((fun y ↦ x * y) ⁻¹' (B : Set G)).Finite :=
    B.finite_toSet.preimage (mul_right_injective x).injOn
  obtain ⟨y, hy, hout⟩ := (hi.sdiff ((hf.insert 1).insert z⁻¹)).nonempty
  have hy' : y ≠ 1 := fun he ↦ hout (Or.inr (Or.inl he))
  have hzy : z * y ≠ 1 := fun he ↦ hout (Or.inl (eq_inv_of_mul_eq_one_right he))
  have hx := hall y hy hy'
  have hx' : z * (x * y) ∈ A := by
    rw [mul_left_comm]
    exact hall _ (H.mul_mem hz hy) hzy
  obtain ⟨hf', hcard⟩ := hb _ hx (fun h ↦ hout (Or.inr (Or.inr h)))
  have he := (ncard_le_one hf').mp hcard _ ⟨hx', z, by simp [F], rfl⟩ _
    ⟨hx, 1, by simp [F], (one_mul _).symm⟩
  exact hz' (mul_right_cancel (he.trans (one_mul _).symm))

/-- The positive consistency direction of TBE-OP-0886. -/
public theorem op0886 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovCountableNondiscreteGroupEGDiscreteClosed := by
  obtain ⟨F, hf, decide⟩ := BooleanPuncturedSubgroups.family ch
  let : TopologicalSpace MalykhinG := subgrpTop F
  refine ⟨MalykhinG, inferInstance, subgrpTop F, inferInstance, isTopologicalGroup_subgrpTop F,
    t2Space_subgrpTop hf, not_discrete_subgrpTop hf, ?_⟩
  intro A ha
  apply isOpen_compl_iff.mp
  apply isOpen_subgrpTop_iff.mpr
  intro x hx
  obtain ⟨H, hh, hs⟩ := decide ((fun z ↦ x * z) ⁻¹' A)
  have hk := mem_finInterSubgroups_self hh
  refine ⟨H, hk, fun y hy ↦ ?_⟩
  by_cases he : y = 1
  · rwa [he, mul_one]
  exact hs.resolve_left (no_coset ha x H (hf.2 H hk)) y hy he

end TopologyByExample.OpenProblems.Resolved.ThinSetsBooleanGroup
