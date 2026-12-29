/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Cyclic

/-!
# Dense rotations and the compact-open topology

A generator of a dense cyclic subgroup of a compact abelian group gives a translation with
all orbits dense. Its powers lie in a compact family of translations. Both properties are
preserved by conjugation by a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.TorusRigidity

variable {X : Type*} [TopologicalSpace X] [T2Space X] [Nontrivial X]
    {A : Type*} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
    [CompactSpace A] [T2Space A] [ConnectedSpace A] [SecondCountableTopology A]

/-- Transport a dense rotation of a compact connected second-countable abelian group to
a homeomorphic space. All orbits are dense and the homeomorphism has no fixed point. -/
theorem dense_rotation (e : X ≃ₜ A) :
    ∃ h : X ≃ₜ X, (∀ x, h x ≠ x) ∧ (∀ x, DenseRange fun n : ℤ ↦ (h ^ n) x) ∧
      IsCompact (closure (range fun n : ℤ ↦ (h ^ n).toContinuousMap)) := by
  obtain ⟨a, ha⟩ := CompactAbelian.exists_dense_zpowers A
  have h₁ : a ≠ 1 := by
    have : Nontrivial A := e.injective.nontrivial
    intro he
    obtain ⟨b, hb⟩ := exists_ne (1 : A)
    exact hb (ha.induction_on b isClosed_singleton (fun k ↦ by simp [he]))
  let ρ : A →* (X ≃ₜ X) := {
    toFun g := (e.trans (_root_.Homeomorph.mulLeft g)).trans e.symm
    map_one' := by
      ext x
      change e.symm (1 * e x) = x
      simp
    map_mul' g k := by
      ext x
      change e.symm (g * k * e x) = e.symm (g * e (e.symm (k * e x)))
      rw [e.apply_symm_apply, mul_assoc] }
  refine ⟨ρ a, ?_, ?_, ?_⟩
  · intro x hx
    apply h₁
    have he := congrArg e hx
    change e (e.symm (a * e x)) = e x at he
    rw [e.apply_symm_apply] at he
    exact mul_right_cancel (he.trans (one_mul _).symm)
  · intro x
    simp_rw [← map_zpow]
    let k := (_root_.Homeomorph.mulRight (e x)).trans e.symm
    exact k.surjective.denseRange.comp ha k.continuous
  · let r : C(A × X, X) := ⟨fun p ↦ e.symm (p.1 * e p.2), by fun_prop⟩
    have hr := isCompact_range r.curry.continuous
    refine hr.of_isClosed_subset isClosed_closure (closure_minimal ?_ hr.isClosed)
    rintro _ ⟨i, rfl⟩
    dsimp only
    rw [← map_zpow]
    exact ⟨a ^ i, rfl⟩

end TopologyByExample.TorusRigidity
