/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianSumActions
public import TopologyByExample.Theorems.FiniteClopenTests
public import TopologyByExample.Theorems.ProjectionEuler
import TopologyByExample.Theorems.ProjectionGroupMatches
import TopologyByExample.Theorems.ProjectionGroupSizes
import TopologyByExample.Theorems.ArtinianFiniteUnitComponents
import TopologyByExample.Theorems.StabilizerEvaluation
import TopologyByExample.Theorems.StabilizerTransfers

/-!
# Exchanging two copies of a space

The two copies admit a free exchange. A nontrivial clopen partition
also gives an exchange supported away from any prescribed point.
The full exchange commutes with all maps supported in one copy
precisely when that copy is rigid.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set IndependentProjection RigidChainProduct

variable {X : Type*} [TopologicalSpace X]

/-- The group of a double is abelian precisely for a rigid space. -/
theorem double_abelian :
    AbelianHomeomorphismGroup (X ⊕ X) ↔ RigidSpace X := by
  refine ⟨fun h ↦ ⟨fun f ↦ Homeomorph.ext fun x ↦ ?_⟩,
    fun _ ↦ abelianHomeomorphismGroup_sum_of_rigid⟩
  exact ((abelianHomeomorphismGroup_sum_iff X X).mp h).2.2 x x
    ((clopenMatch_iff _ _).mpr ⟨Homeomorph.sumComm X X, rfl⟩) |>.1 f

/-- Doubling a connected space gives nontrivial point stabilizers exactly when
the original space admits a nonidentity homeomorphism. -/
theorem connected_double_tests [ConnectedSpace X] [FinitelyGeneratedHomologySpace X] :
    ¬ HomeomorphismFixedPointProperty (X ⊕ X) ∧
    (Stabilizers (X ⊕ X) ↔ ¬ RigidSpace X) ∧
    (FiniteHomeomorphismGroup (X ⊕ X) ↔ FiniteHomeomorphismGroup X) ∧
    (TorsionHomeomorphismGroup (X ⊕ X) ↔ TorsionHomeomorphismGroup X) ∧
    (AbelianHomeomorphismGroup (X ⊕ X) ↔ RigidSpace X) ∧
    (EulerCharacteristicZeroSpace (X ⊕ X) ↔ EulerCharacteristicZeroSpace X) := by
  have := finiteClopens_of_fg X
  refine ⟨fun h ↦ ?_, ⟨fun h hr ↦ ?_, fun h ↦ sum_stabilizer_of_not_rigid h h⟩,
    (finiteHomeomorphismGroup_sum_iff X X).trans and_self_iff,
    (torsionHomeomorphismGroup_sum_iff X X).trans and_self_iff, double_abelian, euler_double_iff _⟩
  · obtain ⟨p, hp⟩ := h.out (Homeomorph.sumComm X X)
    cases p <;> simp at hp
  exact PointStabilizers.trivial_of_rigid (not_isEmpty_iff.mpr inferInstance)
    (stabilizer_of_sum h)

/-- Doubling a disconnected space with finitely generated homology
controls stabilizers, group size, torsion and Euler characteristic. -/
theorem double_tests [FinitelyGeneratedHomologySpace X] (hd : ¬ PreconnectedSpace X) :
    ¬ HomeomorphismFixedPointProperty (X ⊕ X) ∧ Stabilizers (X ⊕ X) ∧
    (FiniteHomeomorphismGroup (X ⊕ X) ↔ FiniteHomeomorphismGroup X) ∧
    (TorsionHomeomorphismGroup (X ⊕ X) ↔ TorsionHomeomorphismGroup X) ∧
    (AbelianHomeomorphismGroup (X ⊕ X) ↔ RigidSpace X) ∧
    (EulerCharacteristicZeroSpace (X ⊕ X) ↔ EulerCharacteristicZeroSpace X) := by
  classical
  have := finiteClopens_of_fg X
  let e := Homeomorph.sumComm X X
  have he (x : X ⊕ X) : e x ≠ x := by cases x <;> simp [e]
  refine ⟨fun h ↦ ?_, ?_, (finiteHomeomorphismGroup_sum_iff X X).trans and_self_iff,
    (torsionHomeomorphismGroup_sum_iff X X).trans and_self_iff, double_abelian, euler_double_iff _⟩
  · obtain ⟨p, hp⟩ := h.out e
    exact he p hp
  by_contra hs
  obtain ⟨p, hp⟩ := PointStabilizers.exists_injective_eval hs
  let q : X ⊕ X → X := Sum.elim id id
  have hq : Continuous q := continuous_id.sumElim continuous_id
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨S, ho, hn, hv⟩ := hd
  obtain ⟨U, hu, hm, z, hz⟩ : ∃ U : Set X, IsClopen U ∧ q p ∉ U ∧ U.Nonempty := by
    by_cases h : q p ∈ S
    · exact ⟨Sᶜ, ho.compl, fun k ↦ k h, (ne_univ_iff_exists_notMem S).mp hv⟩
    exact ⟨S, ho, h, hn⟩
  have hh := PointStabilizers.clopen_preimage hp he (hu.preimage hq) ⟨Sum.inl z, hz⟩ hm
  have eq : q (e.symm p) = q p := by cases p <;> rfl
  exact hm (eq ▸ (show q (e.symm p) ∈ U from hh))

end TopologyByExample.HomeoGroups
