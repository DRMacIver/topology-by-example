/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.LetterHomology
public import TopologyByExample.Spaces.TrianglePair.Properties
import TopologyByExample.Theorems.Kunneth.IntegralSlant
import TopologyByExample.Theorems.HomologyRank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A fifth homology class over the letter cover

Cross the order-two class of the letter cover with a generator of
the fourth integral homology of the triangle fibre product manifold.
A slant retraction proves nonvanishing, while projection to the
letter cover kills this product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open TopologyByExample.CWComplexes TopologyByExample.Kunneth

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

open PairedPlanes

attribute [local instance] pathConnected compact cw

private theorem projective (n : ℕ) : Module.Projective ℤ (SingularHomology ℤ Space n) := by
  cases n with
  | zero => exact Module.Projective.of_equiv' (pathConnectedSingularHomologyZeroEquiv ℤ).symm
  | succ n =>
    have := (cw_compact_finitelyGeneratedHomology (X := Space)).fg (n + 1)
    obtain ⟨b⟩ := integralHomology_basis_of_torsionFree n (torsionFree.out (n + 1))
    exact Module.Projective.of_basis b

/-- A nonzero class of order two in the kernel of projection. -/
theorem productClass {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (x : X) (e : K ≃* FundamentalGroup X x) :
    ∃ z : SingularHomology ℤ (X × PairedPlanes.Space) 5, z ≠ 0 ∧ (2 : ℤ) • z = 0 ∧
      singularHomologyMap ℤ (ContinuousMap.fst : C(X × PairedPlanes.Space, X)) 5 z = 0 := by
  obtain ⟨a, ha, ht⟩ := letterClass x e
  obtain ⟨l⟩ := homology.fourth
  let b := l.symm 1
  have := projective
  obtain ⟨r, hr⟩ := cross_split X Space 1 4 b l.toLinearMap (l.apply_symm_apply 1)
  refine ⟨cross X Space 1 4 a b, ?_, ?_, fst_cross X Space 1 4 (by decide) a b⟩
  · intro hz
    exact ha ((hr a).symm.trans ((congrArg r hz).trans (map_zero r)))
  · rw [two_zsmul] at ht ⊢
    have hz := map_add (cross X Space 1 4) a a
    rw [ht, map_zero] at hz
    exact congrArg (fun f : SingularHomology ℤ Space 4 →ₗ[ℤ]
      SingularHomology ℤ (X × Space) (1 + 4) ↦ f b) hz.symm

assert_standard_axioms productClass

end PermutedPower

end TopologyByExample.TriangleGroups
