/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Surjective
public import TopologyByExample.Theorems.TorusRigidity.Correction
public import TopologyByExample.Theorems.TorusRigidity.Equivariant
public import Mathlib.Topology.Homotopy.Equiv

/-!
# Torus rigidity under a transitive compact group

For a compact manifold with a transitive compact group of symmetries, any homotopy
equivalence to a finite torus deforms to a homeomorphism. It carries an open subgroup
of the acting group to translations. The key is that an equivariant representative
has a section homotopic to the original homotopy inverse. That section must be onto.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Set

namespace TopologyByExample.TorusRigidity

variable (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [T2Space G] {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]
    [MulAction G X] [ContinuousSMul G X] [MulAction.IsPretransitive G X] {n : ℕ}

/-- Under a transitive compact group action a homotopy equivalence from a closed connected
manifold to a torus is homotopic to a homeomorphism. An open subgroup acts by translations
in the resulting coordinates. -/
theorem equivariant_homeomorph (hc : LocalModels.Fixed false X)
    (f : ContinuousMap.HomotopyEquiv X (Fin n → Circle)) :
    ∃ e : X ≃ₜ (Fin n → Circle), e.toContinuousMap.Homotopic f.toFun ∧
      ∃ K : Subgroup G, IsOpen (K : Set G) ∧ ∃ χ : K →ₜ* (Fin n → Circle),
        Surjective χ ∧ ∀ g : K, ∀ x, e (g • x) = χ g * e x := by
  obtain ⟨K, hK, b, χ, hb, he⟩ := exists_equivariant G f.toFun
  have : MulAction.IsPretransitive K X := open_pretransitive X hK
  have : CompactSpace K := isCompact_iff_compactSpace.mp (K.isClosed_of_isOpen hK).isCompact
  have hj : (b.comp f.invFun).Homotopic (ContinuousMap.id (Fin n → Circle)) :=
    (hb.comp (.refl _)).trans f.right_inv
  have hb' : Surjective b := by
    intro y
    obtain ⟨z, hz⟩ := LocalModels.surjective_of_homotopic_id (LocalModels.torus_fixed n) hj y
    exact ⟨f.invFun z, hz⟩
  have hχ : Surjective χ := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    intro y
    obtain ⟨z, hz⟩ := hb' (y * b x)
    obtain ⟨g, rfl⟩ := MulAction.exists_smul_eq K x z
    exact ⟨g, mul_right_cancel ((he g x).symm.trans hz)⟩
  obtain ⟨k, hk, hkb⟩ := correct_section hχ he hj
  have hinv : (k.comp b).Homotopic (ContinuousMap.id X) := (hk.comp hb).trans f.left_inv
  have hbk : LeftInverse k b := by
    intro x
    obtain ⟨z, rfl⟩ := LocalModels.surjective_of_homotopic_id hc hinv x
    exact congrArg k (hkb (b z))
  let e := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective b ⟨hbk.injective, hb'⟩) b.continuous
  exact ⟨e, hb, K, hK, χ, hχ, he⟩

end TopologyByExample.TorusRigidity
